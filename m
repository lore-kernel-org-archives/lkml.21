Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079767;
	b=Zo5Hi6cQoqQHV4lfoX5MdzPQAR4WvqHkq2N1eO0lWsKV5ZnfzTQMBbVMxAJNia65nWnr
	 uaea6JxOqpBoVu/rvBiBNUasdlzI2p40vAmvplBHKd4LW7v10T9AhColtgfQ54fbtBNyA
	 OH0WaBbpPqxQHZ+Vp2CD0StvXlwxcQAGARqeHwCGsko43V0K72wsYyG1Jq+FmUV6e/p+Y
	 LhoiVZrPPyyF1mumCNvESx8IGvzYDLEe7WslyGbEBDQKtTj8UttwNk4//dEaIyVNrUZyb
	 u2gzL3zRqOcXVonveiGhFWB/6HEcYx0lbVywNlgBgDWb8Z5c81aSM9DaRFP+G8MW1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
	b=KVhlmdMgxCPw5qypW3wfV0l0SUxm/zOJhx4zc5NiXuGRauaaoK4tA//5b8giSZXhNXj3
	 iTkO/K2IeAH1A8aZTDYVXqmUO9jB4xmGdi7ElOSUKFt1cz4aU0GICrzCQM6Pkb65yBXZY
	 vn9h+DeICW+An0fN7CLUmIKGhvUI2NTy/BEKSs98RHePqOXeOKFGlmuU2/Rqp39DGXqKq
	 lVDM7PABmP5hMRhe9PqLiEY3K1LLI2ycH1QJ6v83LgPBjGtEvh0gGhEmIACFnG88OesR4
	 AFMGBigqJoX0ojeX/mmncunXBdrOtWz6GgVLWZgGUSSPdQnw1TJHhaQlvBfoWNOpX/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C53C606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C53C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kmg+Zdgq
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5336a723adso230128766b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079766; x=1797684566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=Kmg+ZdgqNl9x7z1XJlvB+1Up0W6wElscc5e3Umrbf+04CGYhVyg8vPFIJk7EUJ1wR+
         7K5t6Rag7YFoWct9NmAWTH/FMibWQztZXl7dILgCbsTtbKmAJrDZ7Jf6nUwuuu1H+Hop
         6HxY0HrkNtwVxgfTSqB0ay0JhYPo0p3RncWDlnF7jE8vdYoTDYKAt/38rNGOt+U/KHj+
         DI59LXU67+Yy7h94VsFCrmuvrKli5ffgWgrB53ARon8gxlbs38/vDYLQ/wsoRQATViq0
         Qq3sZVgEJsiP3pXtKGd56ZLaB7YuMAH5SKuoBJGwfI5qnDFajZZgN1eh2Ol5Ot9gswt3
         BFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079766; x=1797684566;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKFUvT9pMU9JkFHWYc8gD06tDr3lQOjAl3dXsQGtqs4=;
        b=JThnWYwswkcedMJNkzCJfSd9AZS47Z7oTuwYfNmR+5HgDUlE9gJguOJ9gvBLsKLqDi
         VdsSbY2r2J1UsWqA1u18lOMk7NNdvSsoGSAa75e3CxQ5fu168D+byN12HZ7raQLMU+i2
         nS4wO50GJQ9RD2refIudvHPp3SccaBbaB7XMZ26IxN20lTMlYJr1yVpBJDAFS1gYiuoG
         3xvHnyOXKFecLPjegmyf/3cccauis8v4mbKx/FUZJUxx70VePKvH/itjX+rFXsqfaMpE
         gEeAJMCqepB7OM0qq88oJ58VFkaAMDUlFyzoZL/ZSfld8fA1ydtxUSTqq5FRUP/RY6lj
         ClVw==
X-Forwarded-Encrypted: i=1; AL+hErHiAd201e53Q1L1WsqFCmsTEY4cUXzlEciR2Apj9V48ZQQVEUgzT4EWOkmY4lTWI7SKr/pcVWSNlx+o7Cs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MMhCF5zYXp3viEffxm16dY3SXwzS5ku8RGpVAPOX++xIOsQdi
	IbscrIWgqBgksB3nHezU105u3LEnVV4gXS7VmJgZLOrDI5B+0s/ecx6G
X-Gm-Gg: AZFdTZfb15PutAyC5PSemmmLNDqTNGV2nAUbGiLtSosVRXCozD5Ksqtg9902I8IcuC3
	4tjTQ1KLbzdPOTkBA3Ha9adSlLaovcDkY+69C47CubOc1AcvBV1GyrX/IlkpmH2XSv8yMjWeIs3
	CFOXvWJpWNbiLwfxKaVzbBSLFwxC2yrYZC0FpqBJJKQGDYbh/k03cfxcmBuSqs+pE9liNhMiUv9
	fMEjO/5UQHEV84pmUTxA+KS6jSsRY50LA0o1tVj/2ZmAG5sCxeDN66kjClKX6185rGWIfY95DJi
	POugXL1l1dHDtGm7Xcw4LnDQRpBhe19UdS0w+qcwcxVxaRD80oknugvSm+G1eMHM7Co9/S+CpCg
	j5m60HFQf4Si0t1oij8tth0kcHdc4C/hCPsPGjNf/ZLmEGxVM5JNX5FwkAyFl3vfuNN+kgmqedE
	/VBZ5a7RoIaYWsRY4WdWqdjSeIVLGhV4qTmATXQt7hbZxnGXvt6VBKHFJq9qylYECLzRPDKNdxy
	qNR4zLTlXWdtfneWdb7eaHo832X3nIvNkNMnkiBrH4ISuN5MXUSHJ9FnQWEsKqfkIGczcJ+ht2C
	xLh4/K6tPyCHIQg5wgtJtplWhA==
X-Received: by 2002:a17:907:3f0e:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c55ede209d3mr106438066b.48.1797079765510;
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf0423sm189278466b.85.2026.12.12.04.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:25 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Sat, 12 Dec 2026 13:49:21 +0100
Message-ID: <20261212124923.1492638-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <07e1cec5-047c-4348-80f6-b5647620fb94@broadcom.com>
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

Hi Florian,

On Wed, Dec 09, 2026 at 03:21:35PM -0800, Florian Fainelli wrote:
> Not a huge fan of running the detection twice, once here, and once again
> in b53_switch_register(), maybe it would be acceptable to move
> b53_serdes_init() to b53_switch_register()?

The detection runs only once. b53_switch_register() does

	if (!dev->chip_id && b53_switch_detect(dev))
		return -EINVAL;

so it skips it when chip_id is already set, like for pdata users.

I did not move b53_serdes_init() into b53_common, because B53_SERDES can
be a module while B53 is built-in, then b53_common cannot call it. This
is also why srab calls it from its own probe. And the lane map (53134
IMP port only) is in the MDIO driver.

If you still prefer it in b53_switch_register(), I could add an
optional callback in b53_io_ops for it. What do you think?

Thanks,
Wadim
