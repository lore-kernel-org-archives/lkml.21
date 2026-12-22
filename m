Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977747;
	b=Pio9jPpiaBLyWgMdnepPIVuPTwL6cydi3zJlnBfOmQjrhN+u/7R1eZ6wAck3kbuoju8z
	 9cjGm3pGchzXm3QB5+0IB9RPGkIU5igzE0CVElpdgivpbLxhSW5emvVN6jXXmnOCn/71G
	 3wRXa1Zj8ciHro1tIf6vAMggNUod9Am3Ct1895GxK5qBwT6/ayaV19so1wbTZUPQZF5xY
	 sA56zy+fqXo4kXODpA46LUwL3FuSD2Z93COUe784hT15W7RYoLz9/6u+TlfkMEXhGZzpS
	 tD2I0rSkfYL9hEWOwU9RpQ5LNh3TcfnjnyoIOmrTU/H/MSxqIFrTXafWq5hRN9Ty2Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
	b=jMAovGZ++PZjXxqVyJ7xWpdU8DsavXrSze6wGk2emiRQPCiKp4OEpg8wghodLHLwc80e
	 jfSVk957lfeG+I+fXiUrQhNRNFIpV7R+QJXF3O5yQJraKWS9KkGS5Jv3NEPY7+OZ+zb2J
	 R+Ujzol8bPTwRxSORKA7lm13RMLP2X20d3NyIgZroguZym1jWSsZu6/xelv64zChPekrN
	 NlwbBAIuVtHuRaLJD7Mjb6XXp4Sk7AIWeQr9oCFlrTQv5bYlnevcIa9pc7OI5o8c+cnT+
	 WKvlgm5zNQErVNfNn7XHBH+Pk9iBhqT6Zr1nUuSQr+RvR+pj246r+/MBkfGJ+pHNpOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ApYkRSBj;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10F560A2623
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10F560A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ApYkRSBj
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56ac34384bso219279166b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977745; x=1798582545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=ApYkRSBjO2n53JrsGlJwJprV5hXOu8czPTrw7ZEYjxz+4gqNoPvXwar805e5pF7C/7
         nFqs23dDhnHcwvGIeHGxNgJUsJGQ2YkRKCWyoAHDGwgp1XDLJ3MuvEYvUvaDJj/kyfV2
         shD8FJf0mWdRbr1f1kLVSWtccNwbsKBMpdLlD/voCjwFGbjggiBVjY1SCLDVYIz5kKk8
         7kmQ3IBsgYhEUK8uzdofxHOe7TG4xYG73W+CF/PL6/m1PxuO/tlKBa2+4GzO2mENfONK
         yhG6/o6YfNUWrYkPO558B+TaR96V5EujG+mJh3p9pgV2YelZ7O3/5Mibpos8sM+I5A27
         Wxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977745; x=1798582545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=XX5VcYhcKqj1LI3XznWVIiE3uaT3ZzMdwQa1wvs0cDTvyZ1YrJ89eWTTnjQkAtOjs6
         UXKBOfEp8w0lR2cfCS48ebzua2iJz72ch+h333sZqTdyOeG63Gunz3c9AWxVbBJTjxhq
         907+SWSJV1ZB8ENmlvoMwIbuI2gBuK0u+/k1PEBrA5U9QNWDlweVHzLfRTnvHGIexqgT
         A5y6Brbe5fRQYIqYXUJeiCQXH4aBESc6FnzEh5YxgtTvFNkgW0PbsGGXUuPiJsmNBjv3
         11V46Fq+/zIVzLHcyP0cmwtYJ9m6ETCvp1vKhoARPeSm5Y87vNnkSCPvgTUCF1YaTwHl
         fUUg==
X-Forwarded-Encrypted: i=1; AL+hErHq5019wr5LwLVvceaoUfy7EvZaY4pUaUgQdf/0l+FA2erMI5cdGQRB+yE3kPvQLj8dsNEndkn36/tYwm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnZf7C/oLglmWzAqd1BbtxN3VkJ+H+G392h8RTUhjadP5epL0P
	Ie+QatEeffyKU7vQMxRCy4xfIUrzspbbBa3TuP1DXEVHBQ8vVISqadx3dseBxg8M1Q==
X-Gm-Gg: AZFdTZe2UwbCww/K6835JNLwjiP//LprNjtVXijBbEzyvMKP+FPKwFmK26VEZqCX3tl
	HpkEa43CLFm1exoYBQgWtX7zEb7pO9hH3KKXMADAbvI9OMzJosrxgSXOuuFWgYQ8xPtBg/NHfbg
	c2SlKP6CpPE7PC+dk3yflHgIr3z+pEQT7/8ooEweDLGLam+JVT2Ax4Ulw6nW40OIepv7qfO8cyd
	fzjStLOnyo7WbYj23Dx0j63XV/H1eC6rD1GP4jw4Vaj1a13g80Hnn8YEBysQnlw+azKCLzC+FRh
	pr7En+4XufUvCeNRoZhOAO02LV4F4SIR3GRurw3jL9VpBltq/S8ySqEJxw7JtQ96e+nUa8T8fbn
	IQwAj5B3y+KSQZTvjSFkrD6HRDND1qYGC2Il9yL84lmg9XXzq0pCf9CM2VNXolJE53uUMM5R9/8
	7XjSRJ4ARHCoKR5IWYcsflYFL7cQTci56IQEqFO90/9Qz9p2edegZ7Ou4VR+Ulr2XX8j92+7Kkz
	DlhWnc3LEpi/gcGVBj30V0nKI28vcr1bCu4pmlwq9NI6N8qIQmm9rMMKnm5qhu0XtzCffbEB+bU
	sWTkry4l65+hW0EQqtsp8MezPi0i3sqVVXfHS+yUU3dyfBuvF52k0rkN/QY8QY9ipHtg2xPasLi
	46I/ph6ot+TvuNcUiZiUci7UPYHKHXjTtBTpAND1ETIdpwBtdjCCJZq2O+9qXuiKhHoJf0HIIFI
	3GG/UCIwVppGe8fZGKWjqlgze/QiPmDkCKiNaZBGQVIRxbfHKXjO+b1avOF1iSifeHOt0uf+7d8
	GNCsmlm3lrcQPjqyI8on/HokbQxgBI3iSd5K88NoPKpgtKL4Rq44QiSkOaEkFwyPijvLOaMF+qM
	EsiU/UjzS6r1+ycnzTFe6ojNHrgWXsc=
X-Received: by 2002:a17:907:728b:b0:c59:a638:7749 with SMTP id a640c23a62f3a-c59ea8256camr220672666b.31.1797977745056;
        Tue, 22 Dec 2026 14:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 6/6] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Tue, 22 Dec 2026 23:15:35 +0100
Message-ID: <20261222221535.3685834-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

ath12k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counts all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. The stack then sees the same priority for both
formats. A frame without QoS control has no TID, so add the QoS control
valid bit of MPDU_START to struct hal_rx_desc_data and leave such a
frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 8. Say in the message what the stack sees.

v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of a
  field in struct ieee80211_rx_status.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Skip the TID of a frame without QoS control. Found by an LLM review
  (Claude).

 drivers/net/wireless/ath/ath12k/dp_rx.c             | 4 ++++
 drivers/net/wireless/ath/ath12k/hal.h               | 1 +
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 8 ++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 9 +++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 9 +++++++++
 5 files changed, 31 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..3fe708be94e9a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1407,6 +1407,10 @@ void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struc
 	ath12k_dbg_dump(dp->ab, ATH12K_DBG_DP_RX, NULL, "dp rx msdu: ",
 			msdu->data, msdu->len);
 
+	/* the TID of a QoS Data frame, as ieee80211_parse_qos() sets it */
+	msdu->priority = rx_info->qos_ctrl_valid &&
+			 rx_info->tid < IEEE80211_NUM_UPS ? rx_info->tid : 0;
+
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..2926b960e3674 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -748,6 +748,7 @@ struct hal_rx_desc_data {
 	    is_mcbc:1,
 	    seq_ctl_valid:1,
 	    fc_valid:1,
+	    qos_ctrl_valid:1,
 	    is_to_ds:1,
 	    is_from_ds:1;
 	u16 msdu_len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..3f0dfeedcb31d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -260,6 +260,12 @@ static bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(struct hal_rx_desc *des
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(struct hal_rx_desc *desc)
 {
 	return le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
@@ -403,6 +409,8 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->seq_ctl_valid =
 				ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcc2072(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_qcc2072(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_qcc2072(ldesc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..060e5ea1f7fdf 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -722,6 +722,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcn9274_compact.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1024,6 +1031,8 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcn9274(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(rx_desc);
 	rx_desc_data->is_from_ds = ath12k_wifi7_hal_rx_h_from_ds_qcn9274(ldesc);
 	rx_desc_data->is_to_ds = ath12k_wifi7_hal_rx_h_to_ds_qcn9274(ldesc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(rx_desc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..3751bf8589bac 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -340,6 +340,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.wcn7850.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(struct hal_rx_desc *desc)
 {
@@ -620,6 +627,8 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_wcn7850(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_wcn7850(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_wcn7850(ldesc);
-- 
2.53.0

