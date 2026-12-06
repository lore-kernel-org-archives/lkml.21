Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546499;
	b=2wWG/Pl0v0ae72J3xmQsbEPSYSluotk/HEopnGWHILRiSHmPth1JGONHcr1Jp7i1o592
	 Q8i0q7bNfdoAWKM8cMic6pzqjBwiOiB5m2Yv9/7N63zvbzBGVjLolJiksrTkar3zgmnhq
	 yjntOALWsWAkNo5GsBBzjyY6d1WJIzcJnCPq3cO0318Jgt0LQwiWHw3I3ro+fM8IbmHGd
	 dedQbG55IJzoC4VxYxSh0M+yt/xDcTjBZb85O//0vBfYvtIVKagsNmQqpOhcE5y7jJnOp
	 2j9zHLUpS6szN/dtW3EQLRpx4PfGZRM8b9hSBmgneOJp/2Cm9+BtqJi1dlzw3w6bsKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546499;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=N/7gFYEGR3/eFkausVzlC9PP9gCmmmxQNqMnijK0Ljk=;
	b=qxJpIvO/l3/WgPgEjbNpvaMlo1lCmDuer6otXUE3ZHzjL1guKnnlT8Syv/sD2gd3uCRd
	 DxgOiauMRyxRXrDSBwK9ectD09IdREpxFz7CjLnNQTcNp+0BFbtlT6NFePyhsmFtDVw+0
	 Dc25J2nmM/iW1pj4dCHUTbLScmALnGgB984aRbtE19yI/BZj5rOzkipBfroWDnBnuhfGx
	 24J7oIeKtJZm22oH8hPeOGAeHMqJXf5tVVdB4622D9sQk+ykQ7Lh6+74PnEDvj1vyB2cU
	 DS+O6LKEZJ3+pf0xvZHEjGOfByO8wwhzsMuBErmlYF9JjAmecas9tNGkgPIojdFiQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Ui99dNrG;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1470B606A31F;
	Sun,  6 Dec 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1470B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Ui99dNrG
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdee04f7;
	Sun, 6 Dec 2026 16:41:32 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: miriam.rachel.korenblit@intel.com
Cc: sara.sharon@intel.com,
	luciano.coelho@intel.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iwlwifi: pcie: Fix potential firmware allocation leaks on failure
Date: Sun,  6 Dec 2026 16:41:31 +0800
Message-ID: <20261206084131.2450671-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24a83f7d003a1kunm57929777be47e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkJMVkNLT0sdGBlMHx9PGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Ui99dNrGx+zUBGTaKpkvDXGCtjjE+4TuzRq5IshmsDyQhLW1f/42uIz0RzBRfj/DYMaQQ8q1x+F55D70BUvtcABjK+8NuRVnGlEDH1mHhbC8E+UxC0HZMCg0TPnXm/2ma07K1E0weFdql1rx8jVaIlAHo3RvWt4lfNT88hwbPj0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=N/7gFYEGR3/eFkausVzlC9PP9gCmmmxQNqMnijK0Ljk=;
	h=date:mime-version:subject:message-id:from;

A failed firmware-section allocation leaves the descriptor arrays and
previous DMA allocations behind. The context-info pointer is not yet
published, so context-info cleanup cannot release the firmware image.

Unwind both section lists locally, using their successful allocation
counts and resetting them through the existing cleanup helpers.

This issue was found by our static analysis tool under development.

Fixes: eda50cde58de ("iwlwifi: pcie: add context information support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 .../net/wireless/intel/iwlwifi/pcie/ctxt-info.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info.c b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info.c
index 7f886200d693..567c8061c0ac 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/ctxt-info.c
@@ -108,8 +108,10 @@ int iwl_pcie_init_fw_sec(struct iwl_trans *trans,
 	if (!dram->fw)
 		return -ENOMEM;
 	dram->paging = kzalloc_objs(*dram->paging, paging_cnt);
-	if (!dram->paging)
-		return -ENOMEM;
+	if (!dram->paging) {
+		ret = -ENOMEM;
+		goto err;
+	}
 
 	/* initialize lmac sections */
 	for (i = 0; i < lmac_cnt; i++) {
@@ -117,7 +119,7 @@ int iwl_pcie_init_fw_sec(struct iwl_trans *trans,
 						   fw->sec[i].len,
 						   &dram->fw[dram->fw_cnt]);
 		if (ret)
-			return ret;
+			goto err;
 		ctxt_dram->lmac_img[i] =
 			cpu_to_le64(dram->fw[dram->fw_cnt].physical);
 		dram->fw_cnt++;
@@ -131,7 +133,7 @@ int iwl_pcie_init_fw_sec(struct iwl_trans *trans,
 						   fw->sec[dram->fw_cnt + 1].len,
 						   &dram->fw[dram->fw_cnt]);
 		if (ret)
-			return ret;
+			goto err;
 		ctxt_dram->umac_img[i] =
 			cpu_to_le64(dram->fw[dram->fw_cnt].physical);
 		dram->fw_cnt++;
@@ -155,7 +157,7 @@ int iwl_pcie_init_fw_sec(struct iwl_trans *trans,
 						   fw->sec[fw_idx].len,
 						   &dram->paging[i]);
 		if (ret)
-			return ret;
+			goto err;
 
 		ctxt_dram->virtual_img[i] =
 			cpu_to_le64(dram->paging[i].physical);
@@ -163,6 +165,11 @@ int iwl_pcie_init_fw_sec(struct iwl_trans *trans,
 	}
 
 	return 0;
+
+err:
+	iwl_pcie_ctxt_info_free_paging(trans);
+	iwl_pcie_ctxt_info_free_fw_img(trans);
+	return ret;
 }
 
 int iwl_pcie_ctxt_info_init(struct iwl_trans *trans,

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
