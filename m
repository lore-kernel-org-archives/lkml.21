Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032416;
	b=iyRWz/gKo6w/JjTkvtEouil3mi8fan1v9eeE6G8dkMHStfy+oGmTdESHa1zi5vFAK+ew
	 5URBiqbvmgCHsHIvTnyvFsFOzwmliuC2i9KB3XgrfBTqf3XJqiMAqSvTi6ex2Iib22FNw
	 WMdiqFcSZqH/Es2LbIp75Zgh3NS6yrEGsTm9K9rfUk8T0cEigAxGttbq/v/feTqpC/lQF
	 6yWzkfWbq0hI2qJ/jJkHaDMi4ThtWH7ORuCTPx4vE5IzAugV3WAIRH47IlhA7EMj+teVi
	 AF9WehRpm4UcWWlTp1rcajf49bF+9H3laxNuNNIheI1Fknk3wI3iubTcR/tclrFgvmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
	b=kBO45g8HR9Ir7qt9i2IZanDXHMAyY6W1/5BGbZHgIicjZQjbCPWDk7+bfCyrV2iN3Q2K
	 Mfajn557l82j9exhRoXxkKU4qRLEcI1E6EdXUZNEk+Qi4Yg1/WBPSpiRRzjdeyb7jGvSd
	 wo3D8bK0iJzIOwnQT4n21ofEBXRCjaQEAn0dKbws84BtyPCbFS6FcaUCnf9WpZC5zAeyL
	 vfFNqJVFweaR6yX56fiCHyBIXmuB9Wgv3Iqm7/5T/tFgTbi4tgkOMFoHQWnIBYfJqgmjl
	 G9dS5rihR5YpI0cFrBqb/2QZjtHCJqA2tyjLCe4UcyhhpPpRlUKZyFw/fKGoPok5wcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HIxVFGJ8;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB3760A6F46
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB3760A6F46
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HIxVFGJ8
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5690bc00e9so311124266b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032414; x=1798637214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=HIxVFGJ8itN/eLouuQJOyx50nSN2ZijN6FfGxjF0o6SiK55cf0WthHhshH5+LlY/Q+
         bUKn7TSTtpBC2uLhqUBlwNiIkqb3t9X4SHSb4829ta0ffNaomPgPglbySDXadQ2rZZeF
         nZyK0ibPT/Da2djwOYpAtH/lhwevKcOJ9bwGn8SgKWXYVKRf/6gGhMrmdfBKt9sDEGt5
         tiGLwP9KfnfiKlm8tB241eKFVFewMGeZeJ/zeJZfRVv2e2CHPX0VtWpWBmBIq7UG6mls
         XzfVAhqN3OMcu/mJgdgZmW2L93k4oXi0ix/yWf2MmnfxOY2Ai4Zp/f5pmxSqvgfICDRY
         QR8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032414; x=1798637214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=dbijz4/mQ+9uRGXjtYf0wUb5sB9HDct8wEIGKyELmz6mAtuyUSvaKUupRR922QwIdD
         A0twqucEs0OcAwm+AieK0CUd6fM+4GGrSLsQxrcgrH4rDvVNVbt/FmxvixS+X07Uh/RO
         HWWskbyODfOyYFA+5fwhhc8kRH7GOKfqKoIxs5iGIyRe51gZ400/XcCdUoELt34fZ36l
         gUpr7jfN7VQwKNutsRaOEx9hu2VAZtqsT9LfZhqU1b+jpcw2qEzDQC+UhUepZamNYyt7
         sIjHjh80atNxnJqYZZFfWrzAbr0kjd7uTNHnTNCEF7ovge+9KG+L5Xu+GrWJwOiEyz7P
         pOoQ==
X-Forwarded-Encrypted: i=1; AL+hErGJs264yocc7LcdFcuHhuSNkg0F55SF9ih/GsnjnQoWNxx4csOP3V4i7zPo2R0l3qx45EkECVwBSv5vRRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXy0inkFeLwp/+m5xFZ7fFOQqD1hKjTis7GWRrNWVOdBw02MF4
	VhJCA5PLHb6JblBX9UtysJD75LV3EeIsqU+mz6FrKfEzkwYeffgErb4qMr+5t4oQ6g==
X-Gm-Gg: AZFdTZepAdtc1otHhGry01uWWssg5CdEMbljf+gjLuclwfpPud3zdEd3U8QNaIU/uPY
	yRA/ztW7NHevKpBmRN1hP7AkAK5RciWcdIPc4v4djaeLrE4Gh2jgJAPPyEAylI6sDj5fVSphBQk
	HeTjUOqOaju/mJc+SOe8qWcod3Cu+zEx4dPYCSFlz+XszaUiMiAGCQRVLP0riETmgucslcuS3ya
	NssiHBp+XdXHYk3hACGT7nCqiP1MmAHpn0Mys2Qt2ai8Y59tEOayZrCJuQ+0jrRULKdwbGwwAIb
	TDYNF487Vzlc8lYF914dcPTdBsX5Ku7LzaK+K/seDo9oQSa/joxosvK49cerXMEX2TLm+cssHKi
	ZR7GPqJt3UcqEjJTj1dw2jObAz2I3iF9oUw6eCYSOdC85sgmfxYXC0F/deP6SjPr4aC+FpLedoJ
	kARMAk1jNOMh99RzARLNv1kqujQJBsMxJcscJcgRSkmzdlUxznYNfm9wAboYayfD4eNzdDvq329
	hfNrsR6dqoGtdbzd+xcFExYdfhmNHYcZxYc2eWLDJYgP4fTLz6FGjqBajxqLLiv+xtf1wSLu0Ip
	/zwUtHat+3NtTwzEUvNAcbvkS2d9xjCym5XF3Js3mZjCweCVJvruXmANacvnnPxaq1XxSPaZ8L1
	vLda+EtB96nADWuzvY51p/SOGnWkGzTCVUoHULvSirws/8Pw9yG7ZoX5787cBue0BHOb41WbfRK
	VaZHlg4daaIyeq6EaLMYb6WactMgQ/r/I1JoSgzqkYlXUD/rg3RfS0si2pwEWuiojY/V8JfPjZn
	umXrY/K9j366neLA+eCheh6F01rq3ANy+VC2z/zU+1+uwEcfqcE1h88qaUSYHRcWGbt2tt5Pk9C
	7jClbqWiFMmK2vXnQWkN7YCQXCwxzqI5MGw=
X-Received: by 2002:a17:907:1805:b0:c55:8652:d131 with SMTP id a640c23a62f3a-c59ea7bfd06mr399704866b.10.1798032414282;
        Wed, 23 Dec 2026 05:26:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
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
Subject: [PATCH ath-next v2 14/14] wifi: ath12k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:33 +0100
Message-ID: <308ac0e6f489868bc754f4724af9e1ca8e2ac6a8.1798032364.git.julius@bairaktaris.de>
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

The frames of a vif stay on wmi_mgmt_tx_queue when the interface is
removed. When the work runs, the link is gone and it drops them, such as
the deauthentication of an AP that is taken down. To find that out it
reads the ahvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d04cf2ab2a8f6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4420,6 +4420,7 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_flush(ath12k_ar_to_hw(ar)->wiphy, &ar->wmi_mgmt_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
-- 
2.53.0

