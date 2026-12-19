Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639569;
	b=Y/2g3D7I3VdHw3UAyAvJtSQY5bVrRoPhp1k3zEJSycbGTzqmVeUFnuNEpJ2jLhJXzEJ2
	 PNsYmlMF0YBkLSKSRuuR3V+3Mfkg6IG9NWqiWCHxmLbSd/o6t1trhCF4LQv4Yj6SbcVRu
	 sEMRl+qm7YpJ4JhrPEZKqc/fAWq2kaQ2+hh6bRkjDk4yIqkIHZHXY+pftPSmBTE6dJebt
	 LqSRoj8hDqBzCLzUAvw9YHStwn4/A5gyp4RjnVTv0eRTzze07IrK9kZqPUapdkti5WHQG
	 gZ99UKy/A/iDiZROx/+9HTYG+IbznHl7qpuHWmrnxYianRs997ZYbFl7NAfRwQ9c5hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
	b=p2T1nC1+aTw/AwpxW39hI8Qt1mYGjStf+qKJPJHwQpftS0IcDSHW593syPUFO0bSHpKv
	 bjtoYmbwoYBNGWixffuTVbl9QEl8zwbG6p8B4LYkiW4/5HaOKrCWwE8W25cOErsbpeLPH
	 XrR7r00renERCbGBigbqmBomT7uL86HAhFV0iQE/B2JFig07D8vMGs7SCpq+kgQRJ8IWi
	 PjvYNeoN0XMRAb0GlD6kjhs/hrDMZSMEVJegZbgppRH5PKF7Ke11jLVl754CEboZD2EYo
	 qd5q0rJ25+L5TPHJT27sonT2/3B0hnMQUgZxrESUILFc90Y5bZuGo4WDckkaWagRUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="V/U18zn4";
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB5B606A337
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB5B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V/U18zn4
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3507834a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639567; x=1798244367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=V/U18zn4c8EEuqYjbKiVzyn06/yTu6HlcGwqBNWxlIEllPQtYqX8IIby7x4K0Zdok1
         UH2YqDDS3AZxtbELj7B56IpgUVZRl3qLlxH8bNiqL8cWuaI6hTXjTxaHgZKWEYRMZ1d7
         Ka4hE+t5/CcIqHCn3bzyGguBS0tX/WUbGLvPQWYb+ft+0t24tL8wevVbQm1K1ONLnID5
         R7JL5dkdMEX75/1T5/bhzjR+FCnkPPuThNE8oSPo0gs5w0/gqLafLk1H+M95s463X8wv
         gwmAUBvUPoZq3xEru4uhJpDrhDBMcXCLmINl/NAAORwjOjz2m4ybwp+HmJh9erF/ZkY5
         F6/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639567; x=1798244367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=gTlVzBzRwsd3klPlpm99X73pB7VtbP9REJkr/TuwcC57OtiBkhdYBAAMB+XAIk/FJW
         VQdxG6UO5xfIt2TP/hIartQPGL+HdOilQoQ/JK0e3852ZIe84S87pCfqcSGzUaISi9bS
         Azd04l57DqAmszDHz8l7V90yzcjT2smvrNYkRY8PS8SR8+m9jfx+kdrzDFsetgSrZy9s
         /JuS37d/EKMGdQpx3msEwdSC7jqEBSSznH+0m9fvPUvDsE1xkj6F5V6dK9TM3JoiYOUT
         0g7JxQibqEcczSXffr8Y4B3g9eVWl0ZZtZx2fqjcRJ5yslcFkh8hjm9Wr2shxr5WqjpO
         Z2eA==
X-Forwarded-Encrypted: i=1; AL+hErFdqunjKCgiXjSNLhKWMffOiGKdOcoL0n/Tk1fZLgV4Zixlgof9NNKZXgLy9A00h9BQTxulmfAqtK39l3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUOl+bfdns27vfD/wq4yC5GigQwmPpI66Rqm26m+IJBGk99Z3Y
	QMpW3SYlj/LIlwWJckk2btRXQ+54m/bpSZ0vG5r6BaPXMCmbe+BRntt2RKeo5WUN7g==
X-Gm-Gg: AZFdTZcHmudNUbTeQYD2HP7cGQwY30UwIT/F7DVXNiujFqNqJ67aaKtrF09RvESPaoi
	ZCet84J9u5uOi8VK/gedjVy25NC7BJ7mZKcPvBspKfIqqymJuW9dV9ZrdlOTWjcW7TSo5G0EvCk
	cW053su7yufaRivw8gljSf+PEpW9Z8AUs+0xwvao/1+BpHSamBmEty0oE9gS2jQ8wUAM6OrqgZ0
	RfRDfKmu21yF1O433b9z7WS8bDEWiQTAetTo/hqCMVbj05QqIseb0hOObP6OAMsiSuYUFSvRK99
	7MJ3u+1J1rZ4l45LD2whQQEeZ7XpzwtKSr0ftdeHwuzQ+oxuWdsA7y9YQEP8TB1BwfW12CQEB+q
	fTGIIKtR5v1mEljgj7aSwthNfJLT4VC0Sk/5K86b0N2bT6YoLXjs8vDpyaT9jToNn9kavrh2UWk
	5dtDC5sDgpYD4TCu+kA9XR3aHmiCrIxdbJO7Mb+MBOH4nSf5QAsDBUDuqKaxe3yM2RQiHHRTBEx
	Oryod4qxCGRMH9O2SPHJism/d8YiHYFcwBfEf1jwaRFaB8R5bxVtPQ0ygHDsPVPekfR4ztOFUJN
	euy6gGkj05Vrt5ls+v1ygAxBVOvVC11H1oK/YQuLUiGf8o1qisycjuSm31F/CWTfIMTmn6znvj1
	hFEaYBoVeN/74dvuohemPR5hrgycEnAfkXzn1Mh9n1W/JCbvgWKWiwnL8hSqh3yt6wkwVl7P/S9
	XMwRmW2vS55z+sa88bmEvSSPbxsKjgkp/Vc2M66RnOlc4+ezL4482j/iFqvqYW7WLQoSm6K9tUk
	IpSu70X4dLdUXMDYDVVprMlXp2F4c/TKxyq3hw7+k9kgSjmQzR52OhUIM/Sm13qyiLYsDWIiRH0
	UOB/D9Pirq/os9FFBwGq9WgWtM7OQ+14R2zSUNVhnfQwrhSTfYiTRsk=
X-Received: by 2002:a05:6402:354f:b0:6bc:6c5c:c785 with SMTP id 4fb4d7f45d1cf-6ce545c2ac3mr14354a12.7.1797639567422;
        Fri, 18 Dec 2026 16:19:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:26 -0800 (PST)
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
Subject: [PATCH wireless-next v4 8/8] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Sat, 19 Dec 2026 01:19:11 +0100
Message-ID: <20261219001911.4120896-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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
RX_FLAG_8023, and mac80211 counted all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. A frame without QoS control has no TID, so add
the QoS control valid bit of MPDU_START to struct hal_rx_desc_data and
leave such a frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of
  the ieee80211_rx_status field that patch 6 no longer adds.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Pass IEEE80211_NUM_TIDS for a frame without QoS control. Found by an
  LLM review (Claude).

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

