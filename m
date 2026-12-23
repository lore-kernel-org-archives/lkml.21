Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028495;
	b=s8hIXkHuBPpS8BJ8HRdHngO1UnFMPHiCl4bna0bJmwXMGXDHxdtmkL08KRA7Th6hgIZQ
	 wc/VlXe+f9Hg+Y/zZjCPJLKLqIfI1duE0MLqBPyzPkdCOs3kX1Aq1RrR/VJx//exBdeaN
	 gbGbXGL7vIWiOWufojTxukxmHfYlaY+7O8KKkOdg1ZZhvBmhuRwBbtSeHV5mycs/C3C6S
	 GiE8q82IgH/b9ZicgG1CjWH9Hb2S+QdXbx93nfzVsUmeMltdBSvc2sr48PLms4+7tP3rN
	 +BKaYpMS5MBhw3YPOHiHv+roLSJ6Eso1Q4drTgr5bnJR3YyCcHI714Oo/MsITGPb4xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
	b=HYCcane8eZbLFTy/CUREQ8lczSCytoOIwCftAHxoNw6+SCrDh1Sqhl5+GXRCy4a+enO/
	 m6ByMV4DrVjFGJj6Y9D09LmFTtBj4fwobZJ5gT+wlg/SkHlWMjRDRIr6oj8TGRMStrzUz
	 s+UCKgNrWBH4H7jues2SlUlvQ7xq0/6JiODjlUTOwt27uO7UuFGNF0PT4Lz8ATv7vZHuK
	 2Ly9IkMwrExN0oXLuB7I4CBMFXf1TOeGySFglEbOukEQr5RRFaG+oYJFICs9z/QjMPjpz
	 /FVeG25U5TCk69KzHIVsR99dJ+2PUhpWdJ6BS8qSO4uAWBFpYaD45D8BwFf934Grtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=j8zYrPCR;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC5360A3834
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC5360A3834
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=j8zYrPCR
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2908111a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=j8zYrPCRLbe/lsqacfwV1JLktVolPzhSZdVdVDiB0ech7IQ/hI0RUghI1VBNmCep8q
         XwRHPMWm/4k/fUvLQuKQQqqBPkWcK9SUmLds+lR8xKY8pq9KGTH88t2PbmxXKo2NLnZT
         b0YBFgJSWYNcWBeNX10OP73mwrU5n5Gfx5VTer99Ij49hunh9lfy2jwrxrnWWVuMK+4m
         /B2YWBUw9cJoTbyvOa2kGbeW+dsF+Rz5b5jspqu0RsowPRp+P/4lQ7dhfc2+zt/VcAbM
         iZsY/qjYvJ22H7SdcMPxYtaC0F3IEnoFGlcCTQjvYi37PMCO9hI0UHWrwv/HH1j4XJzu
         aX9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=ZpfwHksSt3aFHWPpZj7POcSNR9/qkkRcGfkslgLqtNYjlYtZFzd+lUMU1tFGiwElHz
         sgkAGv+HnbhR+x8BFP2+DltKfUEFBi+JCl2ijssSXnqZo6tyRGIbaxqjmHcAat4+gdtk
         WkxulBs0DiBzsRU09iJAf53DnUPMVu1/+wiOveXFwHa2r25gjKo+bvL74Ga0o2nmMYr0
         mh++UyHFvp+qUYrJ7Sco+TPJRaOkjo+9cjKQcdE6kqx0ZG0u5PD0c0/JEzNlzVPEEvZN
         TtVFayClFHEyCQVbbmTL1zZvIKHPmGG+voZAPmCSnnzESEM/wvSD5IELiZraaMfxuNFL
         iJiQ==
X-Forwarded-Encrypted: i=1; AL+hErFhmvQxXSxwLRmQHWxwsEnNXti1dqujAObPTHPAxukO+98pGmymI3OWS++yZpqV99N5i3nLKAIw1r5uM7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1gzipxComiIyEtgt6J8gXhIalS8PfYTImq4bFUhl+3sGA8EPa
	aGLl/T74FnIb2va13tay60zVW0ojLMuZ4nZMJ/JawT10M8ogH1EPn5m2C+UEem2n/g==
X-Gm-Gg: AZFdTZcshiR8/+MA/3IqjSPxWG85gS8i5qpF7XHmys525OcGlmkZQTqX8WzONcBanLx
	tNq1X7DmkP4osxqQBRBfJABr+GKmGoVS5YtLt/JyX2TQCAql5RoPHgCoiaDMZNdqX38EeJxHm9z
	pmFQxStfCEfO2xzgFfKXVX65wieCopiKdeu0gPb64mgBfu9SDxr26qVLx9VJU4qMy2Mn3Vc6lit
	5xuJ4t1EJXIHiILHgSoyLeySW1020IWjnyyb1sMRKpgC0RZc3cWMRgb/A9Wuggdd0Zfls+t/phf
	nwXqUpxVylu2O6AADMWaAbqhYB0mkuBs7MSHKQB20YydyVkd5pzliQCmJxpeDD9W92xo3jf10In
	kyoGJTXpYZPXCIM7+RYaXcpmFwUbFeHKYXrpMbf4jkpYz8Vyp+3U8Fz52jcr07TsAVxbaKm8Vkm
	YIdO48ZAsLGB9Hfp/6I6ymyhOZqMiOYuz1iUKDSb6MlNW4YP14DNHuVS1rE22eomKwg/UcVu0vk
	wkufmUtnjYL8e37sSViItKoj5u7GStLnVU9wUsHZ0P+aclwY8TYKclBUuuV5XVV4/a/byo5gCYC
	2b2fgkbjJ9eih7PovQNcQ5CYoqd1R+iQi/HDe02c6AFwDg5AavUnedVX98efoFzPMhpm7GSWQVi
	KAxN+uU2QREG/Y2Vz5NxtcrdGuCJRVBGIUyxT81Ri34SuRTWCj0KvjsiNqekgtZMkEmmx+iYhfw
	l96IpsdY3nS0WRYnsZsBRbnLc+41S3RaSPsdit+Hlik0pQ4zr0TAo6LEROBYrZzqeYZJMlbSgGr
	I7AwPP9Y7uTact0WgioBRSobQ01w73uOnUbyh0iwq9YjRbrcTEIpZL9VOUdtyBI0yCeKPs8vYqV
	qZZzPJFO2X5f6b1UP4QuGV3YaAQqOlmjDQ==
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr480410266b.10.1798028493480;
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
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
Subject: [PATCH ath-next 06/11] wifi: ath12k: keep the monitor filter when ext_rx_stats is written
Date: Wed, 23 Dec 2026 13:21:21 +0100
Message-ID: <76413be433ac2329494a1212c17ecd9c09c97002.1798009677.git.julius@bairaktaris.de>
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

The extended RX statistics and a monitor interface share the monitor
destination ring. Writing ext_rx_stats replaces the filter of the ring,
also while a monitor runs. The monitor then gets neither the frames of
other networks nor the TLVs with the data.

Only note the filter in this case. The one of the monitor includes all
TLVs of the statistics, and ath12k_mac_monitor_stop() sets the noted one.

Fixes: 2c4c3aff7362 ("wifi: ath12k: add monitor interface support on QCN9274")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a8..10b5382d7113b 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -862,6 +862,10 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 
 	ar->debug.rx_filter = tlv_filter.rx_filter;
 
+	/* A monitor asks for these TLVs too, and its stop sets rx_filter */
+	if (ar->monitor_started)
+		goto out;
+
 	for (i = 0; i < ar->ab->hw_params->num_rxdma_per_pdev; i++) {
 		ring_id = ar->dp.rxdma_mon_dst_ring[i].ring_id;
 		ret = ath12k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id + i,
@@ -874,6 +878,7 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 		}
 	}
 
+out:
 	ar->debug.extd_rx_stats = !!enable;
 	ret = count;
 exit:
-- 
2.53.0

