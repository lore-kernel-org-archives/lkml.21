Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594775;
	b=c/YPtUWg73gvMGO2XEb4JPpiFbiC7hv2luWuKIVsapPhsazZd3fQYyz6trkv8STz6+xl
	 wSqa3duCQqj2bGxHrRQcfIp4tpC8JrsexJYrnrr6YxJlHnvUV0kttbCiClkw23U8Lac1R
	 XSGHG/V6gZOTjxkajYRmVUGOIXdtCkF5ZwJ7Tfjlv7Ub9lpNl6P058Xj5JM+AIy+DbtB3
	 6KAJI3a5ligJEYuD6M/mtiZqPbOliHCC8dGU98byjVJLwDQkGk1zhtp4jqDKjF3hPCzxr
	 +JPyy0uXf7Rgp6Mq8q0k13hBiiUWdiRus+KzweTvKgW/jv12gCOG4G1NRPyV2uVeUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
	b=NXDgsuDyNWBJfLi5saz+6m2P/31WbJfW4960agwiwJVGdUWcEmFfZuuT9OpGe1wLibpz
	 PkUfLhjKDXFzv6cwMJfKMqmdetDe2kpQSEytAXljBdeORAuvYaCgd5th2Ojt2agk85cg7
	 O9U8l8qgHFKjEFCNJBSwd4KdPnwT6S0T48k4IGJRCJ60o4SFYeq0J/vLpfKg2aOQSpoms
	 pmWuwZAbQND/5UvnuUaH77u1z0941VhlFMx8n+fiC7c5TvCuIeiZvFXhVzde0fTRmzWTQ
	 Drs2j36w50Jg2kHuhXoRK/0FIqwz/RXCzPrdF1ooy2jUoOrwDgQ0sPDFrg26r3NHNhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i+pRm4JG;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A71606A686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A71606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i+pRm4JG
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso325924366b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594774; x=1798199574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=i+pRm4JGTRVocg5IAVhJpXNArTP/e8N80O75DS7FOLvNNUGqZioXheqn+cl17abPBq
         6yh/Xh/mfrGOzxkjfc2p6Mpe93U5yMOZS4avhD2dzDpm3vY+53UWDC2u5sjyjHcm7VSY
         KEaz2VLRNB206+tPHDuX44gZQ5RFfbvpmTgAZ996KAZM+vD1zahbzvMKzJvr6TE+9zt5
         7ts259726NNVAa8pRnxHXxsuAWRawbRm9WOZKY/eb8OX54b99QYKNqHNdqT4mJtFTOj4
         ltqhUfFLoXa+NaA95nER8T++woC0NQY0mUDZXOwlsFHkj5hzcNY/GNS1OeCmB6HZttr8
         +SpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594774; x=1798199574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=j3DKe8IKaXBaF2v/xQYEn/eoXQfYLmzT9qbhQpzFYpitZrnqrxmDYnM5NRKM9sbVRd
         ObJttNzkvIFoHAnDw/dc1FzxPIDbCkDMapln7l3p3MC3dL4d/WjbqmDv6TGyMSbE3D2b
         +ajx5S2X/vOBY+o4RVCUX7W9iN9Y4dlBALnv/rJYRdL88R8lr0XPPjVqgEtVlEDNZnso
         T2vuvF0CRlPcEFyi0z4HeKVU5GaSMIPG3r5cZpaP7sxS9WUYpmC6/ujKXF+VPJBGx4qr
         EIYG5MjczXli8ozYfcTMZGCrTGU+LUbIPRROvtA46ITFX8eMAan4GsCWkFLWMapYQwiY
         g2gw==
X-Forwarded-Encrypted: i=1; AL+hErHBl7RnH+cMLAYKHnZe1H0j5G6o5w3WlDkRGp4sfluuH0kC22yiHuHjQA0imbrLthrXNAWQN/rPQiI5hzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJij5QRG18luK0gS7MX/b1KkdyU/6AybH20HNAFLVH4eFK41Tj
	lXHQziaYGNT9qSxEXhGKYmG4wI76+G7tFaMff9aUfl+9T8v+YFrRYXo+CH0N63SNbQ==
X-Gm-Gg: AZFdTZfA87n2XKsyz7vMuzol0hZqR9Q/DusBQH4uH1MyutB36JR53+N+7GvXQN4NpSm
	exTgZ4KXvLwjJEdEgFDrKFnRmnwJ7GpV/agDvnbQiNr0vB5T2cWHqeboeXwBB93ClfNnm37roEK
	h0MjXvtVTmKFwl/t4xjmjKvZrcpZm2wNBO90/P/1uyFa3OSS4FzI95XjX7dSv/LB7fJKAE1Wn6y
	TpVxjb4KbED0oW0qW7PU0PRwIzswoM7jsQ8UD/2bYH92iTaIRTVG/Relo/9LtNWJPXhkr7u6xRW
	Zd2HvF8kQ/w1aGkF3Bj0cOr/4yQBU2UmkodSJK2pydAYI3Ct7qI6j8HXG8R3A4S+RBEzcgTwPbl
	pBQSm4DDw176an3EZNzXKvJjaawtU/A5qrGp9t/H07tGs1EE6M6bDkW9tH0JKW/Fyz+ht41vDqh
	OeE7lzsvGzFItA22qYkyQNq/JPApOh0fuFbimNWTzLXm0tNOAQg2jEXGKGMzQMI3mzgiq2ySFF3
	R6tMYvtFuKEzAR9rAZwXYKm+uRGIeoFjtXUsO2BRy0MFat9zjDDF/h15Rc7YNFsj1CTPMwcIJXt
	jaZLeY+JtuBq4fpLI7F5crX8Paey3M1/G0xIaTJsyRAEzPHc5AMsgtnT8HdsPo1l6I54n9JEXRj
	M34XdXJGZ/VLK0azaz2aXAuFXCM/Qs93goVev4qoC2xkzcMK0hEMCMDfLkxR+1+N/6MTAUMBnWA
	AuKJ8YharqiovLQsHHik2X8hYzoY2GAbtnMKAUlurHYl1qUsuaOO6xxJN4s89GrMl5xAvxgYbKJ
	W/enL2msNKAeBVe1bj6TSxRWc1G0i3cg+GqcDqh2mRmy1FCZcahk4hZsV2qWG/u04N+TFMZ0Qjs
	COrArhOTU47eRCgqUmBn3Lybh0RTAto+e5g=
X-Received: by 2002:a17:907:7291:b0:c51:5589:355f with SMTP id a640c23a62f3a-c56a32730c1mr336480166b.5.1797594773714;
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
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
Subject: [PATCH ath-next 2/8] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:45 +0100
Message-ID: <20261218115251.1475297-3-julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

Such an entry is not the completion of a TX frame, and its cookie was
not written by ath11k_dp_tx(). Qualcomm's open source host driver for
this hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. When the cookie of such an entry matches a frame that
is still queued to the hardware, ath11k takes that frame out of the
IDR, leaves it mapped and never frees it, and the real completion of
the frame then finds no frame.

Skip such an entry before its cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5b357a7f1d1f5..75330b6c5725f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -728,6 +728,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			ath11k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0

