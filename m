Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598284;
	b=kkO5wFPm70y0Y+ZY3BtgaCq4TQw0LIzP7u2zSNNIN5eSBO8HF9F+3k9lCT9GBYB0B5Tz
	 rTRQez6dF4lgtnLtB1kzEVevYifgVRDkfKPqvfEhWPhByKeHF1byOMiM8uUw3/mobRbmH
	 b7qn7AQo5DaEvYYjUg9rp4ryX3CtPYnTYgESM/o9wEpcgTc3Ez4xQRt9KF/qByYtj+7I1
	 eRXv8VOEpvs/Mufm4lehbrHzP3Rhh4/Lhatj9yd5tv3dtMbogttrHstBu8tdZpDlgTmas
	 hPtW4T3SQmBmdN4PFusw35TmW/7n/MvXxC7uj0sCivGkLDI3SjJWjcsAY+EKwCPCb7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
	b=ExLbKFIMQgXbOT9tCR5mk6Xiu6FG14Csp2+o4d0olpAlpf4LBODcGmGC9vD6lEDLDR6W
	 pj1Kb4xT9LVlSgvS7eqfBZN6kZJYiy7IdgtKC47I4Dc+pjwIUxsFkkk/zZt7HpqrmA6h1
	 9NzlQh2IQI6ReMiK7UQhQetPXI2QqkEy55pAH2TOduCK1FpdVr/+OrLQPvzTS/j0aL+IT
	 64nZ3I1ju4Rc0kMz0ozZruIE42sVXxV70e1849M4kiGBkGPGVENlnVNd+/0i3frDAGDIx
	 j2YOF6Va+nDorkLUm3g6FH0Ml00wg5/J3nIuSP+j22lZIH7UzLLCSffAShFnK9yaY7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ObDAd31+;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782E3606A6AA
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782E3606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ObDAd31+
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55435ba668so142715866b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598283; x=1797203083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=ObDAd31+RQBW7UUH68u9YYIgcjkRqVOEsOJ7VHkA00sdzbWMr6eLtMwtQHJtpj9r1O
         U38xS6jh5Yf/9lTkgZDcuzcxD/sVKd+u2zsfJHzmkyRoDMvAzKxofHdhFCRn/p2z0q8s
         hlA3/jw0RAx/whOEL9xcYnqx4yCwE3ngEZ//S26cm6jO+YfbR1md+Ir7ymlqivnrVI9D
         YpHQTT25xbQ5Z3JeqflW12lxL1ofV2I0/VD+y1wM3nYoMep3sWRZybmRhNwLkZmzRQP1
         8S5zDl9Bd1/2l4C4iHdcMlY9JDhwyJQnh82Ktg37uqsI/edgwbSc78okPWaGI+nrt4kd
         egfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598283; x=1797203083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=AT1pafb5tE1rK33vAJJ40R29SWjoRvPpdMwAanDQuBBlq43DFNGU+bexSrY7FiNnvU
         PpZgNntlLixdB5Ysef/oNJwzEWFYnYAC+pd+iPtmmUFo6ds6jP1unzpfXjwP7DrCkz+E
         /fJKcU+JXhAJEsiMXnUlBfAbgUXeewZa2JMgDZpKlVNeBgH4KwLGxHYYQ1KPDSajZbup
         v9pNIHnRWf39H9pJwbceDyXf/QsF4XJ325jTepalsvbc//UU+mAdTr9Mv+OZFXYTrELn
         uaOycuZqWV7X9TshtfYoGwEkNPSAhsJmowaOIpoD/7Uf/cBg7sHUuklR0wxTi61JuEGh
         jS8w==
X-Forwarded-Encrypted: i=1; AL+hErHMG12gyaVAj3TSmVs0mf8JmF1nZJSf8nmO3TMwLl8q0xMoEHptKi2GJH0nX/uXPrys1T5dvtmJf3+EKIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z836BE3v0ZGU8NFBpXXt4/FvYg7Qa/81Zc+SU0xmVJLad1vEGOm
	vYmO6GrTaEBEs0n5H+DOzgngQcbdvdQSTCSeGrlFXsWyl3L9DquqJYD+9QYheKXRfQ==
X-Gm-Gg: AZFdTZdEHWIIWH2LlyKDfYVYKVa84Rn26qG6s7syNRvQ3dNQt13Tj6VvxS4p60qc9J8
	XOclAn0yvFiowOTJaqxypvknyUXtIbJJ8DizQZrsTl6vf9+tB3305CgqH8HZ772fIl7o7SV9tHQ
	bj19gh2LllP/cy6etqYeJl2Mo0SfgN3ys5yI+/8tjj3h/P71JJBOzaK3B3inNHYAuHx6jJgKaZw
	/yavLSRq+QxuXa1ujwwgC+PqlIsFOIuV60VL92H5wgeAMS4O3hjyIKxhiUhlsAO0cZeb5D1RRaw
	ICTBUUPY7B2ZSNghxiAdX2bedMpZp4O3EuQOPU9RA1RYF9h7rb1Yzo6oRnZTRnOwSr+gfR7Bv3E
	I2NTHOh89XEhVIt970JvY4G0FW9MWaePy03LLFjdFjpNsEGoFVm830DcVAUQ5outDakC84LoBa6
	4BeZd3p+36NpxcqJw5V3NoKt90bhTVTtMq8mr4cEF5smIQ4WsEtk35+zHgShJ3ENHTBeYuSQJRL
	lr/CESxWjEO6rm7JPjexvdHu9akmAL0OxxgTkMeKwFIaJHvbUlsrafaEGfu31+QH55x1kpnHpp0
	VcetGeE/WaZZf+QeBGCSnvAPT3RU+KB1NESrOVaYbHDoaY3KYBX41U27Tkwb+8u0r4G8sjJj2Kc
	ebJ0EhDTcGuiCJRScV/DyZDUGHdMPR0JaNxh3wYhwGLrZelF4q3dMTFZYU0CHjbfFT8f/WQ5M9U
	sNQ3SoUOkkcyGx005fqTKXTsBlfc+q+uP4wgAaQckQR+86GijIMH8HYFthfUzS0o/zVIdwjOXxY
	DpA1MX+VhwD61BAoHwE2MjTACESkkKrRkC+imA6Sbwl21h9NshT6quQZ0oJmao1E1MB5ZfC++UF
	ck0Jwx6+T/ztJ734Kqt/FuZ/HxnnkZBGWTSbMj71KiA=
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr468507566b.33.1796598282860;
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 03/13] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Mon,  7 Dec 2026 00:04:26 +0100
Message-ID: <20261206230436.620621-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_ce_rx_post_buf() and ath11k_ce_recv_process_cb() arm
rx_replenish_retry when a receive buffer cannot be allocated or DMA
mapped for a CE pipe, and the timer posts again from
ath11k_ce_rx_post_buf(). ath11k_ahb_stop() deletes the timer before
ath11k_ce_cleanup_pipes(), but ath11k_pcic_stop(), the hif stop of PCI
devices and of WCN6750, and ath11k_core_reconfigure_on_crash() do not.
A timer armed before either then maps and posts new receive buffers to
the rings that ath11k_ce_rx_pipe_cleanup() empties without the ce_lock
the timer posts under, and on PCI removal it can fire after
ath11k_core_free() has freed the ath11k_base that holds it.

Delete the timer in ath11k_ce_cleanup_pipes(), for all three callers,
instead of in ath11k_ahb_stop() alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..5dd2b2e7b29ec 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -402,7 +402,6 @@ static void ath11k_ahb_ce_irq_disable_sync(struct ath11k_base *ab)
 static void ath11k_ahb_stop(struct ath11k_base *ab)
 {
 	ath11k_ahb_ce_irq_disable_sync(ab);
-	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..c0655a55a8261 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -866,6 +866,7 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
-- 
2.53.0

