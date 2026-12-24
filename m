Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106774;
	b=5XZ25UgNEh6/2qtF4FO2yElct54hOM16PuQ4qn7K/P90R6QKD88OjTQxAmrGBY6QHlsO
	 GPo479sjHHV8owiPqUUkNY8uxndvcrt24IPSJRm3UMuQO57rpIAMlNs27ubM6KPEnOq7Q
	 EPXGPktMIE1UVkz7dGDpAVrZZ+Oxh5DK+ANdhOHxhWDPW+KNfi+ykeSA0Gfsbctxr1Pbu
	 Fbsjv/ZEUn+v+fyaUGoyqxqTHQ/GJaYvW1TLhIHA1TlOvqU4DacrM/L+PFKaSKKDziQbH
	 T9cEr9dMlA9BsSo9H3EGAInbUmNH9zX5AkSPZ+a3PgUiihImQBHpkPsQ36cJNIakljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106774;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rV6Lee6NuXG7fZdc088LtiDtoi+2RLvHnvHlgxIMOhQ=;
	b=Xh5vJ4V9vXtLvNf3TnpO8bjl+6C5/C11zi9g1HHMVhxU3+n/nFeWAYNiikBacR8Pe5lG
	 bLBIvGqEAclsl1HkMKPxoVewNltp4abr2K1F3o1u+PbDpS6n69U1qfgWDVugJ4I6g5uwL
	 QXDlHJzO8AKuW3KcDbSk2P+A2CQ11ycvGgrcCRRFFy128O+HVhBkF0JyiG3c/iEqejeOY
	 XUrSC95YRvpG6QZc+ouhKjCLhfQ69SgMThjYMoT0WsLwz9M/JK2NwHsZByR6K15EZXQjC
	 Xu4+tPuyIuiNm214xjF8Yu9tbqC013LFpPDHoA9NVkr03xdvG0MwIYYQpdtuSdLY/4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="KorOl/SB";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CA4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KorOl/SB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=rV
	6Lee6NuXG7fZdc088LtiDtoi+2RLvHnvHlgxIMOhQ=; b=KorOl/SBhf6zzrnqGP
	qYzmIJ3ZqKGT+UI/j9SAl+pH/3GgBMsIxFtKps479zzVa26b3qiJJr2vKsft/RYq
	ZzsmB19KA418IUyfAUUICn6J77hD83hIZ5vo0OrFu1PF0kRWxPfRCdYt0gGMwLez
	QtIw/mwUoJ/M6bNL+OHWJnGqQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3TxJ87ixraZnxQw--.3217S2;
	Thu, 24 Dec 2026 18:05:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] phy: intel: lgm-combo: check device_node_to_regmap() return values
Date: Thu, 24 Dec 2026 18:05:46 +0800
Message-ID: <20261224100546.268770-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3TxJ87ixraZnxQw--.3217S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF15Kw1fAw4kKF4UGFWktFb_yoW8Zr1xpr
	4UurWruF1Fqr4I9ryvvF15Ar4jqw17G3yrGFy8Ga4Y93WDtr47Cay3tFyYgrZ8Kry8JFy5
	ArW7JF4IyFn8Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Um-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h3AEWss7n0u5QAA39

intel_cbphy_fwnode_parse() stores the return values of
device_node_to_regmap() into cbphy->syscfg and cbphy->hsiocfg without
checking IS_ERR().  On failure, the ERR_PTR values are later dereferenced
by regmap_write() and regmap_update_bits() in intel_cbphy_init() and
intel_cbphy_exit().

Check IS_ERR() on both regmaps and return the error code.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).

Fixes: ac0a95a3ea78 ("phy: intel: Add driver support for ComboPhy")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Drop Cc: stable@vger.kernel.org as requested by Manivannan Sadhasivam.
- v1: https://lore.kernel.org/r/20261208144035.2157559-1-zihengw03@163.com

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

