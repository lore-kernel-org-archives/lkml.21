Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575465;
	b=AxIerZYMJ1Vv7b88zGPSLCDUFVxQA0Du+VCKV553TjP3q2Q/cJ7ZJ1lULeUpkaSqTKxE
	 1UfD/2atbhY1wbeEnCc1x+LIWV2/sL6MSd/AvBNBpsLwRuAyJFjeE3RfLTYb+L7mgljoQ
	 96z8gxAmJubLO5TExmXX7lCgbvibH3ZoIzL6wr9W17fVvrPhZMijKP71eepLKQLVWZk6h
	 1sL4xabGNHzo2t4UdFbbuiS2cWA1j1RsBBM6mrHDpbW+5YcQ1pMsVIrRu15BMXiwD9U+i
	 seQterY4vsaluiDV8ZAzoSVArj1o+1rPDT8miALCtsbV85ztaP2hRb+SvowrgpHmIsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
	b=L8a8dQ9zdqb0GgYKALzjClLT89WX/IBuzfBj8qGHaWKOgquCtlBUNJyZAaIBQoIIK6vf
	 iot8RiISWf2YExmNbTE+eaRORxHdP8notFAdV3o2ZZeB/5nRHXIQpsdnksrlP8Z6gia/c
	 ViEFWauvLbvq7uRu8d/fDd7RabQcIefAZaFEvNJj4wdZl11Vixyx5etpkJ43EtaFYnzhk
	 ARY/MgHFx8j35rkQGz68i9Z/c8iWN5mBjpd3x/tMrMjaGXmhCYJpXe7pIm7ULK43bZEqt
	 5PgNLTUIQ+8thTvOwpRGJP0HhxqTrCDwUEGI52AWXAz61MWkQVSHd9WHZnDRQRh6U5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wm4cefVp;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595D560A2628
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595D560A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wm4cefVp
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3049073a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575464; x=1797180264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=wm4cefVpp6w9zslUjmWzqramD5kz+WBFQXPaEZE4BQ2k90db31WIV3+XB/mGr1u5DS
         8hNWhWB7RkuLIzh74blLbQEiDyVJdGKmtKLZVnd9lSDVYRMz2Fcz7q63Tj7DF+56c/Mw
         hbdbhgNtD1OPBlSSS160qRXrnlBxOJLIobelQt79SPi2jBvnUbHpNCnVOHE4w1qcOT/z
         Hs5U/zmeEKAQhLm2Nia+LJftii5JpY+AF0mRIOu7r6PGiLo1piPuqcCi081zg6aDyrgV
         pfB0wXs3uvo7EyId18+35thVVHEJgt9nP1fwzVTzhDzdY+cfdioaqOL9D1xk0TFLKwJq
         C/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575464; x=1797180264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+y6xSKGcGGNDIEokeWkn9xTGCNdwJ9DD9/zjD7a8Zgo=;
        b=yRJDKYKTqXP63icVeq2yV5LrrGR+YcPMz1k3LjqM/FpsWPS5vL3oq/COmeNLDw8k3a
         yAAjMf/WMdKnUpgXw4hI4ai3nFVN0KTnNKxv5ImwNvN6kDBCn+K8X5ej9mWzGFVT+B6C
         bX5Fs+KpWIhLG+9UOluTmLdj8/PgHfJSU0GpOZ4n2mu2wTfOTlPBxKILMJsemHbQVKvZ
         v7mRYHAmAjktV0Nb7OgLAQXTt0FEkjLN/zErBp6O3XkdENv5R3+Cx6Ms2/9UFIH1ouzb
         rgLE1jxic38oZQ4lZEgE+np+KxCwJWF4us2Wg2fiVsk46uee7TF9CV6qzysHhtoRGqyA
         WD/A==
X-Forwarded-Encrypted: i=1; AL+hErGIe7XNKwJqhEpNh6NBXJPbWvJmcnismGWDeTrcXo1f6nnku1Ovyxtu/W+yQGj7I/mF4t+QhDnMfKPOS7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGX++kLaw3eThYYPzOt8NG6Kd6U9dgnLgkvLancboyDmkN5K7r
	GSeNtusEnCiCnwNajG3UD+0ckbpM855aHvSuQ0quiV8Bhmm3rsGtaktA5uNF9ERawg==
X-Gm-Gg: AZFdTZfJjcnlXIO6bYB6aogawaPOECKP+Fsuy/8QGFoGc63mJ9GFrfG4PtqXt64kMuV
	qXxueNfBiyq5RTtkwF5NwBzPorOivPtWOPfxZvKbza+om7nmJCSutSe4+NPZ1T4TeTFXchxe46L
	XtKIlbiLoIcAciYV9YgfA8AzOUTNKmgnMxlJA1dSA1rxTyTqbMx/YM1F3Uh9s7S/qy6iq9rLTCT
	hGyx3v868AnDxAwr3P+WjugDbX/RjcnmiTItWWaeGBuYtN/iTfA7lUL2HHgsUhvy3TNxlbDIQ1f
	pItA9NC/5LDtvsbgcFA0AqGkUKeRJMVzlGDwA13X5Ur/z+BxtZiS9Q6SYStnHTiy2rINWNyg/4s
	8aFwCLPuczVISs3YtFRSFleYW2jWGqh7LXspgSb+cOWTuxax2JI/jVS9pFE/PvOcLvhnYqWVBX/
	B0Wd/3y0ObSYJDXxiueKvEPkJ0ACFDmoc1yxK7iTAyTJu0vUqCX8j4Vbt2GYoK4PlUsfPr25CzF
	aa0nqLWxGH6TnJcOpZTIgCVe4OSg0pEthz8qOBG1iBe1Hleh3yfNlf6XXoxiyx6xMW2KfkdMeiy
	FBNjyTeO277BEzoJK9D6rqAemZ3TcH/1NIY+Wcdfvc7WxVrdJoD2V9OAlR2TnhrkUdHi7j31y0K
	iMjGZUpvmqqI3nro96BS2wJhX5LlAWWpdx1X5yyXkhSnLA0gwkToYGuqWHunVqQonescEiXwx1k
	vILwbYo6f1jRsBHs9FDFvZVFFduvT6f8UJL5Ni9YKN7gzt3ggpJEM7X2H+P3HxgZs7y+PkiHLy2
	WaxEZ5/aIC6en/6aj2oaqRveIhX1s7KNC0qd2AqzZ9+V4qG9W6rD20EMxywbTiKJf0NrzJQrpaI
	ugOgdyroJIh20Ki57tbnrafu6UDs8FFzyuJjDx6h3Q8=
X-Received: by 2002:a05:6402:3554:b0:6bc:ab23:98e4 with SMTP id 4fb4d7f45d1cf-6bcc04e38c6mr4895006a12.6.1796575463687;
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:23 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 07/14] wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
Date: Sun,  6 Dec 2026 17:44:05 +0100
Message-ID: <20261206164412.2654357-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

ath11k_dp_process_rx() counts every buffer it takes from the REO
destination ring in num_buffs_reaped[], but returns early when it
completed no MSDU:

	if (unlikely(!total_msdu_reaped))
		goto exit;

That skips both the processing of msdu_list[] and
ath11k_dp_rxbufs_replenish(). Two kinds of reap end there: one in which
every entry had a push reason other than routing, whose buffers are
freed, and one in which the device had written only the leading
buffers of an MSDU, which stay on the on-stack list and leak. The
buffers taken are not replaced until more than three quarters of the
refill ring is free and the host2rxdma interrupt tops it up.

Since commit a1775e732eb9 ("ath11k: avoid additional access to
ath11k_hal_srng_dst_num_free") total_msdu_reaped counts only a buffer
with a routing push reason that ends an MSDU; before, it counted every
buffer taken, so the early return saw only empty reaps.

Process and refill whatever was taken.
ath11k_dp_rx_process_received_packets() returns at once for an empty
list and frees an MSDU whose last buffer is missing.

Fixes: a1775e732eb9 ("ath11k: avoid additional access to ath11k_hal_srng_dst_num_free")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9f6872f2c8e1b..bd4b72da47869 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2870,9 +2870,6 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 	spin_unlock_bh(&srng->lock);
 
-	if (unlikely(!total_msdu_reaped))
-		goto exit;
-
 	for (i = 0; i < ab->num_radios; i++) {
 		if (!num_buffs_reaped[i])
 			continue;
@@ -2885,7 +2882,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		ath11k_dp_rxbufs_replenish(ab, i, rx_ring, num_buffs_reaped[i],
 					   ab->hw_params.hal_params->rx_buf_rbm);
 	}
-exit:
+
 	return total_msdu_reaped;
 }
 
-- 
2.53.0

