Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958382;
	b=gbZpsssH3FWbK+7faqz9id5mpaEqkTD2nVHP2p54fIdTZjHOSd57ap1qZxqdr3TzeVL5
	 U1SdTAowEnpvJs7zso2sovWAtHa2vKArcY+eUlmmaRiGAHg1resElJXzAvqElNS+7Up8v
	 SDVdnz5LkZrlS7aymoeQCltVG3rzhWA0+tmAZQGYQTneBIQbtPXlEOf1/ubHGgx76xKkq
	 zYc+2I2eSIlUtlTElF3uW112ePnknA0mgcfRWbxwOdKn+EuxHEbEEvLFaqhv9gH+5nuIh
	 E0gWnHC/i1LxfEXDXvoO92ISN/5q+gPr+0KVszQRawnAXvvLDspoHU9AAN1RBPzRLXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958382;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aWz9N87SZOCh/0VmZxZMeUaL6wsbiVB44Oi3ADipJUc=;
	b=tVTCHA8JphuJyTEXRrVsQfnK5LKaoPBJ44iv9MrugkFn5+VvYtBdf0SIiA3Jw2nkjZhJ
	 oahXlbk1/zay1Njkr/1Teld3dDUlq+ik0FzTdDLi6aFuCXwBnRySezM5A+2AIJ+wrbYzx
	 YjdaRbsyIGlAKT5n+N2BVNh2NrGxHUFkNfj5snsPLFwxcYtFH9ariARgGInFyWoAMlt/Z
	 sMciZAS+qLhRoh0IrIEB2I7ki/fxPTOL0AJ2Jyfssdf9s4xYYr/YQ+0nTOyFMDc9IdHSf
	 vXqlhop5+ypnyjWS+9DnZCem5lp7veRIoD77/HQ/xR8DiVlZIAfDlCpSzDA6xOjwf8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052CD606A6B1;
	Fri, 11 Dec 2026 03:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052CD606A6B1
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
Date: Fri, 11 Dec 2026 11:06:18 +0800
Subject: [PATCH v9 06/10] EDAC/aspeed: Support chips with a single error
 address register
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
Message-ID: <20261211-edac-v9-6-c8fa9101bb42@aspeedtech.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=2519;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=hWO936OQW7rQBwCwiCBclAeLT6UkaaJDDd/peznkdSY=;
 b=fut9Ot/rUk8mCdtHB5sSTTTkfsrvSEsz4aPziQW/GZiKc6kgYuM18mobepRLYN6gSr3wPHcMZ
 zn3p5qA7R25ALyRfG3ZEU9iKM+HMo/AY2Skb+Llek0PWnHy4svbsTyc
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which has only one failure address register
for both corrected and uncorrected errors. When more than one error is
pending, it isn't known which one the address belongs to, so report
them all without an address.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
Changes in v9:
- New patch, replacing "Allow reporting an error without an address".
  Use a per-chip flag instead of a per-call one, as suggested by the
  reviewer: on a chip with a single address register, report all errors
  without an address when more than one is pending.
---
 drivers/edac/aspeed_edac.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index faec30dffbcb..e3cfafd7f078 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -39,6 +39,8 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+	/* one address register for all errors */
+	bool single_addr_reg;
 	irqreturn_t (*irq_handler)(int irq, void *arg);
 	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
@@ -138,6 +140,27 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 	}
 }
 
+static void count_errors(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
+			 u8 un_rec_cnt, u32 un_rec_addr)
+{
+	struct driver_priv *priv = mci->pvt_info;
+
+	if (priv->mc->single_addr_reg && rec_cnt + un_rec_cnt > 1) {
+		if (rec_cnt)
+			edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+					     rec_cnt, 0, 0, 0, 0, 0, -1,
+					     "address(es) not available", "");
+		if (un_rec_cnt)
+			edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+					     un_rec_cnt, 0, 0, 0, 0, 0, -1,
+					     "address(es) not available", "");
+		return;
+	}
+
+	count_rec(mci, rec_cnt, rec_addr);
+	count_un_rec(mci, un_rec_cnt, un_rec_addr);
+}
+
 static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 {
 	struct mem_ctl_info *mci = arg;
@@ -171,8 +194,7 @@ static irqreturn_t ast2400_irq_handler(int irq, void *arg)
 			ASPEED_MCR_INTR_CTRL_CLEAR, 0);
 
 	/* process recoverable and unrecoverable errors */
-	count_rec(mci, rec_cnt, rec_addr);
-	count_un_rec(mci, un_rec_cnt, un_rec_addr);
+	count_errors(mci, rec_cnt, rec_addr, un_rec_cnt, un_rec_addr);
 
 	if (!rec_cnt && !un_rec_cnt)
 		dev_dbg(mci->pdev, "received edac interrupt, but did not find any ECC counters\n");

-- 
2.34.1

