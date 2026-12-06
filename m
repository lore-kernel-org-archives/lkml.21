Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598283;
	b=Ce255KsFgcSh3SsYfTrbJGPY5Nslc7xbtY5zYF/ORvqYu+BnaP+arwaE9z7pCLGVOBSl
	 rzpHdOCBrU2t8aow3MioHFHKvp9PMKIIJVTlX74xaT3n6RMqekHASdGbD3rL7ler7ECHd
	 4eOp6tk6wW/m9Y6RiS3urWGrrpuosCGPT9lzHAnatWOWMnIZgAUelSYlcT2sNPbJeu1Ez
	 d30SFQAZQLi2PLkr5WdGqV4rq6tSEu6pQfnqkIumF7WmU1Y5Qi32XJHsRbUDnYpBdAiCt
	 GFp8/mZNlBppuBgNOx0WSUG8mGju8dTuBSV8lrtgIWSOCieYj+aQZQk6gZErXc19p5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
	b=CTGpXq/pHl1vJ4VSXq6B2QGArWNB9T+9E4NnUr8fl4Uf3WofBUxTeYQaVHzGVDtZVgBN
	 vlZr6UcO/QZZwgDg2RR7chIBhB3gBTWeC1aNfPr/cbIYDENkwIGdxSIPzoJMn3YVjodNh
	 VwfDbXqi3vwn1N84MULuv+0uGb461QpZcW01Ec3gU1YktzvQcBgDGonafd76F09x4wWeM
	 /gO2SdCk2JQfQyypEDpRpXJvOKdC/p2Oji9FFmRFahKHKND2Jn88h50Muh0+JAGysute1
	 8cBq6UweavVPrFLgVcGQRlsR+fZ/sguRDnQtsBaiLdklaPTWyaeLNQ57uqgmcGO4DkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VwOq292H;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3BD606A33F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F3BD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VwOq292H
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c54f99933e8so167778366b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598282; x=1797203082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=VwOq292HLAmGk5F/v2CWm/rC8RaAZzGOmyhv/VQ/qmyoVUZR7wG2pG9q52RdG4KNV+
         d44a5OqR373Il+sWILPf/VEdpS8chW4AzyrSHVph3qi/3WHc3S+UcJ2NHNAcDm2qu6dW
         goh0Xl0g11inHoYC1G1ZQZfD/v0w3cMcO+tF+TcVeibgNLNnIK9iFJjSAnbMW/nu2Et5
         XFFYaAVBP1f7Y/8N5vTk5MsdbZkY1BNf7EKC3p9YVBNKy/XEdG6+u4LQdFddW5gZOPYG
         r9YVhc0tfN9MSqaEfQGVj3EgtJrNTvBSRJHZPxNB9YMIrkXJL7LH6aazkQevGWphaX25
         PvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598282; x=1797203082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKfz8ESYrfkKUz0NcyQlYAPH0bqPgdUD6pgmU35Uakc=;
        b=AQD0gaBPKc5Pcba663SenD2YaZZuLUI+SinH6p6NKNwnm8Vfiq++3XF4GuXQLS3jqy
         ZJ0v8v/xEo0wAAwp0xt9naRJa9hZx4mchtyTEb4w/GzNxdtRQ8AFpQC8YFQkd6kuIjln
         /bcXK9PEZW5n7mXsgA3/PU4XH5i0qDzb1u2bpFTLCO3JFmm/CjxQDWYpD7Xpg5z9QQkq
         4n3l8Owv8QNIoSixSIQ0JGk4LH0Kz5IFMpPbgmC3upT3F37DTXYTila0aXFBF7Jcq0jJ
         sbLD732TeotPzHRBFi0pRrg7Y939c8hKdpvfX3fs+Uc56iOJXYSeJz5IbT169m5l2uTK
         ZXxQ==
X-Forwarded-Encrypted: i=1; AL+hErFgU6+6FVAniMXNgia+ykELx0g8r4vi7pgHYX5nm0IdfpKSLlAOM+Iel/W0g0UVxdsLNnehxcZL8SDeWn8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fcYUMYR43cuFtCJmbEacNfOdkfjkkFXPNuXQ85RymAiB7bmBm
	E/h4MD+gJgL6k/cvxhUEv/P0uBuV20YWm9AqFlUM1RznqZeTliMkd+jhcZOYfSJu/g==
X-Gm-Gg: AZFdTZdUkF7/9y9sgRbqpzafDfKEzKqSlpMpjB57xQW4BdCinmlOYAwXzaT1sGCJSB+
	GdWXERPLeNnGIfvGVF3buxaWuQ0Yz7fykkDWm/9RgyjIxJmuJEkNc22MiOJL1wv69cGWKMgVe8w
	bWDi21nDqxZMR7xFPWsSF+Ck4vwqp7jo9O3iBPekHvF9pW8OKzl8DBID3QoOJLn3A/yx/TAA14W
	WYiSfHD1MOZVuzivlOuww8XtDgbl8oVGCCH4Tzphi00nADyhEXQ5DgSkHxxmqH3urN2hP8pKuBr
	FLFQYAMMtz0kvkS/tZRjbD/r4RP+xln5eOG7+vE9LTM10DybcJaw+MWVdTijZstRtM+/VDrgF5F
	eQxgYUATVb0vFex7qFL6kzRV4AZjA9qOXAETeO07Z9O7k39NBmaOVOcLXSbsM/yirLgv3BXKRY9
	bWhPPjNdLeobk4M0zUFXpWSnfCkTiwS3c6r3sqIBCaS+dJJJg79BMZmAd2Not231smM4bCx1EnA
	4yZV1NwD/Vrp0penPlLcF+5e8/aJ+QUzQ224efXuoLf9Uj87mTsaF6hS5PLTN18hj1vMyahQDsw
	Jb0JjhJef4gErqQBGhFlZP9Tt3kFUEEXOGespXWLjIocnwo5CmkHsL/uUVEgLIKAo/AbSgk6a/e
	GKf41WdI6u7LAm4/H7d0IxRfjfsobMhyLQtlZjUU3+ogjsrOr85q1gr5XPal6AtiwexxGc5gBEA
	q379fAzWEKTQm6+jWJ6V6v4r8dv+EWy43YpEskg8PG9l/0/X4ntdB+LOcbOg9BWUMzYUgAtUGnG
	9xDqPg8QZZJ/fhLt6ycJ/tFTT/Tdp0CFeCZiur4uXxuelzIFuGPGkGB1l7hDqB6lcmMooqSVqlI
	kr0sHP3JWq6mIjes6mf+v24bzRMMeOxom6aDuh5b+Mg=
X-Received: by 2002:a17:907:d24:b0:c52:7560:ba91 with SMTP id a640c23a62f3a-c527560beddmr463445166b.44.1796598281941;
        Sun, 06 Dec 2026 15:04:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:40 -0800 (PST)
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
Subject: [PATCH ath-next 02/13] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Mon,  7 Dec 2026 00:04:25 +0100
Message-ID: <20261206230436.620621-3-julius@bairaktaris.de>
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

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of
CE ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the
interrupt of every CE, which for the wake CE is an enable_irq() at
depth 0: "Unbalanced enable for IRQ" with a WARN on each recovery.
Meanwhile the wake CE interrupt stays enabled and its tasklet is not
killed while ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear
down the rings its handler services.

Disable the wake CE as well when ATH11K_FLAG_CRASH_FLUSH is set, which
ath11k_qmi_driver_event_work() sets on the firmware's SERVER_EXIT before
the restart work runs, so that the disable and the enable in
ath11k_pcic_start() pair up again. The WoW suspend and resume paths run
without that flag and keep the wake CE armed.

Fixes: 69ccee619a38 ("wifi: ath11k: Add WoW support for WCN6750")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/pcic.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index b13858432c774..02070f0ed4121 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -876,8 +876,15 @@ void ath11k_pci_disable_ce_irqs_except_wake_irq(struct ath11k_base *ab)
 		ce_pipe = &ab->ce.ce_pipe[i];
 		irq_idx = ATH11K_PCI_IRQ_CE0_OFFSET + i;
 
-		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR ||
-		    i == ATH11K_PCI_CE_WAKE_IRQ)
+		if (ath11k_ce_get_attr_flags(ab, i) & CE_ATTR_DIS_INTR)
+			continue;
+
+		/* The wake CE stays armed for a WoW suspend, but not when the
+		 * rings go away for a firmware recovery, which enables every CE
+		 * again in ath11k_pcic_start().
+		 */
+		if (i == ATH11K_PCI_CE_WAKE_IRQ &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
 			continue;
 
 		disable_irq_nosync(ab->irq_num[irq_idx]);
-- 
2.53.0

