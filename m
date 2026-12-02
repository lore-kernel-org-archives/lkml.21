Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195785;
	b=XKfH4ga6cy1DHLJcyWPhgmxz7CV+/REBVjV/aUcy12/eIT3pNGNgNM8IzrD8mrkZiJ48
	 4/ourJMwGjhXm+SgZ0f/C+u8krzNQEEXUDmX5PIhoEH+el0VFf7yPNRkfJwuwvxZD9jAT
	 beD3itq7GKJzun10IAkr56n+lqIYtV7K8N5R9qoAFuzOvtyt8HbgqLjvpIgVhQiN0xg64
	 8cD0rQH8BI9ljuNozykUiLr2TPPGONuwJ98g+ANS9JfK7yviOKQ/Y2BYI25ZRen2eD1Yl
	 DRVnkXxhSZ+2unRF+1I3NJlRY4xKhpl9K97vMJz87on4Ff9hNO1IaEwtgrvfViFZKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=eMfDLYCYWQajOTfd748UZKpBnV+w9i0VIm0u4ftM/fs=;
	b=YDTPryhxWlTNKMM2mKzo7yr0y9vIAnVg0kZR6AsLM2x01sTbGOP3QFwRm7csUhaHl4Ul
	 mR4A2jkfBOdEZ7ME+bUtd8rGp+3PXYgrniLxjAy69I1o5Kd3rtoMPUum8l0CboJsxTc7Z
	 9nuHqcdRgZLUTY4vdddfMi7+JN1HW6hBTgJhMn/gNoPgm1Jp0CYhnbF5LYC4pE5o7HLC4
	 jM5eOk1WvPtgLExYoZ4FHnS3+wpPahbZfpSUHtiJG4jBRFyTu4JE7DSvhIh8gaeCUKhF3
	 HuJBdVfHHUKYXSeseyAIuG+PkeKQgYcDSLUElTknYvSWwMaAuRPHmNVhQ0qHDedbpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jAsslnWa;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F59606A69B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F59606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jAsslnWa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796195785; x=1827731785;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=OUS9crkemoen8A682Jjd8Y2QnIqyp8xl3dwng1E81oQ=;
  b=jAsslnWaQYBOfMds8HcHMaW6LPhBkjI76WhPtOx4QSFmyk1vpAU+rpDP
   FxXISOF/24bLCDVBhKHS53rUKvy5+9NNemmmDlNSlixPwS3x0v9EgNi/W
   IZWR/U4AFRx32K8e6CjYv/uZ9KrD5Y/E5szU/IIX6vfCImVQtlBVVoCpO
   mEh6D39hNzi8Tlg/E2kVkfuTJ3JFbwIgLodt9He3G4cIH2t3C0Ed1xchG
   bUuDRkdKjT3XxqU9r9W/8fMUrmDbyP2zL8TKLRMFIOFNsQ6BT+h3xv9AS
   EevL2Z1DGmlF60HjTcYZmufrfLVTEyKVz+hs7FEGza4ZUM3/LaUWiVmlf
   g==;
X-CSE-ConnectionGUID: rDRVE74NSU+kpTlkwdVNYA==
X-CSE-MsgGUID: 3qbhRNHKRZqY2yix4cvCWg==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67334008"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:16:25 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:16:24 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Wed, 2 Dec 2026 00:16:23 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Date: Wed, 2 Dec 2026 12:46:13 +0530
Subject: [PATCH 07/15] media: microchip-isc: fix CBHS register names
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
Message-ID: <20261202-isc-series-v1-v1-7-4e2f17c0271c@microchip.com>
References: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
In-Reply-To: <20261202-isc-series-v1-v1-0-4e2f17c0271c@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-kernel@vger.kernel.org>, Balakrishnan Sambath
	<balakrishnan.s@microchip.com>
X-Mailer: b4 0.14.3

ISC_CBCHS_HUE and ISC_CBCHS_SAT name the SAMA7G5 hue and saturation
registers with an extra C that no datasheet uses. The SAM9X7 datasheet
(DS60001813E, sections 52.7.59 to 52.7.63) and the SAMA7G5 preliminary
datasheet name the CBHS block ISC_CBHS_CFG, ISC_CBHS_BRIGHT,
ISC_CBHS_CONT, ISC_CBHS_HUE and ISC_CBHS_SAT.

Rename the two defines to the datasheet spelling. The offsets and the
writes in isc_sama7g5_config_cbc() do not change.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-regs.h    | 4 ++--
 drivers/media/platform/microchip/microchip-sama7g5-isc.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-regs.h b/drivers/media/platform/microchip/microchip-isc-regs.h
index 91ad94dcc162..f9bc76c6f35d 100644
--- a/drivers/media/platform/microchip/microchip-isc-regs.h
+++ b/drivers/media/platform/microchip/microchip-isc-regs.h
@@ -275,9 +275,9 @@
 #define ISC_CBC_CONTRAST_MASK	GENMASK(11, 0)
 
 /* Hue Register */
-#define ISC_CBCHS_HUE	0x4e0
+#define ISC_CBHS_HUE	0x4e0
 /* Saturation Register */
-#define ISC_CBCHS_SAT	0x4e4
+#define ISC_CBHS_SAT	0x4e4
 
 /* Offset for SUB422 register specific to sama5d2 product */
 #define ISC_SAMA5D2_SUB422_OFFSET	0
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
index 415c58c42614..f182e19a5519 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -268,8 +268,8 @@ static void isc_sama7g5_config_cbc(struct isc_device *isc)
 	regmap_write(regmap, ISC_CBC_BRIGHT + isc->offsets.cbc, isc->ctrls.brightness);
 	regmap_write(regmap, ISC_CBC_CONTRAST + isc->offsets.cbc, isc->ctrls.contrast);
 	/* Configure Hue and Saturation as neutral midpoint */
-	regmap_write(regmap, ISC_CBCHS_HUE, 0);
-	regmap_write(regmap, ISC_CBCHS_SAT, (1 << 4));
+	regmap_write(regmap, ISC_CBHS_HUE, 0);
+	regmap_write(regmap, ISC_CBHS_SAT, (1 << 4));
 }
 
 static void isc_sama7g5_config_cc(struct isc_device *isc)

-- 
2.34.1

