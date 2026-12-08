Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740868;
	b=F1fPRRj86r39w6wn6UGvFFDaUfgtWqSiC8B9LukOROQiTsOHGC/07gfWkMPXkuK5pmro
	 LlUWza8S1PFH6ANMtrXifm93a/DJ/GO8Jufz62/9yDFB+etAQmKr+FZOsLO7rojZVXXb1
	 YX4f3B3vwf2ix9wg9VvjUDCYLEQ0IVyOmBvDf5w1axzZPE/5ru5THHc37Mm69F19PRwt0
	 lL1eKx7IZNGlab2X3PLn2/ZGTJeVW2hk3uK7PnQEPIbS6Ee8lGnS7ccUnY1gcYkVWwoI9
	 B63Karj1iF89wc0WZnlgbyaECvyDsfpdJYRiqNtDhwvqXYcz/pZDaQnvqw1MjxgUCPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740868;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=p8bdwMTmx7v3ZUzAEelG6JzL1CYebde4QGfByFWn45Q=;
	b=zlpbD3q/ugmPqnlMk1RD7T12uJD8tvmfNHvXah7DXAFy/UN/K1Aecfk8IjzmH8WijLYB
	 NpcRRSe2//V5AMLSPAT0pMA94Tb6P9F1A5iFpp4Nyvcf00JMdQDs3rH+uPMuLKFXvB+ib
	 JuPuTzwTQzLk+ubZmzLHuuS882+CW3sC/bcmpMhXEzN6Z6pZTSjp2UGwtBFL/XgbbXFXL
	 pSeEQurc+RfT/9j9aSqPQf6rgwV/FdlGcjRXCdPiqCDCoA3SfsQBj/St5w1pTy6NwAnMA
	 fVezmvIrh6eBLFhLr8bo+ukOXq++Fd0Y+wQrOl8tJtsux37kkUL86vFSeatyj4HRWpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KAUIDfgK;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3AB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KAUIDfgK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=p8
	bdwMTmx7v3ZUzAEelG6JzL1CYebde4QGfByFWn45Q=; b=KAUIDfgKMUCOZTs4YL
	0+jEwzGCGn8mMK4gSsqv12ehvHWg6EOGJGRiNnNFMPyi5pS2Dab0HT84eEyF6Pyg
	zOzTFMv6RkciFhuzbtA7/JIuZxmD+SNqbC+tVmpvVGeYSkKTgEdGmd69fJQRAmyH
	LrRIydLkCIDg9K35iGqnURK9M=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXXs7kFhhrsusiNA--.4814S2;
	Tue, 08 Dec 2026 22:40:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: intel: lgm-combo: check device_node_to_regmap() return values
Date: Tue,  8 Dec 2026 22:40:35 +0800
Message-ID: <20261208144035.2157559-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wCXXs7kFhhrsusiNA--.4814S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF15Kw1fAw4kKF4UGFWktFb_yoW8AFWfpr
	45urW5ur1rtr4I9ry0vF1YyrWjqw1UG3yrGa48Ga4Y93WDtr47Cay3tFyjgrZ8Gr1rJFy5
	ArW7JFW0yFn8Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgDGOUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QSf72sYFuQm3wAA3h

intel_cbphy_fwnode_parse() stores the return values of
device_node_to_regmap() into cbphy->syscfg and cbphy->hsiocfg without
checking IS_ERR().  On failure, the ERR_PTR values are later dereferenced
by regmap_write() and regmap_update_bits() in intel_cbphy_init() and
intel_cbphy_exit().

Check IS_ERR() on both regmaps and return the error code.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: ac0a95a3ea78 ("phy: intel: Add driver support for ComboPhy")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/phy/intel/phy-intel-lgm-combo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/phy/intel/phy-intel-lgm-combo.c b/drivers/phy/intel/phy-intel-lgm-combo.c
index 72f8c32ea..3edab7db3 100644
--- a/drivers/phy/intel/phy-intel-lgm-combo.c
+++ b/drivers/phy/intel/phy-intel-lgm-combo.c
@@ -458,6 +458,8 @@ static int intel_cbphy_fwnode_parse(struct intel_combo_phy *cbphy)
 	cbphy->id = ref.args[0];
 	cbphy->syscfg = device_node_to_regmap(to_of_node(ref.fwnode));
 	fwnode_handle_put(ref.fwnode);
+	if (IS_ERR(cbphy->syscfg))
+		return PTR_ERR(cbphy->syscfg);
 
 	ret = fwnode_property_get_reference_args(fwnode, "intel,hsio", NULL, 1,
 						 0, &ref);
@@ -467,6 +469,8 @@ static int intel_cbphy_fwnode_parse(struct intel_combo_phy *cbphy)
 	cbphy->bid = ref.args[0];
 	cbphy->hsiocfg = device_node_to_regmap(to_of_node(ref.fwnode));
 	fwnode_handle_put(ref.fwnode);
+	if (IS_ERR(cbphy->hsiocfg))
+		return PTR_ERR(cbphy->hsiocfg);
 
 	ret = fwnode_property_read_u32_array(fwnode, "intel,phy-mode", &val, 1);
 	if (ret)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

