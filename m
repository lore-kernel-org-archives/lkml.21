Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955791;
	b=SZRexHoR534rL4bdHxkZsjSSWL/GqMJCWH2apPRKNc38oq+1uPL87v2UJJQ1ywWR7PwQ
	 XClev5Hzdqdy9V6LrBG0fZ+nCKGmim0YUcafwBssefoPungBGC4txqAwjNusXgE2SJXOg
	 MlJJDU/Tsiz5CS5/ln3PNQGzqZKuoLw/DMNQ+6UE6GOMwuNxqEVnMi0juF/4A+JofXJRP
	 IWDdbjbtJv+hFQfwMqFzx9zpeX2zMbjlSiwxmivFKqCnBRiCZH7tP0NlMWsETqRBjKQrp
	 P3tCqnUt0SQwPsqAYSwO87gLfRYCZQ43n2W3vRO+BSN9roNHagpefqoZQViWedu6uMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
	b=MAP5f6IvIYSwRoo50m4hDit4d+Ye6gCrKcbzA9eAE0hINInoRsuMsWXPmOfj/ZPty41A
	 YJqZNBfYQX536CufM+LCeTHvTxNhTw8hsTx6psR7T+unnHP5+U+rclYqtglR0+MDluYlD
	 F23lpSJ00r40qGbjFb5F6Qq8G5mc4cyOYaEjlliGoVPin0me56GTt8HmAZq2F4cPoYj5G
	 tbx3EXVbClKzpDPYLX+hIzcKtG8caFo83UPIU5PXqOWN0eaKc2ypPo7MLZZ1CZ+K9JgIP
	 WaX6mUQpe6ShV/Gy554BW1Pe5ye8rC4fsQFd9tetN1jj02CHtAR8VNi7q8n7o5IJdvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4D6606A6B3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4D6606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aW49wG0y
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso109144fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955790; cv=none;
        d=google.com; s=arc-20260327;
        b=QhhesCQgUUh4BFk5F68HWSc5cMwzIgccVR6TxTKTueZTFfcicn2Suy+kZZlOX44bT5
         RH9wfOvIu+YnflKw3MLwQFxFds2Eq6W9qKxvF7qbQ/2a0VWPiHKIRLaMmIolfMNWeJB9
         uuu5PS2aFGhV4Cn+S7B2BOhhskrIEfmCp7YBQLxHWXNjPtyHattnHc0TrhfEW1iilxmR
         IgddNAXmOJ0pw2+kkVuE5Eo7VW/RAmOoXtz3MkysGHJioQ/0UYFXuO9WWzU2ttG7TvDJ
         8jSuL1qMukdSaLxczualIBkcNsEWRYM5N2tIGjz2jSpUJwlXrN16UazOGbmqd/nK77PG
         tFpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        fh=ggUe6FiYuYx8n/jRRGNh2OZEal6cRXVZeqeshsmzKRY=;
        b=d6zKLB7x7BBXXrXCmYKEnDOwpDkNJBahyVtNamy55UIUld+hWNSSUrJQrK9ZgrPviG
         ldoU2nFDmQRNR/GsCbDAu6dcqEcqRuu6EuUxWhZf8xjaItw1YI696V9oqikAZV/cAvgT
         aAIwsl1UNKwpOj36Kc+m/gvLjn+tM2/sL2Gh6pt4C3HW7ULi6TUYcsBF5bRespE5aPrg
         V3IofjMVTWaUdX21K1v4vURxNfCTYXWmwMX8LdHC6M+8SQ7NMX5ROhgA6raDFkm1qKsd
         9kN2b604A3otX2o7+MrhnixJlUGzjL9tqf8x+NFbnWlEqaFAOsnbBRMzJbIw5qtBkw3G
         O3/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955790; x=1798560590; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=aW49wG0y8xMQnPt8g3fUWUZXTQMFYbuK2ehsV+q7pPIW6EQT03k8niqeZ9Yg6OZzUR
         VDTNVZQle+Ytw7ScNe6YmbB/lmNAz3Z6Nij+XQtCrwGCqDWStS09hZuRmwjXcQNHqCl+
         O19OU7bFfix/k9tZgu6NsJj0y4WMp9sBXzWMjg3T+40iPFuXqC51rmIfMwd+U9xjUTzV
         Q9hs3iPdZ3hiaCvLtbxB9M35tc4O/GDAu9PUDIduIycfQpp9MRNhvGTkqHjmOy/P1wqk
         LasfPMy51adj3ovCzDUd7b3YZ2RHKI+EXkOhDeRsdTjeY+/pVFD3oTsdiLuxW2+DS0uQ
         jH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955790; x=1798560590;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6Gbqh6sR/e/MUKOSrcFrzEx13Hisq+lV67MvEw5BMTY=;
        b=IAEH3uhTWKvyfzpeuSRbVcZIoExLzD/83Nc8SUlOMD9RYn/lH8V+ELzB9LXtaR/8np
         jQL5LJy3TxEzV0/e0Tu5JTTeXPrIeKJfhjUZhoDFiZWTdARnP5q04aPpAeypXd/KITsQ
         e8vi+JDIG2vWDvfAwJzO8se2xh4/5DmGurcLUY/xou4yJNLYRvhzMoMHVNiYLdJuzv42
         k5a7Kr3hTr+XmSITaFMDn/CvdtESb/G75D8rWg/w1PIF7k+2WBox3MSpUhCatR15aH3n
         MDsyHvX4q2H/sjgAuMrY0d7A1puCRDuE4kt2aKGNjlYS+XQYG4XwKbxh2lqb9sEFdwx4
         nRpA==
X-Forwarded-Encrypted: i=1; AL+hErGxC0XHT1x9rGMF5cKmjOhD0YKgI+k1eJJ00QitOkk5X5oTsECb3Hnve3ihZefT4D88jfZ/QZTM7ulf9Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHBy4fA/TKp06mFWeSYw4gLDskMgNEqFZJtdU8ZAcOYSXeSZW+
	GjJX5MIFkx2JcCcLschUg2qnW+8A5Mx2CEI0tiBiDn/qcQQTDdC1d9BmKHVplNwGsPAyl1lyyhE
	muaP4NU9mZN1gooFYycG1Khm+8/xldYo=
X-Gm-Gg: AZFdTZeen8mFCW22vTP0XHkH0O4iFJ7O1NG5SRyhmO53Y3E9hsC/L0OrQaR2iKh653R
	G7su5g3ylVPNc89xCZ3B9sjxlxv659sy30uLWjHOiwkpbUFueSCEnG880MqojaBzlSi3q/+jdOZ
	KMwg5c9KvA2DuYfbFV9/RnPBfD4Ux97C19KkWjYAs1jwqLDhDHUzF32EkINSbHfqwyG5mZJQB+9
	cvrWA7EX6gg8m09QGlYJwYCrKKAEKMRC4qAECKw12jA9UTTkmwSrxlkOZbknh4y2y7gEkX1bbdO
	FQB3uwD+FIoIftqT4adH9hIE8cvxgIkoR7xliTnk4VNXJuUGqzF6NgtjRD77RU+6q+SdABvOw1f
	OOASAJc3eM/SQuAglokPbpxedcJ1Yf76nVPkp7Rmwu/yVbZOrmZGyMfO2rA==
X-Received: by 2002:a05:6870:c49:b0:519:92ce:7814 with SMTP id
 586e51a60fabf-51a79a87899mr2183516fac.57.1797955789720; Tue, 22 Dec 2026
 08:09:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:49 -0800
In-Reply-To: <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <20261221-therapeutic-amphibian-quokka-f5349e@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:49 -0800
X-Gm-Features: Aa3M54oh8jbjJxPL1FrLJU5nwPnjN819ToWCsnHPIlNetXECTf1lU9Fm6hxVsEc
Message-ID: <CANiBRxfy6OV2x_axsYo=QWq45tKWxCQSxwwGNAS=U-oiW5rnJg@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should provide all the data of regmap or just re-use existing one.

I reused the S2DOS05 configuration in v4, but that left a duplicate
of the uncached S2MPU05 configuration and no upper bound. In my
local draft I kept both existing configurations intact. S2MPB02
has its own 8-bit regmap through LDO_DSCH3 (0x32), the end of the
common register range [1]. The entry at 0x65 is variant-specific.
INT1 at 0x01 is marked precious to avoid incidental reads.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/include/linux/mfd/s2mpb02-private.h#L26-L81

Best regards,
Jiang Tianyou
