Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=l45QMp4SFWt7n3SujbgqKmq82N9qlD//3pEPd/BQYTitgEMAqTq4d3kUoiX+2NA4fkxh
	 uff3iAGTLw4+JdAoi62xla8+Y5xayuL7kI38SDTGS4xJZp3tiv2E0bMPDtu0aFEF806eH
	 +aZtVeTAf3uo7tu4LRJiwC6/z5W/xbr2dY7dNDFmxWPfmqiYPw/dpd4L5WHZpT27YyOHE
	 dfRujrV0kWkH1XFgiTlT+tUCm+RsDrEj23DH/+88C87PrYJOcObPA0o7KF1+83e2A7opf
	 RsP31WiiyWbLNMEHxeFxjkWoMy8vUqDO+atk+z6vr2R/rG+HZz8azqAaDFPUE+nvnCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=YbeKqSvfmqiVvscZGKmMerJNetd+z8ptBPwUnWP2yNA=;
	b=LsTNPU8Rq5OL0YP/qql9Uwbl/57xx2BjEkVFpu7Rfw0H51iZzojaP7EuAPnEkCymUBsz
	 +XpVA+GpJ0K1urT2urUgSMDG2mGIdCXOeU/A+ha8rsbWf8fLLzAIghF+gWDvD29nwO+w9
	 ELk2wLV1gP08z4GfITdDHh9vfUdnA+KPVTtwaai4AcTiFWTpYFIIjqs4eg0uCxMgLY7zp
	 HO1EG71vaxkAYzPly5hHOm7/S6ko17H7xpV5Wt8vFsYDjZWINSikGpcxQxAxplxduWxo/
	 Hus5ObPZ47EcI9bsS0VYEHUkR5zM+K/7XRVos81SJ0jivYWgNnMLlN1qj9RiMgv7yfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=nAMB9FZ3;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08DA606A33D;
	Tue, 15 Dec 2026 16:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08DA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=nAMB9FZ3
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e87c;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/4] wifi: ath12k: validate skb length before parsing extended reg rules
Date: Tue, 15 Dec 2026 23:59:49 +0800
Message-ID: <20261215155950.95803-4-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa27a6e846503a1kunm27c7045d1f28ec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCThpCVkhCQhhCGklCSB9PHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=nAMB9FZ31tmsRW+A+ztPtCiBg7pq/ig//E+Xp63TrxSrZBY1G8O1P1cTVDkJEI6zeOr4+/lORBP7V7ILFTUqEsG+43PFF+M9X2miFXJEIR3rGcFrTah5Fse5DeuhYdJhAvXCyDlJyuOh7aNvyKd2H0IKf5lsWDHjxemVHXb+Nrg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=YbeKqSvfmqiVvscZGKmMerJNetd+z8ptBPwUnWP2yNA=;
	h=date:mime-version:subject:message-id:from;

In ath12k_pull_reg_chan_list_ext_update_ev(), the driver validates each
per-band regulatory rule count against MAX_REG_RULES or
MAX_6GHZ_REG_RULES and sums them into total_reg_rules, but never checks
that the received skb actually contains total_reg_rules entries of
struct ath12k_wmi_reg_rule_ext_params after ev.

A truncated or malformed firmware event reporting more rules than the
skb payload holds causes create_ext_reg_rules_from_wmi() and
ath12k_wmi_ignore_num_extra_rules() to perform slab out-of-bounds reads
past the end of the skb buffer.

Validate that ext_wmi_reg_rule lies within the skb and that the
remaining skb bytes cover total_reg_rules * sizeof(*ext_wmi_reg_rule)
before parsing the rules.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 80f8c8d71..1f09e6762 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -6168,6 +6168,15 @@ static int ath12k_pull_reg_chan_list_ext_update_ev(struct ath12k_base *ab,
 			+ sizeof(*ev)
 			+ sizeof(struct wmi_tlv));
 
+	if ((u8 *)ext_wmi_reg_rule < skb->data ||
+	    (u8 *)ext_wmi_reg_rule > skb_tail_pointer(skb) ||
+	    size_mul(total_reg_rules, sizeof(*ext_wmi_reg_rule)) >
+	    (size_t)(skb_tail_pointer(skb) - (u8 *)ext_wmi_reg_rule)) {
+		ath12k_warn(ab, "Insufficient skb length for %u reg rules\n",
+			    total_reg_rules);
+		return -EINVAL;
+	}
+
 	if (num_2g_reg_rules) {
 		reg_info->reg_rules_2g_ptr =
 			create_ext_reg_rules_from_wmi(num_2g_reg_rules,
-- 
2.34.1

