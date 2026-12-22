Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977742;
	b=Irjf0tcMyNt5+5vTXZoGQsBu69xA0/qrMK6OR2d6bbbi8CjmRWIO0lSc/sHvGMLCYAwG
	 AnIRqoEAIPStaTz48s84ttYV1w43MWCHS5WI8Z0wi7ucpWJ2e5yWdRyIxBupVrIk2KIz3
	 dj0+ITUKBLBSvTn6BfrGu+W1bDXdT4eLV2BRhuEMVpMaz7pNyfvmGos44yU273tOh1K18
	 J0LzRsv8x/cYYsRiAb6ow94pht9/ODph803zt6kcx//dByVAEas73fMMHNO9XfMBzfysH
	 4r4+vGQbn7o0hbzbegIF/6YpX5iCrIFiUb8Tg+1R2mfgClhTV7kKUWNn78i/3oootww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
	b=1kstBlIiBK7hzqC3PkUnJkHJj+16ZWG8H8GmFM9FB/FbVpuj2rN52HeYA2SQJU4chXmY
	 5kgKT+iF05ZNsvujVOex3aeqApSrvo9MgRmM+PXq5a1cksF66kire+jHZeCEiPm3sg081
	 5pm6zuNJn7FELefe8tuR8bDsrC/VSIqy2MRM7UCx6eUXCjctNKcN9HHRfrAgGYLFURjkL
	 AvNmDmudI8Iak3tkXlGHkfld281cPy7WQluW7NFU7GECc4h8TxcY2NmMN8TLXNXoYVzEG
	 0OyeM/iexhuyJHGqzpvECDtSm+SD3e8NMz2k2ceGnQijbalUHJLfPb6ckto1C2EXkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c1F8+8sJ;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62034606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62034606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c1F8+8sJ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so212963766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=c1F8+8sJzcavT/8NkovU1X6lWJdLOcPmWu8oM+sGr5gCt5YMMETp32CGhPedFQRvPe
         DFNg+grxeLuLoqGmI/TdFF7mFSjlqXB5nMgi3l+jUwC2JHASAjFvM3sL0f3nf6E5qIgm
         WKZCXJ2gQU3jFrlMLaF8Fp+aSxWvDYW1M1CmO1OtAqx9MfAOb6K7y3DNbhZWBORep6Tx
         Bj8whWTRAWyXehgIdL8vDSx7zc3gpa/VQpz9mETm58/zQamKE/Y1zuikiz8QAbibbU+h
         9lvSZBEXLldJX90QXT+nBNDh6m7oiQ7JEPYualF3igXPCBb0DjC/woVvUfkm/Hz0aE46
         xyYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=shPVv11ghgQYHXOpBuVKDrRB2SwmedDr4AxVjy0ng6LM7PguVpvRSDb/mI+Aku2/2o
         6soIxd/7sOSPb9mGSywyaJB+fG7Oz4ydbv0gDjB7omiCcVynkpdEqtkqQ8kFh3s+8pSy
         m92scYW1KUW2WtWEIvyQTtZtXAETlOB2vwTNzM9GtEYJUswdZuJlvW8IBpUz2dHB0lMH
         962k4Jn/5FvWamjlyjKWaoTfKuL5TCB78H4VN92IsAQDVWrCuGAZOIti1hG5kKfVgsLq
         G5gQyLBVQhRZClxFYOG6njUcg3EBy6MMQxhcMDdzD0Dm2rof9YeVn475QiQrLLbpm8co
         t7Xw==
X-Forwarded-Encrypted: i=1; AL+hErH7f0AT8oJaZbTbfpZv8bb8SBAnrS+AZhibhkX0cuQ+eXWcNA7jiQ7M63fhAFZKv9Rdy5Dp4ACnDICw2VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeZr3uirSGQ4iH9ajtHauyKZWf9lTAOik+pj1IQVF9noieWp6i
	SWPfuf/ISdRY6sGC7GRmKRPZvxcj7fXlYG7I/0uKWOQeOArmfYvoXAWR0xJzCv6iug==
X-Gm-Gg: AZFdTZesKBY1CSjcBw4ac91tz2fy7RQlBDLMAUZKBHcPNElJGSaYqNOK6kju5hFHvg2
	JM6W2G/qeNOG3wlie0UzGKXW6S2lKVBJd0Cugy6lQoFATi1QLngXvam5sg7k0sWDlDDhEBki11j
	PNjIHSQRAiXB59SrKeyhIwmDd9rCU6G11uZfldnw98/o1/LkcSMpQV8zdX41A/V4H248Tjnp5Hp
	+OHkKKT3HizW8fIyNZTkBtwp9/89D104Nq4Pbwdx9Adv7iJTdvcda3s2va04y/VfRRnCJZEPxe3
	8Ofgy8YTlZumXQObOpLLuUxz7OVQj3P1BNJaoaT7hWgMMfz/c2MXyiquJF71bnTR+EmZus3wTTv
	w/2t7PgnbZayzEEbYQjntjrSW6UxsNU3Xvl7Y+bIH6MtXVt2xSEjB0K15J8+lYIrf4+UbPUrmy+
	XlNgl8zgBq+UkRqwUqIpJrghr0gvwriohXDIvIScN2U2piPhk8Ypa79fmzAV2VMxiYAT0CQ3DiA
	3rym5vYLnOuLVmS8hk9mRqbKh2CxYifYK5oBGu8t8+g+ZnyfPSCf7HlwNc/ol0tBB9hbJXkgxzg
	T9M81zf1DsHL01gEuZfosg00k+3osE+MIqFBlx78/+v1IqqRP1xxZVQkpyLCRz/IrRWsLccWKvZ
	QBozawgGR2A4O4/AFcs8XH92b1QnY08O38BF6w7EJ9A1H6i82pTlbe7vhb/uI0nKRGtpWfqNi56
	8uoL53wiZxDqjoMoDb1bTCcFmbT2mqCQJIvGrJsHm9bn1RQXnTjkMJrln+ueFGSWYN9h05NRPia
	xYa/VoZlorzI5Z1e/Qndf+jypjrC1GgQb4C3QRsfK2q5oUmBMInAfi/cjcKXJyeMCobeIgnT0vw
	aRKZDlqkKXwiD3Tz94RP3okhpjb/qLk=
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr270071366b.9.1797977740717;
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 2/6] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Tue, 22 Dec 2026 23:15:31 +0100
Message-ID: <20261222221535.3685834-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which is then charged to AQL as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- No change.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

