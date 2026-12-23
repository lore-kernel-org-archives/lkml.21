Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028500;
	b=eM+//6URnH4Yj6rmHqQAXre5O0Xof1vydxKKSBjMUy/obiHVzNkThCSRG+OQEz3Yna0p
	 ULCzfsBBrYLd+2yfgCRwCMslofi2OGp2i7HFCIth927DeixWtwgXW8kuNGqAQX7YOvbUA
	 BCVRpY4pg1g027OwEpXNlub+XNjIkaGxNeTTkiLivzpgf8Gsnw+dT4Ri50rJC2gf/+XaH
	 oeVqrqhuoMs8VOpUOgG8vBrmYbxkU1SO+hprWGJvo/FCGlvW3DmNuTy96foMXdfvc0/Hf
	 ZHyCG+/RfUin/5uh+AZPs/v/v1BsqJB3tEbE7oGnkHrCZpvVHmXYc9JluyYJTiPH7Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=;
	b=S/e7tZJifR83BcLjVBYYt3aLL66C4TPODsSsrQm8SsRIHRuId+YG82C+zVYFq3QoC1l0
	 Urr6yPrlgYdmeidKdAX8FS8McYj8SveF2nvG6JkI1UV/1Ffcmz0rVAuMZlAeNmTVMRmjy
	 BqO+gA2kEQnahRFzR4fB+mCk8zqruZgQ1soJ0J6bV9Gn4Bv8Eu3gkW3r0Hhw2s2tiLx6p
	 72SBYTLISMe9C10AQAkRd5uagJTpNKIMlvG3WDX1AKIeM5w4IpLjTWtokacBUQCBFmomL
	 jn4oOzTtX9ijR8ItOj7QdzXlsUvEvtbdWVomSu8/RB6zZmYa2cW8LcaDENw3o1Tk3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=exodbIYS;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA0F60A262E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA0F60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=exodbIYS
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f8a10782so130657466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028498; x=1798633298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=;
        b=exodbIYS4vVH4qrbBagr/I6PhKrcWAzjBiWASObqr8ovbOIzBt5Yr8k5GVhCUx820B
         2s1V31mNhwGUa3YoICUlLqS99zr97kRWaW6VbLAyPM/qGQQHTCOOwkcswW4I5Rul6xqt
         PbEbdpzM9Grzd5o9iCCOAvtjsU+oCEbGei+AW/kpNpbDehyK9TYB3NXgFdyJkNWUBtLQ
         qdquohTtj8t9P8kDYCnkB+mDA2iAuySL3UF6CAVTFZt9FPybiFOi04kcv8qXpQeY8T4f
         51Mz9Wwlr1KmnJroirc51ZVka9wSIceOtX3V0OzWImAFRZ1I+eCWHomep59lUld2zAP/
         FPGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028498; x=1798633298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=;
        b=ctMLBR+oRBfToS2UVGcPMEW7aXxzInGmtiVAu5GKEzKi2uJANZwifsaaWQL9363f7g
         j6JHUoidepPU/jwlBBVc19GTAsudIS8h+GM61hOGJs3xT++NDL9qbkx/dwp/KE7EEUW/
         7cLiMVE0V+YunSDW8++6ZKP+RWRIsyecqjg+zqzOVWBCxhE4AnUQ4TFRzZeOpt76oTwX
         NAix8L/QAV7H43EbhWn3vmXJR+1K0O5JUF2osmHubD1sQlekA79EK5F7freDq9t64oE8
         R2ugFQ5Vp/N4iBV20IJ4SFUiTVDSviPT0FpsM08bHSOYATS4+R9bEBWBjhAFj16LIDV9
         PeSg==
X-Forwarded-Encrypted: i=1; AL+hErFO1dHoYjMgJoAhV4leAsXZfUVb4j6e5QeJUefbqraxAidp85QNmw1b20tdue89COs3Z57R4CjhyAnAHyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4KTCOAH/2W/C6J6tRqmpp+xDClinKWDsOzwFxnfdjMJVOY57d
	CGNyUVUfrMeilO6B940TmLaP+2b+hxTgcK7Jimb6MBRq0tJv7g5FYyXjU7uKcTqVGERNZK3VAq1
	5bZFr6jdL
X-Gm-Gg: AZFdTZeQvLXotE1LNH7ABthXFNq6Apm8RiyIkz3tccK1DUePqs6RkIEf/0G/Uiyonop
	AT5ceKhtkN0eELiuQxVZfD2yYwBUnYyiPCyk7XSgzNIEio34cr+B1sQzAja4TE58l+V+IeCk0cN
	7fH8mLx9LIOmU650XvrnCJbiOHACYS0xyAWmuuCO7hBkBw4LnqZaGP8hmUTudba7crA/NBMJdx/
	EOxKp4gsFP5U+UhUtgezmUGOJ4brzTQVsEt7U5hNS4FsxoMtF3KDazxpe/QLTaiF2sRWjftv31v
	iIegAxISlpFo4ubieEv+GF0TjYTkLE1m4u0JgILfJHgLhX23KUv3PLZcRKN/+k1d9j2IwDFko8M
	k6MbsdiFHs+BOrYa6z7jYul9jrTdnKs9LD8GFHPpDdKJLEzAWTe4/cZdycnNwhIe/SNBXYaKKKf
	qFY4srNAvmqVQnSCYiXrFuX9MUmhGHYOBZD2uprEUKj6JZVD4fwz3BGb8N20Nsp+hdPbUeTRA3B
	5ISGfMglvOlUzNIdQHMQmH/n6Brqon1HQYTxFvALfexImbuaYqHNuWD2YTK9D5ZVIME3ZzSps0/
	fKGdKojfjBSXKYaNIFhCletvwMYq5om7MEUQpV9Q1y6p7gficRtSINnjKz+Y2+JW5qcM+DBbzjG
	95Qg3Q5hLny3WJCQvIBdCFLH5rNtBpA3OtmcTcl0VcXfcJO+I19CuTIJaczDpCr24+aXgWjWcJ+
	R+Q+rNTTNpZwanpTtbfxSb9Rl1Xw6PQl2j5idamjMF8oURZf7JqmuJxQRbOWvi5NRHZ9VQvriwm
	1EQ68xR693oM0rH+S1GTZfXLnQn5u456a4tlcgwc3NnD/ChmUQYtZDRYjP2ZahuDY2gpp+9RO1j
	lPy0hxjl8vOosbNgusYPvdm5HU1C0h0Buw==
X-Received: by 2002:a17:907:e1cc:10b0:c59:eebb:e717 with SMTP id a640c23a62f3a-c59eebbe912mr229331566b.0.1798028498402;
        Wed, 23 Dec 2026 04:21:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 11/11] wifi: ath11k: show a monitor the frames of the firmware
Date: Wed, 23 Dec 2026 13:21:26 +0100
Message-ID: <a51355e891b7f68dea800cf909611d04c9b47706.1798009677.git.julius@bairaktaris.de>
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

A monitor on an access point sees the frames that mac80211 sends, but
not those the firmware builds and sends by itself, such as beacons. A
capture taken on the access point has no beacons of its own networks.

The firmware can hand out a copy of such a frame as a TLV of the PPDU
statistics. Ask for it while a monitor is up and report the frame to
mac80211 as sent. The frames that mac80211 sends do not come this way,
so none shows up twice.

The TLV has neither the rate nor the outcome, so the radiotap header has
no rate and no failure flag. Control frames and beacons follow the filter
flags. A monitor with the skip_tx flag gets nothing of this, as for any
other frame that is sent.

The set of TLVs now depends on both the monitor and the packet log.
Compute it in one place.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.c | 24 +++-----
 drivers/net/wireless/ath/ath11k/dp.h      |  8 +++
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 70 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 16 +++++-
 drivers/net/wireless/ath/ath11k/dp_tx.h   |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c     | 13 ++++-
 6 files changed, 112 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 78259c0913d60..d0cab2745f103 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -956,26 +956,16 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	if (mode == ATH11K_PKTLOG_MODE_LITE) {
-		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-							  HTT_PPDU_STATS_TAG_PKTLOG);
-		if (ret) {
-			ath11k_err(ar->ab, "failed to enable pktlog lite: %d\n", ret);
-			goto out;
-		}
-	} else if (mode != ATH11K_PKTLOG_MODE_FULL) {
-		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-							  HTT_PPDU_STATS_TAG_DEFAULT);
-		if (ret) {
-			ath11k_err(ar->ab, "failed to send htt ppdu stats req: %d\n",
-				   ret);
-			goto out;
-		}
-	}
-
 	old_mode = ar->debug.pktlog_mode;
 	ar->debug.pktlog_mode = mode;
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret) {
+		ath11k_err(ab, "failed to send htt ppdu stats req: %d\n", ret);
+		ar->debug.pktlog_mode = old_mode;
+		goto out;
+	}
+
 	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 	if (ret) {
 		ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index aced5ad0f4dd2..b597b20ae0290 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -1351,6 +1351,14 @@ struct htt_ppdu_stats_usr_cmpltn_cmn {
 
 #define HTT_PPDU_STATS_NON_QOS_TID	16
 
+#define HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_FRAME_LEN	GENMASK(15, 0)
+
+struct htt_ppdu_stats_tx_mgmtctrl_payload {
+	__le32 info; /* %HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_ */
+	__le32 reserved[2];
+	u8 frame[];
+} __packed;
+
 struct htt_ppdu_stats_usr_cmpltn_ack_ba_status {
 	u32 ppdu_id;
 	u16 sw_peer_id;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 4211b6272fadf..745c167e9cd84 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1556,6 +1556,72 @@ struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 	return ppdu_info;
 }
 
+static bool ath11k_dp_mon_tx_wanted(struct ath11k *ar, __le16 fc)
+{
+	unsigned int flags = READ_ONCE(ar->filter_flags);
+
+	if (ieee80211_is_ctl(fc))
+		return flags & FIF_CONTROL;
+
+	if (ieee80211_is_beacon(fc) || ieee80211_is_probe_resp(fc))
+		return flags & FIF_BCN_PRBRESP_PROMISC;
+
+	return ieee80211_is_mgmt(fc);
+}
+
+/* Give a monitor a frame that the firmware built and sent by itself. */
+static int ath11k_dp_mon_tx_deliver(struct ath11k_base *ab, u16 tag, u16 len,
+				    const void *ptr, void *data)
+{
+	const struct htt_ppdu_stats_tx_mgmtctrl_payload *payload = ptr;
+	const struct ieee80211_hdr *hdr;
+	struct ieee80211_tx_status status = {};
+	struct ath11k *ar = data;
+	struct sk_buff *skb;
+	u32 frame_len;
+
+	if (tag != HTT_PPDU_STATS_TAG_TX_MGMTCTRL_PAYLOAD)
+		return 0;
+
+	if (len < sizeof(*payload))
+		goto err_len;
+
+	frame_len = le32_get_bits(payload->info,
+				  HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_FRAME_LEN);
+	hdr = (const struct ieee80211_hdr *)payload->frame;
+	if (frame_len > len - sizeof(*payload) ||
+	    frame_len < sizeof(hdr->frame_control) ||
+	    frame_len < ieee80211_hdrlen(hdr->frame_control))
+		goto err_len;
+
+	if (!ath11k_dp_mon_tx_wanted(ar, hdr->frame_control))
+		return 0;
+
+	skb = dev_alloc_skb(IEEE80211_TX_STATUS_HEADROOM + frame_len);
+	if (!skb)
+		return -ENOMEM;
+
+	skb_reserve(skb, IEEE80211_TX_STATUS_HEADROOM);
+	skb_put_data(skb, payload->frame, frame_len);
+
+	status.skb = skb;
+	status.info = IEEE80211_SKB_CB(skb);
+	status.info->status.rates[0].idx = -1;
+
+	/* The outcome is not known. Without the flag mac80211 would report a
+	 * failure.
+	 */
+	status.info->flags = IEEE80211_TX_STAT_ACK;
+
+	ieee80211_tx_status_ext(ar->hw, &status);
+
+	return 0;
+
+err_len:
+	ath11k_warn(ab, "invalid len %u for the tag 0x%x\n", len, tag);
+	return -EINVAL;
+}
+
 static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 				      struct sk_buff *skb)
 {
@@ -1581,6 +1647,10 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
 		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
 
+	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
+		ath11k_dp_htt_tlv_iter(ab, msg->data, len,
+				       ath11k_dp_mon_tx_deliver, ar);
+
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
 	if (!ppdu_info) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 13e4c117db680..8c43fe9af689c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1033,7 +1033,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab)
 	return 0;
 }
 
-int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
+static int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_dp *dp = &ab->dp;
@@ -1068,6 +1068,20 @@ int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
 	return 0;
 }
 
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar)
+{
+	u32 mask = HTT_PPDU_STATS_TAG_DEFAULT;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
+		mask = HTT_PPDU_STATS_TAG_PKTLOG;
+	else if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
+		mask |= BIT(HTT_PPDU_STATS_TAG_TX_MGMTCTRL_PAYLOAD);
+
+	return ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar, mask);
+}
+
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
 				     int mac_id, enum hal_ring_type ring_type,
 				     int rx_buf_size,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 332f2451da288..16691d6ce3625 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -28,7 +28,7 @@ int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      void (*func)(struct ath11k_dp *, void *,
 					   enum hal_reo_cmd_status));
 
-int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask);
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar);
 int
 ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 22d17114d4c7e..72b4c4686c13e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1192,6 +1192,11 @@ static int ath11k_mac_monitor_start(struct ath11k *ar,
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to request the frames of the firmware for the monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor started\n");
 
 	return 0;
@@ -1222,6 +1227,11 @@ static int ath11k_mac_monitor_stop(struct ath11k *ar)
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to stop the frames of the firmware for the monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor stopped ret %d\n", ret);
 
 	return 0;
@@ -6662,8 +6672,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		goto err;
 	}
 
-	ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-						  HTT_PPDU_STATS_TAG_DEFAULT);
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
 	if (ret) {
 		ath11k_err(ab, "failed to req ppdu stats: %d\n", ret);
 		goto err;
-- 
2.53.0

