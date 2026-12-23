Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028531;
	b=hoaHXWpB+m5uD4hH8Kyd/fRFs++Vkk0Yl1fqDyM2vUOt9oaHrRUN6vUSRXMsHmxPtZP+
	 V50IyYYqewpXyrPvlzyo2fyAGP2RwHk0S6gpGx94o8v0nmwW23A5Epb473ZrDpdlydauY
	 QGGDZn+5HwKMmMVr5tLmPm5eQgNHfBejl84qOS+M2jQADW38nb/BLyrWobPDpk8l5HNhH
	 8aMJ1PwgaNZTuzFqIH1b7xk+VGnx5fIYTvSywVl5muF5Bl5ZvWcsa+kex1uUkbwf4zyLJ
	 RlIiRQs9BeQjEHBIzkhUf6xKczVniH3Oo61kdRjMYOnk9zPp1+nj9C8yz12YcAPRbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
	b=qSy3pfrty4h8wUVehCTTB8dXKO9ubwZQL8hW3iynvDJVfmcx3zqohCGDYTRv1jbM8NkG
	 NBebZbhSAASAvSUxCgVyjhIvvem8Kg/ljjKTm9MHeNJGCHz3TrC9FPUi4ATzlw6SfQUTw
	 +JKAyglHKzWdzUX6tZhA1MdxxvlKunGZmoGeILqtw+UvJpdyo9t3Zr8qufYUR95Eu0kBI
	 jiadFBr6rSiTvGqh0nIAgKXzofgLPT55R/8Ao8RU3NUI0YIh1bibXZq1xDhbqzhQBalnq
	 LXufQoRy9uvwRK4LG7uqTa6V8QceO/nT1HDpmJW84dKesi+qaSOoMCYlStXPNqYQZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M7lGDWVe;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E873A606D854
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E873A606D854
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=M7lGDWVe
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so294354166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028529; x=1798633329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=M7lGDWVefsFRO8d9y27cDpySM5106jf7b8enggbvQ3jRO0vcpsd3IqpR67UkbWRMsQ
         8N+GumO4mnCCRpEymQ2SNiuKdUsygG7G646QbaucIZWK3wNkvLI3yskwl8imJvpyUetV
         4QLnhiDw/1SMNC8VVZdztCS5jXX7yEWMKuQkWqYd8fJnUOukTeYGIdNvVZ2ovyAJUd6W
         qJ/kJbPaBoIQNxbNXWpzhQ0iZOvbuwletD1V5zUgJ2wzmLDCIUS8ZqNPNOL/Pn65VDoU
         3RpwQ/K2dwCMqEklv0wVHezDx3xpM32GDKlHNhyYtoaTu/6z060txFO1Hama4S1mxoii
         UGlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028529; x=1798633329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=ont39A8FUmBQoltqfvc3j5RZlsrC+A1MNw9qxitmtAboZTszU8pMzgPXIa9FMpjjFN
         W0KDUeRRFG7efqt5x5aoDFXMvk/0UgnjNpCqMd0geogaN1VzkNXCQLwYOajwkfXnexs5
         K+hgItfT83pEhBgQ9A9iebGIMb5M1rxqeWGaC7NjbwvFL9PwhciJF+LwMg6wg/YS6WXt
         03zPh+P/wyUtDNrnFiYJM+bZMwTj6fkS1sbD6e/8/0GLaR1XU0WBLWRvMwtPSFpFGyFz
         JDHRopUUObzlQa3JJ2vTNdEtYkvk+hBRtg5kTx3/ZrGgPHJzJtjkJBG8t9LP3sHxKJqe
         IjBA==
X-Forwarded-Encrypted: i=1; AL+hErHmgfRpyi3XQO0a/PLwoDcO1Qutj+mHdHNqp2CDT+zn83DtwVzpNibVOTNkVnsxML88MTTPORFnSTx+Ltg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlvHFcnmHW4JeQ/aDa6EDaI/8AsJo/Uc1KC3e1SRk8hFOQAYXE
	vLraNDJMVBwfSwXUttKRmbbIcS7NsGRkCndP10sQHelgFLMUOQ8cgJXdTw+OylxZ5w==
X-Gm-Gg: AZFdTZd57ZmCsp6bMOcHtClc8PZT7v+V8+Rkhi3R6pI0k58w69MNcxWtMMuuR74mJfI
	oCd9280HT8ZsL1VFVV2XxxTUhwC3YXAqO9qHDkB/oo0N85ylC6IuGCNLwW+6aktCLSFyKw+63cR
	76JSiWjEyYqG4c61bEju8cocO0cmo4oE7nYsXomKzTnnA5KpgC05ga4kYPgNDlJJmaFb+hwr6W4
	5IUC3w+ooRm1b18ZnvxZsdoheUpuN5cl5PP7jkF5bR5UuZQ9FmQ6yrR2qjRemt7B5e3ILPjX+qY
	KdLrQdcmwV+3I54aPU+dYGPIuIjaKpoW6UdS/HbNpP6H9udmxRM/onBeRuXq7aOMk730EuieMGl
	lLRaSm2b4IiHhB7aQt2P7KJsrkPJAi+jYthb5meVWWWXDtZwnd7Z7zy78SXT451VVRSVVGbKWMl
	6db9hpczYuiPNktaQHYfU9iUs5E3rRVVvKU4M5ebyzlKWLtUn8+BiKd6yQkHA/d3/INez/vldOF
	EthihcRLRJmoDOLP6a6S5Jqi0xiP30wR47Dt7u6zepXzG53QJD+MVzh87rYWLljXtPR/glCqqTH
	K9fssdnB5z9GJlTve95Eb+ly+uSGdd+zYAO7+Zz/ejjd9P0uz/yeHLDwlnFEI+9B5nfKUeUrMcu
	JUSp+cugQ7NsX36O4H14m5XWicjmfkEB5vvAvi25QjCB1uXj3qxftLIejMGNTHF6hJGK3ufT5/K
	9lMwT0ebGxKdOBD3bQ30+qA4Cyviy1jKyE9UrtcY0u3XsgajGDJMt4im7Y4AJCqu1eO/vVNfrSX
	mAT3JROVvekOYXx25BjRBSlIpjDN+nvG3pMNQLtCo8SnP1VgqlZddC0xaaUB+93SDmxFEu2ci6d
	LxDP4zLqAG9PnFI75xhaOzPo3MnPLJBgVknCgxReYT8cQk+Sd2qyhCk=
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id a640c23a62f3a-c59ea81ac68mr383701466b.31.1798028529330;
        Wed, 23 Dec 2026 04:22:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:52 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798009677.git.julius@bairaktaris.de>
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

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

