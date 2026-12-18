Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594781;
	b=3QODHKdPuWszHT+w15fj1/jvYoxuKQBZlQhXMOc/I9uyBvnoS2NWBaBqLjVMMS+rg1HL
	 SPa0N4iJx6/85TUDpS8CQzazZ5lBfQCyCwbu/EhjQM1xukC5Ju66fAPvapNcbLlnI0ozf
	 juer+aGlvLLQeTi3r/WZnBnGiqTelPknQQbHzRFOIhc37FHCUjcoVNYCEh4nP4j35gQGh
	 l5rLFXX5Jt48UBlqVSiqi/3u3rOgVkNvOw14pbeGy/3bYS4eSQ/XuiiRbiD7x2N5VWujy
	 NOfs50noUjWV+FdoOP3rPZpD9EvomqMNC7fAY02CxzBQkK+J7IB19EuxBxRNMnahmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
	b=DXnjgfTzJMCljIOMIn6CNco/lJqSuRxKDQuM4Y96Y047XQaBw4VHXsfhvLpcMAkikOc6
	 Bo4JYMzgEU0AuGjbNL0Fimw5//kViT08XLlI7A3UzGTLgjUIJEYdqEy/mDcaJDIypJQbz
	 fUa8zeTnB1gQPFXFnaLfiWygeciMdcm+ZuNxez5tQmGDGneZg+KqnLm74IgZeKFkGSvHE
	 Sf7HDDo4AJf0h7B/7n3xAodzX/iefn3odmwdwSaiwh1FZm9ttcPo7NAaH4NSpf4wuTRiq
	 JbG8STJCYst6XniQny+xIYehBqxvxbTcDXtxiL+kbzQEsOcHbUsoPMeA9OQccEw+sQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lq108jyO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6ABD60A2612
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6ABD60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lq108jyO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5678b92ac1so272386966b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594779; x=1798199579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=lq108jyOMzCkFClUCyWOl86+/3olTyViHOUOoRJ5WlgSypcgvCyzoQZpkqwD/i3v0e
         e794MoZH4hrXcGFOo5v5ZUqaobObtFPvdnPKmJWn/qOagbjTYNGhn0ziwD+81HiYk3OH
         PSrVbtnKmH58gP9TAE7x1X39TWbajQktqW0WCYXSqy3ayvsdm7BS/fMhbfhAu2Lbw3de
         STrTF05S6lnbe/zqFlYD15+2INB9O/T8xgsuWNsaTEn93gVYshCaB9H35obz/Jxta33C
         GWDTl6hh8Ko/+vJubn2EBjfbnfhg4qMMxip9Yph84FMEYxzE0pDU2UIFWxj7PaEe+z15
         fP/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594779; x=1798199579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=kZe2H3d17887rOKSBGHKF3SOnVnKBbDq0IF2yN40vGASerpuTpZMIn7o8wmYpvOHaD
         9icNh4hywJbbKcS0+F5OwracRWPt7/5FQY+s7z23dhyZSTmj5ZJitXthf+XZdsACCVV3
         2ZgpEQ27C+qOd76y07o0m0R82RzueKeCUVmStLAn1bwF6/ZgtEZrimuS723YNtyV3/eT
         tC/F2IEAMTJ251KCdIViQB4dHYVuRfv7RV8z1JKAm8zamYid/qevwngfBDycCPtmr7W0
         0muzmL7b4E/xPdhyZUQ7Mi6pg32NwVYQua3L7768fET4fXBWK0wt8keiX2iyliJEW8Cl
         9TjA==
X-Forwarded-Encrypted: i=1; AL+hErGpDjOYu1t6i4alxpLDdgrK+dPx/VI1yxR7MFId38SMMg/to0DW6/2+RX4RLb/V0ORvFYTMYpgtnv0MtJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp3L8WDwAgFqYcIhowoB/rMdXfZE/dwDQd5Ue3ucAWR2cGhetd
	MaSUtn14/Ra7xH0JiJKcawLt0K9DgGusvGXM26865DOqrqIRYN/NC8GEYI6xwnYp5g==
X-Gm-Gg: AZFdTZcDJMgvTQAJZNMCtVBTe8v8GRBhTfvYedtjC0mizpFST5kFrRPDyX/tnZVcfyi
	zGfp5oxoNxYpNSDDpamQs6ubYFOnO2/miEkS7JQ3y+c9A09PIiYwMW9lXa2euWNJDm/o441Lp4a
	w07TyP5/eyNMgC0FC6cH9+sPW4W/tex58S4+iQjXD+KYkk3bvAy0Avpg1iiypCtwqT+g/VLAedX
	Y/9UOJvqgucBJyC4mj2xMsY93yLHEyGiVfR4Jn0kHz8H7xC69deoqlds09gbElvF0Dh4v1vPA01
	dhECpUtJ7iVA5DY3HnyaW60/ZkSLIJQ1F16U3z3f6mLuuehsBYsnxZnckpNgLCPvf7IQwHvyn2y
	pTsTDt5/pwjbbvBOWEtjnGmx7PTUkZJGV4zYkcmnrv5KI6SbpUGZIq3i8VtEWV2fsKBsQMNt+9g
	gXRejZgodUB19Utboy2JbXvQBf8ah6ILEmQAJ2kzvYQawTHPYIjdTF85tsstZb68jv+ZqOzisA7
	74b43na7zhi6zpvSXMNUOKP83cQCCYh78xsUdYZyNESbprKA9cTCyfnkdy7qPFXplxZZHP4muZ2
	WHNNFWdW8HoZ40ZX/bvbPgY77HCS+VFmUKcXXue6VLRXOC44Z0FVc8/+cMZ0VYDsXtyrHRoBKBO
	CaJlTso43hLMltoHfxSfSsDuFWrP5Uu5HxK9ZC7Wo0N2VC3G/KuN8hdWPDvqTsaNiDM9B3/yXau
	8z01dB16f9zSCcI5AojbJSXErcgJctnOlzVZV82AI9HqQrPwE16IVmFj4tdL6+n9ytP5xSOuV3Z
	aTOKZsbuWYopoawG0CwUC93wDLAuHPAQFCaLMPIXZ8m1vaEkeaXPuF20rh7m3ayQ1fzFdx2yi/Y
	JgXKe9Cmt2O1sYSkyhnaVvyEWXxzhAVKO9g=
X-Received: by 2002:a17:907:72c4:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c56a307a18dmr366188666b.0.1797594779219;
        Fri, 18 Dec 2026 03:52:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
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
Subject: [PATCH ath-next 7/8] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:50 +0100
Message-ID: <20261218115251.1475297-8-julius@bairaktaris.de>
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

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

Such an entry is not the completion of a TX frame, and its address or
cookie does not name a descriptor of ath12k. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. ath12k instead dereferences what the entry names as a
descriptor and, when that matches a frame still queued to the hardware,
puts the descriptor back on the free list while the frame is in flight.

Skip such an entry before a descriptor is looked up, and keep counting
it in the release source statistics.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..d1c9ddcc0d1c1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -976,6 +976,15 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			if (ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX)
+				dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+			ath12k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
-- 
2.53.0

