Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028831;
	b=CsXL2nMqjAM56ruVzA6FaCRdV/0IK4QEbnf2txurheiHLH4KB8a1z8MD7jb0gD4wLAMA
	 R+dvv53BUb76QTI2gmx2FGKaD5lt4aT1R8+8SpPYmTWbhOt+M1iHRt+S2PayJS5ON0hw7
	 NIbjxl//3KaUssW0yOka0uDr5LO5bWrlTxvtFUb0oezkyzfD9zMy3JL8376VoL0WaKi6I
	 NGTxhiTwOX/Vhq6BiZtrNjYnuRbFBWsd/2F3wQRF2fMI5nyFPZIuSthKOb/IGrfgqOL0S
	 djYrhGBg03c6K6zC/sKqfsVmNN4lniqHWm0zEQ7Ak+Rvlx8/SfqazKkLOvP93fBQ/Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
	b=uG19qhJvdfxAf7+E6ta9BA17+dNScsO3k3lJ2baMN0L401JPex91THR4hsOl4MOmb4xz
	 T7DqgkWxHkilCYlg7XqID5uiwBw8TrBPOyryinavk8KkutBlHXKYCeLRsyXXJ9b064AY1
	 sQO2yufaU/7YugQN7NlrylTOHOcNCtVQ3zIIDfv++8uVVIPPAXa/BR6VKuUIk75ViM++s
	 KQ05a0ftCEfUEgwQDp+rgFvxFDXIwYZp/hjTPfM+9HExCHi7zW2gHvK6b+GKl/K/NgHtR
	 s7LHEYxpZAg+HZBdacgCFNQ8/laaCxyI4Jd5dR0OLWm/aYXMoblDcEyq5idAyAGH34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EL3kelVJ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF1C606A6A9
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF1C606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EL3kelVJ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56ac34384bso301739966b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028829; x=1798633629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=EL3kelVJbWU94ht/0qhtGYmXDd8t/FOmLuzjReE/EHI0N/CB5bBRSF1kJ8aihFV0YU
         z0YgzF/VCuIJB4CWNg3aPkRLmKuZDYG8DJy+as3F3YKs2gNlgAuMaOKmWAWyZDvnrA3u
         QWaEFKsneevdxMxcA4EmRwcx80R6+gKO1Q7VFiduyhtdU4uAKt3rNIecsHw/9JBBbdg7
         J8FDr73zTbzVAPGCGv7TYCib7j7GbevVO0fx4GMLxhGn1Zqb972lbhhULTHNI2mviyLG
         KhlONIdKV0xYJLScWObzS9IHpc1hT9NeM/D1DPXr8wnkNC7cKagdgJP1/CoUgussz6Ep
         ODMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028829; x=1798633629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=BWnLCZMzUioP+deQXcNrzO7olD6ye1RrUAV6dFZL0/aIPVPK9qerABq7YbZ8MUM8GQ
         qp1rl5srMh/ZnCB1Dsf6G4jUHc4qDC2nKBwr0scUr1NOP9JPlI6c5AEmEH2VQwtrVE/v
         qE5Pn+4J91Ml/IuUiTBvuKtbU89DZLYH/5Lk70hl7ij86yYXzEB+HubdFmxWJI0xNFRQ
         lR8ddV6j6zdzgnnEHh6s6TSYJLuTQC5GNyM6nkVrZ3E+oZ6ozrzWN20Zb8CsvEm8dv+b
         AY8uPtcx1oTv/hvW41QFluIpaXNyz77dPhjORJJA/abk+Bn3TiA8BDPFNLdZKeHZle0H
         zHUg==
X-Forwarded-Encrypted: i=1; AL+hErEoMRGsgafTkPJutcL6QC+50Ga5awCO6D3ZVpgRECAxmFeHrV8VqOt/fFPotgtSoIGgO2khItmUTwJoZn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsT5Vr0iZij6kMxwwBWwqIZfjXVmMuf+YhBitwoI8pYukGHxZf
	AX5c3dkugN31PD490AzMkAmAJ1gBnQS12j60D/EuKRSPk42S+sy7QX5JaaoIFVz2oQ==
X-Gm-Gg: AZFdTZdgF9F9LF/HBHFVOyyWSm6cogZ9fQkeJCJWF5K7PhHi8IGIWzjtKPtw7bI6XLF
	eZxpBOI3tSMJcFhBA2nnV9Fz3AunT5/o7RnlPYoNAnyM4XVGuGnBYxGqKHWndI+3E5LoVT9sQmS
	nBteDy2z5PYD71pO8dp1gY8f1fz1os3O7TjpxUgDfJHXU7WsEBXyq2r5TB350GKrRkGVFJv/uat
	H6hMx5aAvTC4sGgZaW7Fx+sDd6uC7hTLj/+5LPWbyi4NagCnB1S/8ujsTW+xmqaT4moCqrpSgRs
	dx5MTFI0+3Qm8EAPEgcDGkXOiQ0MUxNriAIOSkTbATBX5xjYNdjsjIPSkc/Tk1Pu5asMRePzkNf
	bfu+vqPVhdkSPojqhLMDzw7+Lx6VN1GZNFyJRLFfvM7qoo18bt+EK27u9fg7UpsuskB50TBNHGI
	rQFFfiJ4I5QayYE9cH/ri9tlarC/D5ZwzUD8UlSkSk/yVLg9i7vpJzSvnoMRHBQXv8njGSIsKxc
	0AM/aD8IP/Fu1LEvteTIiNk6LqyNOjkeMpYcqpG6pARSPCBoMMsL4O1a0HW4B3BCYnbDOrBxpyQ
	8d9pIT/SPmvYM+vL02zIQQOX5B9si26qC10fLcmIgaAeEWYHgL5wMgQMdi7b26wrpGT0rhwF6mL
	8eaHROLtFpaw3syucf/1/TMlHCthgEK+vWKj5t6d/gDf17yQ6/15Dd4OtKxuNzEpvs/uphLtdGu
	z8XrCz3B+qioNT0Tp/fbvsDO/XE/9yYI8qyDPx+LNJcIGBkSxNTk557M/wUTuzMUpvRfdPYwoHm
	FR6Gxc6wtfUfBzlb+KcaUasaQJEbkDF+IVGMWONN4ZnxeXc0hC5MR2s+E9edKVx77xqHPsd0UuK
	BStjnbIlTFpxzOP7eEbreE4m0aG3HHlo0fte8ljmXMsH+ilWF9bZpneU
X-Received: by 2002:a17:907:3e9a:b0:c52:53ea:2383 with SMTP id a640c23a62f3a-c59ea9300femr383111266b.42.1798028829108;
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:08 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 04/12] wifi: ath12k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:26:54 +0100
Message-ID: <476f016b49d6f101ce71b5b609430859fac9a800.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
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

