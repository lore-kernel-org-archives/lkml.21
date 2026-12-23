Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994859;
	b=2yr6dHr1Ucq+IeMeHiQHu8NgVja8G3sK1lMqO3ZBocR0ot1RqqVYEBtHvqLKVMUzJIBs
	 vgCc+0BRYPCHIzm3JXwWNI+n1ut7pqI7sjPzk8gjzrwD3Bfkjp/x0I0ChX0mtkQQ4r3ma
	 fVTbYVM/UOjs6XgxhSWHYHKjGm30kBkjpbjB8oeTAmEJOg83WLPMJj8Pt/DTFSWzyXaPp
	 6/G7lQPrwgzof8PkTz/6oK6Jb1zDr4EPeg/17HisRSmnJ+hct6+o6MFqRVk5jXZDPVH80
	 IxCnHep1uBHzh6o40xsybHGy2PwJHVMjij/aX0t5eXiMQJlQaaevv3seBRDAHCsFvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
	b=02imBU6Zm4Bdiuj7iD4UhZW7PH+pVVIjAI1mq0HX+xetQQXXxmx04MElzSBxiyXwDzr1
	 B36cH79zKpDC1DK+oimSwhLsuExdhu0x/85r482cO/27zF59JS655SsbC1JeJKhKAK21/
	 xnqr75N/QBPTLJgdZt7mKK5pwASV3hHy89Pfa/T8Dvpwfo19KIWDqCeicwEkFDjSPYuMr
	 lLEcjRZU4jtTYgUFofVKZ6kCtRQvDP/LjvMypE20BDNWnzquNSZImOdWN+YwNnhndamJf
	 e52AgbegBTFw75wBfDrSt2qS347AKqA7GDSevPjg43R0SZj9DE3zd4WS13+4nsz4ueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=taB7KHGl;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477C4606A6A8
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477C4606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=taB7KHGl
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so197219366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994858; x=1798599658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=taB7KHGlvjuF7KUhkLKcZUgieays2likOL0IG+d0/tn4NIVmDb7slJyt1HOVNGWjy/
         t3Dkw815MWlNwbtn+KJmscsyicui2dyb+ZjGpt/d+u3RU44wyV01z8pym9LQxNxMVlXH
         v6mPGHjv+yYjuk69fz0JGT3xWSjxcM1rps5pZQ6VyRbN2HlF/WFYowKnvxxuZQYTVsZN
         TDxSd9a6wJqurlZuA6lehxuqwdUvZ2cq7hBrun81nf8GT0A2P5VUzKrDslr2PS0Zk0jG
         T8d+cBgcFipoLBm+jJyM6S56IRIpekFBsohZW7MmyDhT7yA4k+yx7MvnVXECzdOM7WT3
         ERJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994858; x=1798599658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=2HRHLhs2kW2ujz13lDhUWY/9sCw9sOrO3t3HEdriE8hoDv6v4NlrP9Y7S2lJiKsR/D
         6DO67HTl1+w9XUTP1kkYuqs/ADNotLNK4izrSSHswQSV1K8BfwyPOCMWwU+Cpomq/74/
         cv+DGv/dhXN6uGTJrteS9woUfDZjKtCFUatu0TSQEcXW/Q4Zsnj6GIAV0UDpmv+mYRwH
         T2/7oFZ8ZRndlDegeUbMokTctLYdF0qBKRGlGIwlN6EjcjioegCZYHlu5XerNm0+CAEu
         Kwfgr3D8OE5JdskeFCbffhbBU1JiNY9YA+7nkAVXXXV5zLCLGwU/ktXc8pG50+ebRnC7
         DeaA==
X-Forwarded-Encrypted: i=1; AL+hErGpnv2EKWsWp9AetKd2M1qej3CzeYba0AZpsEKnrhIB49/XS1if9qXrBBAugPYBkpzZTBDXod1QKvODYpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUMTdhy3cHnXolxzY5jfXTeDFIm6fQvL2qhJymZH86VtNbQhdT
	W2nxekZfeuMHRQLYZZPhEDLFm51UMzWxk83W7GiTkyioXsO4ZDAIyrOvuYN4aUmUdA==
X-Gm-Gg: AZFdTZfcJjQt1ONalnqVrjcYcnvYGBmfjr0B/xAdAvioP6h2Sxnc71eeEBmc89Sv3O1
	JKkgPJZuVXm61sQ/vXRVNOB15tm4SHOtZygA0EwKgIwxUlZtXSLwl4fpWBuL9Q9IxA/skH27jVb
	BQWqUi8UWOeIJZy09JXNM+1u7+QkWWAPChj7J+rRqWbCTTVR1IVM0bcdUkZwD4HbN18MHyfP/+k
	F20tapmR9fmkj9wN4sbnqbT9jRyYx53+p4G+zfJQpFDQCza3o30pD/7BkBGGLhyD9Qpc5RJEMDR
	s6DZaWLUMX+/hvrNwPP+PK4jCnV+8jv4q/0ZLfyLq9XXkPF66kTQDrqm83S7oNmmJxfqHUGICjw
	kxzlyPRKrdjp+V5erf062rlRfaxFcw5KrpeNzGdtLuVMzN0m9bPdhxVBF0nRH0fG3lpPk5ZO3Yi
	nEH8mVeH79R/yt+oeZldYFfRyYGlARojYOuyv4JAsXxxe4X55SLS5De7xEX7wGz2EN/xU2L+06N
	WGWPEwiAaFfkqYNkqquJ99IJP/6GqqQnEIRUHO+UVZVGN6vioB6F/FZc5nSg9Av4+O4KvTVKBS6
	RNzHsXzYbvJlqTyXsB7FwHFkXlt9iRpz8J+CLpk16ucWdr4ltuESX6BTpqKobQfDGXUlcQ4YtmE
	ISmz/yW+iND1qhiJTHR8lwapOpw6qCgznUrdnD02nHo+b+3le/Xegs+ohARXANN3coa3TfBQ5+u
	Uw5PTwrDQsWUL1fu4LTlmlW7pmc6Qaxb1ljn9XeQyU9YJUD94YsEG6uwYaTFCgAHMVv9gKBUHzp
	3VhRcqXP5iJje9SDWBo64ySzSbn5vfzQ9SXzzly4EjPpDuc0M+BH0/kSm7i/fsMcU/mm8hlAzyx
	H/5Ub4ofjzwHZZ6ZKcOMykDIDFxHEjxo9KGOUi0agtENTXFD8voMylo=
X-Received: by 2002:a17:907:948e:b0:c56:8583:6322 with SMTP id a640c23a62f3a-c59ea943240mr312991166b.39.1797994857599;
        Tue, 22 Dec 2026 19:00:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 02/15] wifi: ath12k: only trust the RX checksum of a frame the hardware checked
Date: Wed, 23 Dec 2026 04:00:36 +0100
Message-ID: <42478acc2b02fe29e8193fbdf2f396fdf15c4109.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath12k sets CHECKSUM_UNNECESSARY unless the MSDU end TLV reports a checksum
error. As in ath11k, the error bits are also clear when the hardware
computed no transport checksum: for protocols other than TCP and UDP, for
IP fragments, and for headers it did not parse. The flags of a frame
reassembled from 802.11 fragments are those of its first fragment. The
stack skips its own check in all these cases.

Set CHECKSUM_UNNECESSARY only for TCP and UDP whose headers the hardware
parsed, and never for an IP fragment or a reassembled frame.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/hal.h               |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c       |  4 +++-
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 11 +++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 12 ++++++++++++
 5 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..77ed4d2b98cf6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -741,6 +741,7 @@ struct hal_rx_desc_data {
 	    is_decrypted:1,
 	    ip_csum_fail:1,
 	    l4_csum_fail:1,
+	    l4_csum_checked:1,
 	    is_first_msdu:1,
 	    is_last_msdu:1,
 	    mesh_ctrl_present:1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1c..e6590fddacc98 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -344,7 +344,9 @@ int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 static void ath12k_wifi7_dp_rx_h_csum_offload(struct sk_buff *msdu,
 					      struct hal_rx_desc_data *rx_info)
 {
-	msdu->ip_summed = (rx_info->ip_csum_fail || rx_info->l4_csum_fail) ?
+	msdu->ip_summed = (ATH12K_SKB_RXCB(msdu)->is_frag ||
+			   rx_info->ip_csum_fail || rx_info->l4_csum_fail ||
+			   !rx_info->l4_csum_checked) ?
 			   CHECKSUM_NONE : CHECKSUM_UNNECESSARY;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..10a8e3e78fdf3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -347,6 +347,16 @@ static bool ath12k_hal_rx_h_l4_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static bool ath12k_hal_rx_h_l4_csum_checked_qcc2072(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcc2072.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static bool ath12k_hal_rx_h_ip_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 {
 	return !!le32_get_bits(desc->u.qcc2072.msdu_end.info13,
@@ -421,6 +431,7 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcc2072(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcc2072(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcc2072(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcc2072(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcc2072(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcc2072(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..659d74a857648 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -872,6 +872,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_qcn9274(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcn9274_compact.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1042,6 +1053,7 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcn9274(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcn9274(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcn9274(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcn9274(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcn9274(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcn9274(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..6e103f49bb9f3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -485,6 +485,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_wcn7850(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.wcn7850.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 {
@@ -638,6 +649,7 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_wcn7850(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_wcn7850(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_wcn7850(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_wcn7850(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_wcn7850(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_wcn7850(ldesc);
 }
-- 
2.53.0

