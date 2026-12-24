Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=eNevrVT9xO6aEqGpMEKypzRAoio6kSGNls6jblwdSGs4buDP1A2KX1h2kCxRmAGSc3dn
	 vR52pnSteCHY9cKuquWYv1hDNW8BneC5wWOK8h++Mgg1RiBui5Jh5lZh5c1dlDZUbkbR0
	 YX/DSpGGPzyaxu1msrRuLckd6GmN+MaKY3fG2Qnk2d6RHpytt1ljucGrS7qib9EXN6Olo
	 conN6NNYxIXb8den5EK/4druPUCo9RD9aDTg468ROOhqu8/dg8YI18WqHjeYSGWJjc4bI
	 rztaDBaRAPsP9bbP81LT616VwrzwqgY0CErfdxPtYxtIavRoowpKNm8Rr5WKWrk4ZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=vDyj1VFSNIxLzdJgpxTWANNLHK/O/6xEg4mhTvS6nLOopz2dtx8mnzSQU/Qa6AIotNCC
	 kLzycaeWXVhS7BjuI4IFYcRH0cECPP0kFpMmTDAZ4at9cwFU58q4yUMuNs/NbjATqMJBq
	 XxKoTSlWES1jTs+KiAQmg5kdESPVOwEx9NPmHb3ZnihybqfmeGfhlsFtYbRDGryLuSs5V
	 NK+akMSOU6iqlUvySVBVGhjY4XsQVU6RQhWHnKdzqrs4XWyoIajHrg3+OcfkbCgJomno8
	 s+jEtETO6S+4A0XBROaJR7C5ssCRO5QjhTEheKjEKzShufZkr3zhees350/FdGMA5xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4601606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4601606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so30550eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=KCA1l/CAPhKeWobU6+OGmVEjjIePDUBlvUpYHJcy228vl5Wi30uY/KF54nFuN9clAs
         i2nEA+BWS718YRC/3d3y5+vV22gRrt11vMPz3ZxWOrMR8t9mxzdraLtuLYErneLFoxTN
         WljzIy6zOrlI5sffgv++G3fLISWFVN+I3MTFGwfEESmO0WBuXbpxbdEkAOmyCCT3LkFo
         cqzuxYWkrGEqBK92c1qXFFCMFJ4mEvBtDuSNoqUI3lSzhP+uqHQnXLJWd7Fdy5u5diDM
         c4KbCsXl2GHkr3hkdux6dchWW4VSinx+IyoZZij03Qgfu7rWp6HG21XDEtBtjWxeOTK/
         qM7g==
X-Forwarded-Encrypted: i=1; AL+hErGa4QGhBqYqYQfiu8AVmJc8BsB9g8MnQTVRfJ8HbjBCfI0sXXcV/AV2vnqykopZXfOYC53MwxZ/CJIGZxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfve9VviADMuyz3uDKQ/BALvJFEvTRi/R926qSAkjhQZr+9Pm/
	l3JP1bVEFJaBucokxQ8tvhEI8KZiUV4OPhzSDzgEiLJUaxgAZLAgd2LC
X-Gm-Gg: AZFdTZcjHiSNHQzXnmIxLgaaTzeT6ZVyZx36gilzySRaTKFandFNGzzAAVefYEIjkXL
	88PqTXz0GdbXyj2tQmgN/l2mQPYRhcXgWNpfrzRn719hSZX6C5u+KuNkzgGZgivCXF03hQxcDcu
	nuZ6GLrKVbZ/t6OaCQC4aSOQX7UJkavkrxVMEbdME+PNGlJUxnuI9YInHXYz9Q5YMLwa+t/un7e
	ZKous8r0pQJaQmmp3usbHzVqkALaIvtM7v2podzavBSdSj0U4B9hOzRZUpfptEcMHlT2egTcp83
	TZrzRSFAkOMTNf1StbahnIQRh9uuBkNwu2KH8QyBcHoLHINYM5npIlW+ahj8cdda0Hxaor3fHKA
	PiPm8QcA1ESlH5UIidxsgHpaGnSf/ZuSJJR4Fmb8EFQWDkhkPWcP44sEVP/Twy+KWWG1A1Jtosi
	tVWXK9jbeldOXXL38xv+sPIcnQ6ZzTORNhWSHwA4LN4h3y5oSlLWzD6t6RVUQdTmNhyiC5SOykD
	Z3XllV5N5iBm3u+Ssjpy3mo33zQMTZ9pSRbLC6uSOoVYqngxd7Bp04qnr8pXNbVRh+e0XRI9UvE
	3HqHK5HW9+Xh4LpIMpNdtFwsVRiRiyHhGdQBsqdwqj4vchfSxjig92j5O7fbhTe1+FHTB94wkzV
	la9mk6OydIbfUkwaZT21JG9b8U/zt81oat6Oe/fPKlB1Dq1/W36/o7jAcnanWLwPfQw==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

