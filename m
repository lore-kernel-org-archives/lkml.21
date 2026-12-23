Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028523;
	b=WD0wHyJ8JiDBlKifdcA02FxJWGmviveJEa+YigpXu9+kQHJZsb6Ifv7oQQcm1IM0ieGz
	 tt3seqjBt8vOICCMit6U74TEKy2tzm+dTKv78mEYIsPB7d5HeHct+89DUSjc4Pfa58BVj
	 RJPiSPNKP1iOIobV2KX/K/gd6D1E4Xg62QJZdVIwUrH8n4lKFgygXExBjsoZ864iPnr9+
	 R8rt2rdrh49CJ5LvxYArXRQ64GYAcFUWNmfGuaUorJTwiW8drSjOxtZ8TptifkewQioiH
	 TfRupOk6NDmGuuLQt5RssZ4ctIGXWMrX7OlbduzX6vtskj8njJ0Zskc5ejrdkziLJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
	b=bzS6hgqa6uGYi4eJ9u7XMjwMBwBbVm4RZhXZU/cbJOuORFm7ZZI/JfVAmV6gfHv+J3a8
	 EmGDJwIKmzz/yNxbh7W8c/I0x9E/Dt7ogdptNxpXh4v6QnpcvaTLEkYFefI6KHXMcc7D6
	 c/aGnP5TVWyUTSjj2A24VuxQJZBdk++YkENr4nyS5CLTAZiKLHL0GjcuU0iNbWIVp1KXb
	 mRPAM2qWMCOGH1I65Q6nCua2GYQ3yZJWc3D9piedqdddSesrruDxFKfn66kaSzyFZElWU
	 hsxYc/npMaewcUOcileQF3LSwEVj7PEpBFkFdMHrGcFC74PK5nzxgtCcThtlRpASbVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z+bOLjvt;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01168606B405
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01168606B405
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Z+bOLjvt
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5678b92ac1so263404566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028521; x=1798633321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=Z+bOLjvthiz6I4pYCM1gbzgGgMm3NZfjB1MJwBYtWLNrc8udnf2X7U5vBpCKeDC516
         Z8TV94Od1Qp4PS8BYVMXjfYIaekoIYFlvONQu+yCwWGcCuDWH0yy1Bcok2vW3Hx0AZkc
         8vCWE0mdjEK0ZDO+csREVAvb6EjQwT2WFwe6tiZcx1j/+Sdg7wC47RYk/NPEcOXBG7kZ
         l1EA+LU6o3HWusFjee4Wk3vl2Fiv7sXNIM356i8QvnGWYshvFYOuMM6nYiAz9X4XYRrl
         RDNVQ5PVgiZdwufhisTyo1ASMdgQBW9J2d7Unws6W/AGN9LUQ7+IJzgmrSJeyx4ue17T
         kaoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028521; x=1798633321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=nf8SnTrX9obdAcdRq4Rh5G0D+yKvao9UChS5dZ2oDJ8YD9gioJNAucYN6FpYTgK0NN
         0bRQEDY4Fgq+OdHeQnktZlOY/4Dh+HTlSmbyt9r4sIvbAYauREB8mTg3rhqOPAuVj3qM
         P8EUO8xDwwsCqg+kl1a/NOG0QDeumyGKnkO5igHBWZ9Om4Nozdj3rYUi1tpB3JjmqqBu
         ACZ+bWpMxHEXqxOr3eKob8VOGbjiT4Dew9JJJsOeK07vFDfqrg/0S152h1c4xEXb/2YT
         e4vYol13Tz5b9+mEHcsOCDnN8jcx2SMNXocJXvVjEdCXYqX4nsPGPV7fzst21nN25bf/
         xZLA==
X-Forwarded-Encrypted: i=1; AL+hErF2orJW7T9MdW7eFGdWeAKT0KABHtV3/UEgNORqn9cY7MZZqrK6glqa/z85xXm0/CMrlzsXR8QIgYRWUFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeSPNGTwgi4LSwBgshsZjMTeuwST067I9cVp+wJ7TGaNtodQ78
	36GEzn3Wjjjm/nZPwnFSqE/RnzfrBQYC3xwBk5F2oAFlUUXSx2dKuzwfYwKNPqTFqQ==
X-Gm-Gg: AZFdTZdbGA/qAQXgRx4GApfMoeyoZlg7gYjiTmRtg/pq0rZNpNlpJIGXTKfnYacuUhb
	Ek45HU8uFFj45PBzEqyFaovf9Y2rG7uk2fz08q28fxrVGjNUYHXrvO0TSJ/FV129ijyjg2KglAL
	wZPoTREQocv/oZlvN5dQDkKoig/8A7qZFjatUcNaDoAbb14NwIsRtrhgzgEm/V6uADK8ywbK+5E
	8kZrqj4ikh8JFt356Gca35lkpVa9MrBTlinw00wVyvsp1Q5Q7GHqfhRpiqoGggESl6gUv7ncXow
	py1jTxVOxzrHq0OB65L9FOCTaKltS6IDw7G0ZmKmurWX5d4TQgQvaUttXb8YIQNV5d8t41NJZsB
	Ysd4RdZPUcF2V8ApviVPd2vn4HDUxCgQIQAcq2O0I0DpT9ZkVlG8ernsf9Q55/QxTOkDmLnNNKG
	sNJXevgHU63w8WmihHv627lJJHad562WbDSlrPsOr/of8H2UBnyf27euL/+N7+6rllAl4v2mr5w
	Y0LdWEyCFqOz1rVxTrseZl6v/nXBG85p0NRF/heDIkT1dv8sWA7wcwb/ARo0v7IeW0AiNcFxWI6
	k3WwDUQippe9qfa2UkrRN2i3uRQ8bNaP0XaDxieTEwQw1PhkPwLgdL3ulxIJqdA8sQb/TS4Kgjs
	P1dV0KlId5uSFsUJg5lGGlkpqTM+NC70Gp47Pw7EwHn7Dk53Lowgv/fnL3xjW9vpSFSGalg19L/
	xRaIY9n3aDIHhNfYvmoeSureEJCboZZO8k4299GjhKi/kxKQFyR69RttRyL2ix+v1aB7kQYZo03
	u8yuGwzji/cslHPR/LuwixIvpzNUbmPPAY5NU2t9EjZKNNt0C4PODVjlJplPuX/aimGbppC4Vs5
	Up6kdQlQdZmUGacSz8QKkC/eP9B5tSOfoKw=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr318880366b.40.1798028521431;
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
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
Subject: [PATCH ath-next 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:21:45 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798009677.git.julius@bairaktaris.de>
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

