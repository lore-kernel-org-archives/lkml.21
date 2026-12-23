Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028832;
	b=TwJFm3O+furpk8DQcdPgY1Ip1P6yVod6342KMA2jdVdiVDBCQNHoKDl/bmrpfzayKgBz
	 WWmMncNPUuahndUVYaYOGhSBdnm1odAQtydZgcQhEpzsSJ14YpW9o3FZx9BW3zx8gJGUw
	 +Dj2TxFI0QVq6KhOPOPeKfb4RuOix9vsOVJVgDqef6aE1ronZ+5ZBOlyiEbBD94qHXSLX
	 bCHZ1ftq+1vQZVBFXxgM3wMQh+iLvrn55iCf1QmCmo6v4wBXP0gB4IE4RicERGBLKd8+L
	 AcwUdJ88KhbzcJuFP+I8k7V1HkxR5MmjqJZRS4f1ID0goAyNzilYc2bQETQ395QfGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
	b=0670CaRAn2/8LbUDTNCDDzA5ISsPk9vAkAQWnz/sK9R85EcPfV+VeHnikLUwJYWgLk/F
	 s+9ti++cbF7U3P4nzMtblebTwmL55bINqdEPfg5+XI7VEHg2kkKJg+0YT/VSOkKsvXbdX
	 txSj6yjNym/sb1BryoPlk/GrP5uE3ZifNnOPul7e11aSCyas+APbwt8VwKF+IVRp0+Iq/
	 k53nZ/3Z/qSniear4gBC462o0sOTtSTsTILeQXC+TsIr1WioOiaxXtkxpXjIF9+FhfqWb
	 EIJXJlJ1AmL/CLvOyNUlgBTpx76ysY+eVI3Jd90DDJPEIi2KiZ0gXknYO3rQQYZ/zGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Pdy3POMe;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E8E606A6B5
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E8E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Pdy3POMe
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59f8a10782so131237966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028830; x=1798633630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=Pdy3POMe4dWX2tnhClYSL8Wzqpr73tGcnl0y3tr5gDzQXpE51R1qCOfQU/hy8acRqM
         UoTu5/D7zKJAJbPO4E7eb38eUpu9KBqyiX1B61/12MBDY61rsaSii9paXmw8TK1GheQ7
         Af+iitHdYHu7M560OSRBpchoisCgdGuhE4cEem8/zmtV+/3qKriVoPiBijCdXPAUr6ce
         ZFQJmUsT4ll9GDaQ5FU+ryJRa3bhGWCPxsz6MlRuWmctfnqKZYEmq/m7FYpENSdUSss9
         3AEFxle9eY0M9AzadJB0BbSEzxhIDcZxMhv2DU4zkZ1CcT4TpeVicHvY394sb+gGmQdU
         lJyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028830; x=1798633630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=Aw9XzseR/v3u1RLCRXbzu2RMwMG4SX0WXOjbNWlKeCBUD5uiJ/Z1ijkuqsO7XPJxA2
         LLzWNQfeUDLgySCoxbDqB8AEAE2MQ06W5phDnPO8gFA6SBhoeK8G+BYo4+wDYu0CFaEN
         eIu0wl1N0XZWLMbHlcOAKzKbVpSQ93OcOkx2KjQsl6bRnfzTN/4kW/CrRDKnIQtFIgHo
         1noy1Ya+xmp4YrSWa1+dWrImvR/giOr6OZLXhTMj04Pk6gKkzDH0NyvFVZHk5La6JIIe
         jsOji9uX+smmPYwojW9B9ncw0pIKBqguUOz6i3jPh/tBMoRK/lO0Uc2C/orrBTH6O9uN
         IuPw==
X-Forwarded-Encrypted: i=1; AL+hErHuOiu+kQn34pwpPsZ4TMacz308RLf19l3SrxNy5OTU0+XFE9ya06HBs/ClknINwRuaZoiD8E72XVakLhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2n9/hHFL6G+wVWsIdte71LDV1UZzcMff+iIOkLvfny9HOJTGj
	5+bTMnQCcdnSnvls6+jq4yPj20au4NkjwGDE6ZUJEXBWhnAKBN7RIMUrRn4s0Ppm3Q==
X-Gm-Gg: AZFdTZflI1IMqz7vqrfhemK2A2VvhjxppJses+H2YZs7r21zehxS/SgUIAC4xHFAKaP
	jPuuMUKqZX++EBoHrnA0nAwvDWutEYIyAPWcEVVm9O9SNy0VGmBuUZDhfmmowZ2MSquv+cq/cwN
	Y0Zjk8M4GjHOTX1GVwXBwFl6Ft5axjWUuHvrPkj8Z9Wv7z3FE4M4QfXXsESx0j0WxAfzVz35JI6
	dyBFuFWq1N5WlVDnEBQV4Ap6KtQeMrhyATlyMW6f7PHS92pG2/rpByXVFtIFZA7PxsILbmiS+++
	nBmM58jqxxdLWnBqmPlKvl+kFxBd1XZHPggeu9rXRhrsn4bFwP6SHSFzLXrnlN2RYXegfN7GE4D
	sbLNWnzuWK49eq9jblPZtImvOFmutnLSMc787s/CmLLAwlWU7U35RY4okgu7dBQ3S7buEKWoUFW
	wRy8AuWDgjnPcZ/JpOz7WtqrpvxDv+OYsxDMJ6vLkH3d2D6ehRURUhvk4wEf8C7zAXB0ukRRN0Q
	xVgsg0xPwXWwQane04WMNorwAdEQBPpLCG9dkNKYrm8kXF3q/vFRW83CbhpU/63XfZ7kSoUT7bc
	Ec39exFTeh6lluuFBUG4zIdBjrGcjyvIjy/GlkQsqW1l3+3Cx0N59mPyIkdCLgeFKcNsnGd2K1n
	i6NDz4g0h/lwm+ojgjHI+ZdWGqIkuTixF30ShubfggmUJLCDV4W+CK3j1cpFxu5qy1/ktdNz9qa
	k/5ZoaS5DPG08RmFoXB3JyadpumuxW2x1iBZc1pP3kC1Rh8nIbQskD9TsFZLNl88842nbmI8Lc7
	E/IUFxtzaq1NT46cBfOfgvkoLp6yA8/NCNy/OsDbuKubsHIEXzVXjWw6ncoG04UDwcOpBbSTSt9
	PMPfnDPvXA4Ir0sRdj9si0cGTCKo74tLeA==
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c59ea80eea6mr382965366b.35.1798028830202;
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:26:55 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798028779.git.julius@bairaktaris.de>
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

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0

