Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750171;
	b=YxllV1Pt8d/vBh4eX667Jq8DnD4l223xwZY2RcKitZtrN2TRafUpEh/xRvRDfJD0YeS6
	 mNM/xxvm5WUZUnaaMY8Syn+JxGIMScYRy1XYwxI2bkuh6n/EZahp64InFgGr67gGq8t5l
	 YuRdZBdY82Kb5rudmPm175mO/ry5yIrkkGz2OjZjKnhXcC+FkCo24Qg/RB1MKmoOmoCgW
	 Jli1/Q+OduM4h9xSjnnfcCXLVwQa3vhWt9JFv/f/EFbpRYN6+Cm7aVY1VZPLuYjpzerEK
	 4Mb3S90NPHVqLdZk1jP/bPQ3cdDu/2w1lLMIXhKypLWzh5Vyp0ANLWnunb86l28qP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
	b=1mZnrGiHRKg21LXcutQqmh0ka4GxaSlVbwEAWANJiuF/8i3A/28drpGBjNrC2rGRm2y8
	 6kFAnmP6W8uJKt2I80GEG6CgbHwfSAtlGWl0h2p7UUC5aZVDkl/oeF1aepytW1gP0lC+4
	 GzA2Gmb6yBPpn+03spqosdMnq9Psg6eLgTQUiTlbqas6jpE8hh8HQs2cBYd18g75zTR6M
	 ohFGC+rmF0/StIGeE+sI74je0HtqR7cxjf5sRpfn737sw5vs2Ww+2V7IRcFdwzPxf9N3T
	 o5lAO2KKRO3snxAaI+dBI8lKci7XHsfztRzzQ9FF7p9+qZm4kbpYRbBArjkbwJ26rLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a5Yy5tQd;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9645D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9645D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a5Yy5tQd
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55725f83eeso177397466b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796750169; x=1797354969; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=a5Yy5tQdbQD+V2OwhskSj/Tcou5oX4vG5O5LY/g/547BiBs3QG+Mq9EycAe2Ffqxhf
         dQtHbWdIkAEJcDZNrv5v79WpbKEX2JYH49rOfkESymXXV0LTeTBHgaHtBa77AxQkKuy2
         mZUv0PaAQDc3/FreeReSbPGRWXLzuHGzNh0MU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750169; x=1797354969;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=COcg+emyTP7iAzlVbm7PKrZFOVwEwIeEIvhFIt7qW6snPOk4xVyoNGcfnMzBz6BXUt
         aEMXIHFqYcKQxHsGxn1G6+DrPwp5UX3VWYG0xu1wq1ZKmjWqtW5Cn3Vh2ffRa9ZR1FP2
         U+Z94U/MF4XDwUao8xnTJzzpOnptdy5spNdPF1swtJjT1HGw+0CkgZeXQn9hOWT5LPtn
         st7jNRljnktEX+5mlAp5z7/up15gFBEl7lKdiDIYsPrQ+PDvTErhjLyb4htE6NErFgkc
         sFPkghNg7F9pMWO44PEXNZwtwWKfU+YicUW3q3F5SKLKzZG0+HWcTpNLn+nE8CRAKOII
         ImEQ==
X-Forwarded-Encrypted: i=1; AL+hErEc3stH7qYf/pE5ThFK6qzVBQCU9GH9V4AN1F9RCOQuOxNbJ1D3dzfLmOYoUtulVZ5oInaGtF7wvw+tT90=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a9WcBDvt3N5mdBqXWXGm7SnS7j3/lCH9uWOTGoLrWikvllmIe
	S4NCx5Jwd0m5A1SdhIlGzV0f+tF5dC0+Sp6kEWt78jNKBOgvxR1yS96bDDtHVs8TIigATc77a2W
	IhYp2nJEj
X-Gm-Gg: AZFdTZcUO4JtqQbEKFp+gdlJNpACQ4pXxLnsQvRQ2fYdGh3xYWc0kVTUBLdq90R8Otl
	cjrEkFdA0H6FndRZ25PAZddAZD9FaRONDquqGrdHZwxZnAeTeiShnAG6kdfJnKtOutAwa0hVxte
	cgInHMXg3vJnHA2KtJTdt4uL0c9AyoHP9nrtwzSbRKoopg3iMUCYoViuENBoF5dxUordZy3btNL
	k4AVptq4cKfbNMiKaLbR+6z7Y8JC4zLs4ZsNe72ZeCPMp6dakRf/obz4S4ykTBm7KFwroJfQheI
	tmOTt81d8P3se0sDy+hEAZ+AtMmJ1t6jUUE2IjtPNRhu6eL4kPvlQCLcD46ey6zRJVVD6BJTs9E
	q248f9IvgLggi+L4dF/5vM2YZZdr7LK6Ys8IKOk5VgWwWknRuCNwHkYzSxnRywl5A4W4J3rvKQI
	e8uZYD4QRSkLsxg9MDawZQHTNiGIGRhsELXgT9uHum4UZ6YWTuOeF4occWBTDv7VllPNCwkhFyj
	Ei9yx3Us+FZtPScm/1b4NPJLASp9O1bM02zSlXQkoUnElhM57BiHRtXaC7BIOU8I+Dy6ZQ4Wk/L
	keejoKWDpP4j2KdIHaUNnuXBkSSpcZFCDer6KJXBcfM55UtRAFT2r0E+SayNMIwms/M=
X-Received: by 2002:a17:907:ea93:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c559606596cmr16111166b.16.1796750168690;
        Tue, 08 Dec 2026 09:16:08 -0800 (PST)
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com. [209.85.218.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b6f74sm547651266b.39.2026.12.08.09.16.08
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:16:08 -0800 (PST)
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55725f83eeso177394166b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:16:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnGw/pP+xP0ieJL3ZIDyz0A0Ap/0EZaoP5pwCqiyKhIM27d9g7NS/xiWDBnADFWA6d8VEwkvpIXMMBALU=@vger.kernel.org
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id
 ffacd0b85a97d-4d1ecced498mr30253774f8f.53.1796749674039; Tue, 08 Dec 2026
 09:07:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
In-Reply-To: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 09:07:42 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
X-Gm-Features: Aa3M54p2T5SZhAn7Allkfx8RJTsypZH-y76L5PP-Ms6yZN_hcYJ5QijOApscEwk
Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

On Tue, Dec 8, 2026 at 8:05 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  The "host" of an MBA instance has full access to everything in the MBA
> > +  instance. It can access its own private set of "host" MBA registers, the
> > +  "global" MBA registers, and all of the "client" MBA registers.
>
> would it worth to specify that the global registers are read only?

Yes, clarifying that makes sense. In hardware, almost all of the global
registers are read-only identification and configuration registers
(version, mailbox count, per-mailbox buffer sizes, etc.); there is a
clock-gating override register in the global space as well, though
clients only ever read from this region. I'll clarify in the description
that the global registers are read-only from the client's perspective
and expose hardware configuration.


> > +properties:
> > +  compatible:
> > +    const: google,lga-mailbox-array
> > +
> > +  reg:
> > +    items:
> > +      - description: Host registers (not accessible to client)
>
> why an AP-inaccessible host region is described?

Originally this was forward-looking: in newer SoCs the global register
space goes away completely, leaving only the host and client spaces, and
I thought keeping the host region in `reg` was needed so the MBA node
would still have a unit address.

Reconsidering it after your question, dropping the host region makes
more sense:
1. Even on Laguna, the GSA MBA instance puts the host behind a dedicated
   isolated APB port, so its host registers aren't even mapped into the
   AP's address space (the AP only sees global at 0x0e000000 and clients
   starting at 0x0e010000).
2. For future SoCs without a global region, omitting `reg` on the parent
   and keeping a non-empty `ranges` still gives the MBA node a valid
   unit address from the parent-bus address in `ranges` (matching
   existing bindings like `samsung,exynos-dwc3.yaml`).

Since these bindings explicitly describe the MBA from a single client's
point of view, I'll drop the host region from `reg` in v4 so `reg` only
describes the global registers.


> > +      - description: Global registers
>
> if both items stay, maybe add reg-names too?

With the host region dropped, `reg` only has a single entry
(`maxItems: 1`) for the global registers, so `reg-names` won't be
needed.


> > +  ranges: true
>
> ranges: true allows any number of entries. A maxItems: 1 would document the
> single client region

Sounds good, I'll change `ranges` to `maxItems: 1` in v4.


> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Offset and size of this mailbox's client register window within
> > +          the region mapped by `ranges`. Must be a 0x1000-byte aligned
>
> can we make the dt schema check this constraint?

Yes, `dtschema` accepts `multipleOf: 0x1000` on the first cell of the
child `reg` entry, and we can also tighten the child `patternProperties`
regex to `^mailbox@(0|[1-9a-f][0-9a-f]*000)$`. I tested both with
`dt-doc-validate` and `dt-validate` and they catch unaligned offsets
cleanly. I'll add that in v4.


> > +      google,rx-payload-words:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        maximum: 256
> > +        default: 0
> > +        description:
> > +          The number of 32-bit words in each mailbox message from the remote
> > +          processor. May be 0 for doorbell-only. If not specified this is
> > +          assumed to be 0.
>
> ("If not specified this is assumed to be 0"); default: 0 already says that

I'll drop the redundant sentence.


> > +      google,mba-queue-mode:
>
> so google,tx-payload-word implies google,mba-queue-mode but
> google,rx-payload-word doesn't.
>
> Would it be cleared to encode the convention directly, e.g.
> google,tx-queue-payload-words,
> google,rx-queue-payload-words,
> google,rx-payload-words
>
> Or maybe have a single convention property, e.g.
> google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
> and google,payload-words.

Agreed that the asymmetry in v3 (where `google,tx-payload-words` implies
queue mode while `google,rx-payload-words` does not) is a bit awkward.

Between your two suggestions, the first option
(`google,tx-queue-payload-words`, `google,rx-queue-payload-words`, and
`google,rx-payload-words`, dropping `google,mba-queue-mode` and making
the three mutually exclusive) looks cleaner to me:
- Each queued mailbox only needs a single self-describing property
  instead of pairing a payload size with a separate boolean.
- With `google,mailbox-mode` + `google,payload-words`, `"half-duplex"`
  is somewhat ambiguous because non-queue TX payloads can vary in size
  per transfer (specified by the client driver at send time), whereas
  only RX needs a fixed word count in DT so the ISR knows how many words
  to read. Also, `google,payload-words` wouldn't apply to `"tx"`, and
  bidirectional doorbell-only mailboxes (which don't use shared memory
  at all) don't fit cleanly into `"half-duplex"` without adding more
  mode strings.

Does going with `google,tx-queue-payload-words`,
`google,rx-queue-payload-words`, and `google,rx-payload-words` sound
good to you?


> > +        mailbox-array@5240000 {
>
> mailbox-array isn't a generic node name. Shall we use mailbox?

I guess? I don't feel super strongly about it, but to me it feels
weird to call this a "mailbox" since it isn't a mailbox itself.
It's just the overall container of a bunch of mailboxes.

Do any DT maintainer folks have any opinion here? I guess if I
don't hear anything I'll change this to mailbox@ as suggested.


> > +            reg = <0x0 0x05240000 0x0 0x00010000>,
> > +                  <0x0 0x05250000 0x0 0x00010000>;
> > +            ranges = <0x0 0x0 0x05260000 0x00020000>;
>
> if host, global and client regions are always contiguous within
> an instance, we could have a single reg covering the whole block.
> Is the layout fixed?

Two reasons to keep the parent `reg` separate from the client `ranges`:
1. As noted above, the host region is not always mapped into the AP's
   address space (for GSA on Laguna, the AP only sees global and
   client).
2. On Laguna the global (64 KiB) and client (4 KiB per mailbox) regions
   are contiguous, but individual 4 KiB client slots are
   firewall-protected and may belong to other processors or security
   realms (such as TF-A, GDMC, or AOC). Keeping the client space in
   `ranges` and giving each AP-accessible sub-node its own `reg` means
   Linux only describes and maps the slots it actually owns, and avoids
   overlapping parent and child `reg` windows (which would conflict with
   `devm_of_iomap()` claiming each child's resource).

With the host region dropped, the parent's `reg` will just cover the
global registers (`0x10000` bytes) and `ranges` will map the client
region.


> > +            mailbox@5000 {
> > +                reg = <0x5000 0x1000>;
> > +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> > +
> > +                #mbox-cells = <0>;
>
> direction isn't described for non-queue mailboxes. This could be
> doorbell-only, variable size TX or half duplex.
> google,mailbox-mode and google,payload-words would work here too.

That's intentional for non-queue mailboxes. Unlike queue mode (where TX
vs RX changes how the controller sets up virtual channels, queue
tracking, and IRQ masks), in non-queue mode the hardware is symmetric
and the controller driver doesn't need to distinguish between
doorbell-only, variable-size TX, and half-duplex with 0-word RX. The
client driver passes the TX payload size on each transfer, so the only
thing the controller needs from DT is how many words to read on an RX
interrupt (0 by default).

I can add brief comments in the example above `mailbox@4000` and
`mailbox@5000` to make it clearer what conventions they illustrate.

Thanks for the review!

-Doug
