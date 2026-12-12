Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100284;
	b=yDirJfOzlk2yNCoLjIJbqJttCosNJFrvqZ+bC4P/SmK//OF1ePGOCOhXPeIjRp+7/YSc
	 1IYPdN3zFQJxRdxs98FRfrW2zAhDHIJBQZ+oJdPwJs0X6XCfrqmxsjVa+zUfdlKBruX/E
	 qBROhriTF/c5TUmKab9SupuFc3WhzP+AcO5xhCp7JNGNL2zhDxHUl1yqYzc4JFmLg5RHg
	 ZRHNKwgG13X9qlzNfKFwRu8JC6dC05iZ8MuRXdG+7lagEQbrnAijPhgOrp8OHx8l7Tnu5
	 aB7NG9tid6P9PZ6pu+KspefH3HSb/cNwzSCCYCtC3gaYXi4cjDg7M/kTkIHFxILgWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=q6jiSH+KjJP7xQCO/22CSWSKGOcsQFv/ZsVXnymH7Tk=;
	b=SBBzYmGQyVHz3UQyUrd1f0iNAoQbnMM1vTRT8N+iTb+0YA1lz3Ny5X23X61d5V4flvQA
	 w3gdc0/QUmhT6Xw4/Hxti2JNwMYWqYp+3K45Gno9KwgHrWIVLjyZFS/kDd38eKM6VXcT2
	 kTPBk64MFD43y7l08MtK7ugObZCogiMwSXzjmA2dvDz9vxo49kqerj0otbsG7WPZe+6uK
	 H57UhHooWUhvDfZetZyXBmhn3NSd0Elt3zQFE2DFZ8n3pEqlGdJxM7vhvZMq/aEwrWukb
	 8/EKQ8Q18L6FpFtIPTK0MrOp4C13JTW3mgy5YCCQq5O7vG9aiItwLtgJiWzsUfLpVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QEpZPDYb;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E916C606A325;
	Sat, 12 Dec 2026 18:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E916C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QEpZPDYb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797100283; x=1828636283;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q6jiSH+KjJP7xQCO/22CSWSKGOcsQFv/ZsVXnymH7Tk=;
  b=QEpZPDYbOMIHgNLGn7VPpvSWFMsieTYScPeucJhCdF17PxFpfKUtpUDI
   Y4Qa9GZ/P68jNNQmX/6ulwl+/yvbf/CvFoE7lJt5EfnjRO7ePxQZNx+e4
   XGcbllIF+nMNX3soWFJ4Ki9RiCIvv1TXCpgKfoFiPouPpyUhmUIw/Vc0k
   J/bCDItx2ylrnFF26jsnsFuGwAzF4TGIcJV4vqHFt44+RlrB3LAli25zM
   OeTpBt0I2Wbiv6xwPwIMKlH+sjGty47K+5F0KhX2Rcoj1q/lriu4yMu3/
   6toG21YUvoZmZBS6UBTLmsUCUf/rnFhxHF/GlZszc8sjI6RH5QTd+69rY
   g==;
X-CSE-ConnectionGUID: tTibN3QbTDCEtN4/ASP2Dw==
X-CSE-MsgGUID: 3rzyx3P2TH6n16zdj5wYAw==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36499951"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 18:31:21 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:6108]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 21d25a4b-394a-48bd-a5e3-a0e7c502ec1e; Sat, 12 Dec 2026 18:31:21 +0000 (UTC)
X-Farcaster-Flow-ID: 21d25a4b-394a-48bd-a5e3-a0e7c502ec1e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 18:31:21 +0000
Received: from dev-dsk-farbere-1a-46ecabed.eu-west-1.amazon.com
 (172.19.116.181) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Sat, 12 Dec 2026
 18:31:19 +0000
From: Eliav Farber <farbere@amazon.com>
To: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, "Talel
 Shenhar" <talel@amazon.com>
CC: <linux-edac@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Eliav Farber
	<farbere@amazon.com>
Subject: [PATCH 2/2] EDAC/al_mc: Use devm_edac_mc_alloc() and devm_edac_mc_add_mc()
Date: Sat, 12 Dec 2026 18:31:12 +0000
Message-ID: <20261212183112.11059-3-farbere@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212183112.11059-1-farbere@amazon.com>
References: <20261212183112.11059-1-farbere@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

al_mc_edac registers two devres actions of its own, one to free the
mem_ctl_info and one to remove it from the EDAC core on unbind. Use
devm_edac_mc_alloc() and devm_edac_mc_add_mc() instead, which do the
same, and drop the two action functions.

No functional change.

Signed-off-by: Eliav Farber <farbere@amazon.com>
---
 drivers/edac/al_mc_edac.c | 24 +++---------------------
 1 file changed, 3 insertions(+), 21 deletions(-)

diff --git a/drivers/edac/al_mc_edac.c b/drivers/edac/al_mc_edac.c
index bf6921d8890b..e1d302c41a92 100644
--- a/drivers/edac/al_mc_edac.c
+++ b/drivers/edac/al_mc_edac.c
@@ -204,16 +204,6 @@ static enum scrub_type get_scrub_mode(void __iomem *mmio_base)
 		return SCRUB_HW_SRC;
 }
 
-static void devm_al_mc_edac_free(void *data)
-{
-	edac_mc_free(data);
-}
-
-static void devm_al_mc_edac_del(void *data)
-{
-	edac_mc_del_mc(data);
-}
-
 static int al_mc_edac_probe(struct platform_device *pdev)
 {
 	struct edac_mc_layer layers[1];
@@ -233,15 +223,11 @@ static int al_mc_edac_probe(struct platform_device *pdev)
 	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
 	layers[0].size = 1;
 	layers[0].is_virt_csrow = false;
-	mci = edac_mc_alloc(0, ARRAY_SIZE(layers), layers,
-			    sizeof(struct al_mc_edac));
+	mci = devm_edac_mc_alloc(&pdev->dev, 0, ARRAY_SIZE(layers), layers,
+				 sizeof(struct al_mc_edac));
 	if (!mci)
 		return -ENOMEM;
 
-	ret = devm_add_action_or_reset(&pdev->dev, devm_al_mc_edac_free, mci);
-	if (ret)
-		return ret;
-
 	platform_set_drvdata(pdev, mci);
 	al_mc = mci->pvt_info;
 
@@ -283,7 +269,7 @@ static int al_mc_edac_probe(struct platform_device *pdev)
 	dimm = *mci->dimms;
 	dimm->grain = 1;
 
-	ret = edac_mc_add_mc(mci);
+	ret = devm_edac_mc_add_mc(&pdev->dev, mci);
 	if (ret < 0) {
 		dev_err(&pdev->dev,
 			"fail to add memory controller device (%d)\n",
@@ -291,10 +277,6 @@ static int al_mc_edac_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	ret = devm_add_action_or_reset(&pdev->dev, devm_al_mc_edac_del, &pdev->dev);
-	if (ret)
-		return ret;
-
 	if (al_mc->irq_ue > 0) {
 		ret = devm_request_irq(&pdev->dev,
 				       al_mc->irq_ue,
-- 
2.47.3

