Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032411;
	b=MiYd1fOadZ0jU4Ds8LK0Dut5LUYEvfRmaoKN3HxvLOr+h0XHllZt+h5DOm0LV0JpOCPC
	 ZMKVLoAxXILsWe/SVizVlERveQivAPGtxzU6GXJu9vfFSEietGnZ5JEucH54xftDEjYIC
	 HL2EhBfzGOLT0qQNe5Cw9N+1Bwi8GLnbSgoYHb1FVsCrzsQvxmMzr/qCi1wX73aR1swqC
	 5Gp47PPY1u8fO+ky96oYJfXYlFFcpEhOrx7AGbvD3gt+zVEOCd+KcGcZS2KxFee49747s
	 4qfnZ9kJLAr2OTpnqLWVouD7bUXvOYS5lwEHdEZAblRl6yJUSgvzXA+I5c54jZweWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
	b=LvOJItjBmhYkmNsbegOIhM/TtPbZTmKcPt4qxYPJ4uTsvvwQXL9h77UensNKCDpGzDd3
	 GsjwZ34Yn1a6GXx7sihuAvg7IJUPeQezSE5RPnV8qYKmC9JmxU09oBIEHe1s7ULiP0XLk
	 8V2jXyStbcH2igY3NApUbZHmEVJt4Ixw0S4jqtnA5m9+AJO8qW8fEvNAkm3XEUuKkPPeX
	 5joQt6ONlmh+3/aMbTzO8eFulGGpac84OK0WkHHg1Ssr5S8HqGH/Puueu6rZCoLpeIJde
	 uuQ6Hx+hsyJSwHBiAkzcwuCvgW8fR+Rw0SIKm2m83wbFo3FekZoa8OoSRO/S791spiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TScvBsyu;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C0260A3836
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C0260A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TScvBsyu
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso275631666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032410; x=1798637210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=TScvBsyukscNgR20/itCkK/6FTAqHAU9Rp27pG7mTJo7gUkaWAOHW0q1Q78ecoxSgI
         BN2lcAG2+YEGi6OR5FYgLnBpHKLPwjqkM4pn6777TLSzWIBrqKrqhULYu685/uGprCem
         cVBsxbzcwJBRHhcfI9uhyGUpLv1O7B+JcwBodtE2LfeHzG84cbpjscy9nbvq9bmPb3qd
         zn0vdML2aJSkHE1bmoFaXqR4+WdTfyosqt0g2ZZuF4kOlxTo9CHjkPsgI2eZGXpVpjqY
         fQYuarkCy4sYddpeue94CKMpm5hbjTuuV1IEi2k5YJDZHEikvZMuZnJ6EKpAizjCnYrY
         3tCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032410; x=1798637210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=s2W4UJ8wIBdvPJG/bKPSXv8Vq0Ky/yOmjsU7T5gMk8wNTwEzlszWrORMGnt+ddmK0R
         bPcErTnG3+ywCI4YTKnhKvF1IY0Wl7YDD40gri4BD4Tjc/j4AhMVVVk7zQVMxxNDra+2
         Ut4ktiRGWer2UIKcWS7Au1Bj6BGa/M3GS0maoBd4e0fThOBLU0Rd0zY5QQcPN6hfFG38
         gaD2b9R7HvOURrxpTg7CJiK+Hf8CQ58UrWp22LsXIXuTJxtR8djgq+VbPuOZxfLs8nVz
         NOx111uC2Oa7K2rnG2y+N6zpOPHu1dHvLPQbRh94hgTJ89s/259Iz6np268cWssHcjyA
         xl+Q==
X-Forwarded-Encrypted: i=1; AL+hErE9mXkv5S4+6N38pr+BS5yMYyfr8g3OSOkuHiJ3URKpruYnN//RKcbZtNqEqEfkEBGdym4E0zH4S0r740Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgi0deiyPfJiiVGz5Jm1YEURSsiUSCoZDpXfsLXQ+ggbSup9CK
	HqZVHmBdyrbaiduwLAlajr3iKDnOFzWQeGUtRqUZUoUJUQ3mCzfwMgxWhZ7HpuHPQw==
X-Gm-Gg: AZFdTZcVqn21MEa75uMcI3K8GyzGi4kLqlZLKVO7jYqS9gC3DNY/WTDE7i3Lo0m2lR1
	qYmj/7O87jlA8lty64vpVDlQX7cIi5yZy1pB1nBeF4bllVmNzdpE5r1Mt9gXA21uO7iIPMcvhe8
	DMF196jW/n7Ws0iwaWvzRO0cOuvIiSgpPzqdKv45tS50d6WJsqr8w4wDbkg/+XFLX5fkHVsEC8R
	5+RZ6VWZ0ZmkykmDUVLKYXOt1XZO6GbykvFyyz65CB07AEP3kYbnfN5SYO+L3aa1IT/Hr/eFo9/
	t4UKcu5qgZCUwkmdgMwR/H8C/nGugkhycyLsio5r3b66+hIXIiYaBdEzU8lRLJlA7SSRBVKR+5Q
	tRGypJmEPLsAYA2Be4cEFDm/R7lBrHNRXTG1qo8m6OkYVOAwDSRqTJTBtHF/tu2uKIOMQmlHPIh
	CyvZV29zSeUzxxJ2RHUATJ2FzdcrPTj+otqYgRywP7jlWCws0kIkijJb5Lja5p9vnCej4Xlspg7
	12ftEW+su1lTEvSFpDUbP4kjDp/Z+chn+2qByWE1i6paJfw/Ql8nCr7PFNi5Yt5KtPaOAUDB024
	bhZtQnaDbM3RjB1fOys1V5eCaXwnCiyhfUaCpv7kc3qO/HC8MAhw+wCrO+EQEsvI2gtWMBMMgG4
	vHzl1FNwGGi71dik70gTqgqqlrNbLQ3H9DR8jW73g2MtXOqlrAeZS9lMxV4CL9bF3OaHaFnhLRJ
	0x0fMVuJa6ITBQSFaVASd3pA4Qh1EVHLPwilRN/2ptvVEnCe0hdCxf26qJEpfWhwNZfM7lA/CUY
	ZD/075FnQg0UslPPsI0jsBrb5U75kMRxk56INSu4BOk095Nq8raIf7H0OjJEHBVMuPGrbK0/QLB
	R4R3xbjZlgtkWHXDCHdn5E0gA90ecWff38A=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c59ea7ffca3mr390300666b.13.1798032409958;
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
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
Subject: [PATCH ath-next v2 11/14] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:30 +0100
Message-ID: <dc96014a618b1abd49190b16bad3fadb02c66e37.1798032364.git.julius@bairaktaris.de>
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

ath12k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and does nothing else. The completion handler has
already returned the TX descriptor to the free list, so nothing frees
the frame later: it stays DMA mapped, is never freed, and keeps its
count in num_tx_pending, so a flush waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
DROP, TTL, REINJ, INSPECT and VDEVID_MISMATCH. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro) frees the
descriptor for every status other than the ones it handles, and treats
MEC_NOTIFY alone as a notification that does not release the buffer.
Free the buffer as for those statuses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 28bb578c3ff50..1d0ea8870adeb 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -618,6 +618,7 @@ ath12k_dp_tx_process_htt_tx_complete(struct ath12k_dp *dp, void *desc,
 		break;
 	default:
 		ath12k_warn(dp->ab, "Unknown htt tx status %d\n", htt_status);
+		ath12k_dp_tx_free_txbuf(dp, tx_ring, desc_params);
 		break;
 	}
 }
-- 
2.53.0

