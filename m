Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037960;
	b=mYuzRBZ9eC5JOQ3Gmj+EzYmrtZuwUaSeqGM73R/nWDlY44OKHh3N7QscuN4jZdPO8eyu
	 8rxsq69Ns8h5Q1LzXEwgjCW3ZUDAEFWs0qKl5QioRwPGjsU66AgSqKnYFhEnJ++T2SSzM
	 m5VIXYQ0QT2+xuY1FycgIQgvOK+AVQPMkpNOFa0TG7P0SAV9X05GyR8bGak/GgmI/SulL
	 n7QOW8mBuyaUQrEBUPIIO/mog4PIROcVbihofITV2JeTEtv9MkIm/13mG/oSm57xhYHMT
	 QS1MCY8iTRD+fKRmeU439s1uiUglGX3ZGopHzEmUVLBbhnN8y21uHbtMm5PeTvoCP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
	b=yvPUad7HOe2HuAw+Lf3umGoEj/dUKQNvrSQLKgNn1i6pRI2smit5Db5BLai2BMMj/xw+
	 VxnCds0J8sLbw1RcftsIbdcNKoH5oeHVjxYOg+/Cxt51PINkYWW2q5V27FHxUG/Satlw5
	 jQj2ECq8OjaMQfrWLV6n8M3k+zV8KaGzev2yrPh4fL4DCOP5nd2Kxpa2H3S+mbJGrNshY
	 eQTaNLB8eOEseiogbDkj8ynxh2RC5odfjOFuJeyK3x1O3H0N8PWQ64A4ZCft3F1R0fEi+
	 he078ehiGagDRZAHrn3mRNl8svMN2QhWrE/PY0w6PdrLB2f1QopjJPnxTpGEOel9RnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BiXZeb/H";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F42F606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F42F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiXZeb/H
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so647909a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037959; x=1796642759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
        b=BiXZeb/H0CTdQ0nXP9bBCOGzy0IGQMCMVDVfPlcLRmg0ul0TFIh4SYkJTfloKKs4gM
         qe++C4lPGZnXmx4Bb/lOK3i1kAvvc4InkPau1MvqHPjQttkhAeJXkEDakEi46Aly2WxV
         H1Zl2qVf6GCteGJFzISXIK00sBBRaidHHD9KxzGuOIqr7fyapCxgEfsdQxBdx5quX+8h
         0LcFXDZ1kZScAz+SG9LxZf20CdLy4ahJJuQ9iiF9+g75jwPEGhYeukeDThOUhMNClDpT
         cAwRBduDD4mv59WJxGNGZB2sWyNH8MrAO8UgaOiDgp6MztBkR3874XDs5/WUzOv2SeYC
         TC4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037959; x=1796642759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFtBGJCac2mU4gzMuEFLnWO2dv/2wJCX7JUpFzZjIVY=;
        b=CpqeztPj4LmGjntX+W7nz9KgzVaxLxGFJrPWkjNbdmoaq1577Zw6iUOugVSKFSl9Rf
         QMA0unrdJ0AYlsLEkQq1cUp2xs+Vl0pTQyQdHwbL27eyhf/lXNbUNZ+FOf5+UmZPUz8F
         ArDRD3iyS8LRJHWV3zKtOBwDY5QiiiE1iVtBbtDG8Mql0cM2jHiG9qCe0NjSFW3+BeiN
         HtmXzGfkNznXy03d1mNtR3Fw6XAIOVf5Ewk45yru928GtNWaFva/DTyg2coCwoSxuGmT
         2ENfFIMSEGoGinjRA/72kqoVLlTriiLT2+OgkhPmx8KH4Psc1mT7QR3KGl3RE8S+O1zE
         YW2g==
X-Forwarded-Encrypted: i=1; AL+hErFM8Lua7hJSEzOSrJha6F/MFwObDwpn/MMTXf1e/p8jjYQdL+CQYWKCrhsOfnn7FWZolTRwdsusvEOcrsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6AQ882s5cI9JmWvNJEJKhVWnhYFBa+xX6LCx/LNSrfnr1g9zp
	ThtYUnNnVvpd3U8JaK7ROLMmraTJhls4XyOS6dKkmup/TM/8uT7IPNWh
X-Gm-Gg: AZFdTZdTSkhQf2RyKF5XrUOjl+P3ioyYFkWiy4hgYJfgJsLKGH+v4mO/OUd5ndoUuoV
	763EU5tCZdBVEVMAIslYRxj4s4GcY4xNz+Tf6wpCIPXVntZmG2wxK851ZKFSi4DDZR0jFkiImnS
	OL7wtmEscLlGhnv5XHRiIn5FV7nWMJB4UxcQqKhjklQby2SFmmLads4wec6nyHXuQv1jH9jHDv+
	UjxjP8Lo80cNpCF5u9fNrNYf5UwfN+MyIzI1LtbgmBTfYqcLRJ1a6pRGt7EcEOiACPtJVUZg4Q/
	SHtgftQAxhegWFNQmOch+MOzPviw3FI/VnAJ7FrKLzYz4+OT4v1a3SNqvRhj6PHcpK499Y7OkAu
	gyQVLAjoT7W4FsSU7AfBdl/cnIssxEcz77DOzT59T5bW8NK/QPVymIPFNmKPz6skKGTYmaRa/hc
	SZAVF+1ChsLiithmlgTH5+VOCf9r7KOv8iLt3VnN4C3GIFXK0fdw1jp2j0N3L4PqvGeF9DveHIW
	CT/Ies/sW6QtDqCKIS5BxrZ3793zXYuGjJehtDull4RNe/fL80/AwJDky6GVCDwmUn6ypKV7K3m
	V7bwZJuEBEmX3J6YHfLpvqfpv6/EZg==
X-Received: by 2002:a17:90b:3d4d:b0:3a4:fe48:d410 with SMTP id 98e67ed59e1d1-3b41c92cfe2mr31733859a91.30.1796037959036;
        Mon, 30 Nov 2026 03:25:59 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:58 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:34 +0800
Subject: [PATCH v5 1/5] pinctrl: tigerlake: add ish_uart0 groups and
 functions for INTC1055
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-1-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>
X-Mailer: b4 0.13.0

Add ish_uart0 pin groups & functions in tgllp_soc_data for device id
INTC1055. The pinctrl-upboard driver set the correct pin function
corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-tigerlake.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-tigerlake.c b/drivers/pinctrl/intel/pinctrl-tigerlake.c
index 93234f4a9bd0..93479695bb22 100644
--- a/drivers/pinctrl/intel/pinctrl-tigerlake.c
+++ b/drivers/pinctrl/intel/pinctrl-tigerlake.c
@@ -333,6 +333,7 @@ static const unsigned int tgllp_i2c0_pins[] = { 5, 6 };
 static const unsigned int tgllp_i2c1_pins[] = { 7, 8 };
 static const unsigned int tgllp_pwm0_pins[] = { 99 };
 static const unsigned int tgllp_uart1_pins[] = { 85, 86, 87, 88 };
+static const unsigned int tgllp_ish_uart0_pins[] = { 112, 113, 114, 115 };
 static const unsigned int tgllp_ssp2_pins[] = { 108, 109, 110, 111 };
 
 static const struct intel_pingroup tgllp_groups[] = {
@@ -340,6 +341,7 @@ static const struct intel_pingroup tgllp_groups[] = {
 	PIN_GROUP("i2c1_grp", tgllp_i2c1_pins, 2),
 	PIN_GROUP("pwm0_grp", tgllp_pwm0_pins, 2),
 	PIN_GROUP("uart1_grp", tgllp_uart1_pins, 2),
+	PIN_GROUP("ish_uart0_grp", tgllp_ish_uart0_pins, 2),
 	PIN_GROUP("ssp2_grp", tgllp_ssp2_pins, 7),
 };
 
@@ -347,6 +349,7 @@ static const char * const tgllp_i2c0_groups[] = { "i2c0_grp" };
 static const char * const tgllp_i2c1_groups[] = { "i2c1_grp" };
 static const char * const tgllp_pwm0_groups[] = { "pwm0_grp" };
 static const char * const tgllp_uart1_groups[] = { "uart1_grp" };
+static const char * const tgllp_ish_uart0_groups[] = { "ish_uart0_grp" };
 static const char * const tgllp_ssp2_groups[] = { "ssp2_grp" };
 
 static const struct intel_function tgllp_functions[] = {
@@ -354,6 +357,7 @@ static const struct intel_function tgllp_functions[] = {
 	FUNCTION("i2c1", tgllp_i2c1_groups),
 	FUNCTION("pwm0", tgllp_pwm0_groups),
 	FUNCTION("uart1", tgllp_uart1_groups),
+	FUNCTION("ish_uart0", tgllp_ish_uart0_groups),
 	FUNCTION("ssp2", tgllp_ssp2_groups),
 };
 

-- 
2.43.0

