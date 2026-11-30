Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023501;
	b=trfa085jpihycqC4NdTW6CdGPmfcS7mC/9N3lI6xcJtvygurxS3ozcXK6NYQr848yCAu
	 WXsZoybzeN5moFnKxJrBeibPENuKXIY1hIXAtizyIv08ay+eRm/NvMA0tfFnOu+PerGKj
	 pTbr9GiS9VFb6nyvjgrWZKfBojJcb+W+MbPxEcweyApX1aaBwOPVUGrChqVCDmzTk8niH
	 d0PXN7x/aBT2+LyS1qbDYj0jDvKJ0pu4tpVaEcJY/SR1k8wavLEV62VKARM0XhX+n2U89
	 XkrNxQeOW6d1P8UR3jVvNaoB97Uw45tDooAlewMPB+NIxFkIHqh6vuUAXizDDi3sFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023501;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aKdqGzgkTbkqMh3viFIBNDa2Sx+61e7WSPccyl3XQSQ=;
	b=LMNTZebtL2Lvx1VAzaS5+VhqVZougjZUai2dQ2m+dA7I+0zb6QJgKfRox0wxyb+YZ7+8
	 j76q661bv68O0zqQ6qkv5GJjxAcq+BuUZKT2ZyNBodEp+qbXCn33goysPcw1b+qNlzUJz
	 2naFBZtn3TnX3FgG7BiLPBY3amP1UzFWHLADelXvIqtC9PHxalLwkAETWxdXtJiaB60xo
	 vfXKAn13uV+EY+2ouMlCuQWD2ZyusF9x1Q9DkwZkiQw4udIwzw88WTBJxQmXadtsmXML9
	 fmeVVd0o9kSgDDbGvIHrPrjhM/20bfdbFsXZcq7TAeCiSe/RFyEx/s3WZoUc34Z8aRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D727F606A6BC;
	Mon, 30 Nov 2026 07:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D727F606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:24:47 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:24:47 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Mon, 30 Nov 2026 15:24:34 +0800
Subject: [PATCH v7 07/10] EDAC/aspeed: Allow error addresses above 4 GiB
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
Message-ID: <20261130-edac-v7-7-3aaf6d243f07@aspeedtech.com>
References: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
In-Reply-To: <20261130-edac-v7-0-3aaf6d243f07@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796023486; l=1382;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=ZQxrhmO1pKTnCNoUJxnr3Z+izEgxnDQw9RKsIYFZK+k=;
 b=mbgDrSXiOvPtyykkHmK68VXvgoW40oQduZVvhnUzEtXsU9P37/Voc+qf5ZWNDrZPCf2oPg9jo
 Huo8zEVpYW5BR1XeCwlgm2xnJTC7xEG+xkRKIXbdeOV1fyrFUsPJGAh
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, which can report failure addresses above
4 GiB. They don't fit in 32 bits.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 85179e229543..f397e8bdbda5 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -75,11 +75,11 @@ static void mcr_update_bits(struct aspeed_edac *priv, u32 reg, u32 mask,
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
-static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
-		      bool have_addr)
+static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt,
+		      phys_addr_t rec_addr, bool have_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!rec_cnt)
 		return;
@@ -112,10 +112,10 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr,
 }
 
 static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr, bool have_addr)
+			 phys_addr_t un_rec_addr, bool have_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
-	u32 page, offset, syndrome;
+	unsigned long page, offset, syndrome;
 
 	if (!un_rec_cnt)
 		return;

-- 
2.34.1

