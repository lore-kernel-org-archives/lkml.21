Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598295;
	b=XO4ekETmy01VhpF7poyM+uqnGd2lcufqAghq9Rcc2j0B/inhQju0j3MYfP6gNjHHmiZA
	 86qVYk4cS6kbaU1RKx0PPLvaG6JZn1KgCFY2K+JyqbkAs3AAAh1F6sntAOUR+3ZButGcc
	 w1Ibu3lxNRpIDjGx4vLouimOTvf9Cq24+IpDyo0Cm/Q/ulaW3wWeZgAGFetClCdYOhhLE
	 HJUk67rDUE/dOzcuwR2uDBjY2clcoYt65JWaO/Nt/o5F8VUC2D3qggFXEPNMMa6Ax4U6w
	 r+MpXCj+NT+sFvAJ5li+ktkN2DDC6WuosT6Jy7027oRTdOM/LdGa2Kb2xY3rRtngmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
	b=uYgrXzrFEl36Bozse/95JHBk9X5ZkIhkTlWLjcJ0KRfySvCD9iYCUfUJn2az7BR/gv6u
	 qrPCwflpK8Fpvk77AMwQsV1HgnMowp9Cnf8undOBTp2JaoFfRc+k8APWYUHDwdHKLNbjO
	 I6PKVHQ9tOtMJuxy+CEOR9fOg2ANAukeHO8D0JfCHNHTjENbf6bhMrn+jyCtJIlQpWN+E
	 8wKsBFt4TXU/kSpo2/Oxj1ljXIWTsfwu1UNPabnGSQvcu2Kp2QvHaOOSqDCgsk2S7EqT1
	 qKHGf2F6igVlHF1SxfADtqkJf2mnNSiihLhU2NBp3iMdl2eXBgo+5N3yUCY52EU/C5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZUhZH1B;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F13C60A3826
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F13C60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VZUhZH1B
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554097da5fso173880866b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598293; x=1797203093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=VZUhZH1BbQ6XGW2auEJjTemfVkfR90VppNMnJM81QZ+FgALTrN6saJPQCqu1+jw+jW
         PYZhuyhhoVPwIhXjl+EZr21UidpHag4rIDsLiEsciiUyrLekXoBb69ptRY9vDaVRBhl0
         9L/6WCYRxNnUTdLEh6SV2aYX8rJS6Yk8X3YKP+idQPqJyfNMD1g01W965r7ECnkCsVB9
         QBtHEIH8NvK5DboBko9zKvIeeWpJboBXD+EBc//++DN2PUAoJ4NQDfmddJTX/g6QQye/
         2isXrPVmriF9PtFerueopgDco61Be0zEKkuntOgoJp3uRFt8ssquVrtQTzY1o7eh9wJ7
         428Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598293; x=1797203093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J/aIAgS+WAf5d7JnW809+Z2YcC2G8WNvQlgcS2UQJiM=;
        b=pxPZsMkwCzaqL+iWmHpxHDfM9KSaEdn6e9wWQ89O7815xhB5CvYwJRL/WFIuh2o35y
         d7A0MFFXkF8Qo1AT6dpLyQQ3zhNJylvC5hpOump6jMC4VF5bRmQ4O+GWmNJl/nR+b9Zy
         Li0ea9iP19uY4T1IoReADLI5gjZFJkC/R9aRjAXPBMmnQCHyIUMOBEaz4zNA9grSMpHV
         xPP1cbLXDY5GDT6WfCSNYTyb5W2kaEcz1C9dweiBo8DzXQNj0+LExWLxo4mzY4zs7nbp
         u8TKUA06CazDV1gglwfg/1icciho18lIUCI27dswJ3MRTZlkedDr7HSw9ZY/T7HVW8Yg
         1A9Q==
X-Forwarded-Encrypted: i=1; AL+hErGN2MThkzfwstt+XwcV7eQTCAkd/9Yh9JabFSdhS5z7Vdten5/tW78cZfD3JH9/syCVpdwcnNSdNPQF71w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/w0bW3ORRZa4J/NlDjZps4gqwXevYDktiEaXZQTUV4xGQQh6LI
	GLadQPC1In612LHn0mUGSndUq6MySm1h2zITerTolEOsWbtT1DJkF+BDkGudtiZ1lg==
X-Gm-Gg: AZFdTZedCWzBzc6UEnBJcRocJKLFMotHLxwma+HiFLvb+YFFm4HqYLNrf1ff0JHlLh/
	0NIsGK/C0MuBcsFlDxqY280+d7J9PGhqxDW4HNVoTk2MsdmvN1qOJFct0+qxCCXIm9e7VlNPxJC
	VXfKXLo1L2/ymk/aWpjIC3RvJIBijYYDzzRwv5pCozO/I+cBKTS4sd3yjDpmXZAHkvQVC+xfqFp
	kij7TyQaWeWLpD4PwLFwvMPkt43WpS+qYlo5LaOjPbhqL0r1KRhIw6P4h2kcSQn5EjFiLQWpGYr
	SnkssYRhPxBX3aoU/I81doBy7nBDkUlWW120dlAV3+6NMBDBfl7EoDU3++x/6V1KgqLVk2hOMNn
	YnlOZ8tqu2y01Ga4gmwyXVtjQVuJNEs7Ci2bFG6BRQeVqtXhizQ91cusA3XDH9p+yUXZR5F4GvP
	eP+tozNWUR2q37q+SRhr1/Yb12XqT6kwW1mDxt+9uHN93aNRaRpT3H+vT6qhBU2SNwI++QQsEO/
	2BjPq3E2jdWnuaz36GTQjQxv1MGrfgvLj46N390bfhxAAyOK0B1p37r42PYuF2qhPYjAJ702ooZ
	1s2KK/+UiIAnn15Q8+33NDLeC7foeufwalg0pFdKqLkZ3ATBbWlEIgValcskwPF2Au8QHleGt90
	wcO4YmsVTWivM/NtJKnaOTgK1hj7mDrVz099yeqXeNzSfRvHFqAM94KHTpI7G6mwJliEyNPV1CQ
	M0FhkX7h+m9lmDPYu7LHSagAye4iJX+4V63lbs2/febBGU9A3+bUuLHqLclh37vwqszHH1hak4X
	ZlVKIgye52LtpAr5sqLFarc0C00McLvfDx6oWt2+Z0Jbv0C2BezxsHcElAq+t2KSBlALW43Qga4
	SDs9aClNWJSlVZ1apWHWTUgloq6SY9Qk81aq7irsZZs=
X-Received: by 2002:a17:906:eecb:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c52622437dbmr515485166b.29.1796598293486;
        Sun, 06 Dec 2026 15:04:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 09/13] wifi: ath11k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:32 +0100
Message-ID: <20261206230436.620621-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_core_reset_done() ends a reset by decrementing reset_count and
completing reset_complete, and only then clears is_reset. A firmware
crash reported in between queues a reset that finds reset_count back at
zero, does not wait, and sets is_reset; the late store of the ending
reset then clears it again. The new reset runs with is_reset clear:
ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and fail_cont_count first, and order those stores before
the decrement with smp_mb__before_atomic(). The atomic_inc_return() in
ath11k_core_reset() is fully ordered, so a reset that sees the
decremented count also sees is_reset cleared, and its own store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 03ac3cb098301..ed6763a0fe432 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2573,10 +2573,17 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
  */
 void ath11k_core_reset_done(struct ath11k_base *ab)
 {
-	atomic_dec(&ab->reset_count);
-	complete(&ab->reset_complete);
 	ab->is_reset = false;
 	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath11k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 }
 
-- 
2.53.0

