Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489405;
	b=nlkk3IyUZ9QtI55B0V6qjqgc0wkR/ffWC5kTIGHM2puzlWveG33r4/B3ZfqzRAEaBg9D
	 TS1cdX9HtcR5hzDbhW4jS+kE7TXFsyoi+ytoWl30cQ46gZXZ3g+THBsmhaOt6PO0HscjP
	 Lu0euCHAY9EJjjOBiEPm/FMMeI2sknkOAKidDrc4jCPleCa7cd8bUjzEIIdfuNtre5YQP
	 bp0X7JGwEe+PoCkoXp/uQvXI/aHzs+bZC3VGjKSZUCN0jboWGkM7OznrvbMVL/oBNUhwp
	 hy92cO6t4uudre6IYH8oMAgtAFastnJRbbhrvyK7/xUsSB7Auljo/h0nmKVO0gaB7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
	b=YSz7TjhWCgza+pxA+psIZuNz6qbjBzXaZ0J3PZttV9IRAJNmVBeh4zo21eP5gTBCVvyG
	 OANSHMFPLGotZL0FqMjim8przjwLATphX6uYB4AGr/+Xfb3kAra/EB83XjHIrHl086pFW
	 idqmsILYCkIhEHvgb23PACB3tXyFsBeqfKueSbNvXzBY6TvUypB/eotAzz/kTFJRno2Ox
	 Y7KnKe8kOzIdqrcpQs33Dot9SAW3kxNgAwAjqwcoeRCU0jPSEqjW2enSdHk9+JXnXfiwW
	 Ly8YW470w0pINZD01GIWv14g2gIYUPYuRkPCZ4alEuGvvIXIFkUQe+gBGuUZEUDnhaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJpckSi;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9920A606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9920A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJpckSi
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so3040345e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797489403; x=1798094203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=kVJpckSiTpNgw7jS7aRTX2eV4AV1t+CJpvwqRkYK55v6i6Vvk1Qv+7UNvybmKeRFcd
         qjaykCqpHm13l2yW4wQrPii8Jww748MvR4BQmGUfzTrNAN5HJ0ht+PvodHA3tGvGhvUH
         vQqfXvmVjTx5qsIq/dRrCFgFITQ7AH5d+kTHfj702yAjBl/7u4xDr5/37Kgjjqt8Bn28
         0r/2ZcryNAI465F0cWk91Cutsl0+O4C8l8g1j/JQjpewWaUCUpBcaE81ZkqbKQhpIKEE
         HKZKzLHV3DLs5n73skNSHPcEo2xXdtaHCzt+Qfu2qTNB0DiXRps6Ss9EGYBgyRPX2aZX
         uRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489403; x=1798094203;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=KIu6cNg7FBAuFWGL+N5eajME8ydBcsEFL2MzvxYsU8VPGB71OzxcTg7JpJUhJEUsAI
         YrJ0Zb+KEZY7XWB5HD6pHddwEeeWYXDHmb3QI8JmC3E7Tjyx2BeVG/8YtcUzr3IH3Bit
         uwD2C0c8ncR6PkJVwR87sejnTK3s1uOU6mbhqxQNmooWzFFtRbcVlyVas7S+LjA8k1PV
         nNj3CbOC0TfV2Ug5iV60bU/n1cr9kMfBV3od+8gqinkGZaR3BBflpa+C2PfQEZCfJqYy
         YH2NzStUuji5LAl+i5zyTbVTitZSJ6HaCqfckGT2EsMQWPLx5In/9mfl7PjgfHz1BRkv
         YDMg==
X-Forwarded-Encrypted: i=1; AL+hErH7LP7BhTMsBAr7dbFU/LyJEjWVZpxb/u14CCpGBYJtaeYwKaHZO05Pq554ySNhKIa5c+iQDWCOvTzKdQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo0B3vtBh8tz0T3MuRioTH7c71hNguNaNRP2fkALGmAuw3CHVx
	aYx+cN0qDuvtukJVvg6VohZYkD0XTXmzsFMBIWxQbLGruX6Punnx8cQ=
X-Gm-Gg: AZFdTZdwXtgQHfF+qmyoyhT+XsH4U4R5IFYX5btvRB6oBf6WzpHW/vh22NPVHimrZc8
	REk3NZnVKUBq10SgUeouZZigtzND3gYp6W7M8FayOc0gxuXHBCL4w292DLOeD+niujbla+v6rCE
	+Z7XFE+D5iy+wjuSfOyLhe0FX/jchmWpQowTRxJBl2He9dEaaPI2P+iYVwxfdaHYQna1MQJrWpA
	ofP4pHAOf7cMpurmUBlitM0Eipz6Vm5PiL+/qTTuB4B8CMUKu5auB9yjOzUrtOpDGxinETjnadP
	FXpMNvm+SWjmeSQ62DDyPH6Whyvxvo7mReEJL1oQdPNyv9K/ZF18U/mjNm706bJaLg6+W1h3ryD
	z2gZkefTxU56kcBIY51FRKP2VoOl8JdnHz2LX4qgm7cKFmq/2+PItbGw9qF8LxDDcP/VnhMLtAO
	HD8yKBl3ycaeasOgxH6c2ic8IiNs3kC5RRvN31MhIMd3zv9UTSbX1s+CQHkGGHHhu4oFGMSECdk
	8nro/nAh2CFOysbYfOaiJ9Agh1KR/tMHQ+4+gJ14mvXUvpKnEEkwRJmVa4y78jQrghquhRpcqOj
	pMMyeEZ6T6PseL9FWIVKKyAci3Ji86Wk/W0HCXLGSbSgIRSua1mdpYsMSF5mmxPb6A1GQqM7E5M
	tTzh6VNBlAyD3ZAEVDUdTQuna
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr13859875e9.2.1797489402723;
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm12585954f8f.44.2026.12.16.22.36.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Message-ID: <c9a994eb-4858-42b7-b09f-c6604bc76271@googlemail.com>
Date: Thu, 17 Dec 2026 07:36:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:41 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
