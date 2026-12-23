Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032403;
	b=CNiX0XiSp18lZRrLyNHIWAGctqI/CLJVCri+KQtWDUb0ZHIeZQ9uxPYUyc6h+G6HC5FS
	 V4RhyiClucX0XzywtXtOGkkI2hINJa7U7Ys6XmPUGToVdqNBvEwz8PODPfmuMUHRepMUZ
	 UC+fuYAbQJYqnUdQbU+v9Rjb3xH6/QsGiyfuKg26gcNwYaK6K2MCWw2veV7ig1YM9GDNz
	 S+WwwyGG8Ii6UpdC7oIi9SQnY+aXF6cYL2ttvGvZ2rUcSQ+GGEwJ0pUwoA/hRRaktwJm2
	 cP6G/ub36fj+TzH/Im/kFM0owG+OjroI2tYHb8lTBezvGejQ58oMoEd3nNyKrJhHsBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
	b=3MlSX6g1L5zpuZw7cg5b210re1LFSB5shqEzXRdq6b6htsNdnRcbYXMvDmiRMQCuUED9
	 tJ0rzR4yk8b9/YamlMALedt5zWUO0ZU7rHBV5Ckb9HPD1WEWIJRwBXa6F19M8G7K8+whm
	 NxSjKtgKrL2sZYVVhSspVHw3/QAGVMcqBzXirux5aON0azwMYvynfF6xQBl2qtPc4ngEi
	 W75nLrsB0Q4NM/8wfG6rmVdwy2Cf2/rkJDO+5JV/Ow9uU8Z3SFzBykiLKJZNrLsFZDoW+
	 HDR5wFyx+XgwD+poKavb2t1j5PWCQ5NIx1o1mewf2u+5+93nXnyrOcIKrN+iv0bP6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WNWJ1CH2;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD2B606A6BE
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD2B606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WNWJ1CH2
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c526cd606f0so264077666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032401; x=1798637201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=WNWJ1CH2TtUdyroLtLMF9tTNFNW8NTvV4YdEfVPU3MPfXjFmzoB7JIS7EehXOwVBud
         IjoDJJsPPQkcM/UQvxPgyHIw5DsnVjOErQ4h9+dZboJoaGe/Mj1LMQuVOvW8x/zrQ7ZM
         7haDqIqp/d8bH5GX4eZjqDPjqzKEnbQ6HDgIR01SaoiJUHz+rgKDkA0YZz5na7iJeVkI
         rHj7Dax+yJiSnG/APPbSOXqcHzyDgjZkpCtq68pjAFPH5Q7ws3OwhXtsTZWx7Gfmcify
         QEuoZ9cJOexisQ2qPzwM879MS+TYoEBuZMjsddhP39PzO08EzKgDQyAg2lOV+oMHov6l
         Z8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032401; x=1798637201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=DdjCAd82xpE5yu0FJGQeMXpitQU+NMKgsitrabm5Z2LEIbzxiFFbUHGqrdkwIvDteb
         cBohWoDT3Y1mJrfwL3oNmjTPf4ldDx+nOCZDF+bUNrCyqzq7Qa9h011weR434ZCYXYFR
         QV97PFDYVfyIxv7OElAPRNhsWGIuCf/UMvGA/PNCZvvjtlAxgKBhoRgXXNgdh52FeqB6
         fIesnguW1ykEDs/i/DVbeKQu7vfd7YLQhLzQEB3pjh+/EGyId6G7YvUCGP5lr77ROfqQ
         tFKggzr4bv4N9TrRHacP3YUH1SR+u6/eoepuySomjUatYytga8U4QD1ZpcUgaAQQERKT
         dggw==
X-Forwarded-Encrypted: i=1; AL+hErED0nKOX8Wpj8TZwfyfoqc6uUOTMkbipZ8AhiKAdhMYbS9FC5essf8RoShOBhl8QcyP4MOFNpstf8cKiXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGPVbz91ZAeI+rhkBuPkR/NiALTv8DECT40yH2rZtp6wJkEhX+
	olX6P0F7HvNamSwqNXKikb3XUEamfU1pCG+jZQmzQMfDYPYSYoOaeafNnUgHiwQXLw==
X-Gm-Gg: AZFdTZecQfn9eQr+JK99ObJxauPEchOG6G+k6c5r80vk29oUxdiKv69zQRdUGRTphOz
	k1Q3IaLu01EKcp9Bvz0L29gBv6cYhe4ZiGy3TaLZW51YxEXEWS8Ny8NTRG0E0CgIeMFuxzP7AL4
	chw1OGj56MY10qxRKIXaQCfU6zzx8jE2AwxLCgBzN98I2Kf2w9/RLJ8aTzDWQhWEnaxao5eNSrB
	HnUSG8IUMptAgSrcWC7rXVW2fFQ41plWCY84hCfQthRZp1zf0Tu1tXIiySZWrWNwIE89Lo6mEsx
	o0NjyPzavGz6bVXY7i4QY1GDu8U0eKvypnxTcBvV6gFCeXkvKe1v+8fjDNg2vJN3wpRQGyQIvP1
	Z9GnaIuTqtS74K2B3J3Q0nbRjibfU9xACPSk/VAHycU8U+XDv7vpcEZdMbFjCHDsWkOVFFgdMul
	vSVKa/DKCWmqyozo22KaU7QiHlnSBejFW5d4niK0/RK0HvcljjuLwrto1JGYPyXsfuqYCR/njw/
	1qeL3oIPiiRs7S1NRmuDvOaIdcA+LGVwrmY71ObPAhTEooaW9eb3GT1SK/TdQkstLmZPbtcTOJu
	xlLtFRW/WQVdNdyTBj9jqoTq7Ay2mCIiqfvuAfqm/zp0I/HuiKpq42HdDdHQuGD/OcTrEKicPLO
	JXFDUt87oyhpngshJoiNa4LSrkpzaI9hpOm2t3960lZZwJMpbF95qcUdcORBOG0t0uvoxGFOSh5
	JBtD6FLRu2gSTUGf1KkLvUQ2JI7I528/l6sXUD6Jj8ktkjUCW8VfqGotE5xaEXPNcwtHa+nrvpp
	NgZl+7pjqS/NwknXdgwbxX/CWjrBNs/sIzZpvSdxNeezWrW2c5GYoz/LxHWsdRjgbPQjCEHAQAo
	fPdEkX8adW7MeWy8OYwAp3u0mZnJKhSdzA==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id a640c23a62f3a-c59ea5e33d9mr352464366b.5.1798032401313;
        Wed, 23 Dec 2026 05:26:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 05/14] wifi: ath11k: read the station of an HTT TX completion under base_lock
Date: Wed, 23 Dec 2026 14:26:24 +0100
Message-ID: <0b9de5356548857ce1d8104c3e8418c885473351.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx_htt_tx_complete_buf() looks up the peer of the frame under
base_lock and reads peer->sta after it dropped the lock. The peer is
freed under that lock: a peer unmap event on another CPU in between
frees it, and the completion reads the station from freed memory.

Read it before the unlock, as ath11k_dp_tx_complete_msdu() does.

Fixes: 6257c702264c ("wifi: ath11k: fix tx status reporting in encap offload mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e54e2cc199fd2..82cad7c7c514d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -374,9 +374,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
+	status.sta = peer->sta;
 	spin_unlock_bh(&ab->base_lock);
 
-	status.sta = peer->sta;
 	status.info = info;
 	status.skb = msdu;
 
-- 
2.53.0

