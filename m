Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028502;
	b=5FrLyhZ8R7q+RxAH2Q8GFig26T2mD3XFRRjGbRCYB6XLSS3WXOWIqD6d0fJCFpigrprs
	 ESa7YwxSPQu2rzoonH/DlM/4esOFGWm8i3RqU/Y7giW1oneGhirZ76k97ZI5ltp9R1+SX
	 RNzYwpz0utcJQwQGeqK3invJ+WK07qhxaAnc0Ykw8QLuR5unhm6cT436jeIale1tOtDqk
	 pbY4GWLaHf5HYxT0n9S5ngkMzP+J6BPUYdZl3RQAsGToN7jHxYzqnsfLvw24jjqi1dOoJ
	 V9ie52q+7lyow5Cuq/dZVQewu98fPAJAwOkSQVJ0yq/X5YImtTp0Or9SaC03cGRNWIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
	b=s5Lukm6WR8plzxR8rJMmTcqNC460EYn45v8Gz//2GxhkU4Cl+x7ZMakRWw2OQQ/v3i19
	 0zfYJgozjNETTKQtHvkOGk7H7igyK7YEHVl7dtKZJ5KWQBzEjD+hmT4M/YrJhn1YN3QWh
	 /aQGfEovnUTLMCJXiY9rHgPqWoQ1+djlv2v5iIeWiRu+tLYbUUrKoDh1XjpViwmsIYrd2
	 hy9XWdxlKj1tuCopDQP/tyjb2p6Qa+qlic+l2WpmRB8pwYjKbjGnt2orbX58emSoCc6wa
	 1ooFV43z4wwCDSScGJgx7kdAUpipGkq8lfZQ1arKE9RUy3BzxdAW9+TPTYLDSx5nFUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgGx0ABQ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C528560A6F5E
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C528560A6F5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgGx0ABQ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso280996366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028500; x=1798633300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=rgGx0ABQ6f0fO+/WL+l3r4D8LUQ3KGhl/om2so6JngvWpVmOWEDsnE7qvvvZqZdyn9
         uCrCoZMmmfyDdJ6msGoxUaJite3DznCY4M8rNxu/af3D5T2pooDsEwjnhnND7ZoVSJdz
         1mTPfA2t1YfLM5U5Sa/eT7SzLSenhaakIMObvp3sNJD/nv74Q7oL9jzf5FhfwnAxZ7le
         bhT/ulEgj+M17ggG/FymnXF5fApaY4VLZAVhTQJFh92zvU28E08HkEQTz+cJ7wHlcY+N
         W9OpiRcBKWqR/QAQHaScYX8TSC3ViaLZC6oGbEaQMmiwpllMxIn+c9qxExJjQ4CdQJq0
         cGgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028500; x=1798633300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=UDr9wOoISWswd5s9kxmwWm/q1900DSmvU8SLBP7Qjq9x4RcrkRb6MRnF2Mj+XHGQbW
         Y07I6J2g0CDX8lbOnahxcgvnGKos0W7/Blvg10C/c+zVW4cILqatvVGCzqhvgdRpAews
         E89xpT+QLgPCFaFn3VKCJIjBJhl+A0ncvQpCWGoKs+4CKfXluVuPp158qLA2YKQuw5x7
         r88ZnxOxrrkV+FM8fSxc/xRko1BedPyaJgWAL+uHn64XqPuIAJesBsatcxNpTjQBC3QQ
         oWY1m43LDTvEP8BucCqHURBq3VPWNAluEEm/GNJeg6TRk4kwXZq6RpZEPhN7e3wuPIqz
         nJpQ==
X-Forwarded-Encrypted: i=1; AL+hErGQL3aUmPD//i7mhza9+E8UOUhrEBt3LV8bKq0VdD2253RfNMfsHLQsIZ18EsPsjC7ZCgAbbegWF9W+ELI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqAVV5NskkZQ1pkGd9iKFX6orBB0xtbVPwVetXlGfcNrVd2qLQ
	FO9p3tx1SfbemNK6ubKqeijZyiKIGY8xxCSzIDCuc36MEBNk76XOBmww+MPMsh18jA==
X-Gm-Gg: AZFdTZd9KHOUn2GQ3OnFDDdlIL14VnpBBFEm+77UyG67gEnKVcw+lLAIE11Rh3m163r
	IVbAm0nPcYJ+WcSaWAylBnxYqooEiS1vEvNFVq9TdZK2X1nIdg0z2rRIk31YZoktMW+Dh5L7jes
	Y9ZXmhnk3eBFLvrE1e8nmi3dlixyf/cfwdEtC6osvGZeuCCXaHNNPa1wEP1rtrUFTQxpz10Sswr
	2073w6Ws5xDrlrohGx8svAG8efLVxdixyO30a6xiB4B1l8T9pZyzYVFnuCnpm7ghOJ1CYUbK583
	N5EC245LNGXskWUpUpZItqmECgaD6ru2/W7IG1IHdFelGn7d2NqjdbGAEwvhY2XqBEwJqAQ4aWx
	Qh9DX63IC32HGGFbvXiFIuIXyHed2Lo6Gf8evUf2P53CB9XmpsoQJWTlaWs68RqxC0Gbrli7aPJ
	nuSDC+fwGXlE6VKWV3ZeRBDmOEd1uMxXoMvlyN2rzF61vx9Bttv1G9kEPKn5sTd2UGe67RSvEis
	TMsnUM4d/QwExPff0xE2ZcDcgmZsUnlBQQxl7uPHhYw0EDIf6ZCz4xG/HFYvKbF3y3B27BK6XIq
	sFNP4rGEHkK+DD6ydZQtN49MTxHIGyGVSL2vUjKM98iJ4prPe+3Hv3acmMJs7DW3NfzMQVYc1dU
	SAEa/Zl97vd8lo6P9u0D9kvCIoj9ZPhCi9Wr+tBqvqqBbAZy/czn5V4lv1qQBOgdh9vLrjp/VN0
	fpRWYVjdeMDtPC4x3KVG7O9x6SfoI1xC89wJGFMLzyeYoihWfdbFlMxKOLUBrO+ruBKRbkr2vdd
	VD8aR0n8kHfH7pGKrUzGV9AwH8DYUQrOTFhl7nMAR64EL6pFOD4bRGChwW++aFv3gb6dAmStPJC
	qPP/EkZRnfaMogo1rbTkoHQoHqjL9StvHfiZGPDbeK+i4irb86Ne8uI=
X-Received: by 2002:a17:907:7295:b0:c55:4d56:2283 with SMTP id a640c23a62f3a-c59ea8256bcmr374029966b.28.1798028500091;
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
Date: Wed, 23 Dec 2026 13:21:32 +0100
Message-ID: <cover.1798010039.git.julius@bairaktaris.de>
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

ath11k and ath12k announce some capabilities wrong: the number of streams
they receive when the antenna mask is not the same for both directions, the
maximum A-MPDU length of a mesh interface, and in ath11k broadcast TWT,
which the driver does not have. 5/6 checks a length before ath11k reads the
service bitmap of the firmware. It is hardening, I know of no firmware that
sends a short one.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, "iw phy" no longer lists
broadcast TWT for an HE access point, still lists the TWT responder, and
shows a maximum A-MPDU length exponent of 3 for a mesh point.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: shift the receive chain mask by its own offset
  wifi: ath12k: use the receive chains for the HE receive MCS maps
  wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath11k: check the length of the extended service bitmap
  wifi: ath11k: do not advertise broadcast TWT in AP mode

 drivers/net/wireless/ath/ath11k/mac.c |  8 ++++----
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 drivers/net/wireless/ath/ath12k/mac.c |  8 +++-----
 3 files changed, 14 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

