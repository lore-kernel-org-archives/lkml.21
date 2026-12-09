Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804053;
	b=L9v07O9DYVInFE1tXdCkhPAMp+RKPJEOaeofMBCfyEjlUtNh0CrNZKKK475P1d5fyu0l
	 +77Be+aTjKM9zB1ExUuzuqGK/QkykNT1SyOjRajC0QIxbDZAGdOjcbD+lw+QXiKb20Th/
	 rDtWiD8JDWJFoZBJQMAbEDwbqYWmGEWmlVnB1N9ROgXAuG9gysZAg4XPpr90YE4ePF6fc
	 4/K2eFdiig/pVCyQfzty6LY6QeGyQnqubCjDebQp4VPhTXdW378v5uodUXCTR7EL6rfVy
	 NSJwL2zMa0yvTp27fuiiov6q+L2X/dNtPgh2cRc7wPxRKjzOqqssMqoSeX3EThJ6fpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
	b=VxR4Bxi8RTZMd4B9Pe2l4D66nwtJzCC5WkSXYG/diMZbLopmbgu4h1XmbU2Q0HC5zSLs
	 /9BFq52MrPOlH/Y9enJ6nQuXe3WlYe64v6JswD+Thv0HbauLohDcPfbonnwgL8VqwqoSZ
	 pfw1gOP2gL1Bf+4UhYleeNrhk+l9CC90D7JYLtuPMU4jghHj4sWk9rvmnrsEkDTyaCrmW
	 blYtC3K3jVOtBhMUtYmOO5N4m0btbMOJ7xPftYbNzi/d8yeHxvtxTTOw32cdEj2UDmrmY
	 BGM9hDEHiHH9H5NAAhc4ZTnRrBsu+9cDXOb+vYsT4M8djSNVjQ0Mp58rc4sKLafXQTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3132606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3132606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsvUtxvy
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so797284a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804051; x=1797408851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=FsvUtxvygXn1Uo6EgGdLh5uXApSRlfCl2EUKXwTvluHAAEeR9rT8GiomOjHxy582vX
         tSLqxhTF7SioC2vdckyC0ystTr76M4JuOMUe5Mph/qwD1lDySKJdbANdCSY779qayoo+
         qeZSP1OzHD1nzgBRDnmVfqMwG2bj34yATt5yy/EGZRQ+kKigRHx7idWF2hhkQRs97dd/
         EUDLXJP9kUCS39fqhtHVYo+btjCgl6qRUskbukeRLM9MkrCTnrpOSuiO0bhpJTRgjWKS
         gv8cT5XJIvqjB58De0Y4p/Dd58ZetdetI9PEhSLh2qZHLGwa5jQEvvX99rjYOCuG96qe
         uF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804051; x=1797408851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkVR6AiQXvLsspN17oTfnj5YGZkI0CUpU0W+ysw12YI=;
        b=Mq37sTHPucK5I5f9m9FNfyNQEJEJlmf6Md+u8BWKc2W/LaALNES1N4xRcaOWfsKCJh
         OLdKfOkIE6sBaUdhSc7XK/E0YkICyd30C9TZT6vO8tSTkm3NjxmA394nRZ8ppvcU7GrK
         70iaB8bQMiq7YUnbSi1Ob4OwlNl8WJwLfN48IZb7OBh0L736MGRqzcxiQppfoKaWdePC
         nGzp2Bkk+JPTyGDgc7OLHPw1TtXn3HPIiWr2hlYa37Aff0pRM7qNgC4hxKpvZFZJ7Otc
         fl9JjW/CJqSM+sjmJBaxAn/OFNJmAuQRRKL+3aVFfmcfZ/aGhvHp1y7ueoT8GPXY7QE3
         rDiQ==
X-Forwarded-Encrypted: i=1; AL+hErFVgTQGAMzLGiDFZvVey8Ax5nwmfPJRf+aGTKe4PPJeDZze4Z5ZjQ8JnaY7x3ExvmOljc1q21T2wCCJROQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbMbvpNw8nH1+IDDfA6AliCRJDWXDkE4oYAV2sUlX8qhu/W7lR
	XKw0hWJ8JlylpyHxMSEoQgbkWNlIP1jY9bOVYIabjPhA3yj1tCwIHm7n
X-Gm-Gg: AZFdTZcRtB7LpKppaMtU8I51K8cgLHHCDYvnQn109Ph6YIzRcy6AkvZLNz5WlSKACjJ
	mqEmiRCgxaNmZ36JUiNJpJS881Z8TKIqyIdpjPrMPIv+BRXRPI3dwU99vfp7lMHjZpbsGuGYpir
	R8G8/0NSAHtVjrKo+feQ9HdeQPruC2EtfHzpszNvfMGiJ6RiBlJksMvpou+wCkcZ02rZlZP4YGI
	8QJkAfT3NQlbC48gKPNDSPkz6hRCITMUrUAhKzL5h2fa/OerZs/A3OEvZYPrHzqM2luAybbJq1+
	QVXX0Co3EzXxiRF4bZzijSliCpfLVFvftlQLRf+5XMu6x8A58NxPmV7mWB1SLuI/5YEsR0K6QN7
	Ozh9Sl1z/JhzI2HVbukvVx0F/K7Fd8gjFGYjzDJf5Ru5aZFxfdPCZAuk+H9aRmLbOcn4Tsrg0kx
	qI8n46zcXlnMBFr+N/nKmSrpgx0CeZ3znmTV3RCIPtSxNVpK/Pb9vUnhELtJnftv8IurfSX25so
	0tRri7+KdVFlmu5yJOMFWV12Fu7DyBTVfGkm7zmZb39Ii+JUYKiv218k9CMhZio7xUqBBmlDFbR
	Cal1/WFqi/CSS/nNyUa37IsG8g==
X-Received: by 2002:a05:6402:a6c3:10b0:6bc:4863:5712 with SMTP id 4fb4d7f45d1cf-6be65f5099cmr672528a12.21.1796804050789;
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666408e2sm486487a12.15.2026.12.09.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:10 -0800 (PST)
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
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed,  9 Dec 2026 09:14:04 +0100
Message-ID: <20261209081407.26294-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-3-wafgo01@gmail.com> <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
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

On 12/7/26 14:31, Florian Fainelli wrote:
> This is a pre-existing thing, but the GPIO could presumably be on a
> sleepable bus so we might need to convert this to
> gpiod_set_value_cansleep().

Yes. The reset runs from b53_setup(), so sleeping is fine there. I will
use gpiod_set_value_cansleep() and msleep() in v2.

> I was concerned this could introduce a regression on BCM47xx systems but
> those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does
> what we would want.

Thanks for checking this.

> Since this switch is likely on a MDIO bus, the MDIO core can already
> claim a "reset-gpios" GPIO, can this conflict with your code here?

I think no. mdiobus_register_device() only gets the reset GPIO when
MDIO_DEVICE_FLAG_PHY is set. The switch is a plain mdio_device, so the
core does not touch it. mv88e6xxx also gets its "reset" GPIO in its own
probe. On my board /sys/kernel/debug/gpio shows only the b53 user.

Sashiko found two more problems in this patch, I will fix them in v2:

Thanks,
Wadim
