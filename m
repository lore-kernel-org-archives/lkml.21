Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994885;
	b=0oTqqUGffktralQqnKTarI5yPHty+QMMNoCIRTiAyub2z1D2m7Iw7KHI73aRzMGPBE7G
	 +hEIoR+EcIVPAoqBjK9GgJ1DEZX3vSNuS5fVVQx3nSY3J6MxGSSBzZNm/2DVhmohwtgkX
	 2AOtAdewbQrmn6lbZu0quHkCrk6F8LG2veKcZvevlqUeBp3EbpFcVaAbPMO63kvFoJ3Ou
	 5gxP6XP42qQvokio8wMxEkwfTm3G92B0Q/3Xm6fmOT/CgXgeHR7e0e5vISjfLAhF52/f1
	 aBMzMEbmgVL/8QmQ/Fg8Jrk4PLYdVChDByID+a29jD8h5KNQHIsuvWmFcTltuB+NbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
	b=AfdCFN3o/tr5auIbKntkI3S/mgQ42OoV18qNxVyT/zN+gGtfiViEyKcvbqx0p8jsY7Td
	 3FTrEJFNCPBc6sRR724qnGRJxy2I4/t8oglPyCmYtwmL98nuqK+amNt/kYIhqGW91Efxo
	 a8YP/XR60BrWjiBEc0bXocYikKlFnyA6Gn53aawig3QoBZCpKwN1MgcYdGXFONcAjbApi
	 eopK1TeS7asJWV+IP8Y59U6HQs3HdUxojCWNRGG4evENXPGnHxGm+f5wG6mA2KBfYuhy7
	 2QlWJ/eH3CVp87t5O6QM3fXOYeYAfUlisIbh9iBt8/34adSL7EBxHen6o40uoHTKqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UQ1fzz+z;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF61760A2625
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF61760A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UQ1fzz+z
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso247846966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994883; x=1798599683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=UQ1fzz+zw37alMGd3EWbo6yt77m9NatnJHlVBiQdw/TfHK12ccE2GiX8YC8WDUhYOg
         xr4fN7UMDIrVCEVC+Z32kMLHYtVXz8dmQZh9aBDQ/j5pEcBqRDn32rN41vEO9qP+Cgkh
         +2TOTngsKtXNwrwSAWgHkJ7E+km4bvIaoEorfCmD6LrlLTpWPXYB+TG4CAowBh1/R0mk
         H+Q4+mlnVusXXZNp6P+iX0Hvw58OS4HyB0As3TU5DUqjLge39XE6XuGfSHe4CFLkDcR7
         dEJXH2L15yLKeeyme6iP+iF+77ZeMKE+XroFu20XRZ53CLA8ndi2N89JWy8NyAH3kNVN
         jO1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994883; x=1798599683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=c5fIRujIjWY3WPUNSoSO5eMlzeV7XB1wQVSoYJRNGQ6ux3sCnqhJawD8zmnDf92VGw
         RR8wabZL0oewuyfbjFWBeWn6u9kWVVNazSW54N81Q+Yvul4MtBL7mlRstVTCtC5O1IFU
         AdptEvoFAHaQKlvx+ttMK9QuPnPafAhb9n3nISJ4Q7lAe9hR08hMJrycDhQNtICT/QLr
         onePz7cDSNvY32NqLSxftitfmEv+Jpun9Dh9DSE+9ZDpx32+XdymwUq5hszO9vUd1oR/
         2Dq9MBkqdJxAx24+siIq9vZU5YYlxl/ObmE/PCvigbXOreRezJ05bLx4MCgnXTfM1EMi
         kdcw==
X-Forwarded-Encrypted: i=1; AL+hErGWVKWmh3u/HvRxYuiiSgc3LnjP0AGZGbyFVjvOz6oRBCzj6Nx9E8j6/k2Jmz5e4jDqtoBe/QFMwqYMcJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/EiGbW5MDdKDZiDLbUpPDSA8Ao3Hkk2EmSb8Bu2pMv9seyAjo
	Zi/oBgYhZzCJdFat3LuMlfuWYpOoBSwve84pOtkA5dQcguUTva5Knl7smMmsksL2Ag==
X-Gm-Gg: AZFdTZeBW2DRTdJXioPTbb/U0vRmMVlUKnT3ADibsk3tUoDbJG8BeoO2oTV9YEqrrZE
	kcJeCk1vmhyRQhsYVWfKrqBqFUVJFx3Dfsq4ssDjCFALu6WF5LhG91Uq9szD86DjV0UvRyyMINS
	FEw4KFEoiKqCbjxUYT8pRuCUUy12cnVZItIDT4NcMB2vO2zrmQsm2pns7lDbJi0bozh0ESQbQkl
	PwhF0mklGh7BTU58CE82gdqdfY0qshuu72lcibXu+iXEOxF3vYSBb/qNc4L0nENh6YJHKpOrfBh
	opvfDI5wQ3lEM5Yrsx/rU7RC7Xb3MAULd2udxRWOMzBitDbQNnsoPQMpWqAXTVGUfTUXobHiZeE
	tXOV4SarELkHAxDeKGbh5wDSSAS5EMLvmPa/t+jdWKnMhJ+8Qze774XEiymPkIXrBOMV9l642D9
	IqpbD7WOvQzEDYW6Tr1UemvLudNBpcjFEX1kz3JkXHS5Vhe1FtaMbAiad6oPSaJdBQwfHnnlJn4
	8Pvci0sXPtmTokVsZU/k82mOpyLsBz+mU893T6ufIHZBHL0GSBmNpNgNWe1z8mEzgAdMYte+kXz
	/4SLJZwIxXAVEA6BrAxflgNFm6o0IOJqReATkyuaKtMZRu2DPKguUo32fq0CK/X4jMVrvHPxPU2
	2CcD+IeQatcWb1S+9m5WO7zUpS3sdT+Mg5cuTs6DDMwtTIhTAvNjVFRJ5mFb8y/sXDZgT+nkgU5
	YPH7E/1wSSkizcFzuahn2tWIXKKKqvtDFx7KuHeZ9znSzUfE7CIHgPmKnA54koChvRIVMFj+x3G
	lvwZCd/pv9mmip/8KlT5kdckrZIsrQj3UICmHfngwajpBRyUOA+Ft3Ol2/uI8fSEgOErLGGiV13
	UHJr5IqEHlrHQPDtERpYAoQa4Jk+DDNKcdk=
X-Received: by 2002:a17:907:da8:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c59ea92bb1emr273626866b.49.1797994883362;
        Tue, 22 Dec 2026 19:01:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:22 -0800 (PST)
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
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: copy the peer address for the RX debug message
Date: Wed, 23 Dec 2026 04:00:48 +0100
Message-ID: <74cb7204f32799e7882277767653f71c57bc1a5a.1797994596.git.julius@bairaktaris.de>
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

ath11k_dp_rx_deliver_msdu() prints peer->addr after it has dropped
base_lock. A peer unmap event frees the peer under that lock, and the debug
message then reads freed memory.

Copy the address while the lock is held, in builds that can print it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 0dd7fa0d11cf4..c0f83ca786492 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2571,6 +2571,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2589,15 +2591,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0

