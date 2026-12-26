Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291540;
	b=35XVW0fbYXPRmWN5e24NWo01RgpJklQgoH14VzBOvE/ufuvQENoa+0h4L+lCZSda1QVj
	 RZq/KiUfChsT7STO/tnwiu136Q9uqJ7zOAR9yb2ZSWRhLLYr2f8Z0x98jkQxB63iw+EY9
	 r9ZnL/i7p/fXmMW2jxRgn3LkHSnfdDY5msICcbmq+0yE+XrGbrmxtmpL9DB9ef1snZslL
	 pc7a0/hPXzd6ikX8Ye6cifSVVi5GMTG3ETKEhXxmE6L2uAf1RbaO1PzyuHDQqAf6UnGTY
	 +SAcVVW/5mFfjntbfnjrhJaabJUd3rtfAZtXvmZ1gSBHHSt6hI5vTraNwOoDmGs0PVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
	b=PY8AvMBB3WNdBvt4ExBmIrKMcwKEdLbifcJvR0VLDOXmltr9NY0zEtJcs5iBcXvX8kFp
	 Tiy81vCA9PIHrGXxYNZ5oANGbf/AQf2fTeuo57FzT1ahcUooLaJjXca753WXIQaSFRmzl
	 gGHRT1S8qRVzuo/3RJOzTuxwI/Qgy7JEkUAhohlkAvjIJKtGQJWa4sL2JrfLNrCGF1RlQ
	 IdYWi0sbFL8/aMWKZHLa54wmMSsZUquttsRwe2m5r13nzMnqzs9FY+zrQqpn8wHB9GQ12
	 KSjS3GdDopD78of3RfFeFOoX9qaOTurZwgBGdNejFGEy/nkrpov18DdKgTOgtOOPvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=XWTyBnLc;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31DC606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=XWTyBnLc
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so640316866b.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1798291538; x=1798896338; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=XWTyBnLcWwFeRRvHGJO93xdeX9eKD/eMeM1RutKdPbc5hYKVgc7JgPx7GGKOD/Zhej
         hXFVrTQI/znCt6HnUH7fTF9Qo+wHd3sUzY6TlQ2YNiGnwgHiC4TdhGnndkOpCQiAb24t
         cBmcR1q1tTDi/ntvepfiOcPNcn1uNHQxSTRft2g0pHK2myROOgUnQZvVAHNHrVU+S1Sv
         uHSebX9sjPhwC+qg/80QULwGKiH8zPhw3cnkJBOzDjCS5LKWNOox9whsHmg+KXanULxd
         qskVvDFf/jN8CgHfudoWd4plRWpcy7GfVmYbigIWcQOuU1bwDRb1auR3UfWJdAoMNk3r
         yMlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291538; x=1798896338;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSMXBie7ffA+D+xY3eDl5K+4QIv+/x1/UFd9aCDmYic=;
        b=Zf9dLE8V+zO14ac2yTko4mGUAGmV9aBII627f7MGFB9OXHymdsrGjaPN+BW4kUhn45
         pq2hV+jAQpJlaTulp5z7FzYcDQzfpiGwDGFoxyvccstjXG7O5h5LuGZ2/KKf7/bd66Gm
         rrQw/T/WmEBznZAxQVtYXL6zo7Zhxn8ssJlkoG3Y1T6DyjskHxQdv6fa3a50mY+jyDY4
         6smi/ipuTm1m195tpm55kCZtA2gcHx4coWoWbFu1kra4izGD82T6lcQ4HUCh3Em2KSEA
         JEhcxQc7AJUGu0fTu5jC+/YvJn9nD0cHwIWtyiiRtW/yPutD/YnWQ552E87J5a5VLfKe
         9/EQ==
X-Forwarded-Encrypted: i=1; AL+hErE6NP7kFlrKorXfO5dQgxB8V7NJ775jWEK0S0aSJEAx6yB4v6n2+qirl9lu8P3HrGyWZATT9Y+KA33rMuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9tQnO99w64HZSeHpVBpjy0Hr7AiN8HUn9oLuLnOwteaP/g+S1
	SoIAQfY9dJyjzs4BcyUsoOpeD1HJY6XJmEg2LtlGCz8Vrztmgx+bb47q1D1PDaUKUew=
X-Gm-Gg: AZFdTZf2cWxEfNymQLEWzkbn2xVyb1ytSvhHKEQ7vljSI4BnFrcahpKPAqtGptu5rA+
	TcFr72mR9O6SP0lzbTi+BbK1iLZL/ItAYICddO/ENWPPl+TxlSmSoONa1WodQriIN6yWqBHIF3T
	VpT1GE6k+xIub4v6uQoKI2OflHNpZPYsuLcYbfqPZvd34k681IqEsJizHbKu/wRaR7hxCbGf0pb
	9rrgqnTDZR4VJUuGx5ZrYmleaqNjiS1yHcXcBd/ooSnEZ+bYOeFAxkXd4d+nUF4u725PgerjgPI
	9vbtwMDPO8CYOrHtXxmHsIvvak1/vaJqmn7prZyxLzFZdd71TjKW9hNAw5O/Lkb8/vRIiDfYrRe
	qDESu5spsPNout9WdHwDp8Uvfl8Kb6aMCo0FgTIW/ExoW7Gxv0ieYhgZi2w4RaWDRHPwINBif2Z
	WyoFpXNuOlrTTrxbbw+j7852jsNirx3GZt3XEre1v26gbXdsM9DZ+ollSlIWBeFdKNMDvqffUdO
	dXP/USXuXD/uoq7kGXeabWFmSk7yeE2/jdrqdXDSKKGTlw2Q7zzp+I9T0QRTBUrWnoWpCAiVujT
	BKqRP1N83l9Wtr7aexNJpjp8+dqWrWD84b1Ud1Bm2xTz0KIr92b0TMW2uWLxPCckHzbQfafKoO6
	RuvuIkLmgYjAqzA==
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr903590366b.0.1798291537644;
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
Received: from white-mocha.local ([2001:67c:20a1:1911:1f5c:bc97:7fb3:af77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm584693766b.0.2026.12.26.05.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:25:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5] clk: aspeed: ast2700: Fix orphaned BCLK and MAC
 clock gate parents
From: Tan Siewert <tan.siewert@9elements.com>
To: Mo Elbadry <elbadrym@google.com>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
 <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
 <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
 <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
Date: Sat, 26 Dec 2026 14:25:27 +0100
Message-Id: <179829152710.6457.12737246677263988292.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798291528; l=3348;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=IS3ci1DoOxBOPdqdRCjAa/8YD10VJ9gB3Ccbb/nH0Hk=;
 b=MVNK1yfiwxJ8UlOr5lfTpTTybnFPzEKBENJUAV1jB2y+iU3r1TMPE++LtyAMYIErjFpSWtkRW
 0INtA3cnIkUDVqYM9hS2cpssy8PrmjHd3Bl9IxiH5Dm7JTQQDchwSZs
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

> In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
> and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
> with parent_id = -1, leaving them as parentless root gates that report
> 0 Hz in the Common Clock Framework.
> 
> On AST2700:
> - SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
>   MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
>   gated by SCU0_CLK_STOP[4] (SCU0 0x240).
> - SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
>   (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
>   MAC controllers (MAC0/MAC1/MAC2).
> 
> Register an internal read-only "soc0-bclk" divider using a dedicated
> ast2700_bclk_div_table ((div + 1) * 4) via
> devm_clk_hw_register_divider_table_parent_hw() parented to
> hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
> SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
> divider is kept internal because no consumer needs it directly. Since
> ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
> LIFO devres teardown unregisters bclk-gate before soc0-bclk,
> soc0-mpll, and clk_ctrl.
> 
> Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
> Signed-off-by: Mo Elbadry <elbadrym@google.com>

Please fix your threading... You've sent all your new versions in reply to the
previous version which makes it unnecessarily more complicated for reviewers.
See the kernel documentation [0].

> ---
> Changes in v5:
> - Added Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
>   trailer (per Sashiko AI).
> - v4: https://lore.kernel.org/r/1798046763.series_2_clk_ast2700.v4.elbadrym@google.com
> 
> Changes in v4:
> - Renamed internal divider clock from "bclk" to "soc0-bclk" to match the
>   other SCU0 clocks (per Ryan Chen).
> - Dropped the DT binding ABI / __counted_by rationale from the commit
>   message; kept "soc0-bclk" internal simply because no consumer needs it
>   directly (per Ryan Chen).
> - Wrapped the comment and MAC gate table lines to <=80 columns. (Note: the v3 email reached
>   vger.kernel.org / Patchwork unwrapped, so the wrapping seen on reply
>   appears to have happened on the receiving mail client side; Patchwork
>   v3: https://patchwork.kernel.org/project/linux-clk/patch/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com/)
> - v3: https://lore.kernel.org/r/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com
> - v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
> - v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com
> 
> Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
> both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
> /sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
> exercised yet.

As Ryan has already pointed out, please test on hardware as well.

> 
> Disclosure: An AI coding assistant (Gemini) assisted with drafting and
> compile verification against clk-next; code and register definitions
> were reviewed by the author.

The author?

[0] https://docs.kernel.org/process/submitting-patches.html#explicit-in-reply-to-headers

-- 
Tan Siewert <tan.siewert@9elements.com>
