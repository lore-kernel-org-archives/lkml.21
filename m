Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007871;
	b=KlUvjMQ/ltJl0Jbxbm5McbnI4FBKQVXPpFNjEkpWYflICPkKcWe2HnDIuF+a/g0VFdk0
	 sYw8kf7XfWAtMv4kCuzJIegvzKjoRmXOwHeOKRE26mD5eUs7if9W8fnscGC8azfHzwjuW
	 ec4rjZAdwo8XuptMsNR2XsnRWaOxpMIiS/jbrC4KKCDZIV63l3ofwaY4jL851AGc2UEYd
	 wuFjptObqssZ0dfuiB4wAwhhdO9vxLmfahk/ehpUxT8Tsaq6de880y9hLvL8qGJosQmn0
	 DHU8q+LeZ4hl+aJ3WBCpZaUqI4vTB4zlpP1JVHNMmvrCL3xMEPiZMST+uInMvuyDJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
	b=LGMuvKdlTneUO5/piuRD3dGZ5BB6WSL68KdfD4CY1NxNJJyKsu3ara73MvlEAplEX2oT
	 YVO4Rc2aC6GTzqVAR/z1v3hRooAKht8/VoRM2u+OwpQeUN9PSKd2DX2x8sMZj4750fm3w
	 M+lDMb01X4XbEkkhwO36xYvKoGjf6CcxNUX5GSJpf0Iz25i51XfI7rPJ78bu+ZZfVIEMo
	 Jc2BEKfFCrPtlYzv0+Ru4LjlaFUI0y4bqKQyQzTY52GSRuKcMO5bkTkYrg64ICU9n0UjJ
	 CiIVYEaZE2MoQUz2SnN34gecqvBeOKcxGBcM4neLw1v/hzWb1Wpg8eAkxzGvX2iBhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="n/zY4zZ/";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70349606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70349606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=n/zY4zZ/
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2397606a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007870; x=1798612670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=n/zY4zZ/9z5scB+RYXYA88xshVh5/rhl5PhWdr22O293STBh79dHif5WPeDTERYbRP
         swI/OUmlF9eCWi5D/hkowhg5jwcXymFnOKwr4ZqEfdX8ZyweHTHxvymm+lmEkXf9SiC6
         xon5rQKKwkRsy2fQszJm72G7dp3/QM6s4fMM3Y3auHYj/qfOpiZm2pmaq+TqBltEejYY
         Tlp+EZGiC3iXuP3JFjvJVeBho7eMGNq9sNIx8ab2uOrRELXYKi0qMKG5iNsCBPH28fWj
         7DGe6IfeBunydx2xXjwOxguMfSI83R/pA4AvN5MjuujFQYJhLCcemWqyZ4Os5DVBSRcD
         ZzhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007870; x=1798612670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=pSY6fUavnPITKI2FZZ2S9Jzj336iVCvCavbsHiWR1ywwqD1ScMFBlIgj2XHXAIffjY
         NoP1lGFcLrogkb47r538VYy3v7THbi6WfA6v7lOCUVqRQUyzo8fw00A2U7Dbjz/WHv0j
         nhiBQ1CNAbqVe0VGld61zbZ8xFYwB0l25lpMAnPaoQYM0clLBN3Id2IGCNQopxI93Y7x
         ij6ghaqkI7FZqEOCuhMA5nEkVqoN9z2JglBl5iFJA92oGfPwEniIzoNjyqbUJLD35rwV
         ivtL+8yrg6H/Ti1U0w5TP30/j21UINVXjWJ+c1JWzOic2Weu97ONIaWqESWj5ew18T0D
         41fQ==
X-Forwarded-Encrypted: i=1; AL+hErEEeLOq749ugYi01HswkNcOROQkGLSbFRNj9E6WdlrFIeKOhnF4euPa3nbQb6DVSG61WxT3//C2h98Bkiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIjhOrB569UUFgxLevyiG7VLTjjBGJ74c2eJl0+RdT1EtlP45n
	SLVumfPUO3Q4s1Ed4MxPePHq8ol+w/lU4y/GLv1nN8S1JSbZ2cOzx2iW4NjkB5/nGQ==
X-Gm-Gg: AZFdTZfQ3g7cmwMT0iFSvxLbOE3L9EBTHTZ5f7AV2IOIm+pvsZdZKccv7ZkghgMBqag
	DcJ7ogcYgSIeHBJ3GtyhlDpmAr391cXfxv+bxht5EPSc8MfhsICVefSz743PuX8G+UoX+XW6ES9
	ir2kL8ncc3HEJ8XcvQpn8bqxbs36/4x0sonQzDomyfPc9GYqH5toItr4cUAeinbRSpNGBGxXN8m
	o9EUZmz9mfLzDA4FNqKup1ANxI7dzrNcvAdw0D5uo+VipYpT99WJ4mjyTH0pRf+5f1YNZyAGa4C
	lJ2Gw5ZV70c+qfBqv7Iwu1pPMZcqkh95ClJJSyouZpXBjD6AXZxaCt8XHKrShiCTD5hHbd0FCPo
	NWMRwMee/CHxjzC4UD4JzQvg83nhGPKvE7u+mFIqkMWwTXZKmeOdA40wpF2t06utIJIqh0Vwfty
	eQ2p4D0wYDrsLL1+kF4EndVPn168rrSZ8AOqB7/w4Q2eWpvxQN+QSHZjO6lAOXgrYvqIpHhnbaW
	71XRF8Z50qWmzXtaO4N40/FrdlPWESNBFUvQYnUpKMH7Fqe0q8fnepH4IW2reQZGT9yPPo/SqCC
	X5h3VN1WB1uQb1aYiWK619sveJAtQ+XUrEfhYNrX1kC4vbOmCX6/RHJ6m5thu0OajIA+8uh6y1V
	GsCS2Aka+ZTpelmMk73sQ0JBj1WOQfkChxmm1okV2YFftTRqamwKJ7rIePpumBuhsV4dy7PLdUz
	isrm55BQ2R0eXHgPYv/1cNZKH1oCd/u3BVhqJSkiiz31fdJA1wyouryo+F/nLjDPDFzNlupofYo
	2V57KyzUNAceZyDX+fWcZp2uN0qe56+OnXdjse7sNlFtFbfmu1Z8OQYOxqDkkC3hbf3hHKMH8ZA
	IkaqMT+if+QnGC09KpnpxblDyCAUf8H9kA==
X-Received: by 2002:a05:6402:210a:b0:6d4:8a7d:ab72 with SMTP id 4fb4d7f45d1cf-6d48a7dad6amr740953a12.36.1798007869917;
        Tue, 22 Dec 2026 22:37:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/5] wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
Date: Wed, 23 Dec 2026 07:37:37 +0100
Message-ID: <48fc80081f4b4067a6b87178bb059cf4a80ee1c2.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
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

With Ethernet decap ath11k gives an EAPOL frame its 802.11 header back.
It takes the header from the RX descriptor, but only the descriptor of
the first MSDU of an A-MSDU holds it. The others have the A-MSDU subframe
header in its place, and mac80211 gets a frame whose 802.11 header is made
of the addresses and the payload the sender put there.

Drop such a frame.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6008629ffe6a7..429a3deda054c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2256,6 +2256,10 @@ static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 
 		/* mac80211 allows fast path only for authorized STA */
 		if (ehdr->h_proto == cpu_to_be16(ETH_P_PAE)) {
+			/* The descriptor has no 802.11 header to put back */
+			if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+				return -EINVAL;
+
 			ATH11K_SKB_RXCB(msdu)->is_eapol = true;
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
-- 
2.53.0

