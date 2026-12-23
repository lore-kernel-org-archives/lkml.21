Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994868;
	b=w71AI9uFjd2Hkx8FvgQobGpSDSFRE/V92jDwWOdnYVR562VXuKjk5MCs4TjeJaofSGRa
	 BwoAaI5EdATBQsHFdNcjcz9p0HA4IjGrKUE2V+niaqlQAC4FtC9uKOLLNKoQ5CHIXQPV5
	 nYVEeNxGS/MjzZbF1lIsyTNHyC44FFUEJgcxsgRKoyJcbxvh3hajni2zhXhBQO/6+n4gD
	 wZ7szc7MuyvrNc4ScRqMHSNFeoxRe4aID4/qPZY4VuiKWw3qkujiUmsqQT8SW3VtRJbzx
	 tfXD7YIy3Opce/JkhfeQ8Z3eYHfGiJDfkw/rWq9KdxTVEzFBZHz2cUaQnmhPIX32+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
	b=4P9ysbAsIxuO+5reN+Tjl+yCLQnnO6IF9xmm64ILKznDsD+wlGna4p9f6BngE0PX/VgJ
	 ZbI7En3PkQUiQaDEYZw1AQTgX29Jc6HQ1K3rQe4xmEjM2l7QFjnmpcFeP3mCES3Cn66qC
	 K5S80Ov6q81jvI8A9o34YwTQKA+9ZxbJxP1yglnHL0xecS4D4Bq5aLKLoGpJI7aU/Jg0D
	 x6ETUJ3zpHgs/G4N+hbtS4tqZu91cA+nleykvtnLURNsAbIrb4wNE/6Si5O9bQh7Xl87d
	 HGmKaI4107IyJ0bToIwOy90S64vU6ZcxtKJroaI6z4cH4yRZIusUj2pOd1E/yXEUebA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="wC/btr/T";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F350D60A2615
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F350D60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wC/btr/T
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566eb60272so235768866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994866; x=1798599666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=wC/btr/T291Eei4vI9eZQAs0M95Oc3mdhSpqcg3PeJ7qU8hPevzob/btPOwfxtURVz
         pZ1cnFx9tqPEzMivxjq9OqJ3UcJ/Qr746dGo43ftK6ihFxeEmq0xOOak7lnfZOCfMOcX
         sUNKexvPofulc5dMTbrI2ME3CdGbU49aYjgZ7FG9Wzg99SRlb7Boj5h31jrbkxnj+mVM
         ejsH8jRxyuI4NWDVlJUz5zv9Lsl7Si7elDQcwLHsOrTUzMfQG4O4TiDLF2M1tY8S6syR
         3917udti69WW9WhUZv7czytIKWuU49eqYn4ox4sGsV0dgckEjZyVDVygm6Exc5oZJH8p
         +2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994866; x=1798599666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=wbq9ZKLYm61H6ltELatcfCyCJIbuqVLdSgT2+KhvLjVeJ3d9XIRj/V0rJj2PF4HuDO
         afhv3QtD/VA7/Rlez8/ZUScufYYZVJQJlxfD+wXm3nmaWCStdsDnnmvSo/cM6n6lK8Tp
         IqQBwYRvp3FU4NCoegs/MGLtDNPcFa1su+3K0z6IY3zIfGFy3ifI6MnCOoJRiFO/DodO
         eciafdbgDnFtA2+pIE2Vh2XxHuRCQELOMVgv0xEh45a9Rb6Kl2lh10YEKO3NVyzXhlfV
         toP2QXk+t5shIp6OhK0q2Kjz+U40sIcBAdaljTq8Lcoadf5OixHcRz24UTOL7hzNLwe3
         byow==
X-Forwarded-Encrypted: i=1; AL+hErHg3viwf3Qw8nuju94narCRMBsB33ppebG/oGZUiDu4Vmk+3iUK8Go4tjwB7ZBpJTpg7C60ddGlQ+6jMkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyGqswjVpRHsH+3SUi0RZHHKs/oWqQ1myvpRVC1irBj6Z+u67x
	kAsqEl7Ntcb8+8Y+xTUAJplSHuftNNOnUdvKSXxWjZGC2zoIhZ5LI3QCbEOsjZC4gA==
X-Gm-Gg: AZFdTZewxjALeq/ef/mjqa4yScGag6dZl59UY6rr0r3XRTz9MxAZ3jNvAvJTs9UseLh
	CC9ewOhCzQ66w71SmArs9T7X9GhkC8VvGpvdop/n1hPMEBAMrl/dfusICpBp3NloitD5N9vRq6V
	VQ1dnADC0Wi1c81k96Z+R+9E66OsuDVuydLly5Gv1teT7ROJDGG8vMmBK69TYIhWyZRUGzLkthX
	B9QlYJtXHNcuuojR9l3wfew/EA+RHYypeY2HenGtpPE39IWZknwwFzt1lTic3JAg4dXWxt7NB6m
	JpqE+un5/gG69XSOb3fmlohGYAu+LIgUjfNxkQqBIbnYHpaTaGBkHzpMaAQAwRZXhICAGJqHqYu
	FTxCwAoblztyJjak00Io481kivmZ9pKtpq3kBACN7E27xw8EzgKbfR3QoUjeTOvGeg3jaE/Aszn
	Id73AEa71JziB306ufUXughoWloHxw+gT9hlPGAuykN1IdebOltiQhrfI5QcY4xcippmRGeCk68
	JLxx7L/3NmloCnx0g21b/hC6suNUi9Sp/csA+cFZTpHLli9wHAxmaQunJ8m2Z9DHtPWs77JldPZ
	bRTbNR+grJbTQJ64TN97qOiIUCnug4NV+z9c/RPCp2qW5L2VTNejAhB7uU86XYHWkk5wrt5HZvD
	b4qnk08A8T0A/y97/JMjCtu54I7AHM9qCV/eLS/ylqVF/xndskmmgu8mcH4UfjVyR0KaFLCB/zD
	y9s2VuX/9xWRAdO5oaHSJOEswAWMWXeb6hXh5vdWee40OAGVh6iMdyY2EcI39G6+DxDEnFPLmqG
	HRRFzgrlKyrrc6h0LW6eVxwJPi39mJY0Kv0UVVs11eRyzQ8X/+y2JVQSNJMyhX/nB57xbASTCB/
	KU8NQ21SMIGAk9zUGniV62h/7NnTyfiOmA==
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c59ea80529emr310947966b.21.1797994866381;
        Tue, 22 Dec 2026 19:01:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:05 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:40 +0100
Message-ID: <ffefb370c82a217a2ca3f128b3acb88cc2d4c68a.1797994596.git.julius@bairaktaris.de>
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

ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the receive status that all
MSDUs of a REO reap share, and nothing clears it. Every MSDU after the
first 802.3 one reaches mac80211 with the flag, also one that carries an
802.11 header, such as an EAPOL or a decrypted group-addressed frame.
mac80211 then reads the 802.11 header as an Ethernet header, and the frame
is lost.

Clear the flag for each MSDU.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a7d27f28caa85..c9b4ca62190e6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -410,7 +410,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

