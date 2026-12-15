Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=tfs9c37CRIvbH2pxOCFhMIErOoXxKBIGiKOTxWvymQPi+3pD/hoUgRufbkqBU8MPUqXA
	 o/75MYBS6s+mgljtPSG/98IS65g3i9L/hBRvtBpmi+7xI9mJdDMD5eRBuaETz9yLZP2XA
	 CsSj0tLIh9FwPU+8cu2QNU43yx1ZgjAGyvwruqn/KubhsruT37ML/0rSXbgqUxKZpHMzo
	 6M4SyI1k/mjmQoHfsyZgzGFvumKGYvW4F3e6KG8wbg9CvMtL5RNaIhQZxMR86pro10Y5G
	 +1j6WuPTsw0zJprYg8t7uZMlRP6De4qRCkGpYQWRpoMOK8lc+mupP3jIO1ENOSmdUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=RlW2DOa2dh+YwzZ3UN3zBg1I0uFfiEB64+GDplTSAAo=;
	b=cWwbKkLC/tpW3qfN63H8NwTe8TyuGqpkYRt9xQwz6sjOgT1Toeh1dRAorC0Ki1LiY2QM
	 X4V1fsJiaicZHuSLPtA0VhhhGdulgTePYmUgDVX5zfiln4DTxa1hKn4tgaKnZvZnzoCoY
	 +bYZETjBHIYPhGTmEaf3Bf4GDrUjghJ07hAMe8ojEdPjSThlq1q005sQDZxkZGmZ2mJJF
	 6XY6P4wTbM9Ukq7eRDDfrKAWYnr0rnqGI7HfT1xmMllut4qVHdfVJ44SggHKhkHyREYHp
	 26u/qyRW+HDZsRyxQ3VF3W45Ds+R12UAGbT9JD0lwJfVgBjzdbk+xP5ZUFLhoJJAWJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=L04UqYVh;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669FD606A32C;
	Tue, 15 Dec 2026 16:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 669FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=L04UqYVh
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e882;
	Tue, 15 Dec 2026 23:59:53 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 4/4] wifi: ath12k: return on invalid mem_seg_len in ath12k_qmi_msg_mem_request_cb()
Date: Tue, 15 Dec 2026 23:59:50 +0800
Message-ID: <20261215155950.95803-5-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa27a6e861f03a1kunm27c7045d1f28ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUwdVkpKH0tNH0JLSBgZT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=L04UqYVhithx3QQ0STCj+JegPHUPDHAmX/T3nz3o4uo63/WeVbFtYJKb6SkL9okgc59saRMSVpauDRl+P9wij8T4F0gjKCvzg+OnQUs/p0+CPsTk0b9O7YVpVr9ZQAs9n555ojTE+rtVorKV3HnsXBI5Gbad9MmWHsfUnkB7xcM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=RlW2DOa2dh+YwzZ3UN3zBg1I0uFfiEB64+GDplTSAAo=;
	h=date:mime-version:subject:message-id:from;

In ath12k_qmi_msg_mem_request_cb(), an invalid firmware-supplied
msg->mem_seg_len (zero or exceeding
ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) only logs a warning and falls
through to assign ab->qmi.mem_seg_count = msg->mem_seg_len and proceed
with target memory assignment/allocation.

Return immediately after logging the warning so an invalid segment
count cannot propagate into subsequent memory allocation paths or
out-of-bounds array accesses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/qmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index 817bd8206..870144c8f 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -3903,9 +3903,11 @@ static void ath12k_qmi_msg_mem_request_cb(struct qmi_handle *qmi_hdl,
 	ath12k_dbg(ab, ATH12K_DBG_QMI, "qmi firmware request memory request\n");
 
 	if (msg->mem_seg_len == 0 ||
-	    msg->mem_seg_len > ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01)
+	    msg->mem_seg_len > ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) {
 		ath12k_warn(ab, "Invalid memory segment length: %u\n",
 			    msg->mem_seg_len);
+		return;
+	}
 
 	ab->qmi.mem_seg_count = msg->mem_seg_len;
 
-- 
2.34.1

