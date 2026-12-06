Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575467;
	b=kmAAfmruLTr3T/C4+cgPki+g+NfXrejgrh/JC7oAPbxOEeXhnGzQT+3xu3jbxZGWyz43
	 1xTwNO0KmC3BPX4gXoyCI1mQCjtM5cbwZBgRqWhN9JFs6Fog1eY/NZYg/ZKlXzp/W6CO5
	 oN5EkqBMj9V+VfzgIRKUw9h5FeglC37wiZw/YXmwIdt3loRc0xM0eHRfI7ob5pzg2yHQZ
	 hfxHuVkW4ISvHc62xc4VtTXJPXnSfWahMHr/GqRTtuYAPIrw0BWCiEdW8q1onbGbsjp8A
	 sM/ZGJlPdGdQtOnkHWCl2FE9i0jt6Dm6LUu+gjDqd0ksHGf/z4QlitG+tskFUC4Q6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
	b=MNPbwthY9kTy67dyveo+6O/72xNpRlxl634DKefMkni9ohiNOMDAaIpgUglcpjUsaGdR
	 3hm/nkjF1/9b6s4ukCeSTDmqjAqj+lrhhrCjK7jHOnFjHpSmbtCjhZqlFSHfnEZXsqPtK
	 jTQs9uPydFSToiy+TaRx89VPMjm7F4vjURxHA0kgPjUl2Q+PqlO3W1BBKDCAwj8Xp1FFn
	 ACPekNY197sBSHMw+wmJ6N/QB9A4HlSgI3uJyYsH1M2VJIxQSkJS02Y6+VokmIwLVruqO
	 MMhr5QbRhpEY4IMkMUYu6OBys8bVPqzU+4i8RQ7YNAH8O4qNZK3Z7q0c6HDju7g18yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XJU9fcwH;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF71160A380B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF71160A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XJU9fcwH
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3049095a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575465; x=1797180265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=XJU9fcwH7o8MuKB3f4iax00DvB1KCwF6QfWSFfAQrmKJXKXM2JbECqTIYIr8PoFLju
         RtfwjWd7gsKse7QnrJgCZNH90unmBw1VDOlpjfJOHd0YpHzh9Fn48Oc3TPEbMKlxqZBc
         P1xCUjQBhkynEnrM7h8t3s2iiTfMkIzoZicVVP/FgB/9NKYIYXLaS/5ZcuWlJCnC7BFS
         9LqJJKyHrSZ6DWOsGuqdWydDe1YxUWdH1b6w5Qui1gpZrV5mIEkNhIKo8qX6sypoaXpj
         ZtoZta78MgNd16batOA+M1d8PN1a6bqoD17T4jXyjmxT+zBcX5woGiR+guPVokCZaynh
         IteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575465; x=1797180265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ES0VCmF7HwZqo79F4a9oBHROXwNHuIs4JaHA8mWrRE=;
        b=OjMUHRQkGAhIdjDz2aatB7zLGvBYZUbqBD2Ryu63klyIordA65gUiRY6yzDbDW942H
         ta6xZEVgtN4cGZU4R+Xjq32MDWZIyNSfF/I64jBRMTvvfQmew9W+ww8gDdBm7+5+JM+t
         +gpljfTH72jyAF1SP9r0EzfaBn1UfNJYqdCk96+P4ILpmqWnzjDbUwD/jTc2GDyABgAI
         9RpCK2gfpyHmky7wOAh4P9ymlyFPI4axUMRqRkiGm//3ZAZrmqNPgqetmczioYq2IGZG
         3ZphtJQZAW0w1/qt9btad4CVpcdlIokoA7swo86a/EqGiXnz3IqsnQjWd9+nBFizMQle
         vvUg==
X-Forwarded-Encrypted: i=1; AL+hErGK7c+ORW0v1cSr9rHhYI8v1D0t41fETtIApILCb7TUNLmFQEL/IVy2cVPQbTFp+lQIEhgfthDgjAiwAS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp8Jb9rfCoUpWqShQOZW+Vo/7ztBWIMKLXzOkRYC+AMgDichBj
	BRgLsGmlVopsKat/4W47qV16W5z3GKjdK3AsaWhycItz2aePJy9mPzt2to8T7nYFWA==
X-Gm-Gg: AZFdTZf3VZTQsaecUYg66B5ObDC9umiAFJZu1ZyCLWmj+vduMo3ByCOTM2l5cEmxlGr
	4StAROFSr3euMA9vzcNjaO9Xs4mYx6cQo1sgJ5Xn516YvEYfuQtjaamrLE47wqce7lUal0IAsLT
	F8oKWtwTeG25+VjivIA6zfxU3UZG0eDYTBdyB0E5IcbrH51tpnqN+gsKy1YmqG7/QDadNUW/3Go
	tXYnWEXRNtYVSIKON075C1JwvGQ/lOUa0NJTnBRIIMCSBGQDUK5EyaSQTFFNlw9U//ilQux7xiD
	POELpXyiMUCmZfT15uwTtDECU+Yq/HXwS1JjNYM6mX6NdRZ8zRmeyLJNuODJHGPQgMhh494dUHo
	Gz7vTumo+h4zgaFE9FOyEoXpkqKgT4V4XFjfhqe+1qZKBB7emZHdDFPEvu+7XMwy0rI0QhiCwxY
	2sLqoRSdQOFP0wCN7lkeV0WYEQTq8RZqEshSqfJUl5XM7bnIOKbC/oj1tYXONsqbxGUS6bz/ubJ
	MoeZ1KsJjxj7PNx3ALPIOnJ4gd21iY4sZDRzEoQrRh8cVkFkJPihY3qdkkE6VKcNpYgRwsH1Bvh
	TWo2VyB6rEJnhBd8d3B6JhzERkZAYQmRa7lwoy40BtQRCeks4RCUQO4mZHFWxrFxcrhTsgqlhMk
	YnJW+7z+C1GthZJKQB8/k7wrM2Y45yPw/RsAD9k/HabP/wMZYzFcxVB7g/yuNoa9XfMVpR5wTS+
	yQBE7BSXPzZzobei1a7zBMn+0JMv7pVrde9QssF9yezDeTdf76xgYvLMQq0BKNt/Q4chkFyYl+3
	ABimAgndubS5rfW+7mtHJxkr4kRdmi6e4FXF05iR7NBjTl60Az2IERCyXVyK1nUnzQa8n5f5UeQ
	rp/+mFGA55PFRsCbWJynB2QL9gsPjrvmbCaLCR05/K4=
X-Received: by 2002:a05:6402:c749:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6bcc0d6c000mr4819118a12.20.1796575465353;
        Sun, 06 Dec 2026 08:44:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:24 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 08/14] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Sun,  6 Dec 2026 17:44:06 +0100
Message-ID: <20261206164412.2654357-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

The software cookie of an RX buffer carries the pdev id of its refill
ring in DP_RXDMA_BUF_COOKIE_PDEV_ID, a 3-bit field.
ath11k_dp_process_rx(), ath11k_dp_process_rx_err() and
ath11k_dp_rx_process_wbm_err() read it back from the ring entries the
device writes and use it unchecked as an index into ab->pdevs[], which
has MAX_RADIOS (3) entries, and into the per-radio arrays on their
stacks. A pdev id of 3 or more reads past ab->pdevs[], takes what
follows as the radio and writes past those arrays; a pdev id below 3
for which no radio exists gives a NULL radio. Either is dereferenced.

Skip such an entry with a warning, as these paths already do for a
buffer id that names no buffer.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bd4b72da47869..b7483c5d40adb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2798,6 +2798,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		if (unlikely(buf_id == 0))
 			continue;
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "frame rx with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 		spin_lock_bh(&rx_ring->idr_lock);
@@ -3983,6 +3989,12 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4277,6 +4289,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, err_info.cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, err_info.cookie);
 
+		if (unlikely(mac_id >= ab->num_radios)) {
+			ath11k_warn(ab, "wbm err buf with invalid pdev %d\n",
+				    mac_id);
+			continue;
+		}
+
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-- 
2.53.0

