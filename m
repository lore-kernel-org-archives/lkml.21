Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=pS0tip+E5Q/20W2G9ArPLdaMzRH26EKgw7YAeUAcco1RKEPHYsI+JNdQR2Jvh5wWSjb8
	 5Y4mBjXEHJFoyOqg60nX1b1vcsyEyrCAD+TdtgWkJ3QGOQUwQj+QA0M9tTauh0ttagetC
	 uX8eGrwA4xtHsqNRhBthboa8oZP5LNhUiA24R+tzn7aMHp4ZiRPMAeZT4scatcw06iPJ5
	 Eo8JrJVvfWjeCVmOsLVPhA1SdUtIDNtPN4yZWDyRNj0B64/cupYeZNmxLutTgPClfH16M
	 ju9nYk5LWXgSj3DbPJR5gAiEG8Ew3suJcgnEwUkvtO0ZXbadNPjwMuAjc5qGCMXA3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=8gAvAXikEwFFyeICvcdLD3FMgRw/mcngjHPa2o/XsMI=;
	b=kPrekiYLym7/5PB00wMoeS6t29mkVdZZI4fFOvq3NID/zH69sjGyV/B3+4pIWzBUxZsN
	 ZpINGgQxZtTZUEIi9DNByohclrX0TNOoIdNUtTVXcHDWhQU/CSevrIjyz6Zwy924NVzfH
	 /UWeOjCWbCNe/XHLOdixfT5lVCe6ft2H2GIdl1etpPB5fW2VZ8ibatuA0uRojR2leqNfO
	 t/k+HovZF7A+fxXphHXf9v7HjMMDiOtgkGdNa6MRdCIAytnqK9l8AdftBDWBPW4kebpxL
	 3I6IuMp7IIsQ77kPR6RqbdaOV73CUEnMMBeEdzSZYhcNDce0oLKipKMkWXookxiz5wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RIZW5CoB;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92174606A31D;
	Tue, 15 Dec 2026 16:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92174606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RIZW5CoB
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e879;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/4] wifi: ath12k: check parse->ev before dereferencing in fw stats parser
Date: Tue, 15 Dec 2026 23:59:48 +0800
Message-ID: <20261215155950.95803-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa27a6e82a203a1kunm27c7045d1f28ea
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkoaVh4fGElNTx0fSkNKS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RIZW5CoBYG0G0WRRD0YuC3gpZGJ+8GKQgb/+mgUg2z8b/2FEBTA00q3nJnEQ/8M/Fw5W+s/DRiwak8uMeUDdGDCPZ/k8rJF8ub/T2rfulwC05nDHV8yiLuk9LdKHHz7RIC3BxyUk84RirTFpy1V/Ro4UbbSv8LO3DTmm+mS/vQA=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8gAvAXikEwFFyeICvcdLD3FMgRw/mcngjHPa2o/XsMI=;
	h=date:mime-version:subject:message-id:from;

In ath12k_wmi_tlv_fw_stats_parse(), the WMI_TAG_PER_CHAIN_RSSI_STATS
case dereferences parse->ev->stats_id without checking whether
WMI_TAG_STATS_EVENT has previously populated parse->ev.

If a malformed or out-of-order firmware WMI TLV stream delivers
WMI_TAG_PER_CHAIN_RSSI_STATS before WMI_TAG_STATS_EVENT, parse->ev is
NULL and triggers a kernel NULL pointer dereference.

Return -EPROTO when parse->ev is NULL.

Fixes: 6af5bc381b36 ("wifi: ath12k: report station mode per-chain signal strength")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 7d41c09ee..80f8c8d71 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8603,6 +8603,8 @@ static int ath12k_wmi_tlv_fw_stats_parse(struct ath12k_base *ab,
 		ret = ath12k_wmi_tlv_fw_stats_data_parse(ab, parse, ptr, len);
 		break;
 	case WMI_TAG_PER_CHAIN_RSSI_STATS:
+		if (!parse->ev)
+			return -EPROTO;
 		parse->rssi = ptr;
 		if (le32_to_cpu(parse->ev->stats_id) & WMI_REQUEST_RSSI_PER_CHAIN_STAT)
 			parse->rssi_num = le32_to_cpu(parse->rssi->num_per_chain_rssi);
-- 
2.34.1

