Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077562;
	b=O73Ay2d8IWC09gQ/sFNemCzUZ82YwSesXLDnCm8pcVHlByrrn49gBOQABydLJzmMvocq
	 einJ4TelE9KXPYly96ESztAod1dAjUWqLEb/h/rTR4A2mDB+lvjusLHI3J6vAknM7OJsx
	 4hRxGzyNA0BLQAU7Mh1eCS8VUyIZyQOhYtR+7kyQ8bOMhPFlf8GqdhAOk9Ta/lui4cbow
	 6XmSrr848iGpTV1S2htxuEL0VR0fnfP883JknUiBr4j3GJ2am04/RoU5qxDbb3LN8GSYq
	 tRw2lftd4mq2Num942VTCDjd7PZirNbiub3g1E5qHEpVPXEV0dYf9UTi9c5YqUhUv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
	b=XgKaI3Lcb4RcIGwSCKh1L+YSsRxpJGpT+umm8/hIT2N/O2BaLxlZPFYpEFeXW9I5fOuz
	 BT/9J3nKe8TX8AwO1bFvNKBhhJsO66dnhEjodi/C8i93VglGp6niEWaVOf6qW9bvgjlvs
	 PqiNIvUPwP29p4c1QH9ZXD24bwXTisTITFScBFKj7DkG0pSHESjha8K6vHEKuwXxOC4B+
	 1MDwuQGecBENZ8vgvTGWpL3+N4hFZdWAu9n/rs8NG2QnOXhpkCjNl/kJ12eANsy4qhB1v
	 ycY1Q9F3IMkQbq+OY3d3ts8+WNXh4jqOlpV0Y2E3u4wPyinAj0xvhRCHwSd3SP/j3IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esp3olkd;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A48606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A48606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esp3olkd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1469263f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077560; x=1798682360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
        b=esp3olkdVRfwhUjcb3UdBlRxTNaMRh12M/fsA4VWwuF2JxSsXQIWI54rdxePZ7+2CV
         yHLxTlFfljet+AFPWn+tzOkUjRCb/omS4ANMoYcIcr2c7yAHR0Kmpa132oB2nd5UzuVn
         xPBew9mpK513JscDQxGN+gC1rVbYDmkpyL2v0YOwIM9UxId2oZ3zJVfwD8RMxBdKv771
         QXSJD9hWZPi7ZiCt4ozx69zrDFzfznnXJSSZXedf3XyC6dGehvmZlFIw4sobCDvielcy
         FdIrA+wBtQA3xjUsSefXYMLszS6iiUdCttnDDOWT95OtPqBsngIYC+FqRlCpTfKgJumG
         8j8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077560; x=1798682360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
        b=Hv8yCffoQ4zd4DrskxaLKjmwhZYOTwmSZ8ZvhXBjxmtDe64VuWpHE39w/hM6vMso7n
         z2/rBbYyTYYtO/xBDbmZFr9SzMch9Kg0yKrUGBGoLLMohSwSyYNPpobsfB6ZaKYdbFtQ
         QARBr64fQ2kWnXC+F2LkNBCe47W1CLzuwQFaPCDopwdPbnN1MVGUlifv2gRBdZga7jDe
         Syyf7IXR0Rb89n5OcBnyccjyE8adNu9OpHj9aV9BZ6mAhjw9MRo4U9Cd60ozbqGoFngB
         TnTwpjju//FjRiX3JzFFMdNweK175F3f2cRgP6omdyhqVJqa2jbPaKdBrQmNPLJU6PeW
         uvJw==
X-Forwarded-Encrypted: i=1; AL+hErFPx6vhZdeJG/AT7S3aHPXAMYsvgdYIHNEMmEMZ1GY82PTEb7TaV3cETGCSwAtcw1/fqkyosseByDQwk5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRDGVIJ2qscsWZbJ7fw1/8/sZeRRVTGFlk8T2G/PzdoMw7spDK
	5gE+WktffeUn4Go2r7a4MXesat8eTKsl1Z8P2gTty5Dt5F99CHvtqCuS
X-Gm-Gg: AZFdTZdwhdwRMYwbyWjJkB7xK4R/axMXB1qf8B2D4qdXeQ//eEltdNEH4XfuTxRgWvS
	9d3/NPqTFWT9e6OfoH3R8z3AlJE87nALPLpMoyFX9pArcGbEgj5jd3YupNvsrAXEISxXE6E63GY
	p6fPhpFEwcpWeR+Sa7EjNcA+6OSzqNZEJ21I2N7k/UYtFV0Etb9BZDbGjn11iRDgdfUIilfbOmI
	3WcQ1T3M6KcgFfFEeO/C6TT1dmRFg+/5VY8k6HQvVwZAajETWlPwRjKKScAVLArGr3UUNTMR498
	3KQHor2CFFJoFL4WiptAkQJkU4vR6x2a3v+hTVCVkQxonoSoYYfTLGZiKzIM6SqqTIC+/WKKkEQ
	7llR3GoFGgXB8ml/mo7ponZJ+iJSaMHdiGUxwYq1oiVzM6X2myhj9SC1PNpoKtxcTtLOC8GKyiB
	vBrwW161GVYyfzJ8i5eIT8bJ0u8N2mbhwAhr69yHgr91sYP9q7vAzsLrX90oF4GhJ/hsTuKHmK8
	n99vZjI0TnkGvwHZ5PY5tI4YS34UU/Icfad+ZJcX23hdBcpdbnynyPRZKeVgd4PPu+Kjc0/7Bvr
	O98qDYEENT5623FQqbP5vUbyz97rlcVazwXSyaoZb0AjQduznB/rTeuH7xuoNkQD008gPFfixMS
	V4tAhL6WcpD/sfDkxy164u3ZjwO4hlgA33ieyGrfPiN48B3Dz2iUXVYSw
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4effe8b8ab0mr14232272f8f.35.1798077560211;
        Wed, 23 Dec 2026 17:59:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:19 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Thu, 24 Dec 2026 02:59:11 +0100
Message-ID: <20261224015911.1697193-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
References: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
detector as a secondary resource of the RT5677 codec rather than as an
independent I2C device. No client is therefore created for it.

Instantiate the device on I2C1 at address 0x3b. Let its driver
request the active-low level interrupt. Match the button reference
to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
kernel's 2.8 V reference, a Blukar headset produced spurious
volume-down events on resume. This setting changes only the
detector reference.

Allow one second for the plug to seat before impedance detection.
At the default 90 ms the switch sometimes classified a JBL headset
as headphones. Repeating detection without touching the plug then
found the microphone. At 150 ms we also observed an incorrect button
event. One second is the next available setting and adds 910 ms
to the nominal insertion delay.

Make the detector optional to keep the BQ27542 client registered
when its interrupt provider is missing. The sound card still needs
the detector for safe jack routing. A failed setup leaves audio
unavailable until the tablet driver is loaded again.

OpenAI Codex assisted with trace analysis, code, testing and the
commit message.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094..34ff7f7dd 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -262,7 +262,19 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
+	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
+	PROPERTY_ENTRY_U32("ti,micbias", 6),
+	/* Allow the plug to seat before measuring its impedance. */
+	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_ts3a227e_node = {
+	.properties = lenovo_yb1_ts3a227e_props,
+};
+
+/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,6 +285,24 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		/* The jack-detection IC is described as a secondary RT5677 resource. */
+		.board_info = {
+			.type = "ts3a227e",
+			.addr = 0x3b,
+			.dev_name = "ts3a227e",
+			.swnode = &lenovo_yb1_ts3a227e_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+		.irq_data = {
+			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
+			.chip = "INT33FF:00",
+			.index = 77,
+			.trigger = ACPI_LEVEL_SENSITIVE,
+			.polarity = ACPI_ACTIVE_LOW,
+			.con_id = "ts3a227e_irq",
+		},
+		.optional_gpio_irq = true,
 	},
 };
 
