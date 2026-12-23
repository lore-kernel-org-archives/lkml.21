Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028836;
	b=MP1d6lDgjEYBz9+bCxV94hIFluVadUgGZwRZF8QfgfTLCrfjyF3D2/9/SerWpLLJkzjm
	 nFPFvhxELT9HcOC/BOdCICW9kzUd5SJKLtO6VAgsWUTFaCIa12HodY2BTJ2uiAy1Rpzvf
	 87Ox+z2ML4GWIsvX1OuJZjX5O+u86xmAaU7FngLc7xRHM9Oe57xHHRlFABDeWOXbg6kao
	 k62eECbFhmZ+RgD0vwI7ASdVh0SoZoEKZcocytlTEviTNdd9tyk2gnfYiQeSl3OC0GpRj
	 /ykVCwh7gzbIkaCG8nE9pgr+LP6hmRWenXEjZowQ14ItDl0EbFbArdOouFpf0hFf8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
	b=Xmf9n82Fz2O2zI1y1oR50cWAQglQsxTAR/J0Skgn/FRClphjsYoz+Q4rHyDcqDYwbtxd
	 MlbI9fYigIQK2hasads+SP2rdrCitiz4XTS3Rsmd3Dl8gpSmRzovpOuZWg5sydnxTjawM
	 nvGRpTBB7K1VUGo42uFD48p8zQ0Pyo/3bPXuMJG6A2NT0Zf0G8vZUHGRM+W0YHw3gCR9l
	 VZz7uWqU6OVsGgs8QgaUsdcuns3xXmMcPi3NawU4z/GLeQkvGhqr4MA/3nFkRYtbq3JHe
	 Hl23z2YANk6rQk1xGDeNnw0HksFS4stt1v/s8GZooAaIlwK0ODVYvvfJJ37/aBX/uJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aj954uZN;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7629606A6B1
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7629606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aj954uZN
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so256366366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028834; x=1798633634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=aj954uZNWVMYKkvcufZYAKM8oa+OEVrYRuKeLZbZXXzpC7Ga2dmEEDMP0ETbS6+1j4
         1VK2IG3w9Lugy0leHQzNNgSFHsp4HYKQuPxWaqZ1EfGoH2xm2JB2Pivh3IGwvZM+AI2t
         GteM7nev6opGs5xGpqjo60+C2Q4qITCBVc1WJFv6ePMuyxnFoAzdjZmR8Rg4q4DBe0OG
         JItqRq3zFB7qBlpr1yoEHXho6RaNNQKECrVBU8w1UPPD3m/o5h5XERw6aI9llxHaUsj5
         6an4/3s21w7GMbNY/OuMyyZe91UfGll9NFPBYrcyKL2KtILxr0y3A6Bj66i3WGxSBmUV
         YvEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028834; x=1798633634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=VhMrpF1e/1Hxu1LRzUrLsXCzLHzu2crZgcfKVtW1j9wa5WGLb8ADhvZmVGmBl9CO60
         sZIgF229bGeTA1g9s54mbzhWgNc79UjmDWD9LPLAdhTBkkBgA0VE3RvHDnIN3G+qJ8Dp
         ZR8eKtaAb0/M0upHnjkQE0oQqBX02s+0mKsNMXGYIYOLLL4x8P+/tVhA/n+8qzwuQ3fD
         PsyExuSELuMKXrsoIjh/ihyCx/x1Lx5R1bR3YRXLaOpRhOV4xk4dgpWxIUPYCyyU+CvM
         15iZFltWaNhim9wltF4XNUeK+bhotWo64xIXFfO+2FFWSdoCrQKdTYDDJEN/FuFyPbUi
         kZ2A==
X-Forwarded-Encrypted: i=1; AL+hErEy48cDcC1ftaHv200w0KRS+EgesVXjFLREYz7bxhJSssD/6RKHbxQkSe8Z6gJqzocQW8/Czmu1gxR5rPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVk4GeoGm03l0sf03Y9XudulnG7DmE8HxbCSw9Fqoe/eUpQGd9
	kvB/DHJpfutWGAE6+4W88vqV0uaGODH3nEppuywCvpe3e2GJkadko1dIybfhG15vrA==
X-Gm-Gg: AZFdTZdUqboj+hSjAlPilIexMFhhO2uylxG+/TDbieWU3CICPyENwPaBA3oAAG2Yfz3
	5bMdWqcokxXcd322rtkjIKhEl9/xDXXttwb9sQcPQEkJRboQzrXM/DuULymh/43Wn3rfeTkNmu2
	BtsV3aEzbOgsFnzsEoSTkbWod3NfEKZAgC7X2bzIO/fPWZG6fscQsbnx6iwN5AhZI5nP2OBOQk6
	Q2oULqcSQXACpDOxSp724UdECPUDC0d0Fd0eCk1J15mynADGWI65joewBNEm6tE4qjPRVHM40Qt
	iyxenYoqnmn4NsT46Ynlyr9gs3dQR04JzeeMSFg0DybmxsiH279xLlANjTMVMru9JPjX4TBoSBc
	zWOCH8FQW3GrTD4cB++hduxDWgdszNjV0K8tZZnfZykGppYmP3woq8i5tCCy3Fv/xoBw4zz7WdA
	/2zJJhNPabDF0vTpjDuLcZIOm4beBh0/X+lBtRzCVM5R2kANKlUS2iz+2WzlC1UI+MNJgrwiXvn
	phU1B4FDMQJH5Xm/ath4l6M3pfNSM5H6exoVnonsF9Q0BAHVWuuLRbwgSfbDq9Q5LgwxNtHA0U1
	m66vrsmFhUuedZ+1nCKRBYN640MH58SyYVecmB3fsNX2asi7ZbnWg8MFkzxQuxBe9XiHaJGUfkb
	WE1Hd37L5daY1PLNeLSHTdIpYyDdj/0Kix7WjLzh8jZsmJhaurS65CzmMtjvPveYDYRRnVUi/Ie
	nqC612n4fDuDtVNEd5/LGTx5Fn5fvchPbyvb07jpUXEzwoJIugPfh87Fpb6FxhpYVp38+azpPKt
	xSk5tadCRDA9cfo8IpVxbj6Z20/MJsP04xEdskCUUk/l8CDFfA72HWuT5bND2pVGjjZ2TMvvze7
	OXOZlTJ4b4Sgxd4jnV/bwYox4ZuR5xc94Q==
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr377067366b.30.1798028834076;
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:26:58 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798028779.git.julius@bairaktaris.de>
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

The line rate_based_dlofdma_probing_count of HTT statistics type 49 is
filled from the counter of the line above it. It repeats how often rate
based downlink OFDMA was disabled, and the probing count is not shown.

Print the probing count.

Fixes: 9fa60c6d4059 ("wifi: ath12k: Support Pdev Scheduled Algorithm Stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 0714e444302d1..4a102a028a44f 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -4396,7 +4396,7 @@ ath12k_htt_print_pdev_sched_algo_ofdma_stats_tlv(const void *tag_buf, u16 tag_le
 				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_probing_count",
-				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
+				  htt_stats_buf->rate_based_dlofdma_probing_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_monitoring_count",
 				  htt_stats_buf->rate_based_dlofdma_monitor_cnt,
-- 
2.53.0

