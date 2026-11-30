Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037973;
	b=0wDunoV57R3Wilyevy+EuytrpOXjSvWZDQpVmCIr1WHNDa2h2dIZ33s7Q/0y5hODM8vX
	 l3WOBRTEQqX49m9UtBRPt6YCfTYpBEzF082jA0KubsaGlx52q/O6/0XhBvrw5HuckZS8w
	 /uBPwMu3m+FDknL+AEUFtB9PVeS4bvmb3xevQkZnWPARKEqf+a0zudXxyNfTt0F9fIqo9
	 Qt4r7ef+x6DF4EqM0YKniKflhM976e1QuSYdY7Vu1npSVWJHjjFvQI3ECVjuv8CkLLE5A
	 lDJz94RqRRS6Zg7DRjJOmagBCgUtv2TWvEkUl7Mvk6hbadLPTR9C4gLbcrAtwnn9PcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
	b=mbM//QIQ+CuYVBpNSpZAYiNP4hgkyhbbvxR4Z2mh6UwblChU9TvPwc0/1Zjg71qaU9vd
	 v4XL9DJlIhiiVj9966+EgIMLQuHfwdNl9nSP9ccYY7QteqL9xPYjhLG+r8TQbIhcock9P
	 SkzPH0QZiaYkyNk5Dc4yeId+xfVawBRS/dzJG1pDIVHJfW2jigbfwaJ8z0R2C6d+b6Wyd
	 Fc41TkVBBZEFfYltwnCQAgbz6aQLBQ3pUlZ0AX/0H+FAh+g2ppYfLhCnlWu9FreYdr3/l
	 IwHAeAIPtZaKeYbgTjPgW1LdO23H58hMmaoppJpWsouxShJkGLmcPeIUL09PefUrj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWLO+1ZE;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C57606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWLO+1ZE
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1099684a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037972; x=1796642772; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
        b=pWLO+1ZESc99Wxe4K5ewd03hoxMfyIaaMP6/uYd2s48PJP6WiXiow9cq4N2MSLt7/1
         jt15/T42wAL/lOZ56/bVN9DHyYL0MI6gH/zt2yXht7iWpXzkwm2HMqMcuUI7SiELoPUV
         vuClITwx+voWDTYrv5qNNRkZddu6c8CO83sDthOp8J4LZGmeITmjxLarQpZJqMjG9Cq1
         2f2MlQ44mMOM80Rwv2eBGzG8YebX8FSnaKtrhko1g6Aaw64chh242/lHG2oKpwHVtTgL
         7zyS9fZHp84j2TUuCeP9EbLNWjzDQezTlIg+TbOILDTstrplK3f2VvB15hWVhlPZORcd
         xJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037972; x=1796642772;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzzWI9nlajm9/4d7lGpIikgLMcmnAL+4uE2Ldwk7Ho0=;
        b=Q+cur3XWB5+JrjiqxC+EzhhUamoW95WbwpTtdiHIIlKzfIZSQUmh5KfTC9mkMVqekl
         aDl4b1XZezmvKL7+bj3qKMBJxS9sxCXqk3TtG0m1TKs9+RLdMDWqmIlP2sFI0wo5+dK4
         d6CIwzzRmONMtX1PVYYqscP/kHsa520apeErbcJpoDC0qb0vQq7wHcYHkAGTecDH82xs
         FssVxYdMYIUqAGkwOiv/Ht5CROoWv6cuRj6sUMrf0GYZwSVO92j3ZNxRzXKHG/Ve90I/
         r3ieMpSFYiuCbqM243rE1vejtqt2IMWriD8mSiDnefavQA3FecGweZTCeCCTRw6LgJsa
         3www==
X-Forwarded-Encrypted: i=1; AL+hErEzpTrHICdrL4RDIGwkBgDYCfR/qQdDLKSoCcqwVwjKse+J1rJ7KEk9+Vtt0gJJOA4de5hy88o+/Udo4xQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mkSx3jiiB6B/wTDgsUO7N5gNbM6WUjx56EcK3xcFoplrHoUSw
	52m6rnEWQvgmgge/lmf+zhCpWxHeNoJPXSSAPiJ/DxgbIaKoPSb2M+nh
X-Gm-Gg: AZFdTZc495MFsiqhhyBFe8E1GyS6PtnZanH0Iq5MALa43bp238wFGKeydnr4vPg8Ntt
	q1fu9/I/fmMqVPWRiDhAn6Tz05qUc2/T+rk/s7fiCRvZDDYJPJ6aFxG5zjf2QSi5Pa7i9epnwcc
	4XLHdNt1OvEkxc7G8sbJBY4ZpEvPFjbj3whFYAjBp7HIxMMFeOGY0wnkcmblJC3rWqGgsWhmxr8
	X4oL8b0rzpVRJ0AmI/QCPjz6rivImOzh8UvPuWiyQj/Ah9KsFQFcDe9F1rvVczu1pTFIZ/jnzpN
	uYZvtWd1GWN4PNHOVsTf8493kwTthiCBRD7ADd9nLir/8Ut11Q4y/PwQVW1iD4I+/nUj1GFBTJU
	2t87BnzmmYOaWgrf++Pwh4glGx3CF7LVk2j4isyo0StuRCBedyNLjtj4/wiJq/F0wowPkUoHBhm
	6OC6nE1C4l/C3em7abZdSYRGXkzJ+ByqbCggCKX0x9obfnnXqNgDqfW/XPPQg4HehdJ0O7uTGwF
	mE3c1s1/3buzy4AvNzlnRtkWJe2Z+NvN7rd5/Y/NumlwumIlicUKSDH6Tbmaqxmkudqs4JpCRXv
	CaiNLvUBFRqZCwwZSnRzgskmLndLCA==
X-Received: by 2002:a17:90b:4a48:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b41c7ac07amr32513773a91.3.1796037972115;
        Mon, 30 Nov 2026 03:26:12 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:11 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:36 +0800
Subject: [PATCH v5 3/5] pinctrl: meteorlake: add some groups and functions
 for INTC105E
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-3-2ca1440b4e5c@gmail.com>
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

Add i2c0,i2c1,pwm0,uart0,spi0 pin groups & functions in mtlp_soc_data for
device id INTC105E. The pinctrl-upboard driver set the correct pin
function corresponding to these data.

Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/intel/pinctrl-meteorlake.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/pinctrl/intel/pinctrl-meteorlake.c b/drivers/pinctrl/intel/pinctrl-meteorlake.c
index 6fefee7827ed..870658eac91d 100644
--- a/drivers/pinctrl/intel/pinctrl-meteorlake.c
+++ b/drivers/pinctrl/intel/pinctrl-meteorlake.c
@@ -339,6 +339,34 @@ static const struct pinctrl_pin_desc mtlp_pins[] = {
 	PINCTRL_PIN(288, "vI2S2_RXD_2"),
 };
 
+static const unsigned int mtlp_i2c0_pins[] = { 122, 123 };
+static const unsigned int mtlp_i2c1_pins[] = { 124, 125 };
+static const unsigned int mtlp_pwm0_pins[] = { 208 };
+static const unsigned int mtlp_uart0_pins[] = { 111, 112, 113, 114 };
+static const unsigned int mtlp_spi0_pins[] = { 88, 89, 90, 91 };
+
+static const struct intel_pingroup mtlp_groups[] = {
+	PIN_GROUP("i2c0_grp", mtlp_i2c0_pins, 1),
+	PIN_GROUP("i2c1_grp", mtlp_i2c1_pins, 1),
+	PIN_GROUP("pwm0_grp", mtlp_pwm0_pins, 2),
+	PIN_GROUP("uart0_grp", mtlp_uart0_pins, 1),
+	PIN_GROUP("spi0_grp", mtlp_spi0_pins, 5),
+};
+
+static const char * const mtlp_i2c0_groups[] = { "i2c0_grp" };
+static const char * const mtlp_i2c1_groups[] = { "i2c1_grp" };
+static const char * const mtlp_pwm0_groups[] = { "pwm0_grp" };
+static const char * const mtlp_uart0_groups[] = { "uart0_grp" };
+static const char * const mtlp_spi0_groups[] = { "spi0_grp" };
+
+static const struct intel_function mtlp_functions[] = {
+	FUNCTION("i2c0", mtlp_i2c0_groups),
+	FUNCTION("i2c1", mtlp_i2c1_groups),
+	FUNCTION("pwm0", mtlp_pwm0_groups),
+	FUNCTION("uart0", mtlp_uart0_groups),
+	FUNCTION("spi0", mtlp_spi0_groups),
+};
+
 static const struct intel_padgroup mtlp_community0_gpps[] = {
 	INTEL_GPP(0, 0, 4, 0),		/* CPU */
 	INTEL_GPP(1, 5, 28, 32),	/* GPP_V */
@@ -380,6 +408,10 @@ static const struct intel_community mtlp_communities[] = {
 static const struct intel_pinctrl_soc_data mtlp_soc_data = {
 	.pins = mtlp_pins,
 	.npins = ARRAY_SIZE(mtlp_pins),
+	.groups = mtlp_groups,
+	.ngroups = ARRAY_SIZE(mtlp_groups),
+	.functions = mtlp_functions,
+	.nfunctions = ARRAY_SIZE(mtlp_functions),
 	.communities = mtlp_communities,
 	.ncommunities = ARRAY_SIZE(mtlp_communities),
 };

-- 
2.43.0

