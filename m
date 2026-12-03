Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293445;
	b=oyCP2M6ZrEKO9hJvJZ0sFJIRgoEyYmAVEpWri0lE4Atq0NSB9c4pB6EiqwWE2eavcjTG
	 tuBoPw7QJSPgKo/cGKq3yI3EDZ22yex4d5yCyNLHg0CL1f+GoQJhNWReNFzAdKCYUojix
	 GoFba3bsWZG4InonDUTHgHMKWxORqN5sXwfjD+nv7Efby7ciwYZ4D68qwom03cf2ectl7
	 5MRrIkeb4d7lwBi2BZKxEqB83UgdSCXciQhQqD+1mMvrKVwjKeJESDumCdS0iZrMXJHHq
	 Nbvuo8vpG60q5eX3F0sOnsgqP1RilQS5jxs/I/jb8rAvRriEhylMmN5fBbsX8uWOgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
	b=hU2obbGARvJ5XWwe7JZqL99e3OAU7rLhzEiX9Q0gcyCKcT6sBbhJa5Or24HqB97WC+2k
	 lyn9nr486X8cAze1wTDchhuikD3GROru5vlUJ8Lmfh1bb1u7Dbl1QxUXIX2p/Z6701YVW
	 z1QkF29azqsYCUDf0kM2P/Vtfi7ER7FMj+vp0k5FpfOczZaYsnbwIKDUeXqhInUKkAqGt
	 5zVySZnL3VCV43XKIV1SK9KjfBdLxMdaGVB0WTK3/y6RMITgmZ36ULIatbmO2ZpUybQIS
	 iOMaFwDKKjlMRM0ymOEVHIgw6zKG543Vc4F4fb+0pMFDFFjG3hRJW4B7hV27zaQri9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AD7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7AD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0111935d4so164022e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:24:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293444; x=1796898244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=S3H6TBLIizl9n6TKywHMTklcL3+DtTlTJevMqqKJYi5xStmc5FXD5P2pXJfUbFP4J1
         v73tXov9rj+v28o8tZ+yCHiPkyBVC6U/yzmJfDTy0TY9kAgrT5LqW11sXCzBpi1jK181
         uSJ8SRrl5SK1k69jegF5t68jgI5BpLJg0qxZpyIGELmsxU5sMMnH6jMPclbyPyQzP+6t
         jSEnjkAn+34juZyJmEPvPV8XiRGanxJxEu5pnt6Sdv9+oz3ZO+JAEbWd8YurVsNmRWQo
         IFU5UykN9guWTTFk037RtvscVGLTiR9dTsSxk1JR06II/TmhMSBG3svZBHwPW6+A/jMS
         kVnw==
X-Forwarded-Encrypted: i=1; AL+hErFqI097k8V5WQtUPgXrbiTsMgsZalR0m/kSqAjbfoEbm5kpzBjYwWPMPqNb4uSYtODoWN2GJgaEsJE3J8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mhkuNwfes42JXt596LixFld7Maaubj1bT6Pt/ZergQspuyB1d
	dMjMWaMvjsN6LKqJDklZtcUKsKKJfMuSckKddbcTLalAJuKS2zaS8fseWyw0qOgr
X-Gm-Gg: AZFdTZcDJULOeRCKaqkkyevrH1G2HKEXJxMgDYsMRPaCJpN1LgXeRv89S/QyAgNf0+z
	tsjR/SWtd0Z9BXB6YWm+C1m8NINC9FtFsrvzjXYo0JhPSQXPkaHztHXyBoF0Gm3igcbuc+83lWd
	zSRM/ChqLYr9C/+1s6wubF54jUlxcUVt2VDtOiztvPFZdYyeTIsUVwmpC38ysAPMTScVreMoDPK
	fbjy3EmvfCtriM8jW4eeGFse7BdY3m3YNg8FSJNXgNYX0nvZQpt7qiOEzl4ZhAKt3Wb39pap+f3
	UrBOc9BHCyl7yDh26WqGHLM248avx3IBfolQcle4D3lGm2WLra6qk0zInQvpx8MxAfmEChLpjZq
	/oTvQ0yDKEiw4jQryz9N0HS94KM5XpQiJmygxJ83S2AzrffQnz/o07cOAdB4dnsn51+ivLRptW+
	J93wnZmyquYjkDEvh76Vb3vr2rNZggPeSS1DmgKWbao0oR/r2rzX4lSH+OtxTr+a7tKITAREmBQ
	sfnJzK4XFXslP8nea3uPD+gilQPtZYbFBmpGWsnx+DjImvl0POK33RwWvEs/e3O7lrZiV2Ak9iS
	WCucso5/56nV5wlagH33cf9jSYpELqny5g5Dev9012o8YesZV5vTH4BIHKF3Mc7s1A==
X-Received: by 2002:a05:6122:20a3:b0:5f0:12f8:d4c3 with SMTP id 71dfb90a1353d-5f012f8de7emr301685e0c.5.1796293443836;
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com. [209.85.222.48])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e05ac5asm43879502241.9.2026.12.03.02.24.03
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e1babd683so7384994241.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:24:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3c2FYNtxQHt+IqzaBBXlWAoq+jq06P5hdYZpEE+vnArDAuH5aqoW5Cl7jicDf8D7k63DFDaQ4U5RjW2w=@vger.kernel.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
