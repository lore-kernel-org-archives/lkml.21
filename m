Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994877;
	b=EcueUGOA9F2P5oyFHwz9jGHlGWZSvgBX4ZAxRMQ0dgxlww5xCUvVWqRDBIzhdyRmI7iE
	 1n2b2qrNXrrb9R+FQaWRgZHiUn9vEHSRyvBJVrTvBa+iB1EAcieHpPtuR8lDSaDOW31cU
	 DBQFokqN1kEijKaI0eNGALp3/XVve4d9GytLGc55xduOvBMcldBTX6hhups9wh7KTus5a
	 s0jj3qzA6vHYMrTXh9IZIQpfuZLtCymfP8ZrxZ/ukztw+iWAlQkX4oa5RgAh4eRKcWoGd
	 bGVUQbZl+WOey9CQah+eKCPqRB+BPE2887whMC74IB/jopjhhInI0VkDL9tneu9dVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
	b=fbG9gfZXRd6f5OUCT5Qwno/N31qYwM/nUEoWJuOBAMFijfc5xhH9/BuwWmw5G11fBlAl
	 roP4R5sjG5gmJ1bhOITqUty7wZL/wPDEuYWruXup+Xa08rKL62/YW0/hh38nbKiRfz/Ms
	 O9+6MGZU4rjg6bKqah2Z1rkBTIAG9EZheMbyoRADua9uSaVN4cGvCyK72yNnlOsp8PHB+
	 lucltbH4ZzaZYSVSpcboDK0yBFBm+gYDmFOWk/QNsPWGOBlOTU0vfk/F/cqYy6vc9NOHf
	 JF5DB4+G0WUbG8inSqQggFTgSi+PgHCzjpyWsXYvyM27N0hgI0keh22KgRElZVwf7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOMtFnaL;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D1C60A3824
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D1C60A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OOMtFnaL
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso247830366b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994875; x=1798599675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=OOMtFnaLKYvrgVHYUeDKHE6SO0tS1N5b4UpBUTSQnKT0rGzH4AHyJ7dsfKz8P/wiwQ
         gf7wHiXiG4F8e33rVMB6TQkMlJPn0chwC6S4/EGtIRdmxJkYkKTBMVbdUcXIZN18jf6v
         id1nNwM/zhq3U6a95A3+YT4j7i/pQCkKZ8bQOwvekswz7gUsovBj4WGY+Yx+kIUlz9P2
         XoS0h5E3lhnYTayriBkl15xEXR9maSB8riSkDPXYUSdrCB4Cy8bJwfnXVHfJMoFbPt4B
         xnWFLFgRc+mP4ltU8f8Vp5qW4OS+mg8kqpbrJxdMGfFJj8zFzBDn2H5eIAxwyVEmO1AL
         9L1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994875; x=1798599675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHHheJ+GLZiwZHfTwT/pDOabeWJomUvssvWNNgpFpUw=;
        b=W6NDlOmCNrD23EnFNy7FO9ul4Eh+9wCsMS+glYMJoLGX9SnF+yAVyQOWAqZwgS5Yf3
         wczGLBGO2lhhb32PDwOICwzbQ8BRzL1EL7v6ja8EAnYY5unNjIxTG88R0XNXJuRt4jJB
         iJqMlmc53qwCnBK56qP6xKg0w9Pn90Ie7mdSbkZ1fnDygp8Zcvj5v7Tx3sCk3nhIHh4L
         dVJZ3mvy0eIGnZJ6SqHbz8DPBxaz3eVRYqtdti0CFWs3mYdceibUJhcmRNjngtNCNgvz
         6yaIsDi53Swm6TwXA3fmiYZYSAQ+jHRu/x9l3b9M1/LGBL83mnA47jvhhOxkqT7FZTuS
         kTtA==
X-Forwarded-Encrypted: i=1; AL+hErE3BLWk/89X//UBiEHeGMQ0xkiprZjKqDc3/mOt9wE7JdvVsUCcpkSNTAT2TA3TqYFdgG5qVLiMfWBxFi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6JAcYuuntTDukNi8KtijiH6KxYLd/wisO8V6UTUZfFFfTswyx
	4QLiD0yCYsfTBHf7NneZdbNlk2U6MY/7QlQBIwbK1WOpeEM5u60U0MS0jdaYP+m1Uw==
X-Gm-Gg: AZFdTZdn2OuQCRJcW5AZFu9cTt/q3vM/OKjqCou81osQsdPvQqqV7iP0LoVso6eMsMK
	td5s66v5+xV1x5V8t8FkMsWRJ2+AJEu8stayUFoGcHgsuuOGQezpM39ToD+ycyHMfY4Geu/vpS4
	2/jOs2VpusF2aNFyeD7+gsVMr4h7uKE+5Ap4EJRD+6BXVgJne6CWt3iid8f0t9Be9vfBzSb3qQZ
	HuCl1pkrBa50k8PVEKhYJZWMNuUFIN9Es3UnLGyltB+G9Qho42eDoSANQkku1l/KHFEkXMBZ+59
	m6FuctzbWnyvlCO1Ex0JpjZ6pzt5je6KvyDgh0f6kwf9DKQ19osgOFpHRDdm2nT5ZIunZYY0AEm
	OY5dTbRqGeEZpAiBEnDZbSo9MV+ziqvrGXM8qbTmphCYRsPkNC5s82JTNkY4siHs/fK+rjr14/i
	zENf4oiRj7N96J0oiym7QHsF+ZYzBdf6donzsMsVOlJr6QY50sPKq6fJfvgbU2bgv8+x2bo9Jlx
	64jc1J8yPhEIJJMmTt0auwi7exBZJfbbtf92gkHksiO4PabVHMYHi1EhnTEpX/QSgIFgImvujQO
	zAjz1zBrYgjZz9aMtFPyegolK/Hifr+4q5mJZTTNeGfuuMKlycvWz+l2AZKya06HUTqN8fGcLY+
	KKfoa/PzfuZgP8PkL0QBKLgFyXOrVauEWJbRNTYPoALRy4TfoRVNF7yeGh7oKFt6BoN595F4Eh1
	Z38IYPP8HTZOH6FuGw48+GdqoCcUHjHFH88rJn7b5kB4nLuNX2SZDbCQVeNWmf0rJY/K9Tgnc0K
	TDN/Mc8mV9DtzwPhuGS0yEC4Jc8M3XzvROmgMF5kUKvHw+3v2nprGud216Fvxj09v1r/T2JJqnj
	oXnhc0PZBHBDu00ZDh3sbqL3axd5cUdJRw==
X-Received: by 2002:a17:907:94cd:b0:c59:9aac:59e9 with SMTP id a640c23a62f3a-c59ea5d8262mr292033066b.2.1797994875205;
        Tue, 22 Dec 2026 19:01:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:14 -0800 (PST)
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
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: check the pdev id of an RX buffer cookie
Date: Wed, 23 Dec 2026 04:00:44 +0100
Message-ID: <ee657738cdefb2e48e872742df977291eb9b8c0c.1797994596.git.julius@bairaktaris.de>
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

The cookie of an RX buffer carries a 3-bit pdev id. Three RX paths take it
from the descriptor and use it unchecked as an index into ab->pdevs[],
which has 3 entries, and into arrays on their stacks. An id of 3 or more
reads and writes past them, and an id without a radio gives a NULL pointer.

Skip such an entry with a warning, and return the link descriptor of a
single fragment.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: acc79d981c14 ("ath11k: Perform per-msdu rx processing")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9040f0d5577a4..7036e37c1090a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2806,6 +2806,12 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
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
@@ -3991,6 +3997,15 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 			mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID,
 					   msdu_cookies[i]);
 
+			if (unlikely(mac_id >= ab->num_radios)) {
+				ath11k_warn(ab, "rx err buf with invalid pdev %d\n",
+					    mac_id);
+				if (!drop)
+					ath11k_dp_rx_link_desc_return(ab, desc,
+								      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
+				continue;
+			}
+
 			ar = ab->pdevs[mac_id].ar;
 
 			if (!ath11k_dp_process_rx_err_buf(ar, desc, buf_id, drop)) {
@@ -4285,6 +4300,12 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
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

