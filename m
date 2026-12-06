Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590051;
	b=yjrJHXix8be8Xu/28is3EIa5z9kMbAzDd3IorZfQXpWMySxvoHpRPHSA3IDHbDeZka0M
	 lISFE7aUTsogrjKjVj3UEBeAe+hzuIUYGAQtRh4VA6nJIuM8XR24Eogie1PBTI6rCY3DC
	 oI1VK+hQ7wPsLz5VbJ7kB9delbKjYPdefQTWPfNZeikqqiypd4C3zVA+GDO9PGVfhC2VK
	 f6XjDmeT6KEA7lunImNI3QHKXLc2qRtmwY+vLJXQFZOlHiAoX6CC44j/LPaj44lcmoG9b
	 /j5tgNaaNSBzgMTTBeZFKaW4ohPDC2MXdPLceXZdqkVojkoh/LcJEnsqnaQRPDOIq1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
	b=p2dd8uebPyH1nZ5OkSD28f+J1lxU36JFHmItGxpHhHjjzgPcKUDQojIPuPwD2D9GHssM
	 t3GfH3XrkmR5J5ywANqveFhfhGm//JOZElIfDUAC47Smcqf9xB549zCjUA5oaANJ1rBaP
	 zEIHytvByv6saFLWfRRkEvMmuZmnEDBfmnNDuHUx7xFTSMik3w8bHw2AE084UrpMm6Sw/
	 NC9sdvHaEbfbEysgu6oDUPuyfQsjpAldCjE3yH4cDeMF+uW+Fid4Xk5Bmnoknf/Iqbuf0
	 N841rCVe33mk+iSCkgz6Ka6dyk2oN/aEXz9F8c0GWMWFpp3yK9Lj1bAfM2wEobQot0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B2vLUtfT;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C31606A682
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C31606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=B2vLUtfT
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5336a72359so183067166b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796590049; x=1797194849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=B2vLUtfTvPK07vFQGPxxEUtvUVb94hynR+BnYk2OgLJT/1IO+zDafu0A3kjeeZ5bH9
         ieP7nPf2B/My0stDh5j//XQ7bXUZgmyBMLnXmXHiyupL3lpL2XeOzk+t9fOEesrAlYqq
         CJFRxuDLR3ZCSx1Wkt3iArdPB0ivspWJN5ErThvqTL59aZVFibdu4OiSQ7XtkohbXLJs
         G5EaV0Y+2P6VysyIExgivLqbbU2my7i/lrPjNLuHawTpc3CkgCkk4j1GTVW4Jwd182P4
         UBPu6FtTcl+eg6a+2GYGDz5XGzbwllpltTIdyWAOZ9wHbzTbURCP0Q6dh4dVgUncA9yw
         iigA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590049; x=1797194849;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mVgRYWajKV7HsGf0HViwgjW2P5gwX0qZcqCS1FLG9I=;
        b=JiqQ+0Pw/bVP0E8L2OggTGTFJU7voUxYuy9Exh0SEg4Ea3XACvUbsbZ8E+85sNqyz0
         jjw8G2An/4hrHTwWy74aebwAb3zSpvu4tMqW4TpvboRL/ibZXIFRKr+0myfRim150OUa
         UKAP0htBMyZkvFdQY05oq0fW+4wkpxAJqNuf5/X38tB25cVCiqU5Wu6mmH9cUmUnKp9z
         rm8ULRuCWnlMczrA8LCL2n6Bb7jAAByjUZCF2CMI+iiVg65bkZBmZIFaATw9E2s/2SH3
         2Ghf3NypGXcTd6kJvrPa/wI1TyAgA4oa+cUUaCfLhpSUjvtMGbq8CI8R+pbDp4nffyGm
         ZoqA==
X-Forwarded-Encrypted: i=1; AL+hErG58LjpY3vNQFOZBgNR1PjwfGWhu3lIOY8tV0xWm7eikXYWQeics0QR7TNt5R8FUOC1dWRIUUKZ8XSqGZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/N/Am/Blpb2O6m63BDIc95nlwWbZ2u6WJ8j4p27dgXpGj1ee3W
	5pe3fyt4nYLuYAx0du8i4+yPGx9dxnvcXnk0GQ0QxatkPmRxx6YHkCyEJo1RnBNNOn9NPW56nXV
	uP+TSwfKL
X-Gm-Gg: AZFdTZd6K3KjK+wtYs+POUwpHXvq5HMBg0mhoWJgBXccxoUHh3S9kpOn9Pw/ZaJ4J9h
	MGbB3xGQFY8dzSAW9piPI7C7rAhoRuCZbm0BKBkochyNhBC+wVYATMis9iDrY+vXKU73saKvDMQ
	kUkfpUynji+YpSdu4KKgkTtZ8dZQDBYZKgenQMjn07QHodsnazVU24v8kGttWy0+/TnbAHmjiNp
	yg3GOrY3TBO6LPg60vbPjf4m8BlSS+zYpLKqrdPuBv/FcWGO68NoD4Mk6RVGo8vIgEcChIc4ig3
	P/Dn1hlfzMwB1uKddFaR3tWo7A46ScyRGuD/R1S86zdCMM+7Oc3jTRul+f8Ui/HvT/7vK+2kRJ6
	gJJN2AcvXuG/LOMcbmtQRtBqTiYLCQ5LulEE9MsWU4Y7Kgs5QeFCp6/l8my2FmE40s7dVrYWjGO
	pVx93S3Zh9iT56g71edyg80r/hTUv56Filu3+DIHoKjMFWWBWpD4TPMHJJRXeyxDF7JdhHSHCOT
	jzGc7bJTuJvMjeTUYsO4XfL2+ncHOeXwSPAC9LzPnt393XMstg/EaVLpXAoSpZNmT+8Ltk/GpHV
	jv7n80EbqpJuCIDo1+yTFWD/xSG4N5mSTja8cRg313iKvXHymAgM2XnoZHALRtZAQiUnXdO2Z+7
	51YgS43i3Gdq6Q08bRMYLLmI/BDMxz6oiwLqIV1kZKvc9ABEyTCAQyWteHdv/XqOALV3tV4tNEc
	/31G6OINr6aIz1mPsXN5qgonZI6bAMXjJQ6fNzRgHA/8OwGviL+naehZhpHVVW9rtmNA3VgqpYH
	TJ8y04g5zIyk/PsfYpnK9Fm7dWsHPT8JYMU52jFqwOLyIIWoAMe9RgST3tsDg/sY64fJ7V9xY8k
	zbsPGC7jTIyGFSftwZzh8QWOqQSVjVaz2/mPznY8ijY=
X-Received: by 2002:a17:906:d555:b0:c52:490d:70e0 with SMTP id a640c23a62f3a-c526264b8f2mr498016166b.37.1796590048942;
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b5bbbsm372101566b.36.2026.12.06.12.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:47:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath11k: do not fail down transitions of the station state
Date: Sun,  6 Dec 2026 21:47:27 +0100
Message-ID: <20261206204727.712868-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122150811.3135445-1-julius@bairaktaris.de>
References: <20261122150811.3135445-1-julius@bairaktaris.de>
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

On Sun, Nov 22, 2026, Julius Bairaktaris wrote:
> mac80211 warns when a driver fails a down transition of the station
> state, and ath11k does so while the firmware is down. Patch 2 fixes that.
> Patch 1: with the firmware down, a key whose removal failed stayed in
> peer->keys[] although mac80211 had freed it.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
