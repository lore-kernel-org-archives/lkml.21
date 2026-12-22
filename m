Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975065;
	b=ZbpFjD/3aBYsr7bdfouB0dOJvZ5d3ilFiXC6W6DcdYFEAuYWVtvJKMc10/+LaJFyxxEi
	 iBBCrHhLJVcQ/j85pv/4PKjkStOHx+ZXYS04eVpJzceGtvlQuXpY3CseT1yybEoNe2G91
	 ECNqtLeMuQ+AgffTLlHFeYiB7digjWHwL6ghOg38ai/g95ZiEXHRyWu8aQAxTAX7tmYr0
	 QvPiuf+qFWs+Dv8NIXioHX7mgTmdfYcv3xoDHRUffq618rsvMlUYDKUmaGlbHCSU1554f
	 FgeNkbEz0h18+3iVaYEhkWJUKh2BFF/JJ5EuIkrxVompF6RuzNf/oHarwpQKN5C1g9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
	b=lfWYZxVJW9j1LyZIjMc3rcZLTZAEhxA8xyTMz4bnI7/O3aceCk2CRvcaMzAPRoOHZdaM
	 IDHccwexGZbylfiMu3/0Iwv2376JnRhv/pyAdaUspsdNmlwPqEN/OhE6aHnuoHbnfsVdP
	 BI94kmw5v/IOJ8JRQbeBwFIeK/JjNXTDz5bELaSboYLD2WiWk1+hqMIQkqvCnifR1rdmi
	 PrS65pcLdDuHirNEmftIOs7t/zkGo+mhpdPfCe65y4X5tbvsaJxPdYFPv3XBw2JFIuRB3
	 qk9vJRvwWrHbn2beuEkmZbYtR5pkDBmsIm/PCDwBdcUnpZEAxWJPhZoeFb2RbdRe2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B6E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso745776f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797975063; x=1798579863; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=Ebaz7q76sx6o61p4QfLXbsovECvWkcwi/x/mA3eh83Mf8vhXJFoar0g3hewXifMB5M
         /PupeZ0dvkPgB2xR7bkkmCI8S2WdSHSAk98Z/mIKTdNngOjzdeYns6OE0tc9KAEqi+6B
         r1hUcK3Oq1kNvfz4tSjTsDem1fKDKwHf2FVw4ombe5TtjI722BO3WjH3bfyDKoncBLkL
         Na7+dRB6+P5Pnw7Pffmi+tFMwRP+KOPmIdgq2yU5o73eg3JdZ3fsNi8GaucPEprIBRzu
         1HlAP4ByCdCAcgcCG4FWxZcBdNkKgR+KxKFq95+xn34jNmtmBqAM4QKjC+EyxYHcwLzi
         z1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975063; x=1798579863;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=ORFnvWmlFhxDpyrBrm5+76lYKH17k364hY4QziKz/b9tNN6RIQ1P5PMqSkiiOEm5XW
         QSVMah4bR1y2jbRjT7/JtVlskUVT0ju71JloLC3PiWyd7XsJN25IQPR2n6Y8nXQyLqQG
         YX5gk5r2TAdIKkytizQZ+r4OsYfKGDQpELp+P2GTRj+2MHqwWOqyKzC/o88JSrg8Kw1M
         +b+YdGES2rL7t0M5Kx4iUK5+ehIVH1Czyq2XnxDfusVnq3wiiSuncm0B50GOpNNU32qe
         V5J8IAaRk5BOya1Umf8Zx+eRiakxv6qxfe6ZLWBahyVSgNZ+MjVPPEHwmYESumGcI73v
         6VSQ==
X-Forwarded-Encrypted: i=1; AL+hErGShYlZj1BHKsdMcWES0A3zSs5IaanjiDJBJ2j4SuSJdpJc3z9Lf9cfmK/NZtCoYHIC9LeOm5bSDTnefyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzMOvzW3zKBTHDcHmeAhReK+BN1nt3t5lrPapLUBi/2XcY2Qw4
	uXge9bhTdiS97i4CGZ2kuDJEvr4n1qYzLzkN8UKLl6ZleBzYITP4IpfqMnw2jlYFzOk=
X-Gm-Gg: AZFdTZfMRizEJkyQiYlcTtbGAF64+LDHtT2+OU4Eel2vZAVnHsCUMT4BxzTO7f7/izv
	HmhPcB0oehh798eGxteu4MmiwV8EnyfEbigSeXsecCjKycRUBV1JwARgnVnrIfR+NsoCrTsys3H
	YYY42e6GCrN30dfz7RwihctUJyxyjWH9un26jizqUJoTElYvFcYJBq6y8wMnXvAJUQAuHVnXT1V
	IO2wiGpOKZfwFD8+SrUWBd1MAmviCeA+gluoVqURndQltyx/3XRA5KwBjxhF0CMQi79nBsPPwMP
	533ivhort2UaVeEkJcvo71b4rf4qhw+1qALDQujIOOodPNqJWuvASq+sbBXCOOzgXFXcUJ0c0s2
	JCW08Cy1YQhpJjGXPNsmKcGM5Axi/aylq8FPBbE/y1KtKsj817kj32/7YQjeNLgQEB3v1T88Qjc
	XVzKXfLTZSC+b8WnAbaL8LsFZ0ebdBWpJxIpXIL0QkP3Sk2FqL81Ksn5yIcJX+CgvLsOapu9Cf/
	VLF58Zj1/3gebWOJ2TPKg+iV3tTI1dKvgoXAmv/RPo/YZ8ODYGaYQPQmC7k7Kko2CqJWKNQm590
	cSqddvG/j7suv2N+6MG3S159cRzrb74I5ql98IWh/2t8YHbQCVPtNJ4oGYvtOVfkiPennh/LY7i
	sqj8n2yV1OgqJIurVxQis59sOvwVQ4+CR6R4YzuyxHWNlw7VAW+A3r3gz+2yxfZWj5xtOg2QbsT
	tgVNINMw7qsnMxYG9txtw9f8Dab+HMVBizAbFSuflnKkI1MvQUzx46mXirDyUIAYIhQW2+ylUuS
	SfISSyBTJSjIWWqAlXVP3pEHR/NCwQ0ySZ98BpSm6I+nlinX08UQjWFlhOZHj+MCAc=
X-Received: by 2002:a05:6000:144d:b0:4ef:69d9:46b5 with SMTP id ffacd0b85a97d-4effbcba456mr6046445f8f.18.1797975063290;
        Tue, 22 Dec 2026 13:31:03 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21526312f8f.58.2026.12.22.13.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:31:02 -0800 (PST)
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
Date: Tue, 22 Dec 2026 21:31:00 +0000
Message-Id: <DNRKYRZNTI68.IAQUFTSOUNUQ@linaro.org>
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>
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
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
 <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
 <20261216200820.3705962-2-tadilhusrev@gmail.com>
In-Reply-To: <20261216200820.3705962-2-tadilhusrev@gmail.com>

(adding Thomas to "To" list)

On Wed Dec 16, 2026 at 8:08 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> Hi Alexey,
>
> On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
>> Well, I don't see any data that confirms that APM is Cortex-M based.
>> It looks like Cortex-M though.
>
> Agreed -- I don't have a documentary source for the core type either, jus=
t
> the look of the firmware. I'll drop the specific claim and call it "the A=
PM
> microcontroller" in v2 so the comment doesn't assert something I can't ba=
ck
> up.
>
>> How to reproduce this?
>> Or did you manage to pull ACPM logs somehow?
>
> It's deterministic on the XCover5 (SM-G525F):
>
>   - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed an=
d
>     disabled its unused pclk). Then power up any of the APM's coprocessor
>     peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB -=
-
>     and the whole SoC warm-resets about a second later, every time.
>   - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
>     coprocessors power up and stay up, and the 1 s reset never happens.

Nice findings. I am too far to bringup smth from that list now on
WinLink board but I think Thomas already was playing with Wifi on A21s.

Thomas, have you observed/reproduced this? (there is also v2 of this
patch on the list)

> I couldn't get the APM to emit a log over any channel, so for the "why" I
> traced it statically in the ACPM firmware image instead. The routine the =
APM
> runs for a coprocessor MIF/power-grant request does an APB read of the RT=
C
> CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gat=
ed
> that APB access has no clock and never completes; the APM spins there wit=
h no
> fault reported and its watchdog warm-resets the SoC ~1 s later -- which l=
ines
> up exactly with the behaviour above. (That 1 s reset is in fact what I'd
> first misread as a coprocessor-side fault.)
>
> I'm happy to share the exact image offset / the register access off-list =
if
> that's useful for confirmation, or to fold a trimmed version of the above
> into the commit message for v2.

Yes, that would be interesting and useful.

Best regards,
Alexey
