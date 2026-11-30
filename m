Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037966;
	b=En/S/9Cq0w6Ls3GkY4OhmiUYl9TxcGq+S1zlAWWs2uAKres0k1Tg49r6yYzKxUUvPzmG
	 9IbNfhk9UYx+e4gnkJvX16/lJo6JpIJsWEAbbo5WRYDaF4LnWef/jeXaznNhIZ1C6MlG4
	 tHJTSFi4MSehUKVQawrRfOlU8Y3xl9JZtPhvyYmlAZkrLp3c0e/ujGY32XqLGVLZu0aQi
	 Tmzqa/pe+0MdlCvXjgfM3pEUmiEGP6HRGC8VaXsmjuf2EW/pViS0s60BvWmmj1NBcEoaI
	 JXoFtS3r26OS8BuNbPvRE1mEYJD5yHB2bv8p+zD0qzOfL1I44VrcPVbjUdXqV53C0sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
	b=FYQVmdN+WtsX/rq7+vBzx/dIGfrFnIoUnsbf2H3bg0aqT5p3NSub+6/nb4G7YUjeO53T
	 bFi0IGq55uWbnDBZ4HD0nskiJ/V2J9yaMU6IF456Klv0L9OG7RmbGi9LnvFez8nUsZDEI
	 g8y3IutOO8WCEmA2R1uuZGIO/HoYkvOxsvhAFtUOqMWUAAu4Yl6Bw2GUesJC32cXIELUn
	 JYqYG/6lKi/iJYf2RhKZE/XhqighSu0grIzMu7q9gaufuL/yB7LvP11JxHqDm8R/ddl0Z
	 7ewnnoe9lbWUQHcPZu18pJ/KSobqUJMuAyf48KKp7sddz2JgQFxCxAUaM8ktmGhZ7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfpeZFe8;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C1A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C1A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfpeZFe8
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso50526685ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037966; x=1796642766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
        b=EfpeZFe8VubLy35mOm5yNwIgmEVsKn9MWoXnJHon2oGzZUquQnYTusdMr2kzKmDiMp
         QfQMi8OxPGq83cD0WsgBRinG3luTQ2MNKgXfykc++2TzHdxFE3HvgJ79C7d7UHRTIomL
         sw1jzv76bjHK0GWcVDj5EaAE/yiuKuaGN7AVaRmyTLsM7wlStLy9yzw76R08KW9QCltp
         c+JZtH8BREK+XCJ12YlSvT4K9yGUpwhhCIBdiOs0/RWtgGNkNR5u9WX7D51fabjEWtkY
         ILP1vk7Iu9enE3+6J76hxqG8he+uYC2vD/HiKGsQw9brRiOtZWVqLt4k/8poflTVgeKY
         dSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037966; x=1796642766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oD076z39b10S7Uv7+/KjmA9hdIdFEVHigchJTPIZoGY=;
        b=BX3a0p6N4pnyxPUEOq4hbyVodvInjExe0QWrT4Pnp1u4PNbXAg3+GWXcJOKO3fXHEW
         fUX7980lR3qgs8Irqxhxr0dGrUxSKQTnSmxnlrxxiRMv6IZsnpup0JNI2NFtDkr8ykzL
         MM+Bb4flAerftv+sqSlHAp/eOlu0zcK+1+lQw/IhIKg045gJ38hVbVd4zjybc0tD+ulq
         wT21eyH+TVPBG1mjSs/ROvnYxKSQLYqcGZpP85SpmA1vSqwv3tkOPExHhaZhA/D+is3l
         0CNMnHhx6zNSXmoLhL9rFMBr/bO0yRI3Ag7SHDIQ5llLluQFpAZr7CvWEI1FEqA025Tr
         nV/g==
X-Forwarded-Encrypted: i=1; AL+hErGno2T6kEXG8SwL1yHvyVtIHRPWnqKIG7x+ffKXM2harEZY9ZKxFKqJKyq0PRlR7NUHUJ4s02Vxrn5+Eao=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Tt1nHVCmzSKqQsybTFUY3wxbpAM1rXBVBJmts3xZlSEWN9p8Y
	2u/mqiVHlYo3B3olfPwMeC/F15fM9icj5Mg5RN8JDOssezReL/nHTLHE
X-Gm-Gg: AZFdTZfrOAnXZNW5Jl9cPsydAVj/AkWKSG8bkfMFbJfxFZs4QonPOJJbKe6LW/U5sT+
	Xu7jN/2lkpetqTS3bUBnChPo1KeGNARS30eXYkgAqQEdVuI6TwKN+x+0tzPabBKS1yhy1Uw5Xor
	+obxU0PzHYPh/XrgrUk19ifK4VHLrOH7XDpRFGwGFgGHWw+mEwACZjrgAvG3Q92wqGG5CN6pJwI
	xwYh7KsB8A2eN7Q6zg9MQRgNERxxPyHBZa+TIN0O3qxgpLM0sGSv8uWQaOK2N6cy4n0m/ji2IG4
	ySgqHjY9z20VlyuujuWx+mdRK2w9WaGBRRPMKL7D6Q7TVoLRrxxFzyohY+EPRgcnTn+6fu0o+kt
	TKlQtVAPVXJU0kYc1XGQFwQFEJPp/gSPy5n05TaKSnA7zwXaO6VynOKv13DeSSgnPouOL3Sm2qS
	NQyW9zrPGsf/h/prQvwIyBjMynzAlDrWyfswhjmlaAX15QrrIkOpVDcekR287zTax6lRcU3jmOm
	+p1qXtnBUb8anRE6mFDeE+6/Hp9NBpO+57ylYl1z75mBN2cJ7bvhFUCtEqGAjBi1jTRyw5mq41d
	esc+ZeF6qfmoTn8G+I2YaV3+YgLmkqk=
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr30688075a91.19.1796037965861;
        Mon, 30 Nov 2026 03:26:05 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:05 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:35 +0800
Subject: [PATCH v5 2/5] pinctrl: alderlake: add some groups and functions
 for INTC1057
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-2-2ca1440b4e5c@gmail.com>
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

Add ish_i2c0,ish_i2c1,i2c0,i2c1,pwm0,uart0,ish_spi pin groups & functions
in adln_soc_data for device id INTC1057. The pinctrl-upboard driver set
the correct pin function corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-alderlake.c | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-alderlake.c b/drivers/pinctrl/intel/pinctrl-alderlake.c
index 415bc0a16957..d3bdd727ced2 100644
--- a/drivers/pinctrl/intel/pinctrl-alderlake.c
+++ b/drivers/pinctrl/intel/pinctrl-alderlake.c
@@ -306,6 +306,42 @@ static const struct pinctrl_pin_desc adln_pins[] = {
 	PINCTRL_PIN(256, "GPP_R_7"),
 };
 
+static const unsigned int adln_ish_i2c0_pins[] = { 5, 6 };
+static const unsigned int adln_ish_i2c1_pins[] = { 7, 8 };
+static const unsigned int adln_i2c0_pins[] = { 99, 100 };
+static const unsigned int adln_i2c1_pins[] = { 101, 102 };
+static const unsigned int adln_pwm0_pins[] = { 119 };
+static const unsigned int adln_uart0_pins[] = { 105, 106, 107, 108 };
+static const unsigned int adln_ish_spi_pins[] = { 128, 129, 130, 131 };
+
+static const struct intel_pingroup adln_groups[] = {
+	PIN_GROUP("ish_i2c0_grp", adln_ish_i2c0_pins, 2),
+	PIN_GROUP("ish_i2c1_grp", adln_ish_i2c1_pins, 2),
+	PIN_GROUP("i2c0_grp", adln_i2c0_pins, 1),
+	PIN_GROUP("i2c1_grp", adln_i2c1_pins, 1),
+	PIN_GROUP("pwm0_grp", adln_pwm0_pins, 2),
+	PIN_GROUP("uart0_grp", adln_uart0_pins, 2),
+	PIN_GROUP("ish_spi_grp", adln_ish_spi_pins, 7),
+};
+
+static const char * const adln_ish_i2c0_groups[] = { "ish_i2c0_grp" };
+static const char * const adln_ish_i2c1_groups[] = { "ish_i2c1_grp" };
+static const char * const adln_i2c0_groups[] = { "i2c0_grp" };
+static const char * const adln_i2c1_groups[] = { "i2c1_grp" };
+static const char * const adln_pwm0_groups[] = { "pwm0_grp" };
+static const char * const adln_uart0_groups[] = { "uart0_grp" };
+static const char * const adln_ish_spi_groups[] = { "ish_spi_grp" };
+
+static const struct intel_function adln_functions[] = {
+	FUNCTION("ish_i2c0", adln_ish_i2c0_groups),
+	FUNCTION("ish_i2c1", adln_ish_i2c1_groups),
+	FUNCTION("i2c0", adln_i2c0_groups),
+	FUNCTION("i2c1", adln_i2c1_groups),
+	FUNCTION("pwm0", adln_pwm0_groups),
+	FUNCTION("uart0", adln_uart0_groups),
+	FUNCTION("ish_spi", adln_ish_spi_groups),
+};
+
 static const struct intel_padgroup adln_community0_gpps[] = {
 	INTEL_GPP(0, 0, 25, 0),				/* GPP_B */
 	INTEL_GPP(1, 26, 41, 32),			/* GPP_T */
@@ -341,6 +377,10 @@ static const struct intel_community adln_communities[] = {
 static const struct intel_pinctrl_soc_data adln_soc_data = {
 	.pins = adln_pins,
 	.npins = ARRAY_SIZE(adln_pins),
+	.groups = adln_groups,
+	.ngroups = ARRAY_SIZE(adln_groups),
+	.functions = adln_functions,
+	.nfunctions = ARRAY_SIZE(adln_functions),
 	.communities = adln_communities,
 	.ncommunities = ARRAY_SIZE(adln_communities),
 };

-- 
2.43.0

