Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028491;
	b=2phRTUmMWbFF1un3pPlk2Ug2S3LwKJ0flYyiCD6GOCk8stw/X/wViX62b1bmsHQGBXEc
	 keZWKtkO8kSW6LrM4eqC5Obz3Zsx7yLopPjLima6/toMSWU6xV+mLYRmoXuhGA6d89/il
	 EO+L/wg031IH0kiymInuffh6CkCE5mQtVm3lY7ckAgMDzgHNpeElMcSepklRL7KkSF71v
	 Nx+utz5Avnje5IhzvaHX8rIbfrIHZVukJ3LYM68MgD5KeUnDEgqO9b/jEDJdVnyOZlx7b
	 Jq5s0+Zd4Mtyz5OMnoF5how4GLqE6Bx4AZbsheKrvt3ONfQUaoZmHj+OhRBybI9gunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
	b=jY7R9UZ8CaLpcljyg+0DYyHisBOWee8L21F7lcR9F3FtYyqVe+SLJcFLOPdw+lPxALO8
	 L5nE4WTtqD5fVbRLzYFVm9vZ9VgzlNASlXAkn0nzZSmlXuLkn9/Y6qfospMaiFLDcorlK
	 hJPIx3hnHoDB1fd0mGVq5QPfE2NYcpTL1qq6MLJyQzkU3lpRSq/pf+SUc7aE4H1mEDSH8
	 2Yt37nDiA6LyxXUb8Qg1orqt8I6pl82EHH9nAz2Zl+Il+93LO28IXljCyfSREvujqy98t
	 dprztyt3OggxFli9zVJUmLdcZ3XI1es7CfHFOMdQDYebAj7AGNtx6gSl6IAjJ4JtPHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QcIRB2Vq;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D48606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D48606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QcIRB2Vq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59f95a796eso132623966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=QcIRB2Vq5Jo8476V07Q3ee3bFBPhDp17QtK05TDOHXxg44vkgrPuMIW+muE0izLRAI
         Qr5eCCiU6IDBQwLeX5zMVoL+dMs/b5x8kvn5GFcbg4i1By4daOT4/zjyazcjjdZlJ2rk
         lhOY+paapIZICeVF1zY503lvA8A/zz6pXwgGAN+rzjKpCh6JbtcLu2nNxBGC/NZXwkM9
         +374jjzz6OFe8cOacr88+V7AlqPZQ/bTwlgvWKMdfUnMj6de+6m8uUNOjI+U9JqCXORI
         EfoMbfBqRK/1H7cVkob2aHL5rKidGxgSoY0x+bIpxEm9QY6Dfb9FXb1f802BmpftAXut
         BhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=AdEhF+d/zFi02wokO17MG0lc9YT5LGOgCq3f4PBJUu835xb0H+d6YAbuVL+EkBvFWi
         fQ3ITYh99ewuPmNJtO6LPmxjcL/2aB99EImCXpIfZd9N2zN0tz3WI9eW/pQk09rnnRcO
         oGYs+4VTxLMWrccyVMfw9Iv+MC4jNKrF/2dNU+0/PjV6q+tQcT/STwg4uZaeUqyVqsG3
         6dznhbKmmIsYmduTkk8vkcmyp7f6jrdLUS/bQNBxfpP8JLxwVt7KEb+sKvk4LEvyVqjt
         HRWm82F3cpbI6szrGzYdbGToxzGYQg8Rr5OxZJR53YIglMWfQsh0/wgvOTd+K93n9og1
         i+ug==
X-Forwarded-Encrypted: i=1; AL+hErGK1PfHeWPF5Jh3eBWOEC4T+9ieN5Y6lJoXD51nmqqkuMzy7JexzvCa8erZMqRm2Dnzq9PMa2YDaDVJkLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpo/GEcN/DAv05lnCSsz5hDWoiyYcsLNZ1SNid0iOdnLefo6cw
	hI8l98Yt8wGs0SdiYPX78G3YuAKDmDu0+m6YW92fMb9qRePMbE+TfVjhXIa0DljXaA==
X-Gm-Gg: AZFdTZeMSNeGOkfvSXu0s1f+xPryfU1mV2GzyvfyUyjQlSaEiEdNTvR8+eK466dkSk2
	aMtWyKU+a0sMuS8Mm2D+R6EhznEHHISOYqsm8Gi1jX8MXd/9ywmTSVpHLa9HvrUNID8g4sevymo
	cOxBoKrSCn6lb08wu1hqg0E7IoRfM0SeQ8/aGqvlEh69vKXvos9oBY6uf/2Hfcozpdwu1naVuE/
	heLU3TsDB758nHmVRUktGsAHdAnoVEYUMTjTqU3uXTUcCG6tK0a3asfvunjwvGXaqA1LQjbk+Hn
	u0Ssw29YU0wInBmlvZUWz9WOP2I1bvFBxxi+4fMCYeL6Fq+3aqDtFqCzvQS9D9Kqw5jJx9aJ3C/
	h8JsrSsY/BxbOo3UXSz2vFf+5o/zpkloh+X2AO3N7c6HRxKpUYZylvrT58u8FWr7EESgFGLhsEw
	OT0MvewqfM6LXE0MfQRUGBtNDWxKi0iTJSwb2+ipW0tObABHV4L1ZDAClD3cgdhf+QJwjl+Pa6G
	6Ok+KQoyDXf0I1p03094JKmh8fVTs15auwqrtJ3OnxW3LNardz4xwcBLOoAd0yjmTzu7p+yvxoh
	aV/9HVuvQQBfzILIaX6FxXtIx3LgDXJ4mzNlPho5oNtNEGdS3aNfQ1Fy+LnJIZKG027M5hbCsIn
	HRBzooUh0//0d7cjnWGPYzCNuux9gFCiGiOGuomH44dx9LeTEvvJpdtMY905ZRrbmV750Tbj2er
	QgFHzSM+HUCs7zcBlWkEZI2LrHOpGSh+2uae2apc8qOjBbeQF/YSQI3jAv7RXTAKN1TP53BnNW1
	2LDoeD+7kw4oFfSYhrY/4fMIA7nPTt/MU+BtypGfE6jLY/f+tUUOQFpeHTp3Ye01yeLhq7oBeiP
	KeBoGBekVIbVr/WQbDhjVrseNG2UPzVmeQ==
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr397768266b.41.1798028489554;
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 02/11] wifi: ath11k: tell the firmware the real size of the RX buffers in monitor mode
Date: Wed, 23 Dec 2026 13:21:17 +0100
Message-ID: <29a8b068c10e63208f6368162b6e003fb550f1b7.1798009677.git.julius@bairaktaris.de>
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k sends a new filter for this ring and gives 1024 as the
size of a buffer. That is the number of entries in the ring. The buffers
have 2048 bytes, so the hardware uses only half of each and spreads a
longer frame over several, for the monitor as for the traffic of a
station.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..d0015ace5db21 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1232,7 +1232,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
 							       dp->mac_id + i,
 							       HAL_RXDMA_BUF,
-							       1024,
+							       DP_RX_BUFFER_SIZE,
 							       &tlv_filter);
 		}
 	}
-- 
2.53.0

