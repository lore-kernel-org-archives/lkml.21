Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294371;
	b=Wl4CC0o+TxK0HmwQ4gz+4ytOPneJ8mwnfW2dyGnWmMYD7J32/IFSSzG0YXjRQ/OyD6OC
	 izh7Gq5vzbv97vqjPuB1pjcYW0dM8bMR/Ln3h1729T7XwICKfmV5oGvFLGa/lGf+5E+2z
	 81fqOqtrqKJT4e3fj9PANknZX2FQJD3/hTglYHn6Qn0wiH/jtasn1/uVGPJ8AG4fk1P79
	 l4vK2eTqZrpRArrMgOMB0iCDunKK5irZxk10ePM5QjEV+zc0rENYRVMdrjz3AX1qA0UWX
	 Y25UwMo65MTMh9FwQIQZgGOzE7QRFLcN4wfYzwCQWmpao+auRYnr5SkY94eNzn465qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294371;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
	b=YN/71f96IYslkIF16bWdEZ/0kXBvP7mAmeEjESoRKf2xE5dAMPi5KJxWA3b0OGeByblA
	 u0+h6XAfPSQGU7/geakT/QMEprTRFqA47d9aw50G9KuZ5REOUYxKhyLknQdrKDODSWpqE
	 eHUJbur/twTaIqgEZ9702eRv1CBEiLoUnXtSBi4FreUQf/9gCWHhIY4srxPA8tP+69o2Q
	 ZjpEtSokIbH5WnMUuvyCzc9gzcwMf4P6zgF7fR32yPjBxiXYuWchICWu64ZpWilJzi/ju
	 TKfSrwODw8PrM+VU41Hbd12QobYNZCz9WOvPbF/E+or3SMSREH10hRKndRpETW951jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3870E606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3870E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2db1b9bf2so4761049137.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:39:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294370; x=1796899170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
        b=Pwzp4zpmgNwQoPAaSlzA1H7GW+cVc4cjnteImJg/jAHvTCV6URgIB0lwmG1ZjzDSeJ
         AKOsY9XQxMVccYBBHntX+GaauKWqMpxFQxcc8UCrB5m0GCcLGuB4+8NCMjNR/Bz0zvx3
         4EhPGDxiv7kqy5+6HMan0vLTYg1UGg46GKaa2zWpA6EXMjARaWulLHzgtaCzWSlzg/MM
         JB9X3U6Bvyj002uD+DJOqfxUKLZJ2k/VZ4udwZ3tOZ/AuWHLlmAXemM+Z5wXb17uChKO
         00czpTG0xAy1f5+qAQn8wsR16H0/H+afyobg03GqEI+pDtO1mThEaTehO59lqYa6KWHm
         ifwA==
X-Forwarded-Encrypted: i=1; AL+hErFYclXL1QVaNgBXBv+aCRjZ+j0ClzB7yY4bJ7t0iwpqUdidZlNONGNzrEI2vxD+Z7bpyoBgdloykdVLq5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M281+j9BVVTPZ2btTFytsqDQWidIbIKOG50sulAs9z+zJ/YB4
	FuFFmBfSu2/xD/p3Z+RXT4G0UP3j/FpdJeLv8yrvnW0iLuVcg8ya51mLZHDrz3cP
X-Gm-Gg: AZFdTZfDWnU/ckBsTTHF8THNCIZvfsQLinvn39tHrcSj4dWCLMdFrdQBJIzd5a042/z
	qsZqkjOrSRNfXIvXn8zsPc5N0xLO/BvSzRqBHEBzMBbrHSpRe7SvBgQJyQ4IyXG25LUFS3z+hD6
	9Wo0JumzvCpeqagjTUrkQAIOvlXL80oin5fW5uz3m5VVis3/BBCIA/zPuQ7jpB49M6LfcH+7J38
	3EE5ioQr45WIsIR8QO2fAQ+k2vXoRfWF197EIrr2DvU2qhqk5wr9RyTW/YP8h4RQFhS+l9BW6SR
	GcAkuQyKT2GNE7/0302P84IFsXyEsmyFYLLB8tvkAUy/+TzaoBA90YJajeUeRIKsqVcw151oavh
	fcfViaLDVL3F7JdJweESeCIqIAx7lyuzPg0b7jKfvQeZ3l3ImTVv7aDSVNftjEqEh1plvPPZku2
	gczI/ZWoQnPI0rZfua1H7EKGhtwuKnSwsjl+z5jkK6w2pBn2Vc9xp+Gz4fGYAzTC/XFWy+dLcrK
	9vCoKIjIXMcB1sPWcivNJQ7cNAprPtYK0oEHispSQOJKLJoghYShW9a5BJel8qWlXU+K3JqI59s
	HnbepK9+TvSdSuY8amxn1ie0ziIc+gU6cDMhG9sOCTWxZRl3ONryvH3KW07kYws+DA==
X-Received: by 2002:a05:6102:41a3:b0:7d2:8cb8:dbea with SMTP id ada2fe7eead31-7d7396e33f4mr27093704137.36.1796294370105;
        Thu, 03 Dec 2026 02:39:30 -0800 (PST)
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com. [209.85.217.46])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e05ac5asm43890827241.9.2026.12.03.02.39.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:29 -0800 (PST)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-77bf892b496so5044544137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:39:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQknuOgPDEeOJC5WjeEUmjDUOEQ7gSOBwGQYJGkQttlRYg5tXBklQ+Y714GrEfgx/4SDRIT2fNSzmqpJs=@vger.kernel.org
X-Received: by 2002:a05:6102:3f13:b0:7c3:9b8d:5124 with SMTP id
 ada2fe7eead31-7d73957a19amr26778665137.18.1796294369130; Thu, 03 Dec 2026
 02:39:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:39:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
X-Gm-Features: Aa3M54px8narUjQimABh0s25og4Nhl4c0Qa3U7WcJ8Snomu3AI-zkC8VSc_MjNM
Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] arm64: dts: renesas: Add DSI overlay for RZ/G3L
 SMARC EVK with ADV7535
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Biju,

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-dsi-adv7535.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support DSI-to-HDMI output via the
> Analog Devices ADV7535 HDMI transmitter.
>
> The overlay enables the DSI controller with a 4-lane data path, the
> display unit (DU/LCDC), HDMI audio and configures the ADV7535 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated commit description.
>  * Updated license header.
>  * Added HDMI audio support.

Thanks for the update!

> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtso
> @@ -0,0 +1,138 @@

> +&ssi2 {
> +       clocks = <&cpg CPG_MOD R9A08G046_SSI2_PCLK2>,
> +                <&cpg CPG_MOD R9A08G046_SSI2_PCLK_SFR>,
> +                <&versa3 2>, <&versa3 3>;
> +       pinctrl-0 = <&ssi2_pins>;

I think this also needs <&audio_clk_pins>?
However, with the default configuration (SW_SD2_EN == 0) these pins
are already configured by ssi0, so adding it here too would lead to
a conflict.  So I guess it's fine for now.

> +       pinctrl-names = "default";
> +
> +       status = "okay";

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
