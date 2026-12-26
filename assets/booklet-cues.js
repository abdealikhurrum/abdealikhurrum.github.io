/* BookletCues — picture choices for the booklet settings.
 *
 * Shared by the Awraq web tool and the Word add-in's Booklet tab. Each call to
 * attach() replaces a <select> or checkbox with radio cards that carry a small
 * diagram. The original control stays in the page as the source of truth, so
 * the rest of the tool keeps reading it, and it still shows if this script
 * fails to load. Call sync() after setting a control's value from code.
 */
(function () {
  "use strict";

  var KEY = 'stroke="var(--accent)" stroke-width="2.5"'; // the part to notice
  var DASH = 'stroke-dasharray="3 3" opacity="0.6"';

  function svg(body) {
    return '<svg viewBox="0 0 120 70" fill="none" stroke="currentColor" stroke-width="1.5" ' +
      'stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">' + body + "</svg>";
  }
  // Folded sheets seen end-on: n nested Vs, with a stitch at the fold.
  function nest(cx, half, n) {
    var out = "";
    for (var i = 0; i < n; i++) {
      out += '<path d="M' + (cx - half + i * 4) + " 14L" + cx + " " + (56 - i * 7) + "L" + (cx + half - i * 4) + ' 14"/>';
    }
    return out + '<path ' + KEY + ' d="M' + cx + " " + (61 - n * 7) + "V" + 60 + '"/>';
  }
  function text(x, y, s, extra) {
    return '<text x="' + x + '" y="' + y + '" font-size="10" text-anchor="middle" stroke="none" fill="currentColor" ' +
      (extra || "") + ">" + s + "</text>";
  }
  function backsOrder(order, reversed) {
    var out = text(17, 24, "fronts", 'style="font-size:9px"') + text(17, 54, "backs", 'style="font-size:9px"');
    [1, 2, 3].forEach(function (n, i) {
      var x = 38 + i * 27;
      out += '<rect x="' + x + '" y="10" width="21" height="20" rx="1.5"/>' + text(x + 10.5, 24, n);
      out += '<rect ' + (reversed ? KEY : "") + ' x="' + x + '" y="40" width="21" height="20" rx="1.5"/>' +
        text(x + 10.5, 54, order[i]);
    });
    return svg(out);
  }

  var SKEWER = '<path ' + KEY + ' d="M60 2V69"/>' +
    '<path d="M53 7C38 9 42 15 60 15C78 15 82 9 68 7M74 4L68 7L73 11"/>';

  var CUES = {
    scheme: {
      saddle: { art: svg(nest(60, 38, 4)) },
      signatures: { art: svg(nest(22, 17, 3) + nest(60, 17, 3) + nest(98, 17, 3)) },
      quire4: { art: svg(nest(14, 9, 1) + nest(37, 9, 1) + nest(60, 9, 1) + nest(83, 9, 1) + nest(106, 9, 1)) },
      miniquire8: {
        art: svg('<rect x="22" y="8" width="76" height="54" rx="1.5"/><path ' + KEY + ' d="M60 8V62M22 35H98"/>'),
      },
      zinefold8: {
        art: svg('<rect x="16" y="10" width="88" height="50" rx="1.5"/><path ' + DASH +
          ' d="M38 10V60M60 10V60M82 10V60M16 35H38M82 35H104"/><path ' + KEY + ' d="M38 35H82"/>'),
      },
    },
    // Both sheets spin on an upright skewer; what differs is whether it runs
    // along the fold (short edge) or the long way, across the fold (long edge).
    flip: {
      short: {
        note: "the skewer runs along the fold line",
        art: svg('<rect x="24" y="22" width="72" height="42" rx="1.5"/>' + text(42, 47, "A") + text(78, 47, "A") + SKEWER),
      },
      long: {
        note: "the skewer runs the long way, across the fold line",
        art: svg('<rect x="43" y="20" width="34" height="46" rx="1.5"/><path stroke-dasharray="3 3" d="M36 43H84"/>' +
          text(52, 35, "A", 'transform="rotate(-90 52 31.5)"') + text(52, 58, "A", 'transform="rotate(-90 52 54.5)"') + SKEWER),
      },
    },
    backs: {
      off: { title: "Backs in the same order", note: "start with this", art: backsOrder([1, 2, 3], false) },
      on: {
        title: "Backs in reverse order", note: "if the two sides of a sheet don’t match",
        art: backsOrder([3, 2, 1], true),
      },
    },
  };

  var CSS =
    ".cues{display:grid;grid-template-columns:repeat(auto-fit,minmax(125px,1fr));gap:8px;width:100%}" +
    ".cues .cue{position:relative;display:block;margin:0;padding:8px 10px 10px;border:1px solid var(--line);border-radius:8px;" +
    "background:var(--panel,var(--surface));color:var(--ink);cursor:pointer;font-size:12.5px;font-weight:400;line-height:1.35;text-align:center}" +
    ".cues .cue:hover{border-color:var(--accent)}" +
    ".cues .cue.is-on{border-color:var(--accent);box-shadow:inset 0 0 0 1px var(--accent)}" +
    ".cues .cue:focus-within{outline:2px solid var(--accent);outline-offset:2px}" +
    ".cues input{position:absolute;opacity:0;width:1px;height:1px;min-height:0;margin:0;pointer-events:none}" +
    ".cues svg{display:block;width:100%;height:70px;margin:0 auto 6px}" +
    ".cues strong{display:block;font-weight:650}.cues .cue-note{display:block;color:var(--muted)}" +
    ".cues-heading{width:100%;margin-bottom:6px;font-size:.9rem;color:var(--muted)}";

  var attached = [];
  var count = 0;

  function sync() {
    attached.forEach(function (a) {
      var value = a.control.type === "checkbox" ? (a.control.checked ? "on" : "off") : a.control.value;
      a.radios.forEach(function (r) {
        r.checked = r.value === value;
        r.parentNode.classList.toggle("is-on", r.checked);
      });
    });
  }

  // kind: a key of CUES. heading: replaces a checkbox's own label.
  function attach(control, kind, heading) {
    var isCheckbox = control.type === "checkbox";
    var label = control.labels[0];
    if (!document.getElementById("booklet-cues-css")) {
      var style = document.createElement("style");
      style.id = "booklet-cues-css";
      style.textContent = CSS;
      document.head.appendChild(style);
    }
    var name = "booklet-cue-" + (++count);
    var parent = label.contains(control) ? label.parentNode : control.parentNode;
    var titleEl = label;
    if (isCheckbox) {
      titleEl = document.createElement("div");
      titleEl.className = "cues-heading";
      titleEl.textContent = heading;
      parent.appendChild(titleEl);
      label.hidden = true;
    } else {
      label.removeAttribute("for"); // the select it named is hidden now
    }
    titleEl.id = titleEl.id || name + "-title";

    var group = document.createElement("div");
    group.className = "cues";
    group.setAttribute("role", "radiogroup");
    group.setAttribute("aria-labelledby", titleEl.id);

    var choices = isCheckbox ? ["off", "on"].map(function (v) { return { value: v, text: "" }; })
      : Array.prototype.map.call(control.options, function (o) { return { value: o.value, text: o.textContent }; });
    var radios = choices.map(function (c) {
      var cue = CUES[kind][c.value] || {};
      var parts = c.text.split(" — "); // "Name — explanation"
      var card = document.createElement("label");
      card.className = "cue";
      card.innerHTML = cue.art || "";
      var radio = document.createElement("input");
      radio.type = "radio";
      radio.name = name;
      radio.value = c.value;
      card.insertBefore(radio, card.firstChild);
      var strong = document.createElement("strong");
      strong.textContent = cue.title || parts[0];
      card.appendChild(strong);
      var note = document.createElement("span");
      note.className = "cue-note";
      note.textContent = cue.note || parts[1] || "";
      card.appendChild(note);
      radio.addEventListener("change", function (e) {
        e.stopPropagation();
        if (isCheckbox) control.checked = c.value === "on";
        else control.value = c.value;
        control.dispatchEvent(new Event("change", { bubbles: true }));
        sync();
      });
      group.appendChild(card);
      return radio;
    });
    control.hidden = true;
    parent.appendChild(group);
    attached.push({ control: control, radios: radios });
    sync();
  }

  window.BookletCues = { attach: attach, sync: sync };
}());
