Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028504;
	b=BhNbhHwi8U+HLkaEndTp+rSbbmTwWrZjEpviQwvyBLxT1xNEikAtM8vfO/cXe/K94b+b
	 UYgJqVUmg3u8tWT+QXP/KsCRMeVjRA2rBp3MfzM5yRNq66i/4GCdFmhjLtP7CP+YOgbpa
	 HBfyh12+HEFGJ0f4vx6FYWyvmFz0jPsQSbqGEhVxNj1DG7eVGbjMkw3KHcoXTYUBJRSsu
	 eQ2OPtVWBbkIQUpYTynLovzaheLvSJwWDcQZXTmd8YR+rhu+UuyQ8xN3ISTnNqEm0bY/q
	 cMQc7tOhVq6f9i9wz4NoRHVnn3XrMSGzQq9FM9AGW7mvwah0/kK8c7AGm9h6HFT+pow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
	b=iNDpO6UZLhDtdyy2nhKdf2oIDwYYKy5Wz0BbJxsSWZ44l7F/9cSFQROe0PI/6Exn+Ddx
	 CtggSFWj5VQoDkMQcFL2xCuSfHPdRS3r3TQ2rx39i7aAna6lNzkZD5Ws7xnw5/b4syRJt
	 nU0bAGADdLeC4rnOPY4xPGaU1LY0X4GrI21B01qf1dbF5jWle9ONa4hGgavzxjvuHiqk9
	 4ulgGhJ3dB4/8ejX+E8OBLoIsvMyL2PLMafpvpX6kC7BlefBTokzIYCt5vSwo2b/hj1aI
	 YL8BB8lDwj+gOc1mFB22924grKmuomZAFgebHlYy9LOv8qHI5iHXTmyxFvXb1B51oVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KjKehyZZ;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E833606B208
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E833606B208
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KjKehyZZ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso1923795a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028503; x=1798633303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=KjKehyZZz76ANniRv+v/O0E39ZOf/yiEwS2w/JXL7+3LpbrTb3B03beBPtPa1kObgd
         rM3pTxwknUILzHD7ngjCcgO1GEdkt75SMKXmwJzU1TLuFP2AizW7Lu0rsd1PxUxKo7Um
         oKiT3Zk4avcId2NJxPq7T9sEws+2iYAJxXeS6Tklnjm2Daje9Y4Ak/5EPRERR+CclmiG
         jQ0LxND6NkjXiqCKiucQyipKi7e3+Pvd8007G7XvLQOf50nRIEPPpZgm+rAe7BPNbZrT
         eMI/1Nk9Zyl7/3V7ey5dHZQTtIl55QfaayqYqhPQnmCPzk9rXp6ztlx81stwXoJ4oBDV
         f4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028503; x=1798633303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=pvD/Ld4x5fTwogRlnyoERqEPWtDCEJ7sqqfx3FyF8uliChuKBmlCRztefHDeq4+Dbk
         wroFIGzaLNIOxqGyX62P3wu2K39UywunE+XytjfElC2t2JNwEyDh9+aycXFroGAWh8+9
         QSK1m+Gb+EJBK5liWHZEqHTUcJo1QG1RDYPbP/RIRHdVa1oYPAo6/vYlrw6ErFL5HYVl
         V4aFeA+ceU0LzHg5ubJNFWVNio9hQBENZ7cYSYkdT09Jdzdnjb0AOYQD5geR+7bp22Ll
         rJ7jmbPZ/MlDmjJaF1mE8WiyAXdKyVQfhOBZ4D9YEOY99BGRRzkGSG4EDotmYyjz4g/9
         xcug==
X-Forwarded-Encrypted: i=1; AL+hErEQ0WA3EKDf5BlRtX9IE4boNgHJbtgqPAdgSJrGwoQeSpxZTXS9HRcFNm+wUYdV/ywdrpZ91iDSTW83Wgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaFHV9gnTW19b0cOFkaLQTpVLa9vVz9AnsQEBVnZ0aR/u4KTmn
	zJZFIUIIgI8dsXiIbSN+xYVdup+tEwhqrEJT07iAOi6XTiMnPj7p4dvW1yGVVgh0SA==
X-Gm-Gg: AZFdTZejn+mB7Rr+UvzA7bVf5dD62COr1YjohFRIfcpgYYPV5BG8Krc3vLW13oTv7EV
	yWjHqeIl0ZYbyOQbOds+Os41IKRbR2fDurAgDIcRYEbCE0Do2ivBWg+/gvqInMUavMgW1xi84eF
	/YqOyGECxENwqz+AlqykrbYpu//g4bT8lwZq86zlVW0brJKrQBVhShu5xuIeVMIDvySQ1sHcQDG
	rrpzT9I4S7ZsrgF3rDGxHcisVtYmhlGUxMTF3NDw0eUp4kL/Bfutretg9fMXHN6jkPTkXyv2kt5
	MgUu2Z/x5x6/2EQzKfGVE1up21Z6yurS6ltpH0GVMLqXKj0AOBhL30sMkflGiQWdE3gCwm19UTp
	JxcxUhq0s8+C3uInPPjivyWQnOdbtlIK4fJxTtlnPcsPIXBZp/9QKDA7jo6jJL17i3nwQoCmMYC
	9NGGDW/NIGZ8ruQ+asjJkr8dBWuLHGcCHxom1czybvyn2MTmkq8VCfasi4tpN+1YiF7JTLRbfGh
	MZpeZx6E7du40ifEpoTrk/ua/coDcioX+oUYakbk4ZtrF5OpEeCsd94G0y7Cavms8aCtxhxWoQV
	glKZq+BHhfyqydRfGEM5Sl+jJaGCXySFhKB+1BfDYTbEvh0WZ5Wf9BfXl13idEt3Gbgj1cYTrKT
	nR9eKd2Kcp5NET8Tv5bauBhqNFc7nludkvTypbjKJ0Snwhv74yBeZLtOq6eeDMtjyDqNK0muP5F
	ESg29tMFBZ0mxymxDhHzcFNgUAE7pk3i8dRr4LyHcMDI7uPy76f7YAM/8QrDp514XDaBW1aVKFM
	m6JqO8Em5wURhpB4tq09p8+EFxF4AU0zA/oH86mO0iLF64BN8TURBKdQYvVn7VnRz5zTCInva4n
	+rO7IAiocMbdaPioXTPacsU2SPNCigDnZA==
X-Received: by 2002:a05:6402:1955:b0:6d3:f4b6:ad6b with SMTP id 4fb4d7f45d1cf-6d3f4b6b0f7mr1963340a12.31.1798028502662;
        Wed, 23 Dec 2026 04:21:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 2/6] wifi: ath12k: use the receive chains for the HE receive MCS maps
Date: Wed, 23 Dec 2026 13:21:34 +0100
Message-ID: <27cc25a9611b8d909c8a649fc1f46f5ec1cb4b73.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

The HE receive MCS map for 160 MHz is made from the mask of the transmit
chains. After "iw phy phy0 set antenna 1 3", a radio that can use all its
chains at 160 MHz announces that it receives one spatial stream there,
although two chains listen.

The map for 80 MHz has the right mask but shifts it by the position of
the first transmit chain.

Fixes: 5ab7479a063d ("wifi: ath12k: generate rx and tx mcs maps for supported HE mcs")
Fixes: a82ce08775bc ("wifi: ath12k: add extended NSS bandwidth support for 160 MHz")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..ccc5e2d5e24a1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8991,7 +8991,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
@@ -9003,7 +9003,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < maxrxnss_160 &&
-		    (ar->cfg_tx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map_160 |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0

