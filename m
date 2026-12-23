Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032410;
	b=VprSVtpu8fTHLyZZPEWoe2Ys6R+e/QDPuas+/97UEOLw4XDX27k+2nFYsNKzlglCuVPO
	 mh2vjVSaK3ne4UhMdJPB1pLD7Ouny/Zb9Aa5WZxefM4efpXpGi6CtJIBV70KauED4qq9Z
	 024CIWtSctryKWalghFe5ME55ocXjY+LRWEaN3u38aILl+xTjZX5EX0TtYHNvK/PgbVHZ
	 7+nzlTEA55e1vXRCv16Nl0UNfHKvl3cA13mJKa1LsjcKkCwJoFkVQD4N+Bh9AbbMhgsbg
	 uBxdbu3IysZ8iim1IHQFeU2pU08fjJ9STvFOjPy3GQkppWe5H/jYT2cBoSKoNk1v8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
	b=1JDFN0IzupSv74rXgCUI+7AdFNwC50qF6uPCbKHUTDUGUKY9+nAAukIjehx3cAN/D6jy
	 cOESssD7trbmmM3aarDICTqvO+D+Qp0flY9A8LEy8NCX8sCS03z6ScvTsi203vIkZRC7p
	 SdEZiCA3eq16aR+CfuqqTzWPRk7R2v0+QMeKRuHNW7UH03kx8HC+eAUj5LharSXGNxlWV
	 DAdo0VjHj4B6t9x/gdWFcxZeEtn9UTqjsmKXbLIFQIJ5xOZGNjwUliI5d9vo80V3EnxI4
	 F51OuwjaPPsaguIHgGL6n0aqL1JdTYzAwgHjWy2gDJO4t7DMDpSDYQ32qBNodpxCk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="f049r/co";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B9560A3825
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B9560A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f049r/co
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5678b92ac1so271245766b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032409; x=1798637209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=f049r/coSLbtwt3YiPFyCI6dxT9pJGtairiwPwjNqejLln8qNLlodvbQE6Cp2u4sGb
         Z7rkvq9C5YcwALp6j9Otz3X4EthlZqr1uqG/q5auGEgHxLBXIvDtEtToSnykVufKCvQJ
         xczVHxDnw9WCiuPmRbOLoQp5uzkfajmT3M82Fp5fWkw5gn164GEw/NbuTXEsu9ScSbS4
         8gio6f9cPyflodn2JTkw/vMUR+yBKnAzjP84ISqLfupCTLPd3//LZDMt+oyjCEMc0HGf
         FzJZT6Y1hhMLwscP6kT2of7ZZ/5SyfFhbqRbKeXcNPU4ckmRtuSIHdXPe6mELqG419d2
         fZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032409; x=1798637209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zeoBA9cadHyqeB2oq23OGJxVDKGUEXb7px42no4mcoI=;
        b=iXfZpEUI+z3jnQ15VoyGUWPJCDyBAXZfaDzNo4tClESsAS0lK8yF7aL41neM1jE3DC
         Sk43PGrOiTOasiMVwwyD/L820u7GmgvclLXbmBJKsqNSpGzr9TEKtNGMbmOKsPcBoltC
         hTD+gTcTqh1uLgKfHq45tEJXnW6lNsf2VtxBl1yo8xqMESg+wi3x9JMFDOCU0FXfSh2+
         UMVRvRTasjAkY6d9Ck4TaQQ95sVNgXJtQRiUaJ2JnGCW87AU84c7vesp9pZF22Ee9Q/G
         AAk0j4P64quJXux1Gn5LhnWtzhfgSSjBeq/xSss0MRUn/M6io6XswgGCzxPPIE2mBzwM
         uEZQ==
X-Forwarded-Encrypted: i=1; AL+hErEg1BF14+63bt5nY2ggEJUB8kZYPJ3JtsOPE3haz9ZABCHKz6DQ8NaZJoJPFPld05DeGEqPT2g+4tgYZYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVqT58k9WmsETnJXBR557ZuwV4SqhbpVhXikouND30ySRL7H8l
	A+s1p88sQn1HGuThMxNjE9wCRx8UG4oFeA26zZo/fHdwi6V1U84uxlrpJl25KgJ1wg==
X-Gm-Gg: AZFdTZfagxMZwJz/nizKg2rEsNYebpoqhCQBX7RNhh5sAC22Q8FLNlvAWzf7PcNROI2
	WNgBY3GAJ6W+aGo8zi4ASeuZnO3cTyat7dtHWkSBMo+Z/NozJxIub/L6inLMwxsYPxnt8SVQfGO
	TUUywU2EeWuptfbA4CKMgFZ6T6HHVAmt2maQLIr0OKmS1gdFfm+7s+1pwnGDpeILgYdv36lkhBo
	I9vXLXbVMvmM6JWC0uaHHD3ZjFeD6q0HXY2+VXAe8VgSwvod2IaqNDItpMUNIrUOQlzccYVw7dc
	LFFw6YBABofaV5VwRqaP6hO95ZF4XnG5DZOFq2QLl2Mw5R8aaJuU0Cc1ynZFiH/IUywd1cKl+d2
	0wjtB30/zfRndPNUDg/agkE7Bqn6P/KicUe1j6fkwkF27nQM0cBCW+cJ9mDSOF7cGhA7X4XIlwV
	gXKZg3UMwXjQceauBWidWuI9y0OtFdaMmDr7lL8L2CyCbn5xP51W1Q9qXg7b1H5bQsHOvh5A1Mv
	PtyEoam+ZsoPTzxt2ylnphmpn02bTyd/svzDhUWxiR0QG2TP3NQizX/qovYnFvR4Zsbaw9oYvGi
	K4myUmO3tZwEHh79ks8cLqw1ekcQrj8PpNdlUIfGZiVwB6nUjH7xM5t2jPDk6daRa8Wuw3yPU2W
	tcdhZ0DJjtxlX92PAM/OpW5t/RDUqA33eFNjmrIwnMGTAppL0K0BIIHS8IrDfupB5haqNc+AKcY
	cY2Uew3i29rQ0paC+Jb0zcBzcISJoq16I8V7MAgz/Zeuk6d6yUAIydT3uYgK9b+BVl2rERFZiMR
	WgmpQa07drr1h0CrsBEOXFYETj4JTo7Av+7utnAvSLkorfWx8dwbHRV8ZVRUrBfaLz4TuEtMm1s
	5LuWX2aXFULDjxjMAKEsPaUsb7+DoFXvZQ==
X-Received: by 2002:a17:907:cd07:b0:c53:8d44:8acf with SMTP id a640c23a62f3a-c59ea81665amr390390266b.27.1798032408708;
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:48 -0800 (PST)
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
Subject: [PATCH ath-next v2 10/14] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:29 +0100
Message-ID: <6bf04fecd2d3610e5a826fd378439ef3eab72042.1798032364.git.julius@bairaktaris.de>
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

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

Neither kind of entry names a descriptor of ath12k. ath12k dereferences
what the entry names and, when that matches a frame still queued to the
hardware, puts the descriptor back on the free list while the frame is
in flight. Qualcomm's open source host driver (the WLAN host common tree
on CodeLinaro, dp_tx_comp_handler()) skips such entries before it looks
up a descriptor.

Skip them before a descriptor is looked up. Count the release source of
every entry in one place before that, which also counts the entries
whose descriptor is not found.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..28bb578c3ff50 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -934,7 +934,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 	struct hal_wbm_release_ring *desc;
 	u8 pdev_idx;
 	u64 desc_va;
-	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason rel_status;
 	u32 ring_size;
 
@@ -976,6 +975,18 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (likely(ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
+			dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     le32_get_bits(tx_status->info0,
+					   HAL_WBM_COMPL_TX_INFO0_WBM_INTERNAL_ERROR))) {
+			ath12k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    le32_to_cpu(tx_status->info0));
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
@@ -997,14 +1008,6 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		desc_params.skb = tx_desc->skb;
 		desc_params.skb_ext_desc = tx_desc->skb_ext_desc;
 
-		/* Find the HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE value */
-		buf_rel_source = le32_get_bits(tx_status->info0,
-					       HAL_WBM_RELEASE_INFO0_REL_SRC_MODULE);
-		if (likely(buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX))
-			dp->device_stats.tx_wbm_rel_source[buf_rel_source]++;
-		else
-			WARN_ON_ONCE(1);
-
 		rel_status = le32_get_bits(tx_status->info0,
 					   HAL_WBM_COMPL_TX_INFO0_TQM_RELEASE_REASON);
 		if (likely(rel_status < MAX_TQM_RELEASE_REASON))
-- 
2.53.0

