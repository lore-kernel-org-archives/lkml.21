Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=sXeEu02EREEkDB4N3wVs1Vb3TV8V8WnK04A+sjY1YTNjlIVF6CfpADmDdQS2k5jbzZ6Z
	 PyhyFbrrFLTvApijjFZmTaojkW456nnCKZ7Mbjm19f7wl9yTb972y+hNJjbv7k05gacNU
	 vmiDRiteNhC9/HcLr9OvFVrUWROYA81pYQDBsvjT3TXBsAIpVAX0ZbPsaOhR1DO843yCX
	 hQQnObyo0oFat/O49A7vQZzH/X0ajNxC/qD1x0hgtb7Ww4Uo/+xgazV6/SIJOo3CeuO8p
	 GFaa9QAd5S/e82KDtvQD5gmHA3IUtaPNulpLR4M87dnsYEwogtKzp3sAaZlj3zuZPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
	b=lqtWttmTEaB5BvZsChaVfXLy8JNsncheNM4QvMWBenmyy1MAE0QdAEEHgoo0YdMowxEB
	 JbUu6PWGTOp7HPkr+wjlriEbIdpbK7XfeSiY4tyaygLEU6QcZOtTriMWrP5IK5jdNuoUv
	 IWvA4B0Frn1MK6CRK0HG3DEvWTL2H0no6GpB/CYvPd8GNmSbTfvIr1Ar5F1iHhCip7YZM
	 7CD9frcikMx3l0XTkQ4vqEHtyvj279o5NZgTJobzz91dqMppeXGISpQf7z0r6bwSaZg33
	 AB2THN43HjhHyoVtmVDE8zXJAwl0krqcM7avZqKW5nc1877xEm2IKHVfVcKmq5D/olQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=doALoLDS;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E969606A6A4
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E969606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=doALoLDS
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so3299721a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=doALoLDS3kLiG0umoGb6XWVrmwACsY4eNm2Ma8G1HF3LbD2qMnuq/f1ySBoOuExxNE
         uTQEuZjCEWhxo9siQAkKlgwELnxDjzVGdzGcOyOxKkoeAsgjtr2S1eSwVEek+coXc5Cg
         rp7srivnbqA93z8J+9R1OblpVfLJ14RMS18+kHpQmE/cl9DT28xfYSDXEKtu0DuEQ4io
         rJiWwsv6rFox7j5/jFovwbt+1Sk2mpIl2eV7qwx7ysONAXN+SwUoObRcv20THyS8hm1R
         u4E6BbTzKtuKk7U3UspDlxV1KlnKY2n3CfnyOawe0dXL6tvwgrT/m+Yq0rLt4WWeMFwa
         JUfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=iRI4c9xkX3rtexUp/K+j0muDydd/hc2qOIkxF5kG8vP0mtxAITjw+f2H+awFkiT1sq
         iiRwmVeRNK2AYm8Zuag1q+cYAhs4yP86zPAwKDnYE2OWpM5RMqHcI7LUgqRTMtszjK8V
         lrwsyL4uteqdCLT9RullJ/fEwGmWDy+k0GRN4qp6Ifwox53UM0fM3O9grVybm1ochJx2
         uE8dTMaWx1TaUk9ooyJ9NCtj5fwtJ8LRrOCtn8CDZM4Oo3MckVU+pywmKhySot4raRJu
         v9Cs4oh3iHyBmv53KMdyiN0ELApLpB5vGSNQJ9KIL3FzCNJIgM093/kWjziYecG4aZDC
         wAhw==
X-Forwarded-Encrypted: i=1; AL+hErH9531JSpqkCaQUaCbulwdKtgw7g4h2m8gjBL56pHx806uS9QNUHe9EQuPZRsDxtC0Wpo0oWAaYVxugMM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxNWwiwZehSItWVAkJvwtvbQH6EV9snbvKTaWLV+A6FxAIdb4d
	qoLaMe6KkvyKS/JatAzKuZ5VZ4y7GMTyKJ2mnmVTi+w9cqoIBBv3egY7lzSSe7TAHw==
X-Gm-Gg: AZFdTZex7kYM2RQ+jwLntz4cwJxwUIFnSDG9kwuw1C+XqAaruqtuTHiS1vKxQrIeY2j
	gaisVaDkmp2447Mh6ApWzJJyZBaviWB5oDvrl+Dp5Bu3c8CNSxQFdzk/v6YvxXT3ApirZurFrxo
	kxwadfa1mOx2fikO3/vEeKEiMqz7uImd+JEeP642EwK5Xc96kvO/7RrEYI3a1xlqnpA/L+negz2
	gLe4SGnGTgPULsEUTpce34W1YhY1c0MxMyXGTkyG9rhCZhFewW1T1RaqT3bsDUUkjcZE6bFnjVL
	i+QZ/ocCfFtiKDXXbuNyFSqKCYQRv6Ec9ggk/LQX3a7av0/fLjfSjDRRI8jWl2LHYbPdfM05eIQ
	ssCLfPRkCREeeg8AvOtrykNiFqm+soibUOCNYze68iFHFdGrPEfFoaJnHQGn4UNy/Z9T0XBIZcF
	hhQdSNmjwowmgE0+upteE97jXcHfywauDZjtnM3t3FWdsKAfaCieglsHI8LsXdnHsh6TX1jJNyr
	SZ4ecSSs1N9Mo9agK5lB2x8AWqE6RsnBXz88qniEvYwN68UC1Ht1WZIPP5wT2+0Hac9BbL2rgk7
	9JVPsfIwgldWV+nEVfDl0BkC8hQ5v4LgxfQxSSyR4oENb5DuL45RiQnhmWOKobwNm65ruGSRNGN
	+UZFt4RrhJYTHBUaGN2Z3rNEV04tSTzS51dRyqGIKew0d4qfKCFbrqYCwaVC2Y33zwK+LAGqzQA
	ulQyJ1xoD8nDpQcgaHR1F8ZWWXs0qxM41a2Qgzg+V6n5z5xb5IqIlQmAiTj9pj3yAXCN9pFoI1G
	UaBCc+tg0SwBMP5FAg8OwSW2j5+mhy07IfKm5c0MwfuNYYxfKi4fSMVWfGBB2QHj+5466KDhV/H
	n7uFu+A84iCFXNZhAb8nk8DY/AonmjadRBdbOkly7lt3/FMYjFijseTov+Iyt1Wu
X-Received: by 2002:a05:6402:249b:b0:6ba:b20f:60ef with SMTP id 4fb4d7f45d1cf-6bcc1643d34mr4110412a12.14.1796575461919;
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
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
Subject: [PATCH ath-next v4 05/14] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:03 +0100
Message-ID: <20261206164412.2654357-6-julius@bairaktaris.de>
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

ath12k_wifi7_dp_rx_process_received_packets() keeps one
ieee80211_rx_status for all MSDUs that a REO reap returns, and
ath12k_wifi7_dp_rx_h_mpdu() fills it for each of them. As in ath11k, it
clears RX_FLAG_DECRYPTED, RX_FLAG_IV_STRIPPED and RX_FLAG_MMIC_STRIPPED
of the MSDU before, but not RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED
and RX_FLAG_PN_VALIDATED, which it also sets for a decrypted MSDU.

ath12k_get_dot11_hdr_from_rx_desc() drops RX_FLAG_PN_VALIDATED from a
group-addressed MSDU that was decapped to Ethernet, but a decrypted
group-addressed MSDU in native Wi-Fi decap that follows a decrypted
unicast MSDU in one reap would reach mac80211 with
RX_FLAG_PN_VALIDATED, and ieee80211_crypto_ccmp_decrypt() and
ieee80211_crypto_gcmp_decrypt() then skip the replay check of the
group key. Whether a reap holds such a pair depends, as in ath11k, on
whether the firmware delivers group-addressed MSDUs through the REO
destination ring.

Clear the three flags with the other per-MPDU flags.

Found by an LLM review (Claude) of the code.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index fa591a03ecefb..e373534457496 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -414,7 +414,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0

