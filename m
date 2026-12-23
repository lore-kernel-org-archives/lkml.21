Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028524;
	b=CihFkpzyR7j2usMXyyxg4P0EA5NcT3CyHqchHa7Eyl0YfXr4X879uRxm1bABBAZCAWZC
	 ikHxG1laaTJHOMjK0s8w3bkkX6QKc30WgGpH6U9c5nBFxQhs33RakOokXAPFige6NJ5kf
	 eMzB8JowtbEasu/tbFO4fUmpIq/+8gZq0ESqVvQK4R2il9lX1/J7TB/ax24pumUdSyT9p
	 jtjLTkwfOozXm4+YOnfDIEGq7E4aNAPvtg/vjlZDhxO3cTPKPNEUnXuopNejIUy2H5xae
	 0kv81h8wve1YbDhWbk5yH3HPgxyI0S+91zXgDiAF+8WmFpFbQiBA/NqfxjBJm2pi+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
	b=s/tageo+6po3regI/VqMD8Ey6fOD9aJWjDCjB2Muc14ZQCOVV9zImtIe8gOpgx4fuyH/
	 iPu0qPl48mObCtQAoKOCs260s2cMG9BuFztdLN7dMGz4qWrWVhrv1FsTDlpIx9HoGnwLP
	 uHUOcpKriPO0oQE2+p15w5MkztgAsj2Jfy+7WL5dSjDnIG8P/YSjwXYKwYnKzldrIVJhL
	 klvWTWYOVcK478i+efsHYIeJAh8Te8g73KGpvOomU70xgg9VedeEGQKY9eqTFHfbPC8hl
	 9PRq29NRWVogE5O8kGZTAHonUkfo5iWNGRMGq772AHheDDN1YXdHuZit9//aQmFfUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y7j37dup;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD67606B42B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD67606B42B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Y7j37dup
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59a1620ef2so296876566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028522; x=1798633322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=Y7j37dup4IgWorSpeJLaIF/Dk6QC5/My7LushRkaJaMOJGAPHByriY3J88gb5eEbjx
         ko/P/K1z1aHrK6fGl5g2iiIz4MPzyxHA4oC50sGShyNQVcvJ99CC8O+0rGWAZc92UOhV
         lPCL4tmRDeocc2r7S8eQWhcoODDTztUFZlf20r315wnIHiNcyAhf2T9BQYF+4HrYf6jT
         qnhbjznGXyZtKP/IfNO/MmDTUrGcUP6rF5uZjpZU7ALOT3swItVqcIpDijz8PExYBrMZ
         /TiNWEWBvsaOLSkYYDa5NSJbc/M//jpSmzzzxiVcWOQ9gLoQS7i9UZwCzbeUJkxtv/Ju
         y9JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028522; x=1798633322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=Kyy+AauioE4tPkY2Iy/v/3A4iOV1VAbnqdJi0eJk/OlxslhvU87aXTNGKvBoxGEBpE
         Q1u7nGfsxcMCtOLvh0ZVNyfr7xiuYunFw44Apy4XBf7dZrcW0Qn9fXalw1ireiC9WU46
         XmKkAOoXEaECHWY1eNuIhlV36MIhW9H8oqHUEfQum05AzXxXjzoqO6e4Ua5NBJGLQaKu
         YYmAzkgFmQd2Fj7mcbsMOvOELLw6410OGMqcljDSGoECgXGLBprXEyTiSLsBZaOQ/Zpd
         OI8cYDqqt2xWAldd9Cxmd6JrfqiCBIbTdrjks8WopJiYxtjOEdNRF8t3mxRC24Dg0KNj
         W/hQ==
X-Forwarded-Encrypted: i=1; AL+hErGTqPNoWXT3pQ7Qw0UhBDysuZUy6XriXtSk59oHhEDWkD8/3R8Wql9DIyuLkwFnVvKClCGERQXdQ3dSNiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWIY79ebHb28Mc/gYSthXFWMTEJQTgGwuYSSq6m1XtYrDQFl18
	Q5S5bgsCUfVYWJuNeJBmfVfDiXvl3HI66FScFWCCISW70wvdRjJpggrJarqM/wPQWPSDQ/2yCIB
	eg/qe1WSG
X-Gm-Gg: AZFdTZePKtKBdGJm9fsv4yzmX0HXnkzv6JYhLpvpVaOcFU36DxHRvZhmTX1YBACeDfm
	7ypJvEYQlyl/RzaeaJmOmP+fD1SsIo9HgIhcD03gC0HbkAo2ygGgHbpXQEMWDBDMIl0N6F6qVBk
	QhVLnTPJVQ4sRA2t4XpVGuXZAq6lprYAg6XuOZvB4IlHX81qU0iWuhSuALTP7qfQwtiq6NrG+sM
	UdZxbnwfPj4iiwE68DFpwnludQOAJ7b9p16V5M0ASP1vYTQj4Tf7kLHXkQ01C+/Riy64ZvRC2mE
	1y5bvEdjhn5k89zOMYY3EHx6x3gq+L8fE8/qnz1iyczLNPr3aoKnUkkB/NoEdecvZHetW5baGgT
	fdwp7bmPF7oB3chrVyKAcsNFcUQIsGW9iOYq9ry7uAnjMymaeMdQQxT4muEL4z10T4tqTQl4YRR
	Lz/WNFAJYR9ggCSWnyd1IWEzVAvC7Eujtbj1aYf35qeRcXdld9beEKbGVNtkqvzcPtOKQZRgfGk
	GL+YKnglv+qEfDOnVJVUoZpqoqQwvGH6bt6scspYYRj8rrnpk9SdpkEcQfJO4siAdEAosgfP1DI
	rJ/1j555zZO2opmNRjjX2rNNRrVu18anh0Y9ekNfHthbKj08V1l6L7DxDqMEipgEX18fGtD3P0G
	/MEjatRXdUJC8gk4sxzU6NU+0/peuUXRVqrnoOkxLjoGDWh+Dxrdk3zkSnBryZ7fmOjd1MwirpM
	j8BJ8z2F+WUurAwCFC3yzYntN8XG5nanX7Dk3oDfhYiOZbsKqehVcIAAp0MtdUnuhOXZ/G0RHrd
	NQGkC2hrC9QAlm9edjOAJndXeRRo2iX21ZOztUIOa02Xt5h9ajavNsgP8/TaK7zK+RFmwrvwvq+
	wKuEiZQyfhvNjk6sG1G/qSjqhSluZhBApw==
X-Received: by 2002:a17:907:3e07:b0:c59:9fd6:4c7b with SMTP id a640c23a62f3a-c59ea8258c2mr366077966b.42.1798028522545;
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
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
Subject: [PATCH ath-next 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:21:46 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798009677.git.julius@bairaktaris.de>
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

