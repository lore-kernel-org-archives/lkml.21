Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037982;
	b=ewIcaIvMY+6Ayxmw6nnRHekRIf68YmkGq6deyYjKK3DRd5VLaXDTMccDHdM5H7oeJtcK
	 aR0iGMvKxbuZ4+8Wf2hTqz6z6n8SxEMyGfoW37XocHJtmdsiyyxnB43jIkggeY78QlE/e
	 U15lDzq1qu67J7zrN2gthli4UQ7QL0IH4exClFnFxDBr+kpbduDey0aWOfNBD+GAGvQ1o
	 U4b94Pez6yKPcrNo14hCMfKf1o3Q3ySaMQvRM5qd3YidsTjHuQcuvgyvZ46foEpkCPfXr
	 a6xsF8NZmpvy5RCU9KvCkIYnsvSToB8y7rsdFZ6tQkM+bp1CD2Ci+fDUifBJaeNIvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
	b=DbLTtgYLQLOkwqE1a+KKlF+zpr/5VtqvdIeAoFSnkLa+uNWPPNDZVkVz7PGtbvnLnWcm
	 X9IaOjIfktFO9K7eCgg/an67VHSGJqtOvl0AHWLcK2qMfKIg0f9yi56y6f+ZVtmAf9ULR
	 x3bqoptGkjFvK9B10Zc4OMCMqjky51crZHJ5yDgLsbmxMvQhwjryncIYGEiZtdDbisWQ5
	 Fn4e6SUTxnOini9pvwMcJ/2Jj7Qx15eIJBrug3X1MkJBlDv/qTfbIUqrGe0d2ZH6g3sxa
	 TT3NAfinKikvHEujjrbhfu24qjGnx3rzEqm34CjNgM3vBgsBKPXsxSAkL5PAts5L5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B6606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890B6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so2563515a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037981; x=1796642781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=vFN9WnsRQ4e2pJbQZxlKXm9FDZU1SwWwfdkLKI4AeFx+cixh2tZWexCM6/+6m+LvH9
         /N3OXp033WRahD5Pg0azxPeDU/ZdNgenXyKZJgV49avYPjxksXMDS2u8xYU+xvFyG0CQ
         VyxurC/VbQU56n/0dgeaCCckNUwDpCyjnz5hPyGraB0dY/So7OLsoyaQEfl3ZDS3axHB
         FFJ3HKo9mYelBbZZXgy8JXxfSu3cnOXZl6WvaZwcAGS9TXYxO7iNQ7RVcvbaDZsn1h22
         6JwbnANrZ5nbBHB2tzM9FmA8wgvl3rIigAhkK+jf+skNutfqubPm4C/mnDtqCmyu/0UU
         4GFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037981; x=1796642781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=eTVExSIwdGh0N6ZpWWgOOkoajWrIsv275BkHWlxZ6+FSRIEEyVAGUg7GINe+opjFVi
         X0pOpUskgianrTanhTK3qWjuKaNaaHrN4yiqRygFfJaBShZjMalNgAbtTefNDkaMdCNU
         7ta/BejbM6WWRq9QM7SiAlMEIKFnMDuW8Ogg7Do/PCUjmlfybeAsKQX7Lq3BHARrMJ5t
         3En/E7Dhq5T3qGMqi+nBlkKIbUBm3nIW86aMYteZmU/VLfXP0BY2ZOUCVb/m1q3CL715
         RPUSzSyWdPZv6qx89SfkTPJR2HJiVOfXFEPIhARvFSC+6MhKw5zTt2o8QSgFL1+4X61H
         Rczw==
X-Forwarded-Encrypted: i=1; AL+hErEW6eTmFlMi/KgHNyT1Qs1wsfw/0nrGXEIVJTGO438rG5wfYuOqTlyMHtYYsxSXGu6wGHKbSnowBr9pVLU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WeU+1lX+X/sZ8vUQFGzB0ZXYXnb0p8gc3SK2eUouxXqc4G/WA
	NwTnNiP2zfSxSm+aavFx/wRLWyapMlJqdPq5HV24jLIv/qD6U4nQLOvR
X-Gm-Gg: AZFdTZduPqaJQQtXrlaNLiaaX3DlG5fb22qtBq/FYI4PGHK1foHrC/S2dxcU7xWRLCh
	xMK0gDzpn6muDAH4pFbFFVKFVlmnE/xHSmA14j9u/EqL2aMkDCEHdqqra+kuOSikErk0iIybIpt
	GBlL2LCLf+RpX3SXpy75eyPBOhLepmS7Ql//sEEvZ8SM/YTKywnv637AVPNlS0wC22Fjfyjf+Vf
	0F59EvAggOItBPQqQDQu8ICEW67rmTpu5DjtWnddeLRaWzb3MAQRfJGFeikLT3fycenxpaIC1eA
	Q1ouJ84ThdSWC3W6DcE0T9x5JdIwku788Nw/wDEPl5eg0wAqDLyJVC8sab7Qc+vERbB0ilN+S3O
	BdMxka+VDK0rRpga87N4csQeRc6ITNUFpmgzb+rOR5/lm9SjfxE2pFpysKbN0Q3YJlGCiq71o+R
	ZcqX2r9h31F3L5STdaUf/n34mOgodMu7dwMOlv674AmZmcltmEOsGR16cIzPSMA6NubBE5DJVob
	SOTJxVTcie2R2OFxGrAke4LC2G4kGAh3t7x0cPgm+0VAQCXPgzyJWHfjQVQwBpdmEMtDfJZpiZ6
	gGfd+YbG42BiOv5vz17/GnY31wbLPTL4oHQkMv2o8EWAfuSB4eI=
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr34131891a91.32.1796037980791;
        Mon, 30 Nov 2026 03:26:20 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:19 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:37 +0800
Subject: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

The CPLD I2C pin mode setting through pinmux-select is not correct.
Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.

Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
with `modes` to prevent the value of `mode` from being 0.

Cc: stable@vger.kernel.org
Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP boards")
Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index b9af6dd93c34..bb0fd404f2b2 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] = {
 
 static const struct upboard_pingroup upboard_up_pin_groups[] = {
 	UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_uart1_modes[0]),
-	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
-	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_GPIO_OUT),
+	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_FUNCTION),
+	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_FUNCTION),
 	UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_spi2_modes[0]),
 	UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2s0_modes[0]),
 	UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
@@ -710,7 +710,10 @@ static int upboard_pinctrl_set_mux(struct pinctrl_dev *pctldev, unsigned int fun
 		return -EINVAL;
 
 	for (i = 0; i < grp->grp.npins; i++) {
-		mode = upgroups[group_selector].mode ?: upgroups[group_selector].modes[i];
+		if (upgroups[group_selector].modes)
+			mode = upgroups[group_selector].modes[i];
+		else
+			mode = upgroups[group_selector].mode;
 		if (mode == UPBOARD_PIN_MODE_FUNCTION) {
 			ret = upboard_pinctrl_set_function(pctldev, grp->grp.pins[i]);
 			if (ret)

-- 
2.43.0

