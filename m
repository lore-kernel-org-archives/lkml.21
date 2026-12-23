Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028522;
	b=X8JzudxqTC44raBhd79f17htxnRJJgzYnyzJ/n/D1DblWBalGzAIYlFWdRChN/KrVFOO
	 xMP/ufAjRYYskcSR69wPUAcLBXbwQMWqQQH70dNUjl3nOvSmUCK/XoJ1jXu/tr4t43I9s
	 5rLY1APZydVV+pnNsKwkmVuGRFHUSyZuW8WfFaPWb8NPVv8uGtMX0HrgEAG5kQHzXn/Ge
	 XABxOBlAu2CXz4RzycAqNblgU/aCWko57YvarOOcjYGzhIvnfTfsUF3smNyCvWs6yre8o
	 L4kI7JrKIpktR2Wq2A8YQ+3iou9QikpUDmTtGfPsjEvfYfLPWOm+ct+anTkbxiyW2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
	b=2iul4qPJkGQX8rVfRvYCZEE23Utpc0qln1dZ46i89J7aqtOApQEPxhbVbzwKMNCEhZz6
	 2HqjlUQJEPHOfjkCgh6QkBkPMW3HWNvYk9Aho53+YUpWiYRkvN4KzXF2iljvWt6yC4Dwf
	 IXMGr0qUkUK2ES67xElgPNSX6inKv3KdrE3CoUtnjA1SJT+UM55Py3K+TeMmx5eLQv13b
	 Ag5fv8aIUdoDER8o2tehrlrswVkbAyshRHXPkra2VLpCpr6NgEpXBPjmObe8/92+mKA+R
	 U3awCFhPrmANz+mUa7jJjO4liIlqq0NlTTTO6268+aphai/VWEFY3C1jLJehhkbUONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BzMSCcIj;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DE160A6F43
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09DE160A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BzMSCcIj
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56c646b924so273720266b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028520; x=1798633320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=BzMSCcIjlUKEZTw2alh3kWoOnHlAmg0MZExHDqAsDoLLrTyi1UK280COQcbPstbrkH
         LznRo1jpmFvw2LeEefWIn2DMm1FzGKdtsqsDp/+lMxP2mC+gkPWo+7tTJIA6D/9a8nos
         THwZ0cU96PU47uA96zgvztR8ZJ+WdGgmwPdEnuiN6k3zVRhfcEkLbPaLocJ1V2+1gnG8
         EbbwV06hNYqGweNqtP+PPKFPkYujKELy4OFbksQMLxAkh/183np7SSxoiogmbX2/oLop
         Sp9dx0rzZkiR0CUH90ig8iZALmGE8RiG37IVrtbCRg+AJiUro08V40mBLQx0/T6EunZM
         Vh0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028520; x=1798633320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=LUcQCpHHpi0JUWHOxGHnrFlu/kCWrNP8lLQtVuxj20KX9mEHT2Af6a6UkjCn5Vtkag
         f+Y6VghJpfMPnOtH4mCL8x13e4iu4N8x3VnFujXCDI5Efj82lFXwjIelLKwiK9ct2aE2
         TmENusIZfVQm49uEenW76Ao4pP6iyFgKbEx7l4Bm1rCQM2yeroqaZnhOIWMNFePS2otO
         COZ/UbJENstHm21yQB5ZuXkQ6fI/eFZTvC92M/mPQSUGwsQM+kaU/qijA4wxktvm+3O6
         /CuiKX2FvcDoMh/a7QWdesY+s2glelk6gK78V6EaAQMXglpiPHIFBfLW+oBHCxM/OyC7
         RZxw==
X-Forwarded-Encrypted: i=1; AL+hErHMPSfbjk5/Hm6XP6rGTsq2rMAGOH44J/iIznbGDYrcw5vvhcv9uaqhPLQxeH+/uVtunMyqL+2cKQ4rUIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5qQ/ntV1a2rjfTRj5FPxpO5TnYyJFn2qq4ZxpCVJQZVnS2Nwi
	AUFfOOSL8UpU2dLNmaSK4TMqeFSc3Hm3KBW1bm2FrzQQzgn/9IIUyvj4cfho6w1hDw==
X-Gm-Gg: AZFdTZep9BNLRUuKBJAOTQ4awPfPENSjqqL7vZhCWEhNcYUmTtBh7KpGUgS72c5kiKH
	FkL7DomPfMg92NMHGw4mnXUscopzk3B9qHbqJqo+YTMpT/pSxHpqHhOO8aBhpzJ3kuKH6EH8kRu
	QbP9GrKcRrKt8bhpufj6v9tMY8biwKix4X2diyaJa/SlkkQFCaTHcJ6gYtmU6SnKFe216ZZ5JrR
	7cT2RS2e9vOchD40PmC6kHsDsTDrtly9Y4elp8us93xrmJr3kXKa7hjooar9tZgYbwAsNXkGPEh
	IgkEvygrSLs7HmRqPQLJwp1carzVfNSxeWFNUJVRJFgB/Yrctb2WJZtarfPeo67qUCeuPVSpUyv
	8oZI/Q7Cm3/7CgscihopEfW2QiiONlIfXphQxO+D0f2GFTLqEPYluFogL11eOSO7GacS0CwvjD4
	qTlnZoSidFEs0+c2vDoy1YZEfAcr3nc2rSJKArrbsAU/mMe4gKMhYL6WA6H+EZXdNQe4Hqo/v03
	1cxdST6r6ANwxIp2NAuqVQyDRSd7cuFQT2I5sV2RO0jsrML/LC9FkeDd7JTub6A+Kssf4j3sa/q
	r+wNNtz5Vwi57ivv8rs4ylYh6bTYSThDqh/Hnbl0WtiHUIrfbd42EGMaGUWZtRs9sQvNeMYJnPm
	ogFqfuq0meAeZ6VhUEoUtyQmJRM2C2OXiCNt6kIQ2M+Q0bWblDe/2kF1K9F4jclKsTyMMAF7k17
	T96xLc2lFFWztve6qBmb1GQLrxmpkMjrXvsSafn6SCIDOaCvtZ3AlUjp1QLMSDNLsnp4OzuJXfR
	WuiBoF9hoxo9eDacwYOhrvezyDtXYZf50OYHVmXeSJhH8ZBjDiR0ODLLsyrG/9pPYxx25xYy+FH
	4V5CVE+tUmrp1KiXguw7gf80n3k91T8eHw==
X-Received: by 2002:a17:907:8692:b0:c50:5005:8ecf with SMTP id a640c23a62f3a-c59ea8016a2mr383828466b.8.1798028520362;
        Wed, 23 Dec 2026 04:22:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:59 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 04/12] wifi: ath12k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:21:44 +0100
Message-ID: <476f016b49d6f101ce71b5b609430859fac9a800.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath12k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath12k_debugfs_htt_stats_req() gives up after three
seconds, ath12k_open_htt_stats() frees the request on another CPU while
the handler still writes to it. If the handler has already marked the
request as done, the open succeeds and userspace can read and release
the buffer while it is being filled.

Hold data_lock from the lookup of the request until its last use, and
publish the request only while its answer is awaited. An open file no
longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: adf6df963c03 ("wifi: ath12k: Add support to parse requested stats_type")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 75 +++++++++----------
 1 file changed, 35 insertions(+), 40 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 727f43f7614bf..0714e444302d1 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6112,7 +6112,6 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	u32 len, pdev_id, stats_info;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 
 	msg = (struct ath12k_htt_extd_stats_msg *)skb->data;
 	cookie = le64_to_cpu(msg->cookie);
@@ -6131,33 +6130,32 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 		goto exit;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		goto exit;
-
-	spin_lock_bh(&ar->data_lock);
-
 	stats_info = le32_to_cpu(msg->info1);
-	stats_req->done = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->data_lock);
-
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
 	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
 
+	spin_lock_bh(&ar->data_lock);
+
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
+
 	ret = ath12k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath12k_dbg_htt_ext_stats_parse,
 				     stats_req);
 	if (ret)
 		ath12k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE)) {
+		stats_req->done = true;
 		complete(&stats_req->htt_stats_rcvd);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->data_lock);
 exit:
 	rcu_read_unlock();
 }
@@ -6230,13 +6228,14 @@ static const struct file_operations fops_htt_stats_type = {
 	.llseek = default_llseek,
 };
 
-static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
+static int ath12k_debugfs_htt_stats_req(struct ath12k *ar,
+					struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	enum ath12k_dbg_htt_ext_stats_type type = stats_req->type;
 	u64 cookie;
 	int ret, pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6257,20 +6256,28 @@ static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
 		cfg_params.cfg3 = stats_req->cfg_param[3];
 	}
 
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->data_lock);
+
 	ret = ath12k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath12k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->data_lock);
+
+	if (ret)
 		return ret;
-	}
-	if (!wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ)) {
-		spin_lock_bh(&ar->data_lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->data_lock);
-			ath12k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->data_lock);
+
+	if (!done) {
+		ath12k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -6295,18 +6302,12 @@ static int ath12k_open_htt_stats(struct inode *inode,
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = kzalloc(sizeof(*stats_req) + ATH12K_HTT_STATS_BUF_SIZE, GFP_KERNEL);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	stats_req->cfg_param[0] = ar->debug.htt_stats.cfg_param[0];
 	stats_req->cfg_param[1] = ar->debug.htt_stats.cfg_param[1];
@@ -6317,7 +6318,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 					!!stats_req->cfg_param[2] ||
 					!!stats_req->cfg_param[3];
 
-	ret = ath12k_debugfs_htt_stats_req(ar);
+	ret = ath12k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -6328,7 +6329,6 @@ static int ath12k_open_htt_stats(struct inode *inode,
 	return 0;
 out:
 	kfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6338,12 +6338,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 static int ath12k_release_htt_stats(struct inode *inode,
 				    struct file *file)
 {
-	struct ath12k *ar = inode->i_private;
-
-	wiphy_lock(ath12k_ar_to_hw(ar)->wiphy);
 	kfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
 	return 0;
 }
-- 
2.53.0

