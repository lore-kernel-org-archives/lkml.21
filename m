Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844485;
	b=YZwU7WSBwsPe3aHWCUeibH+GHza+NfcOJBnklPDN+/fjJXmYOzgqG3wFldAxvuqZ8f+g
	 t1HDvxrxq/g39CHK/664SXOJ16j8Ml78tGU6hw4PuFGnUggiMTcPoyasCf9D6GOeaTE1L
	 2IbfZ+tOwArcM6klrULWKPjokPAed5yPxKA29Yvfx1exUJ2D5uDh5cOSuqcqchmRqVMgg
	 a02BWBA0v3gAXed58iOj9oxA0ieJGo7GHWGgpyLPg1uuPi4FzNn0sh49eH94HsfAX7TY2
	 lkE+PLIV0PBMRJZhyBlDDNOkozYwpn7OIzJpPcFallbVPMQiTaizBlLiU7oINTYAdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844485;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Zc2pmdZIGv7e60Gkws01FsI4Yu/gOJoFCmWxIWvhoZY=;
	b=xBNNMzpZf49jIclcOTYls0r1JE1vJVbw+sfw/q5Idlu33R+eRK5zIXuUZlR8s1aqZAgG
	 gXUQV8oajnQh0ij9BZ0FA6v52M/Mhrqq3AGrTupsckr/Sg46ulibSm0YnxwFcKiWc73K2
	 c32I8sGSJx1yaae0eQEJgtkLThHYhEYYdkV3xtZGvzUMWO2C34YUaT6esOw/ljF8HX8Yn
	 zdhmoz3RL2r5dIJAZxESPZavaIsWC8BKCLJMDcH40URA/kJ3We+b8wonvjduvmgR6Ew1N
	 YkT/3KWOcLD16mslbRsS1NQH1rD9sEjqOoKHcemGLDQ2Ty+q2n6svK5pD2PkQ/FJEcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="STdn/hZZ";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6732606A32D;
	Wed,  9 Dec 2026 19:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6732606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=STdn/hZZ
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6440;
	Thu, 10 Dec 2026 03:28:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/2] wifi: ath11k: return on invalid mem_seg_len in ath11k_qmi_msg_mem_request_cb()
Date: Thu, 10 Dec 2026 03:27:58 +0800
Message-ID: <20261209192758.65749-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25c46e86c03a1kunmcdcb032a5aa52
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ0sYVhodTx0dTUJPHh8eHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=STdn/hZZQ8XxUYFNQ9U7e9yuXVlngPjK1EKK+YJMPsyhTkD8EcDbNhSrg3U/5gbkZrD2tYWbaBPSf814nErQ385sHcY29MD2L4R0abLkEK4+6xTEoEbsOGEk/LOP4C4x8KSqEiAY2pRBwa7VOL+lUoCCrx1kx7XuaIJS+IJ6qeU=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=Zc2pmdZIGv7e60Gkws01FsI4Yu/gOJoFCmWxIWvhoZY=;
	h=date:mime-version:subject:message-id:from;

ath11k_qmi_msg_mem_request_cb() checks whether msg->mem_seg_len is zero or
exceeds ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01 (52), but only logs a
warning and continues executing. It then stores the unchecked length in
ab->qmi.mem_seg_count and loops up to qmi->mem_seg_count, reading past
msg->mem_seg[52] (triggering a KASAN slab-out-of-bounds read in the QMI
decoded message buffer) and writing past ab->qmi.target_mem[52] inside
struct ath11k_base, with the oversized count also propagating to
ath11k_qmi_alloc_target_mem_chunk() and
ath11k_qmi_respond_fw_mem_request().

Return early after logging the warning when msg->mem_seg_len is out of
range.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/qmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc0733..a0e3e1e 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3031,9 +3031,11 @@ static void ath11k_qmi_msg_mem_request_cb(struct qmi_handle *qmi_hdl,
 	ath11k_dbg(ab, ATH11K_DBG_QMI, "firmware request memory request\n");
 
 	if (msg->mem_seg_len == 0 ||
-	    msg->mem_seg_len > ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01)
+	    msg->mem_seg_len > ATH11K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) {
 		ath11k_warn(ab, "invalid memory segment length: %u\n",
 			    msg->mem_seg_len);
+		return;
+	}
 
 	ab->qmi.mem_seg_count = msg->mem_seg_len;
 
-- 
2.34.1

