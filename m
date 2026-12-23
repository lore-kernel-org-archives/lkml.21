Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994872;
	b=uEfIKtB0/wEfu7OF0Qk3eArXsDP6OfT8Vn8NWrTUqIIpFzAFkOECRXX1YYd3PzpV2IO4
	 bchN9OuMOcyM5rOlfnN7w2EIChIfFO5DcHGUOX2fxCj4DmsmX6o0ocvFlXbiV3/Reoixb
	 mlwhrIOPp9EmqF6uDL1wgTrfMsrHrYPB4tdyEYsXe+fMuttD/ATzgTYkcvjN8qk/egUkv
	 RBkrjzNDD+MFVcJ7Q5jWXdxF/S+nQhsiN34F3ro6cvOIIeUZzzquNS0NiyuG1FRuIEn56
	 bQX9TxxR9uNUVYeonK38aUAI4g059pwIHa8kjrmJL95LMTCaOb2wsoZrIJwMpdnxmfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
	b=DtnqehUrldFFm0hcw9vGfrWgJOyRKrbGnQrO+8dhsywcF/7HPEy9ImtRz3BAdNLjiYGM
	 Se+6wERBQCKmSSQu2BCf4JampMrXigaokc6eSFZy6lhdjFUPLu8zen4d0uRBgzA9R2zTa
	 k4UKU7VGH4ifzDgNTcITV703CouTALzopddKSEdsHGjo02ZwSXclvPU7cXyYihIPKkkgO
	 7rUFg4Uiy2C5pqDnL936rQao3KY82+2+S1sD9JKwkolIB+io2fth1CYWjfire1X508Z8h
	 rp66Ic2j0ZJ1W+TQdAsSAz8OrZuD3KwSslNLW4uUlFRXmGf1rw8OSlTw98ed8o7JIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f8uKTrvJ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6AC606A692
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6AC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f8uKTrvJ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559930c761so180916966b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994870; x=1798599670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=f8uKTrvJGj+8/PGZk8/z96cfQwgLz8QwlbQvuVgkrWYDZorR5mC8S8tS82xfHmg08y
         6TzJbgtaY43gepogKJQQeCY74xp9Bm6s0nSn1c9dUt0IPdtR5VQgJXDXr9Cue6oc7POJ
         2SpQX1kz7disHwJ/yxrHaCZPieWscPUxU4B2iqfwxCfgPbhfiU3qlEpHXW9hgPxSj3TO
         SOIKN87jx9TgX2nftZbswW8UaEJ45Nl0Ura+QijWVZjGZnObRuA4V92THM0jxmosNwPY
         jUiydjk9+wKKBHNUqtHKEt8mXmBW8D4RLWBF7DGbC0I/GzWZhpXRXU+vVupLrrABPb76
         mg9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994870; x=1798599670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=QvaVeQS6VOF0gSGhVwQ6szAptB2+wG5uMxBNdE/WXbuvpOf+LNoMeUy+JxfFxb043K
         UiP60WOgjkZ+aawTM/RfI1js8OAk6QryXgJbEpEouhEDjQGizVKU/0Pacg7Q3U2QDj63
         a4SXW3GVlrA+UangaRgSyCapQ6Ex18R+H6mvMtG/bEfetP4W1SS/EXvx2IHxEvSGlVNK
         x4gqu9RdusT7rUNoc4LgVQTLxLqJnxWrd79udsOVt++BQ8SXKigwYZQsOBHbwWFxJQ4p
         B66eDqtBCF/bvdkdTQ/YZ4NmW6GHA92Mn7IgK7EoVjFmI9pOhShvFgw08bXQU9L47XHx
         B38g==
X-Forwarded-Encrypted: i=1; AL+hErEdQ9SeCW2L+fpYpg0MIYMOjNibz4Ppcn7Rxp6xN6/JEPs7I1pdhz5aDVMhMfAEeWr54oIrFuNtZ5VnKIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHfXTpGfT0Jbc+zuTnotkbaIyT8Mh7S/rX6EoWK9vyAoUE7qfx
	NjahgbzuoeWFVLkhkh8ggZRTpQhoCqr8g+V36Gv6JvIzJM8QEDNCSKeDCo83RDKqIQ==
X-Gm-Gg: AZFdTZfrGp5x7zLM9bP6iW0obJeBcHYLLt1SRQT421uAs9v3nSXBXdxEwdwqEn1jsgt
	tHPUzSIKPhC1eXZZlkwAwplhaRgd4yZlW5hdEB1ZHUUiXXd/yIklMR3BAIe+0F3xa02AEq8ZYOX
	7m9kMHHvhHzw2/n2+tR3qQpEgntI850hLTGoFOPrTEpuLDrwJqSkLwbQJJ29oNSrFtJw/yXho20
	H8QtWtwxGh22mcXZ+sQobOlJd080MYKpDWtOjrqNlnNWxk0A6RQm4Z2hRP58axz7JhK1ogHgL2E
	NsbLK3RyTkuzv6FrCCAj6kWLFyImZehR0xeTk4llWZzrotr1XwdDNPKkVGPtxNsd+YVgsnh6icU
	612DGzewVb45oF5wfsKiCt2HkPtlY0lxN3z+a7fsZ0a0aVRM3Jxe8cKMuaOHCLFalASeek9pt2Z
	ul/TJS3r7EkjCyZfNOlRKXwDAFaDLPLMvM/bsm2q5IIr2B1w+kgvBDHiNq02HolpCUYks8rdWjG
	WXUuqmVLa5SxkkM5xkKMc8hZfrAcr1CFsK0VnblflncHYhjmxBxztBR52C6swJA93b/HHALO9oB
	AN8AJqQ1e5H5/zgy/eMpw1/hI4S31SNm7Pq0BC7RHa4GhImwiNl4eTd5AoQz6CjGoD0G9CoivRL
	fu0KgDfEOaQvgQCbj+MEQmTafyrAlRi98IKSYLyGwlqRcG3DF9ysP5tBr5tMr6YWvlZy+5YA2Rm
	+5BD6G5sdObtR1JDO7RDsSv4parelVPC9EFcdlJ3G0uyPd8rztSVvBivjt5qNH2DYbuzOisRk78
	gGsA3ADCp/a/lj6G1bf+AZb7vRb0gddwIpMTMsQYNJg7kHtzGSWwPaYgTqdmZWh31FO1uMT4ReW
	7Sy29DjAT3P+aT/Y3Zmqbt7zFieb4nIecw==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr252370366b.21.1797994870539;
        Tue, 22 Dec 2026 19:01:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:09 -0800 (PST)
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
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 08/15] wifi: ath11k: decide for each REO exception entry whether it is dropped
Date: Wed, 23 Dec 2026 04:00:42 +0100
Message-ID: <990f47b80aabe72f0c367701606ce1e5e4fd6575.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_process_rx_err() sets drop for an entry that is not a single
fragment, and returns its link descriptor to the WBM idle list. It
clears drop only when it is called, so every later entry of the same
reap is dropped too.

When such a later entry is a single fragment, its link descriptor is
not returned before the loop, and ath11k_dp_process_rx_err_buf() only
frees the buffer when drop is set. The fragment is lost, and the link
descriptor never gets back to the idle list.

Set drop for each entry.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index acda84752218f..77576cbfeadfb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3931,7 +3931,7 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 	dma_addr_t paddr;
 	u32 *desc;
 	bool is_frag;
-	u8 drop = 0;
+	bool drop;
 
 	tot_n_bufs_reaped = 0;
 	quota = budget;
@@ -3977,8 +3977,8 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 		/* Process only rx fragments with one msdu per link desc below, and drop
 		 * msdu's indicated due to error reasons.
 		 */
-		if (!is_frag || num_msdus > 1) {
-			drop = 1;
+		drop = !is_frag || num_msdus > 1;
+		if (drop) {
 			/* Return the link desc back to wbm idle list */
 			ath11k_dp_rx_link_desc_return(ab, desc,
 						      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-- 
2.53.0

