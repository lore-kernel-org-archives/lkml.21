Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453178;
	b=UHGJI3VvUe18LxlyUtjj0PUMOqsUDfelF4Gd6gKgKzyqgYyVaybhBKwBzVzNU9eFDksp
	 3K+rqrjTpDc6m0+j1/Yo6BwLQeYFqbbO42Cx6iw7AP4Voix8iwfCfcYTgrooeRZt5snAM
	 TQB6/Tr6AijQcxKWgK8WTLVBb7DoAW/ux8SKjYDDhWJ0bg251SHQqykRxCKmE5KhsB5VU
	 EvzbPzf36BqepHvIk61P5a+H2V2u/saD5rwpC/5wlNLu/IYGGXhwbAiPVZwCpuFqVRhKR
	 KRzeQT1s46zlUV1OLGbnnW8LX/Ops0L/tGUAzcX+aerXobPghqePCF+VIDuW/q7OZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
	b=uoFnikZhkyibXc18cNVeDOFQ7N+0qbJfM1CG6+OZH6myK3p05ng5DY48ryjMbtrXsSVa
	 HrsjdG8EOdzqmjk2HgdhukBZlV48Wlc9EoRqy3FIGBU4ezntWp6tBRdSOrI/SR3gVtJT2
	 yami49KRqXtuj7p1TyFgkZ0Q+HPvMPyavglRda338252+cFvbrS+Pxv5L7kdtJ80KKo7p
	 VTS/UIhhOGvwWxFbXgKuS2CDjXRFLn4RLn/Bn9ltQTULkPIZkWtMAlMEEqeAvzcdB9fwX
	 H+4ZqTeSmwsc7enH0746Z2TbVj+yFQ+S62baRewVbui7eQ0Sjn+K+AntpPYJbmUOmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DUV/1Ayl";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F3660A382B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F3660A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUV/1Ayl
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2954335a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453176; x=1798057976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=DUV/1AylrEFY5SfkzS6s+QD7ZyO9yA2g9w0cEUvkJERmNmvRWjZpC6jh50UtGNQejM
         WW7dOBsjPpQIXvF8FGNY86EbPFQz2AXtQWk8Ko8ETWlDUZAZRNHzc/uiwBP03qfdGuCX
         KQkKxBBn4/FJD2NToLO1PmNThyIrntqjn+2/Rixs99hlkF71LKCT1fZDtbhjoEiGoSev
         MvgyCVp7vdAAcMUiCKOQxNAYIzbCFr1MkfvURdcXGyYfaIICegCweHAd0vOtxsrHRFzL
         gux9+03GePGr1LbpZ7P4HCtpU0rAn8vi6J+3pvjT2PljebkaFUWIOKVBor0eUYnr6bsW
         iV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453176; x=1798057976;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=u3azGwiQI9ZXX+1kWvkQooPTFYg5moxJJao7Hd3hT9vtFZBdTNUfBwXxqsYNKPh2LA
         dVMjkrxHaGytuUscXolu68kwhzwuDvaFeUTwodYrIuWOEJcEukpbtejXmEIaLT3qjr+1
         HP4FS673OMc98dzdlb+JzUjy7XxHROBFod+co2MHHn2g6P5Eozady7eWr2PlPUzwX0Bt
         8F5aQzcb3NtvCatS3ugCGOAMIKT8odePYAqY3MoxGwOVHhpNAFF/ei+4hWcO0qmXecr/
         zgqDUhJ47htc257tGVi013qFjzknIquMxsa+BGoDWJNij15Lb7xLcc5a/SoUI2qUqyuB
         icjg==
X-Forwarded-Encrypted: i=1; AL+hErG9OAoEETx4OVdW38c9L0lpVeR4c6PWVJL8Pt/s8ZHK+BVEDRj+rmPx6whFN2yNJ574+IYMIFk3MgGpo8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHedh6AtqC8gpoqP89v3EgXnwQ43Hz/Y6vKatAryympKktemSfi
	a+mDDlm+vl0ee4QVfPfB7QNbI7q/rdgrlH1+d1CMF+YZNABYiZAJIC+9
X-Gm-Gg: AZFdTZfr5+HqA5JIuUo9vUxwMN+mjxbbXKspQDV1rPP8R0keaB2zJYuFxfyJ2996ZmT
	h+ImOrTlu5dCOmGNsEYp+IMF45ao4HfKmfnWjQQsVe1ee4rn+RTEmCUEs9n7MXnShCwsfnNp5Sw
	fGM6tL1JQmyzziIQudqS0IpVA7fd7D4O0N3Hdhnsdy9ikHhroSvzq0h8Ah2mJuq2WBYHm6tIHoR
	aJwz92/ga2og5AmQgIj6azP1y1veowFhP4e/+ODt98la/i5HFGl9iYbg4XUuDh5XrqnrnHQ+3Oh
	Z0NZtSgHVa/Sqr81xH/BYGvATf+RkPTO8aIq0JSS0nxcui9CowJFtGXFkFEgg65b16bZeC6CPRM
	lNa6dvmMABqIuL1k9E2fLBbqIRo0K5pckS5AQbvXDVwkxQTO1bvr2pY+BKm0gviU0eVGFXq5WTk
	vyICDRoX+YChoG5qPhpkMuVnALDjFHTrp3xwQuFLHgsQwAWCID/nQ52tOkPf9RpYlReNh/AFC5q
	KV8Ph+a3iOhC090DNrvmtbl29WjxY7TZLUyTM+yruWEU4M1dp203beFbLEoYUtleCv+6PaSezLM
	gz3ThKoFVLoenpLg5117Thxkqp6l1gds9Jx0FOL9hE19JNQP
X-Received: by 2002:a05:6402:2423:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6c9619c5687mr2543720a12.27.1797453176148;
        Wed, 16 Dec 2026 12:32:56 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm2107633a12.24.2026.12.16.12.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:32:55 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Wed, 16 Dec 2026 21:32:54 +0100
Message-ID: <20261216203254.124181-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ulf,

please drop this series. Linus' bcmbca-pmb driver (in Lee's immutable
branch for v7.5) already has the PMC3 keyhole and the PMB power
domains. I did not know about it when I sent this. I will add the
BCM47622 WLAN domains to that driver instead and send it in the next
cycle.

Sorry for the noise.

Wadim
