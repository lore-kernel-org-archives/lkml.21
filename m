Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014637;
	b=jdGPP6qsecddO+Y9FZZ34h7nSq7MVfQPDDGA6Ghv5LAs46pA0dzFAKvWat0LosPOvAnp
	 nEcHW1Z0BiQrAXqKtEW4Qh+slmSlBrakNOG5bLfAnSaPJ2S7RPft4KL9R4BwTMelM9YUs
	 8oGsbOokcQvS+NjQQQHuBKSqDuja2vw6xIkJ7gf6CyS2qgTqyEvUBxZta7VYPwsvsGvsb
	 gyjyDpHMbYGKf6kMzl9axzFzWpIFWA3oy3XY7Vk7LK1A13JmLgS63t8Yhy50Z+vM8mLTF
	 X/9CVup91jraRMj8TJ1AKjwC/U28rQCWlMPYi+KoDiT2BuHribB6OkqcxxCoVSd53xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
	b=vbcN3l/XQESxV4w2EuxTlygf6+kRPNBgsMYUYKdX9LLRkxzzeojSrueN6uFDVFF3GBI6
	 1kiG69Eo8cTKsKfMFCSmSbVHZOcuy7DvfhuvzFWETMPw6RlVQk81xICgpi/iAkS90CPWS
	 K51mLx9mxNeeRSsDii6RVW0mSZde8fCRZrZkRwnuCmOZiobj9aRohzKCyZp9SLuMWuBe1
	 g0+dCwQiJxgQRb71uAiv36LBoVikExSWdP7CLgUIfJS7OmBi6dJUBt2wrVAjpGeZ02TXn
	 O73/WiI70Xpb+lSWx05DbFkZTofnDiltOKVW8PbA2OEZKiQfpdHOCARInNugFOgTLdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Skgu8wX4;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ECF606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ECF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Skgu8wX4
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59f95a796eso105441566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798014635; x=1798619435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
        b=Skgu8wX4QdGA3J38LQmeLfEuk9GdqMKtfWuL9MbuGyLv3tAtcPtDAjCXWHAn2wISVz
         lC+Z8D/lXM2ce7ZSKjkeItsFijYvUPohEKEBGNYDdKXAiAQW/fJ+bfDdiggsBW8eltTL
         lm2Eld7p19PrlPTARXJW9kXgfWRSh7FONYPyc/bLkXaJ5Rtenrez8drRCAX6JEyiQUMO
         t+2ZLCNnn7guumn4pdrQiI68wVH57FLg/j5npAanJHwZh3B/JSTzrDP4WMM77TtyRhjT
         WfJd47nACVg9FIBi9m4M1O4uw3EvCIMgQbKUjzA1nxc1MLNsF3X1mFpRF7IquAxi5UIt
         BnTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014635; x=1798619435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w520e0WCX42LHo41cMZ5DTBGhzAdWEAfhgdHL07zLtE=;
        b=oIBXD3x9tk32jod3ocAZUFQ5fhUaZI9B8CcrbMzt4/DppGQrTey2t6VwegyHe0Xuqi
         H6d8uk6SgbhItLgXNbZvUKeELOQ/ROiF5IJxRGVRrfP+slvi6yhWnzIL2F6ox6SslVxh
         VDmIjlkhO9ULBZtuol6VMLl7QpLZK1O/vE51edp0Rqc1aHzxKTKplgxbCpEBHr6zhLts
         0jrsXG8UWnPokRk2icIKJhbUyg/kPcyJnt+OA6/siDOpUyfR55xZvQj4Q74nW5Y/q6Iw
         RL+HEKU8EPSXmKmVKV7lRd+g6om0IUI11VobO8urKqC6nlTZJSaJIhsd139Stk+WIc1D
         dFaA==
X-Forwarded-Encrypted: i=1; AL+hErEMAmxJ3xABw1Af2oAVg6r77kgZXgJ9zDbO6UJccnLvK9XXK79Qqv64mOsvxyGn1bfVE2CnemuBIweudoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi7/2U3DqgfKbVyT8vaVd7/ec6bS5LMWw4E+pnRCYfPFIbdKYC
	iSV3I4Hf7U2Tbu0m7FA13HTxpHeUKvyVsKRBP9KBbeMpXpXI9y89SUWKGFlzyXTNfQ==
X-Gm-Gg: AZFdTZcAhq8m36dG0IGkI3vM5Ep7vD0uJg92xP3Hdc6hhGigQFezAWMLgrnUHR2nMJW
	xJTiTrj9tCi7Bd4wP1RRtT9kSde0b4TwnGwMG3KdGNYvkQoeQhOVXhndu3wygPWIU2mSKS9wTmf
	VNNHWMNf1upn3ZYZ2RuaKMpg/Tu5+dLSUNA/F7KxUVHwljTR6dfvS7jEvzkj+cw8cKelZ8VJVzZ
	pt2Y/6mZzedtmXJuC8o9OCstDVBY6N44wF6Kg2QvO+R42FWozWaagFcP8kPIs/Rh3MpcDqE04O4
	fXbhK/fHvEJU4O0Y4K60MYy4uq4v8odHq7MWpLew9bwuBOzTYSgqZY0AGF0rnzIHBp8at0BAK38
	VR4R+ppc4MjSuE8bOmx9rYviq3ZjukMK2bxU6LXqXj0gF/zvTb3lqdKDQy+7vHi54z+S3FYfnDQ
	6z10lankUmTOCb5GfyOU99QXCo+UmFfhh0VcWWR4T3GfcbJHWrQNNsxQraBs6YRV0R5JvjE+7Yl
	1MssC+ECB+A8MU5bEQa/MN+Q2oGiAokPvnjNCejaHZfCQq6DWmjJ/UKeeFKhwAuECoC3VvavMde
	C/p/5OwR3rk5gH5sMjV205k2ahcU6gPkwSIG4UBoBNy/9oq6M/+kucaf7SAqryNcplyDVXvCG0j
	fmqinc3NDTP1TbIdJxiTojQs/zyvuBJWQ6R5EjZverCUFj31Ub7AfsiJJ5oMXAcQubDz+ipNYTo
	0pIA2GhF6jzFtnZBklqD3CbojBARduByH2ZmtCIq40YBEnzdU9dk0O0R3nrghZldb29UZN4d4on
	FBom5L19EzvYNlPHxbo22dUEZVelDxWdEjehnTdLYz3wKCvwVXGpl2m0HiVfrUbDRyyiaRhVGki
	He4oU8WA6qup8SCgX/bo7Ct6KMDMESJmTg==
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr322161266b.22.1798014634982;
        Wed, 23 Dec 2026 00:30:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376f3sm311144766b.64.2026.12.23.00.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:30:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Janusz Dziedzic <janusz.dziedzic@gmail.com>
Subject: [PATCH wireless-next 0/2] wifi: cfg80211: fix the per-TID rate and a background CAC race
Date: Wed, 23 Dec 2026 09:30:31 +0100
Message-ID: <cover.1798014513.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

A fixed rate for one TID never reached a driver, because nl80211 refuses
the attribute. I saw it while adding per-TID configuration to ath11k:

  # iw dev wlan0 set tidconf peer <mac> tids 0x60 bitrates fixed vht-mcs-5 1:1
  kernel reports: NLA_F_NESTED not expected

With the first patch the same attribute gets to ath11k.

The second patch is from reading the code while adding background radar
detection to ath11k. A background CAC of channel 100 still completes with
it on IPQ8074.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  wifi: nl80211: fix the policy of the per-TID TX rate
  wifi: cfg80211: do not complete a background CAC after radar

 net/wireless/core.h    |  2 ++
 net/wireless/mlme.c    | 12 +++++++++++-
 net/wireless/nl80211.c |  3 +--
 3 files changed, 14 insertions(+), 3 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

