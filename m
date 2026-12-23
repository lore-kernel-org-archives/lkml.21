Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028833;
	b=KG8RP2/v1ozpcp1m+ZZpIYhU/j+b6ETCgC+wXr713eFb67Qe7pyJLo7euQDpm/g5Sf9N
	 Qhob9x7tXhll+jOfekTRkwrABZIUkIr9CnkCNOp/xNSDbsY5nTlNG2wGYiPzJA1G8Mjlg
	 NH/ynuCTYpFDPOZatAqH+Q7dVWNbvsSeQMs5HkRm1rRuyuQOqDdKv/5d2LlpZ6P3ltc1D
	 ki7YITA59np+pAUesLk2XQ2LFOT5+0dQC56+i0m0IJYTz77UhlHcME+g1RPzJnE2CxRqM
	 fbBv9+PgPdjiKy0wkfDftISfJd1bALytGM/C4UMycKpxmWcvAz9mfURd2Pqzw5y8ZYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
	b=K/xXZGfrXk0x9rOcpztt8QuyONjjjZPGmmuXXX6hTMG5yipmdXEixs3ISk93iI2XgobK
	 Iqr1+eFaDSqG1lWpTw4rSeLIN/uL76C4IzhYKO/aD1BOGbavJ5bQY/EyEuvI5VG18EBHS
	 YOa6+CluXUJUNtK9VpO8hzPCnVLQbxjNe7K7tNI5h/jcDebECQZnI3LoWTBpx7KD5L3rN
	 dIw41Z/zujjeYZ/WtOYtQvrpk/gOw0M3IIhZNMSbRLDLk5n6DP+aq2YMDxnm79nzs73qp
	 5kF1j1sHSqdZSJb6TIipVJzprln5vx+muoZdGRN9vBJ3i5LKn1lgeh1Dyoq4g7ccd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pnq7cE46;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA403606A69C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA403606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pnq7cE46
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso310160266b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028831; x=1798633631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=pnq7cE46p84Il4rsH2OP7X9xPNiO2KDY52sxP/O+K7juY5CaY2HbJbIzbibhOTv06K
         +wqU5Ne9nnRWkYwGnWJVFrp0xJ/ThqH6bByZLO7Osj4p7iziHyGsKpVZ9ZxkubeZsu93
         WJbSrNGt4ULLprIlQIL1W2Sp4fcfQRGmT3z2YBM6N5i6qxJGpDix3pxmoBouI1mKxaRb
         HH2UQ8AmJJABK9lATu4CrLpZqJFV1uli4Wz9zFXCev+sJNHJR0tXfJNg2ROiE+oCb9D5
         BwO1Z0E4wFnJEUCMBWWypTBGHCewHdden8NDixR20tKzx+JO3duxEPLhccecfQcVO630
         iFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028831; x=1798633631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=Q7aiU8AS6ykeVf1gagFrhA7S6CdCEl2HWduGY5mAdkbwgn7zUNV6aPLpdlnzrR/fQz
         ig9DV1oLM9EUAYNZ82KlC/MehT+nkyJ7JNM7pJpB7oZpWzsorQw7ZiaoKUAaa+gq6CZr
         LUD7s1/yRVAfuVXKdUB0IjFKs0hdRGnigvqnN0dVeHeEGdL8sz0ToN6sEFw7aZ3JrVvU
         r0xrvG9wK8vw7YUrW7pjBUAaD/67kAEkjfOUNJKLhvtqrjIkrbs5eUAZDc+0z7WLoATd
         3eDZGIPiobVnximbnldjozBcJZSdmPNnYut3ZEiTTES8n+jjJkhRh1+yLdz8Drct/NiD
         ldxQ==
X-Forwarded-Encrypted: i=1; AL+hErEwgEDphGhBQhWzqgnHQAxiUIU87mHmwtNif7u+1B020tgRNDhpdWtSqRWGNO6br1JmHTkBcIrb3eYQkhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uENDo0wQXtPdRYNiAblSHQmD3gKz6pnmPuTLXRsJ989YsGptW0S
	SJCh2kJXB5qeR++K71+JOWk45dqyM2adZIf3mDefBSkuDYrQKKmgmGjEPzxDOyTiNg==
X-Gm-Gg: AZFdTZczpZe5nU8dhH3JVJ50Z1K/FmjhCwnktAF0MV0f7H3x9zEGdl+Zh6jpK1NarCs
	CZLZSZ1X6UImbOvob3Xo2XPnS+HwN0F5rvJCY7keOiFiGMkq2rAjsxAZndbI9waCzMU7Im581bq
	uWan7PnbK0Ez/ZfjugV+AV5uffa85rL78lOZcmqZL6vnynQ4qlLgyDggKMdaF/yqqxtbf/ABNNI
	xpyIIhSrX9EomYqgq0xRBlPmlzUuxuaAlXZ57oR8Ft+hOdGd5DG4xSU+mbgrpo0UOPFir6D8J5R
	FA3eLJB3RhC+jbdKdwcWfSOZXFvTWU37PtoLawZC7F3+9/ui7p4t9o/Azst1TAgINAMO02yKmYF
	iVcFxY9xjkRBTmyjdiqBmR+xESBX5JIg42M9xTOJBpauvGF8U76aoibK2nr2PZIQZHDCagucMOM
	iPyUnW7ROL0EwM6Nh5Gou38HT6aYDpvHg/qO/23JRxHOtoIl91fTvJfE6Vv3zJ3G+1WdUDO8WIK
	HoRFRiE3zj/Bze6DWVYIc0iBS+4LfGRqCFImxhnU66bBvwIn0qJumIyxaO/vGrK93AkvX3wLWAc
	gHdLgULaD3mm5oCUahtsXhS7k/LJWU2PSQspT7Mer1X/Wqxa1vp308klLILSoMl35AHAscNnrOP
	nnqAaoPHmcmn5e3IKzbVW3cjBbpIa6jC+5zmvmgXx2z2At+mHRLmE29popjSNsaVO+cqhM5TJzI
	rMdCuCkaxPcT77zDZYROwKwo6wLh+fbbD/+5OOjWR47hIXm2MgkYDRav0Q6UekIM63CGj1TiYBc
	KUH/YNoh+AKIo+j28oo8vvEKaDvTJJZn+rmw2TpQH+l1eJLJTfR6TLZWKmSekkKgrn74APV5z5a
	eCyOOeKoV5Qxh/60s8ZYQDM0QeTN0opkRg==
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr366203766b.32.1798028831276;
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:26:56 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798028779.git.julius@bairaktaris.de>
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

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0

