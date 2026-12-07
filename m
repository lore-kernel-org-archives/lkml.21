Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628480;
	b=ZfndT9ekqn2XiDR1dHNWYQhR8oZaGc3vH4ygSO/xQoO65NrsRzztNuGujRNCX2nLi9iR
	 YtL7ABoAgBuaat+IMqaYeDxgZoesUQURnXCHNw/R572ugp+R/L3NYI0DMDXSD0VuIWHCM
	 ZiqjpQvkI74ioDAxrUvH+nIVy2Z0Muuc2Fq4DSzHiTvncXCAoKeB0CNShUbpUOKChTREh
	 9+UFQZieAapQNJGOS3TRt0HU92jGWJXE0S6TwprEkyf+PcQ8IE/tgJ8Fo75GR+VyJ57k2
	 JpHDGg6phhvvNEYBKogpuPYKXMZXS3Ct+LvQ7Y08t/NB4FNpB0K7gU+aK/F5qmyDNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5WJe1/nvLbygr4xGVYFaPZwDBcsodCqFQiyFkqLeuXI=;
	b=csaGz/9P6T9YiqvL52Zp72vEWXGQQe9qGarefHS6P2ADspje5wiaYka4jr/sOWIU5mgi
	 bGjIhwPDwVXOcoQaD/um2ngGgZFptApVYezSly0PI1iHvPHXuQgvtvRQJCMfR5h0YIWj9
	 1MHwJk7xp6xUA+gU/Fazzyt7x+TZ5gPeVO+anJHT/J973ZoQ0TBZUtQODZN6iJSRBUcP6
	 UKAMy48lBIJbhQPyA1B3CmOvbnne0xS/bZbrp4QycpjM6G1DZYGYEDp+vFgq62kRnWb8Z
	 UdlDTsvg/g2V5gL2rZgx2CsPjZq2pCgDeDUECimy1f1l84ytNYrep8r/zdsBZEDxGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IC7dcMaE;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888FC606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888FC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IC7dcMaE
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5255770bf8so515763866b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628479; x=1797233279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WJe1/nvLbygr4xGVYFaPZwDBcsodCqFQiyFkqLeuXI=;
        b=IC7dcMaEUNQmV0wLYuio7GQ9yqrJ1VCzNILaAheHdLt2gKymQ+NMiwEXZtKdrDikop
         om08/B2xhC0zzhCPPoxKhRUpc12WwkCIaZbsuJMSysxvAO7t4fArnzbf9NiJuax2pzF8
         +nsiwVrF9mjx47HPWvC8D7XHfbQ+ranzG8RDBkj5C/gyXtxKkfAR69eVGrWgKn2pUxqU
         BxUNNuw4rQ6irRl06RwwoixWDI9tGKNiN84Az8A/ZTDz46+c5y7IWQwTCovwB5SsXrjm
         S54cwsY2wwlNz72E1z3H9GJEhite/p2dpBMHfAsIbu2fva2sF8uOEfRLtykvkWSAe8p9
         uS7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628479; x=1797233279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WJe1/nvLbygr4xGVYFaPZwDBcsodCqFQiyFkqLeuXI=;
        b=iTqvrIkjxEg4F+UOMBRPM6qXqDIyF38+b+bqgVg8KrkuTDeSN+O4azFiOLvLzuCj/L
         uS770BiVEFe7AHv2NL3nRiNicPBK0b/BmN8c2scjVBbPBg3XA5CJxU90rlmcjcDBDGJ6
         a8g10TEHwIxbC32OFaSfEmZf+uU/+3H0N6sSjY0lCmeryYeIveJVnp5cTpmGUVAIq9sg
         GWVvfAnxRa92mL/8mnnmHPJ++poPNyPTeYrRRbuCA7/i268WBGmlO6BQakyFGahVLKAG
         xKWImDiMlv5KxP27mEUSTF1OdGx+m5pHuuy912+947DFaQtWjHoQ78+7zH5MBQYnOosz
         y6FA==
X-Forwarded-Encrypted: i=1; AL+hErEgPAHWzOwfRJRQjO6vjU/lQP4VbeHjTj1aR9p+pf+RYGLyQtKClVHcJ8YsN+sTc53XLnnsrWFag8hnTsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9agI5Nd2t3Rq0M+3DVgnHTjQAYwjSYYy1Bz0AJlson7f3/wayI
	FlZOU6K6SvYzZ8K7GAVreMoX2BL35P1HLue5Gpdz93DJ8y7ev1UZr4CECrzF2/Hvew==
X-Gm-Gg: AZFdTZeeIB5p/EFkDl3GNvrz8wrvQlqNmpz8S/sLKTwAdnULyzOTvC39W3vB0Ppr9Xw
	SvlanZew/M0lU9PGa03liF68bYeeuOWdoaH4KeT3A72z+uayVyRiHXBzCU+1ADcG3ORqyP33etn
	RyJz/yah0D3BDDAVNZhpfHCGV3nCGZHfrqnAaNUcW6gx3AHwIDkjzYU9emIUyl2CgFlx6GUKaEN
	c3P5lRG2r4axmnVWxCj2SeISa6i3bS0MePpjaaBkf63BbVDslkg4fp/NeVJl8Aal/gGmlZ0/rXn
	A/JxsvpQSH4ZhjemN5UBz8fhzVXdh/HDK0yVo4AFgSMTehXjXKsv1E4a8Awy5WzU/vJ95DWiI3K
	5eN0JXaHGYU2OAxV8BEry6VUrfK8B4YXlcsXBo5MAhLHlL4QmSg4hDk8MstardW1yJZ/ctFnpH1
	m51eG35EOMEvdHS435mdj+cvCERdHVcPmbFomQL54+ZLxStwHPImvCewiaLb6r1j1vgGFuRBDLS
	5WdTC95tP8nGnPynF49T9z951hqOq7PJ6Wo74/mjRWoFhsKq/5VaIn9wB4od5OPd9uOgli2y6rw
	K2JLABdTTMjqMmabOSTIlUnf+57cM8nDh3mRFTsGDhGvY1d4JIpSrhlDN1PVNxxWVF73aysvzVg
	cnrVICU2omPpxApoEsupuyve353Wt8aa79IttRmCIDWOlNYOD7v1LMP3vUJd40O88XXOt4auEnC
	pUKKd9xjkn6uuovMrWt7E+jKzoetG0+T6wah2Fq5QGK8ktce1CnCTbpPGfjoo02raXu32VM719f
	Vqyx7g/FEUOaNZ7ewHm7smYZgJUNkODjw5uz+qlzfVPR+psH2LXqZjdkSdOBlYbYhSi4NewyTyD
	+66IAlh98KYJFIUmtX5Y6Foui2y/4O2juKajm5xt9rs=
X-Received: by 2002:a17:907:9306:b0:c2e:62af:b6fe with SMTP id a640c23a62f3a-c52621c01b9mr655967266b.8.1796628478980;
        Sun, 06 Dec 2026 23:27:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 03/10] wifi: ath11k: request only the PPDU stats TLVs it reads
Date: Mon,  7 Dec 2026 08:27:44 +0100
Message-ID: <20261207072751.1536114-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

The driver asks the firmware for eight PPDU stats TLVs on every PPDU, but
ath11k_htt_tlv_ppdu_stats_parse() keeps four of them: the common TLV (PPDU
airtime), the user rate TLV (rate, NSS and bandwidth of each user, which
the station rate and the airtime accounting use), the user completion
common TLV (MPDUs tried and succeeded) and the ack/BA status TLV (acked
bytes and MSDUs, TID). The user common, scheduler command status, flush
and user array TLVs are parsed by nothing, yet the firmware builds them
and the host walks them for every PPDU of every station.

Request the four the driver reads. The full pktlog, the extended TX
statistics and the monitor interface keep the default set and the lite
pktlog its own set, as before, so the mask is recomputed when any of them
is switched on or off.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/debugfs.c | 15 ++++++++--
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 +++++++
 drivers/net/wireless/ath/ath11k/dp.h      |  9 ++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 34 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.h   |  1 +
 drivers/net/wireless/ath/ath11k/mac.c     | 13 +++++++--
 6 files changed, 77 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..b936101d6fa51 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -460,7 +460,9 @@ static ssize_t ath11k_write_enable_extd_tx_stats(struct file *file,
 	}
 
 	ar->debug.extd_tx_stats = filter;
-	ret = count;
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (!ret)
+		ret = count;
 
 out:
 	mutex_unlock(&ar->conf_mutex);
@@ -1010,6 +1012,13 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 			HTT_RX_FILTER_TLV_FLAGS_MPDU_START)
 
 	if (mode == ATH11K_PKTLOG_MODE_FULL) {
+		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
+							  HTT_PPDU_STATS_TAG_DEFAULT);
+		if (ret) {
+			ath11k_err(ar->ab, "failed to enable pktlog full: %d\n", ret);
+			goto out;
+		}
+
 		rx_filter = HTT_RX_FILTER_TLV_LITE_MODE |
 			    HTT_RX_FILTER_TLV_FLAGS_MSDU_START |
 			    HTT_RX_FILTER_TLV_FLAGS_MSDU_END |
@@ -1032,8 +1041,8 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		tlv_filter = ath11k_mac_mon_status_filter_default;
 		rx_filter = tlv_filter.rx_filter;
 
-		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-							  HTT_PPDU_STATS_TAG_DEFAULT);
+		ar->debug.pktlog_mode = mode;
+		ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
 		if (ret) {
 			ath11k_err(ar->ab, "failed to send htt ppdu stats req: %d\n",
 				   ret);
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..4bec01a85eae2 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -279,6 +279,11 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return (ar->debug.pktlog_mode == ATH11K_PKTLOG_MODE_LITE);
 }
 
+static inline bool ath11k_debugfs_is_pktlog_enabled(struct ath11k *ar)
+{
+	return ar->debug.pktlog_mode;
+}
+
 static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return (!ar->debug.pktlog_peer_valid && ar->debug.pktlog_mode);
@@ -364,6 +369,11 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return false;
 }
 
+static inline bool ath11k_debugfs_is_pktlog_enabled(struct ath11k *ar)
+{
+	return false;
+}
+
 static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return false;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index e6e05eb256923..5e973c337cb2f 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -595,6 +595,15 @@ enum htt_ppdu_stats_tag_type {
 				   | BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_FLUSH) \
 				   | BIT(HTT_PPDU_STATS_TAG_USR_COMMON_ARRAY))
 
+/*
+ * The TLVs ath11k_htt_tlv_ppdu_stats_parse() keeps: the PPDU airtime, the
+ * rate of each user, the retry counts and the acked bytes.
+ */
+#define HTT_PPDU_STATS_TAG_USED (BIT(HTT_PPDU_STATS_TAG_COMMON) \
+				| BIT(HTT_PPDU_STATS_TAG_USR_RATE) \
+				| BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON) \
+				| BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_ACK_BA_STATUS))
+
 #define HTT_PPDU_STATS_TAG_PKTLOG  (BIT(HTT_PPDU_STATS_TAG_USR_MPDU_ENQ_BITMAP_64) | \
 				    BIT(HTT_PPDU_STATS_TAG_USR_MPDU_ENQ_BITMAP_256) | \
 				    BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_BA_BITMAP_64) | \
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..9e21c7c3dba29 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1033,6 +1033,40 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab)
 	return 0;
 }
 
+/*
+ * The TLVs the driver does not parse (user common, scheduler command status,
+ * flush, user array) go only to pktlog and the trace point. The pktlog lite
+ * mode asks for its own set, and the full pktlog, the monitor and the
+ * extended statistics debugfs file keep the whole default set.
+ */
+static u32 ath11k_dp_tx_htt_ppdu_stats_mask(struct ath11k *ar)
+{
+	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
+		return HTT_PPDU_STATS_TAG_PKTLOG;
+
+	if (ath11k_debugfs_is_extd_tx_stats_enabled(ar) ||
+	    ath11k_debugfs_is_pktlog_enabled(ar) ||
+	    test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
+		return HTT_PPDU_STATS_TAG_DEFAULT;
+
+	return HTT_PPDU_STATS_TAG_USED;
+}
+
+/**
+ * ath11k_dp_tx_htt_ppdu_stats_update() - request the PPDU stats TLVs in use
+ * @ar: the radio, whose conf_mutex the caller holds
+ *
+ * Asks the firmware for the PPDU stats TLVs that the driver and the enabled
+ * debug features read, and only those.
+ *
+ * Return: 0 on success, or the error of the HTT request.
+ */
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar)
+{
+	return ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
+						   ath11k_dp_tx_htt_ppdu_stats_mask(ar));
+}
+
 int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
 {
 	struct ath11k_base *ab = ar->ab;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..934c9ab6acf57 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -29,6 +29,7 @@ int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 					   enum hal_reo_cmd_status));
 
 int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask);
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar);
 int
 ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..d0aa4e593dbfc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1195,6 +1195,11 @@ static int ath11k_mac_monitor_start(struct ath11k *ar)
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to req ppdu stats for monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor started\n");
 
 	return 0;
@@ -1225,6 +1230,11 @@ static int ath11k_mac_monitor_stop(struct ath11k *ar)
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to req ppdu stats for monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor stopped ret %d\n", ret);
 
 	return 0;
@@ -6694,8 +6704,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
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

