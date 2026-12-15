Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330958;
	b=zVlqGj1pFMhgShr9tkUMB6s5k6Wo/bxPmgwFv1DicwlGG0bzPmnJXttftBhRpbfcN8cs
	 5zR6iOblv+uhlRNoe+NnoNrRrOQQDUpox30rFmElTG+FpjIqZ4U31UMXBwZd+TkH5pi04
	 h+J8CwII+1W92Q+sitqaMKsLEEvyFz4+ew8mmwTcwcpe2NLbA5IoijKrSG4AdDyx5RAur
	 2N6QLCf/LLWpU1VhPUqzny+gJnOSkoL1WnZmWCT+nA+CY5WOVJYNjeyNViN7iG4b9W+iQ
	 Vetu4kPGD648X8OUb5EPu8+lZ+JJTJG+nxF7DSuHnoa4gzDrV9CXz7b9B+ZEkQbfliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
	b=YhcTQEZkSe03mW9rZrALBkfFVvAEyTGynXOc4QWOl5W5D0bjmD2EzrV04U5rC5MsVt4R
	 WIK6rYB56Qeo33BG+TJYuVb5Kf3VG8oo2lzPBW0dnYkMZkdDRWRoTc3MD/pRvCDgsjfL3
	 5feEKuBOvBZ0xrw8WB8md9ji7Ge/0YQLHlWHqI3Ltwu5nk1M88Ga9tAGHBLY4oBeyGxJH
	 fMXpMAEnMr3sUuCaA67KpLmpJwfBitt5zDwh345XIeXyzTRiyCcXJox5/ssW/bBP7u/mW
	 HpNIsEM9jOd7Xqr0p+XtPpdhTLnNnOOreYXU6nJW6hn8DuRNv6bgg4PSRt4jvb+sgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970EA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oM2gXCrX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so361786f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797330956; x=1797935756; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=oM2gXCrXY4RZBTO+0Tfam9+lVyPz2a1MHBX9HnUftjT7g05JQUDxBKFUnl6+sEHlZV
         JL4FjHOHoc7A6cBD8PcSKJg2thKQbKLpiLxsevbGiklnIMqay8joxCiwh5GC1nSjnz5X
         /ZJVkGlpittJuJnAUrsLUZohZFqfMLiz7CGAf97O2U845i3y428x6yslSGHWXX1admxv
         f4mzquRq8biLAO3trOCJkZq2uRBMXwRNr1ohPCAab3TKW8Zqtq262vXrZ8gbnyd1mcEZ
         W19l/8H2szkgMQHTh0IHROuDDA5ydkMrYYBLZvVrQWM1AbyiU4nq7/wZT5cJli6W/ehV
         /LJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330956; x=1797935756;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=x1ieHjWlNWFDQcrOMW7plSzvgmNTUj5IssVcsgDyzyZhBOulZcIxIeeNt2wh0bk5Mp
         /MrL11DgusT0E4h5yrY1ffsJ+ZyP6kKUZdA67PWU4+gkZi2qEf4vIwzJpggDXE/OavW+
         R9y1OlYZdiMGHPNbWiwFyH+NVNz0TQWjQKO+7ITD4r3DL6NKG91FVB6nAKiSNRxSmt1F
         UOF86XoqXqyDuwWs6tntZdj9N8F40sG9UEkYRv/JGZRwFcAJL63mr0muYJs5cFySiBqO
         EuJaTA5PWGUAcqIQKFJqG7GE7Gey0uPyCln604H//w3+/k56tUeX/Q1KbkudKdSVOoHU
         mByA==
X-Forwarded-Encrypted: i=1; AL+hErFMRq5CVAS9lVlmFM7fgANvsuU945JIkp9jLT7mTWtvHDqHRV+lMWi8izTBKbuhwjRmU92DYZlFNIOae/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTKLHCCgGt9OIJ4j50Kuy+ZebnqiSoZc7RlW2mvEPB4DMmZYbq
	QmWjan/ZnWT/D+ax3HnKGud/oIsijSpioN3tpNgRXgNJFb6zaRQY68tOCfYWSheiGWo=
X-Gm-Gg: AZFdTZeum+V9N+A43HAtHJCZBCqb+nGonwSrJ43PpdQ0rJp5YlJdZh7DvxsnzL6Xl7D
	7xjRNXGnsanFplL4wOfT45aCQoAwCM938OIu+JtWR/1GXAlNqS93Jltep+fa5S4MTZoEP5CP5BW
	0rUAcOhumcMfOKGykMCMiX6TQyqcvKXyBvRHXVAA06kFHBdxyQMA1pgoEXAvmgZJ4+wr0wxzJ3R
	qnRYGI0cG7FreX6jVKjjfnOCI+L2I6zeBs9fp57tNaSiT8qO0OCbV4o+QYvk/AKMCOaCEj1wAkd
	jtSY1jpe1xOlUPPTYpm3K7CNUskL7x20FXT20RzZXdzum910aVapR6zSBcjK+mVr1drhY39Tju7
	Pj1n8UxON/eFlar2kheKSNS+5XiOkKw5orJsxchT+oxbmBKti9hQ/PMk1g3sp5GHC784P/OXEiW
	hSBIh6Ml3OHhoEiUAW7zAPqAMMOxE0QBkclZ9euV21NKTq/IeNpRWTlV/SgjSWzNoamOa5muAYt
	yCTZkxXbQRpj7kCEJL64tzwRC6vlkweT8DVLfK1tqslVurqBoPh5HF2XvYet3K2+u68iRHDS2I9
	Doz1O9Sl9oob2k5U+pCryXI/n5610Ozu+s0mbsFBqkWInnRkgeXkcdQIZ5RfdHidQvNt22Sm89F
	xm16V/b/e3A2oWvCQB9Nu7DLLhd57/dKl677PKyScGlGgqQ7lLK/g+MKyF9qJTjqExD85jFumBc
	OU02BEwNd+hOSjmBO4Oua2l8jFPlxXggcXg3mbZcng
X-Received: by 2002:a5d:5f49:0:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e9257de6e1mr3060201f8f.40.1797330955886;
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2957e8sm3537824f8f.55.2026.12.15.02.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:35:54 +0000
Message-Id: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
In-Reply-To: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>

(update Sam's email, put new one in c/c)

Hi Adil,

On Mon Dec 14, 2026 at 7:53 AM GMT, Adil H=C3=BCsrev Tepe wrote:
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the Cortex-M in the APM stalls without a fault and the SoC is

Well, I don't see any data that confirms that APM is Cortex-M based.
It looks like Cortex-M though.

> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/cl=
k-exynos850.c
> index ebcdde93bd4..51784eb0e84 100644
> --- a/drivers/clk/samsung/clk-exynos850.c
> +++ b/drivers/clk/samsung/clk-exynos850.c
> @@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks=
[] __initconst =3D {
>  	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
>  	     "mout_clkcmu_chub_bus",
>  	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
> +	/*
> +	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
> +	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3=
c
> +	 * gates gout_rtc_pclk after probe; with it off that APB read never
> +	 * completes and the Cortex-M in the APM stalls, resetting the SoC abou=
t
> +	 * one second after any coprocessor power-up. Keep the gate on; the
> +	 * firmware is a consumer the kernel cannot see.
> +	 */

How to reproduce this?
Or did you manage to pull ACPM logs somehow?

>  	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
> -	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
> +	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
>  	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
>  	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
>  	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */
>

Best regards,
Alexey

