Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413119;
	b=Hu7uEJNVy/VyheuF2jsjbw8DdG8vFF1B6Vw9/ZSGVUL7JsMOzxWE4YBcsDfqZuE9Mttz
	 90qgNfcNvzblTq0yL3+99lH4UCfEp28eSccjSrXxivoZ+cV66/Toi8w82D85N9/cDgvkO
	 qtsx2iHf7ykHjlP2RnZG6uH3MBNqxve/aeGZTf66gvy/brPwkzRGSeweqr7jvbcrsIvL4
	 ICPfTAVoEi6pH4VsyoFqHIAmNDs+uZ/2A/oWbbP7yVu0HgdTq6oqHX+R/8tINQYBLa8pc
	 qTENDzJsVJvNoF9Zcxa76KWpd58ae5oEeM0+X5bxOC+AIJgQQ+n6A+mbogoqqY4H5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413119;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=ubBZ0D/x7oppKRTBNSHTCv2m3/0gtPlIwkbJew9Bk4A=;
	b=Av51xmJb9ITn6zQZ7an0vT8qWbW5KFS2dA1yny0+cedrZW/t5fmVbcUMiuHTS+N3nXkV
	 TiF7UBS7TFCiQakhKOas/2PXIJ2Jmk0rYcdjtsk/km0C5UmrQQ8tjEhcYBlZuP1jNON/u
	 +Ubl73+kjHhSargo0gNgK7eYouHh9tQpm0iuSAqJR6TcEcC1fyPbeXSlLsfdGsp+MFYcb
	 BFpvIO0H1A6R2CTLMMRtglcW3IqPN7fmk9B4P/BFMoxpjw6SLjXJidDlJ9rDNBWvAk8NA
	 yju/+leDL7plP8GbDyQI239QUspDM+GkQKcyUB2W5wF6BPxX3Z2g0IlhI2W47jz24KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=d85bwmDk;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62669606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62669606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=d85bwmDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413118; x=1828949118;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=i9cn/IRkTtb7ahTVJsywEn14ixUnoDJoXjvqe5xoS4A=;
  b=d85bwmDkCjvYuUNK9NNsO3+j7c0T+Z4sjMMx973MbmKnUYNlMj2pY3hw
   5PrQpt8yKhovch8KVTFbCwEHFFYGLR1MBY2o9qjVKhjKd/EPzqAnxsglH
   iWTvdBc0N0+N31zbmORQ4JylsEr9HCuNzAR+hq4L7z62kK82RKDvAsynn
   Pw7IAkonRvh9M0wArIRInI2QFj9ViVjH+JyAle6hEPzyO2FSIowUgIsmK
   Bc+d+uh7zz5RYC3iA2hW/uI9QNnEt0X+4acIH72te8OoZ8/a6fZk3xo1a
   jjmOjydR8SWqpY7y7RvwTXT3ObdzXJNJR35lQosJigI5TyGdreRqW4vJ/
   Q==;
X-CSE-ConnectionGUID: XGfjerNETeWbThDlTj0qYA==
X-CSE-MsgGUID: GVXauMRZQraFARFrVlK3oA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="67982780"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:25:11 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 02:25:12 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:08 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 1/4] i3c: mipi-i3c-hci: move shared SCL timing register offsets to hci.h
Date: Wed, 16 Dec 2026 14:54:52 +0530
Message-ID: <20261216092455.954446-2-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092455.954446-1-manikandan.m@microchip.com>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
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
Content-Type: text/plain

HCI_SCL_I3C_OD_TIMING and HCI_SCL_I3C_PP_TIMING are vendor-specific
registers that will be programmed by both the AMD and Microchip quirk
code. Move them from hci_quirks.c to hci.h to avoid duplicate
definitions.

No functional change.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/hci.h        | 4 ++++
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c | 3 ---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 4288a1b5b491..6a5b1f9875e1 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -179,6 +179,10 @@ struct i3c_hci_dev_data {
 #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
 #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
 
+/* Vendor-specific SCL timing registers shared by the quirk files */
+#define HCI_SCL_I3C_OD_TIMING		0x214
+#define HCI_SCL_I3C_PP_TIMING		0x218
+
 /* global functions */
 void mipi_i3c_hci_resume(struct i3c_hci *hci);
 void mipi_i3c_hci_abort(struct i3c_hci *hci);
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
index 3b9c6e76c536..646de0d9f5c5 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
+++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
@@ -11,9 +11,6 @@
 #include <linux/i3c/master.h>
 #include "hci.h"
 
-/* Timing registers */
-#define HCI_SCL_I3C_OD_TIMING          0x214
-#define HCI_SCL_I3C_PP_TIMING          0x218
 #define HCI_SDA_HOLD_SWITCH_DLY_TIMING 0x230
 
 /* Timing values to configure 9MHz frequency */
-- 
2.43.0

