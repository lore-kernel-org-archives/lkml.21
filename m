Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028530;
	b=C3Niule/9gCVFLOZ043QVYQezrOAreGG5m3o9uXuTwDb0S0N3FV2qTlf9tZ5QOjGA+8R
	 TsQrVjwZuC8YZXSgLSRGHVobztWhyQfvYcgbBQUocFR0X5q3B88PQzXDO8Hrc9Rp3O1L0
	 0/26SE5HxesE5+6o2bxVgmZ2PhFmBMXl5wk1XmZyGBn50/0Y761G/MGcQD6IkjmWGBV3h
	 +ZlK53lSEcgYr9DIGvfIDFPy8bFF2mzjQez3E9PWrGSbYL4hTYHEiBYVKFM/UiZ3OxqYt
	 WSW4v6Ola0NLC3pNYvEaM+P7UdKeKmwmvzYQhLsMRcO/5W/nK1I8KoBPqNgscyiOvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
	b=2fc1rfFD3Xzx6ivwZudSzJpYmfy7QGIBKYp00t2sfA1FO6MRW7xH4cQEXRmmRXFSE6iK
	 QCPTpQ0abKs0VJfE6TEZ/S9q4zWSjuViXmXLtdFH0tLjVO4TcVY7A0Pdho7IIfHYisf07
	 Ytv36FJSdHwSG5+hQZ3g9MPXYqL14FIo32mn43tsbbNhiRRsgRpkqjCO+y2UqYnZ0CWcR
	 M8K0/v07+Lll3yk4U/64hNpct7tSTA8TT0S1sZSkHvMIMWPpGVsc7QvNVLjGF+ed196vL
	 UkEa43OpuKPgT227SBCkJfY2gcX/h//Ceb8RqvyCn0IVA14DRdTcZVl17YVB/ROaTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=byINOh8I;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD17660A6F6F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD17660A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=byINOh8I
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559e9bf774so239596566b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028528; x=1798633328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=byINOh8Io7Q5TWq3tQRrI2eAWbMUOmdiOPuSx1bjbR4I8nBLXk2PoTKMm8ohc66DTo
         KnZSDOw1GoS0AzARnc4uXHM9MXuwx8q1SR43hRK/eON1CTsFcNlIY81hYYWLLMA/m0uo
         fG6dwX8K+sfcULSpoM5IpcKuIWlQqATiuQNE9GLFcGCoVkfzUvtSLaS4hLVGmHc995vz
         SSv9PNsHRH1KWT8TJrn0Yo7TZ1GHww2fywjBcgdolkUhUHOOTJhteK/KdsLbGtUh5WRT
         jelNqYUqZsujzwBCGaA4DVEORC1m/JolFwojR64H+6049EsUn3G4pELGqZ228FClsDXX
         9Obg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028528; x=1798633328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=mbWsjfxo6O6HwLeiUP01ta7/Jo8KT4ZshzIlMvilxQeueVAqL/yYSJmDb1n93X+VRd
         bxNdcnNPpwNtVjjPDQ91HsThHMAEZKa0Z0dJclA1zaAmT8niHEDdZ1nizb6Ha2X2cWNo
         Ou02Tr+izN5cYEBhFKMZYAhs6sdjZ9kXLDeJajb8CrMeHNyy6jVb9n7W1qgx7cc7+8IH
         z/FZpxwnMCEqAa1c7/Jk8MFmSYugLtau12AshzEE4hVGmi9pqXEVbAu3mg23Vsw1s9qW
         JEJySIRgFQbQaIBdaB5hazHtk4P/EjJmyUBp85vsoWCqS1Yc8bkD8Nih6wQRsFHegltc
         Rp2g==
X-Forwarded-Encrypted: i=1; AL+hErGImOmAnXXg2Du5HM0vzJBtAReiglBMRVhLcjVP31oCDym/oAzMLfmqG1T8XKvVixcLOtlxULiJUopDw/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz3vYaWLaN3aMar9bmWe7TSSnagbnueP0VXkJ7pnjxXr3vKlnQ
	TFl67I4vofG8mZGqYBDnkqR1ltEmlQ2ttruHW133SHdkolbUERudIpb/vqU5WKhxqQ==
X-Gm-Gg: AZFdTZc3SbYwhPgVrofxi9QKkTQnsITrpNgV0xkFQ+1oYW+TUiAXkpe1/EWdmDE+wnH
	k1KxxRbb9mRMrZkL1phEYAGQiI6QbL3J2NcrzNIlCfU92thjbQniNAFa7EUi83qZKXHsSbNRdto
	iEtcaYSeCrIw9A4CR4LJ8aTzNfjEl4S5MgF8p9063pzL25O7vJuWa+p482HNDJXT5DHR+vGcLsq
	/992lx1TohfL84mzZCXtRDpDsMB23ebadXXoifXHYWtWlqCWbpL8kafzyd25mBQZM6dlT8NbJFl
	2JkrF+Ze+LbxHOLRnmcc8wZ3E3S7SwRfq0jqQP61AIyCPG0EVctMOWmdmwqahTtio3JpJT2+tR9
	xHqLMQFVy6AWdaO1kHssckcbiaNA4zmaND5g/1lflyQ1A8gmsWc9i0qfcd+2g6GWO5rTbMRy91o
	VLFSmUfQWz6x2lXJV2buGmcLToJUI9X5wEA/Kk6Sx5n2iQxZJ2HeQAacqEq1kCnugDhF+a1FNSH
	dBspvrYxab/h3UPfKZVP+w/KcvtmcsNphkv+tlkS+NULoOP2KMTde2TKMgWw6jgeLHoJqtGWYMk
	5cqwOl0tofVViaOjEMs3/PR5usQ8ieQQR0VbMuIoFYTABExLmA9k3XHmTzMd4vQqUZVMQzt5Dy3
	Ew8zjNvYMJNnDTfEWxHOBG6KSrbZPIAx4UB0zlys2si1xQCUuNttGphFwtBxy6yytJ9RgxKHvjr
	XxdZewXgNPY/bdKAk79O02b+sn9kw5jSIhTwL1Rl0it6wI6G3GypVK6I8g0njBQknW0IyfNWaNP
	x8xq8xTkSKeW0fkRLJkypjhjAvQxLPnf1U1CeKI5kHPe7cOz5HkvK7HaHuVmyKxhpwcDV7yQ27Y
	5Cd+jNPPqJPeGi49LUER3mGKRq+qAPGmww==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr441559266b.45.1798028528161;
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:51 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

The debug message of ath11k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e89b915a06d7f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8584,7 +8584,7 @@ ath11k_set_vdev_param_to_all_vifs(struct ath11k *ar, int param, u32 value)
 	mutex_lock(&ar->conf_mutex);
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0

