Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594779;
	b=kqEE5Tt9mM1SIcnvUWa06oJVtb9e5O4izjkHs2JhBGk0+4T6cXYU8R+0/6sDiidk94dS
	 ANa9cr1cZHFbNRzYXbN/GE3s0zdA5TggCtkShN8gKkm5pRpeJFPydHitkiH72WHcm8tLa
	 8y/LbL5j8DBS+pjON03tinqSyMgPC2z7SFAuehFkKmpiLbwxtpR5KVTiGQSBCI60zo0S1
	 F7YQnWTiFqnHSJBaV/QMesq4okuHhaeK7WBtsrTVs7h3Ex1M7dAtXyYIfVkRu/fl8tzNF
	 gz6eQXtuErFkP2TcxWYqmnu/QHlvuGFLkwEVwWCXpghx22Dl65I2KzGJwuPIIBBq9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
	b=1DSnjRlQBxOmtTr+QvJx5fpK1HwS+2MQNL+CWNE7IIthmg0CZdS33xUZ91kE9WepnXdh
	 AmRncXW2YauzGPFcLrDNz0EU7Xj8KaaTWNjgj7VGGA+duKwLD12nFTEN4adC2EmNIK21v
	 YdNK0pORUBJO0WJElNzmjIhON4ORpWPdk4sNB1K3qHruQ0XYGtr88A8L+tK4bL+2fc0Gj
	 QbkZt0XcEqyg+xGtb3NhXfGWKGTGyY21jDU+Xfr479rJdI9pwZ2mHJasQAAzEsCCLbKcZ
	 OZItOW8Csp6EUMPxjRadUo0RCZy1GmB/BgL6OXnp+rVWu494SVkk9se/kdZJdwhB4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MyyOkLz5;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA39B606A6B8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA39B606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MyyOkLz5
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ee895fc8so260586766b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594777; x=1798199577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=MyyOkLz5O/2fMN75Dc2EkXxhBPKXkFKlkDdbVZJmrWxMBfeeLkEufXldxc1bi8bvpI
         VELyzI4h1my9YJnvMnYVqyxMzo/Lg7ysT5LBrM1IUL++YGnRAAIXSXRV0utaPaSJCzjq
         HVu3RHwxU+Qfu/40WCGrxTJz7owZ4RhuN+nBjxYMyH+ZYL2c9r+fHHy30alD1l7VUXAK
         aCbauc61i2grLxsP7j2WqVXhJG19N7UTtd3c0Fwl3hZGGOjcwGtj11/7RyKBlDETGCdC
         NvGCqOncZdwKW0dPMlmcjtIaRzQtCgKiClemENvSIy/Oco8bXVfMp0KIMXnpuaG6BWiW
         4A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594777; x=1798199577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdA/9694nVKiwj7l5bgNymPTOPeQ9tP/C55dJHC5HDo=;
        b=jLCFP0KZXGJgKS2y3jB+XXjufeXF28oOD+XJyyuSOnyGpkhYaRwyqvAxcavTW/3kBc
         jWE5lQHFG2zBhe/+2zNsqyu5oRQbaK5FoL5msKqLa49H1vFMCETHtyBOZ2KKEifOBAy7
         uYQsLdox25ETfGpwd5G/s7P87THw+KzllT7vlsYIJHQWI5042Gwg50UJjG/E2AIdYLAD
         tLbZJ9uIz9LQ3uO4TY7fKaOTmj8qEXEJEacrlFXJzDlrG6c6mCM0a7yPE/KASKbnN9uM
         9XQeCUdU8GL8jXaCpVP1uTXn/h9eA9E12Yms5DPfv5Z9MYDvZEpHacBO1xkHNA1P9m6k
         X2hg==
X-Forwarded-Encrypted: i=1; AL+hErGI/ncTg0GKcDUi7jtrXw+/iPcxy0kaph11cfdSNpHP8asW2rry/sI9rjZfn+TzXKPqgrYzuJ38oS5InLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjrwFtZuyqSJUMOGCUHNHd843xpqvNmbY8YEuIrfhPxaeA/bBS
	6l+ZnUFMB9vJH3BC7WH3tGUt7AQGruGErYmnOW7FJ3dPDPKRe7pPpXuuS34RvWXcIA==
X-Gm-Gg: AZFdTZcNXGSwJojgszj58E7a2XxpCQXefybrK4/r4qECY8lxqhPfxgNiubLRi1Ih859
	yn8bwixZwEcCjmaG/jj2P+Bn3086MlOfX/j2doFI6tUFJsl9yMPIVm2kNxB5aJAr4PmlsrYkmxv
	tFzkcyyNLGL+swItxTtJUkYSlCjbLK/SG0/AUJ3wosrFCq0KGUrwk87OGPclfasqFDH/NtXbBvK
	zmGePVYT646tZR+23Mw2gdW3WcxVTEh8S2HeS61JvCZvw2t9ZP9jbMpXCMDmLXDDBf/F5m1iJBs
	S4o9wGR9/Chu9yoq9v5A/3kTUSn60o0MJsYEzudOmx5QoXqsU/HX5ut+bjK+fequ/Hn3fcMwwN/
	AHntbrJfG6KLyGJYF4vrCOqU1H0psNSVHEauk4FJDIwlrPk9WYj5XdYEvAUOOfykfSePRPqSJUm
	XT8+Xs+96NOTMwkcd8mrSKStiH5OUjm1yoNDexqS/TN+zQxbzDwY7OS3IPU7U5Hr5cXluTaxgUw
	KZKhaUdgli0Sg0C6s+1MrqDBiORhhFl+6yOHkMut4zvS2sT+ql864XPOyuRntMd4zF1spMSjgzQ
	GTymGwVkNbS3WOR5xWLXvOSvTPsUNv8MgZ/LDaALAhONov4my1MTKqT+lqOgbZ4pGt9Sj2UKgID
	oQr6d3QgZP0vp0j5KtRrOLFmR2c6S8vdwzUP0V8wEFvdgqM+194DiuKwLQxN2FNGUx46m01KDaA
	mZwJzmEVnzmuQ0DYOTj6XAPVxjplDqFDz9eeaYUqfN42o9x22bGo5MjQY0wiF/q9E1JovOB2xAh
	eTXtzkjgAHX9fLbCb50Ah1BgnBbKrTJBlxcb0i0vYYpQykROut8L9/GC+t4A4BO/oLizsTWLS5a
	0WAQ9cy6807azq/ZpiXMFCztCa+dImV2Hcg=
X-Received: by 2002:a17:907:2d87:b0:c55:90dd:4aa6 with SMTP id a640c23a62f3a-c56a327905amr340977766b.6.1797594777028;
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:56 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 5/8] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Fri, 18 Dec 2026 12:52:48 +0100
Message-ID: <20261218115251.1475297-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

On chips with hw_params.vdev_start_delay (QCA6390, WCN6855, WCN6750,
QCA2066, QCA6698AQ), ath11k_mac_station_add() starts the vdev of a
non-AP interface after ath11k_dp_peer_setup(). When that start fails it
jumps to free_tx_stats and deletes the peer, but never calls
ath11k_dp_peer_cleanup(). The REO queue of every TID that
ath11k_dp_peer_setup() set up stays allocated and DMA mapped, and its
fragment timers stay set up, after ath11k_peer_unmap_event() has freed
the peer that holds them.

Clean up the data path before the peer is deleted on that path, as
ath11k_mac_station_remove() does.

Fixes: e7495035286a ("ath11k: delay vdev_start for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 09fc64755154d..2ca26381c5265 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9893,13 +9893,15 @@ static int ath11k_mac_station_add(struct ath11k *ar,
 		ret = ath11k_mac_start_vdev_delay(ar->hw, vif);
 		if (ret) {
 			ath11k_warn(ab, "failed to delay vdev start: %d\n", ret);
-			goto free_tx_stats;
+			goto free_dp_peer;
 		}
 	}
 
 	ewma_avg_rssi_init(&arsta->avg_rssi);
 	return 0;
 
+free_dp_peer:
+	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 free_tx_stats:
 	kfree(arsta->tx_stats);
 	arsta->tx_stats = NULL;
-- 
2.53.0

