Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032407;
	b=Z+CReLgPB1LGsMZlv2KNG2FwpU02pASm6qpz77UF5QcR2lxhCTt1mD3jV5mstrpJG638
	 uvbiYPs/EvWNP/x37NtslLPIQ0f7jMHmPAUN0riT46zyz4/LozvWiZYKBr5ICj9Z6Yw/b
	 Sp3S/mtjldsGK46CtKByHfm/KtmyVfcdafNLo3TrEM1Vb0aUGwsSspKDp/TpN8beJevV9
	 AVis5f3scbS/Kd5VpCuIr1b0IOuymIPucio9NYvizUNRTdWGVqUSyPQ0Lw50q/K0VssPl
	 cgEc6LBL4CCMix49HdFI5ZpWYfDKehlSVrMFt65DNQvIa6G6wM55lY/2Rn438uDfqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
	b=Vf5x+TTtYbZqUNvuhCt/aD20oAOMPhSbWSitgb+D8ouGKDAO8FkbpnF+qYtnARCTSt+1
	 nSwxtI/6A9SEaCqi134oWQHoVFt7y05Z1iAizojQpsd5OXVMe8+aFfWfYRzJZwtUcoPSc
	 V2ayB7/sVbsSdVo0qOQIfdtd8y+wpO87CckP2+kG+5qHQbrXl5mdpxq921qrAy2Y9cTkX
	 /TzVHjbOUsT36nQdSWn0RtRWQSyailpQ2RV+jKGB2i88xvKW3//oTtB+J8IgJwSvQhS/B
	 zBq9+Z2DqQZuDllfhyisBud8xL7TzHRTz8g2ek1aNPGKx18H6fmgsW0RVJohIRDd3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3wPv8p4;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D569606A6A4
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D569606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U3wPv8p4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c559e9bf774so246793966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032405; x=1798637205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=U3wPv8p4RUKt2dijvQ/nXpSL4qjvBkGpFRAkg1uL5B8zZ7Wro8g6Jg6LNVap1jNYLY
         eLIiI/wv2sepnA63uQtJj7qH+78d95OSjmGOUPEvZhKYK/4R4m1XAvymfMF5x7BkN87w
         M2uqmWWZ8Pdu/jAKhLiewF38aLLq1u3r1JPJhmw3f8ZwT+cUWJ1AlLX2FfDMUtYpncx7
         grolu7TSV1TpMxyypOPe1aVJ5kmCLidLWOXK624m3ZEu8FTNxXbcq32QRq5c9XuLteCR
         RFg8YX3UBKxJ7viWoZAOJbX1QSDLDkj+MUYLi5cJ07iBI/W3nAuzyOhqobBaFQbg3H0E
         1rLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032405; x=1798637205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=297k+X2RH48XDpl61kkSSZFFAmB7XNBQmyL/Mv44iyU=;
        b=jdEP4bmgioHF26N36BskgrcXlvP1BmzheTKwvDvJm6M50cGnoQdpJS3JI0HDws6zoy
         /dZGe3+RPBIKTE8t7FmLHmmH1GZWveU0WvVCvZwsvOOJols9DUSBfLx28fl9+Hd8Mwl6
         xPivC+3v52k6z+ZXIrridJljSDD6I6o0M0T4I/IXAOvCwPgggShF0knp7wm6HlWxAZZK
         e+qgnASWP/SjkacvMtAVhdFQYaiQZBftcR809isCAVR8o7/gFFCVg45+Vkzo5W40VmED
         gFyQssChwPmYzwK+uQujKWbFXC+FsCIHsGh7GsbcXzQQm0WLPN3A+aCpRUCuU6rorvQC
         VNRw==
X-Forwarded-Encrypted: i=1; AL+hErGndVvFVNmaGkDU27prcL7Kk+klaMvT6KLfNo4tJa2QnK+iWDZ02VYLx20k2X0UmP4X8kHRh5sdPXYeFb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fCVz/3dQ5SDalw2LUoI5rA9ETh3lTErV8896UsHnAzFjMG0X
	Epwmb3CKh0TH4FEUV2gPEoB1ofdzMXb+FrsS4o1j9aqCx5TDGPSUXPXB6GH6eEotSg==
X-Gm-Gg: AZFdTZeyhPU6Ch7H8lpmIssjdbUhad2Scu0fUjm0uAPMCFqG4OTV0j3uBpmJMYzRHOk
	idmKJbRq96XSJCdQC2zzCo96uKYLjMkxrQ8/Nh2qAkHbON2vP7RRuEYl35mSnc0S/9AUPJnXrKP
	I6ZFd5XOgKQsfPxI057MwYZeVjTPROgs6Ri614PhYFQhbyKXNjwyPD2qEKqHhbZ0F19a+3bmJrU
	Ni1LaLlD3WczXghvznLkc9IcxtU9TGT0yoLaFpHuKvPVmN7LZME2EMaYy/6pejO0hHbnin2hm6m
	kLvPaIpnEQhBVefzTCRNeN4MwyIlXSA7w6L6BpGEImcM9SHBR1FiM3NeesEHcgqdS5ZPSknqJRs
	nuIreTp5yj8A7BXbT1u8c4O6812r+YqDzRqWLUgtJJp4Q1/WPOzEVEt5hKNjxJWVzD/MDLn1Cs+
	sAo6vKKZy1jMsHTteIa/m+QZrX9Im69sIZWghZCf5degGssevSH8xThcZtqkKW7fBnt3wqQR2f/
	aEQMVEwA6SiPP6/vU+P1t01uJ8KZ3RdCaLtBBPIezfI2R/iPC5i/M3c/cTG3Fyl7CaigpEeoEvG
	T5c3fCsSWjzLlIsKPW6rtGKXUH2K2OmNe1gC4bNW8E07w3neBrKYOIhqAXrpdy0encEHHrqv+y8
	TKqUt25+NDcVrqZIV+ijYhM4QKXmoc0YBD4A8z41Uuda4wQoKeEBiqUks3kLN8WDhWN7qN74Kat
	8kQXC6nui6EeIyZjTRTdRv26XxTSzVHhg729Qk8ycR0moNPOSUznlWZfP0jms3vAx0kJCRA9IyP
	EUsmYOfdc74cHWAG1aCECrNhls8yTLYAGzrSWdfP8ijUSqhYepE7Dq8morALETnRy+h9UWxVagD
	9RmQQBnJTc2rGdOSCF/6viXl887IsTDbNL0wnV4Lk85bOP8z/ZQsuCI=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id a640c23a62f3a-c59ea7d3ba5mr461835966b.10.1798032405529;
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:45 -0800 (PST)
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
Subject: [PATCH ath-next v2 08/14] wifi: ath11k: clean up the data path of a station whose vdev start fails
Date: Wed, 23 Dec 2026 14:26:27 +0100
Message-ID: <c38440d5d594d203cd7b7ab35a363e41840df1b5.1798032364.git.julius@bairaktaris.de>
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
index 87c9c596a1673..9317ed9278a8c 100644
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

