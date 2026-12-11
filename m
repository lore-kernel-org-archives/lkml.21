Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958383;
	b=kR6b1P4VZAzqAsZdZaJswBZVAMtf4bhOMj24MlByfhUdCv5ET6DRNwmzI1F626vDW5h1
	 +S/vlxMNDTO9R96VJzV0qrFouF7RUEZm5sZoho2QejQFQjuHHtYcMvBDtiNhVLhTpirCe
	 lHlqw4ds0Z1YjbrgrbaGxjhdlKwdcRJ/qXmeJA5qbSoj2Qzi5l1ssYxjIjdMtM/fAJ8tz
	 3RyIVkcA34WrQMhoIOzj3hki1rVEAlJ4uhXsqeJ1p8sYxvMwVkQZ7lilOAQz/TsYwGJky
	 4narG07UmXRuv6cVs3ZS1tILHEPB1Ko0se8diknu+LVsUT83y7CpZjWUXruiK6aMsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958383;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VRcTECC8ogBgfK8E6jBrw+7uYmy5HIi5OUyWihI/dq8=;
	b=bdJEianXVUBKQt9gWeyXV3MYmnf74aFDbd7mpYyAmMfkTCBW4qU4JUbK1nBgKezBQ7x7
	 DRZaQ0NyPDfkc743KUt4Y/s7E1p4PtCOd+hrXYcakdsjrMd2I1iuU3zAGdtWG5VfG9Lk5
	 sqlBUny0gLREDu8+fL+mBXqWmPntyNB5I1vzJW898/eKFU0Vwrvw3y0/uNZ0C7hXrYIFZ
	 RtT2TbYBn51RfEWg+iAbYzffwwcieV20AQVU32z9D90mPG3FNxgJD5K/FtBMMSaOA9xg7
	 K4Rbm9l0AWTERc4eWmTM4qTrDJImlw8Wwcye6WH/2jXFWU7Rcoj2hw0SShZxn1FmW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07CA606A6BF;
	Fri, 11 Dec 2026 03:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07CA606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:19 +0800
Subject: [PATCH v9 07/10] EDAC/aspeed: Allow error addresses above 4 GiB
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
Message-ID: <20261211-edac-v9-7-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=1719;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=6PoXsT57QRkPWiJIQyBuORWzG6kmVzLIhfHP78YudBM=;
 b=G6fv1NBW7QELPZNigOjIO1CRTdYZy+Ie2oT4AoNI4rBPqxSzX3PrPFiy3yhoepjSS/6fI2Q+r
 BnZdU9f6ZkKDtqodkuPnnFtAkHx/9cLyRZW2mq5rBaqTnBhRq2E2nvX
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which can report failure addresses above
4 GiB. They don't fit in 32 bits.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index e3cfafd7f078..84e7f9851b9f 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -77,10 +77,11 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
-static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
+static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt,
+		      phys_addr_t rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!rec_cnt)
 		return;
@@ -109,10 +110,10 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 }
 
 static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+			 phys_addr_t un_rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!un_rec_cnt)
 		return;
@@ -140,8 +141,9 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
-static void count_errors(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
-			 u8 un_rec_cnt, u32 un_rec_addr)
+static void count_errors(struct mem_ctl_info *mci,
+			 u8 rec_cnt, phys_addr_t rec_addr,
+			 u8 un_rec_cnt, phys_addr_t un_rec_addr)
 {
 	struct driver_priv *priv = mci->pvt_info;
 

-- 
2.34.1

