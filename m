Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576265;
	b=rKkX+uq/Fx290w4G6dwDe18JSDAanyJUU8XLThhTfROqdgt/v9RpjCl/D7YQ65+lWBKi
	 NVBX3bpsKhT54fwg+mX36Nvzzi42k6VQo2FST3uUaDHdpXUl/aYrXAJTsk3wpJSNISlU6
	 dvYVmk7J1+fht0J2CNecQSKe8Od7/6ZlgKzxEiVDVnkHJLeiLAfMYiqUlLDX1EpBRqMPe
	 psUf9mZLDWIycZ6qUqRMimRIKZr4z8GKLEkGBe4c8KSwZu65bmg3xHI50LdrehJGIUz2q
	 qmQ2ybr6mY6SghWm+2eIjaG9vfL/NiHf2vEe5R2cPCU3fvtuob8YugO9IZvSRLCU+9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
	b=ItUd4W1i2u/gW02aKFcZVylfghZrvET3q9xjGfyapo1yrD0ne15GiFBo06TuhFxsfs14
	 flefZAPSwZ1w6eX6lkw6crjxBL5h/uFIqKg0Zge/J9mJwr80Oe1FdyO0n/2M/4vQo77fL
	 RZCV9Yq7tzLU6MM29EevhYYHnE9Bn5cykQq3Qcz9an21CTfMvR7m+XIAZO5bgSkYYt1q9
	 ByGQFUKPrQVC38J6EPKYvhNDgIP3pW+gAd1MNR/Lgc3ISBDWL2vDJZgZQWk/96awD7jgT
	 vxS1lKZ/RlYNRVl22x6ypQRVPMCjQmkBRr5zdEjNNMr+c89bE8SD4OVe5f+wERmRCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dppRMfzI;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BF3606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dppRMfzI
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15965325e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576264; x=1797181064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=dppRMfzIwx4/vVlx6egkLj9PrTQ9uyePqTUlcRoxOuQxVmbFwcG/zot+zyVYi8UzhJ
         tk7fnelfvLpial5B1whEss2JkECLmeRfBbYx9i2sApJ83gjqFCDKPPe2D2Xd/710YsbI
         udXNPAaclSDBjv9yERigkRhjbz23NbI1cNRsX/udxektxuhcqKkUdk0qkrtFtOrsUyb9
         ammcyJZM8sDt0Zye8QBEuDh1GtmIgauI6dtvCBSpn7EHN89+AlpMHjGl6Io5YxSPI0i1
         b9U9ZwYl0uck4RIdJn4oS3TN4yA1CxDkTzX+xIHIoyK6gLGHKswoowfu68e1evzFXChL
         1lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576264; x=1797181064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvSkOUSRFrGWbeFSDZWIsoDiPyDzoSDBkze2rRTo7PM=;
        b=qvoM0WOJCFCBpj7ZyvyeJneUilhU+BCRknhI6iguITifaxg5Ago8U2pqNCwy6rJfdz
         gVqYeHGtlInY8/K/+T0vR4nEkvp8nBnohh2iB/zF3meiZejHqqTnZBknrPYsSugSlSrs
         AZ9PS2yGX6ZRlTV4X1zCpmBvvcF+YGEqZIvj4p9BfsXSZxUBvvJ99uXm9fOYX6ACL5Qf
         vi7oaFR9Xl9EEd1E7dMFfCyKJKAeVrmDMaidvGx2Q/2evuYHIQOf5yfOdVr2ULx098TZ
         QwjbBM7S0a+lEidEafMquCLI1+7dFIee/Y4S9nTFblFl1sGam8inoo8b1ZJlyItp6u1I
         lXqA==
X-Forwarded-Encrypted: i=1; AL+hErF7lqdQjlrdGbDIFJUfpuwcOzTH6OmK6lxZt5qTOCzl4C5i/pccoM/5Mr5rAkimTK5jkPzbNgG+Ksu38ew=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ub+2Wg1SNKxrIhVpB3SO38RT4ceF5g5twn62uaHujAPOHxPNw
	kH2Cn+q3LfGR3npApwKC8jbi7vaLw6jEPtv203iBNGU+zMbvWi73Pm/8
X-Gm-Gg: AZFdTZf4prNV8clNImM+BZirWLnVToAE0jqksZdp/ol+Vcwi/gykHpJbz4z/PsxW+lQ
	GrZzCcHgVCfSa91kbcPiWW1b7u1sj0JCpQz7zeyq3SaVUd533Hhx3OOSlcjDgFsUw6CoOWvsQTa
	Eo7FVbQLz4q0I1iQCgRlP4sluyAW8O0UVN5D/sQyu9ImtdvN9VY3VJeDMRapTr2rQfrV6IGOEN/
	sAQfUFXVN9D1bAMxnv5mOGiR89Y/uj7m3Dvf+bYJiw8gYBRNXTsHghCMjQEv7vm0WxuaD9wh0Xq
	cz5Zy1zvyP3jdwPbBk9y6G5slvG5I9LW7un/ZRjwpdeI2VGt1jh31aferbRe+9mGvD56AvZNwve
	lH4SQP5LkFfiOiUJragng0RUpMGagl9YkCvBmqopBi0wpp2fgUff/aVlZZt5Pmkf1O8XiI3IgUx
	RVzeiXGGur2GWXTNk4GBn0RYVcFMjq23dthzGQRZi9Oen5tRk7Z5aQrjiKexTvUVNufQElORjTT
	guOegE/4iV8rZPHJ2SNeLqgB3t2qkLoXZgOOcdVsV4Ns90uEsYY6TOWG4IPhgTFR1kJOHjnnbm2
	Jfc+Us/dzx3sqohgi7Sgn8evs8efr3xQgP2n7XLW4z7TPnin
X-Received: by 2002:a05:600c:8b33:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bbeb6ec9c5mr154081315e9.4.1796576263982;
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm302538485e9.1.2026.12.06.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-arm-kernel@lists.infradead.org,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 17:57:38 +0100
Message-ID: <20261206165741.71133-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
References: <20261204151052.393800-1-wafgo01@gmail.com> <20261204151052.393800-7-wafgo01@gmail.com> <aadc4ebe-04e3-40d5-89c1-7ff9a948c036@broadcom.com>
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

Hi Florian,

On 12/4/26 10:01, Florian Fainelli wrote:
> > +	local-mac-address = [7c 10 c9 e2 3a b0];
>
> You will need to figure out a scheme to assign the proper MAC address.
> Can you use a NVMEM provider like what BCM5301X does?

Yes. The MAC is in the CFE NVRAM in the cferom partition, same struct
as on BCM4908. So I can do it like bcm4908-asus-gt-ac5300.dts with a
fixed-layout cell, I will check the offset on the board. The
local-mac-address is already removed in v2.

> At some point we will want a dynamically parsed partition list, does
> bcm63xx_part not work here?

As far as I see bcm63xx_part only handles the CFE imagetag on NOR. This
board has NAND with the same layout as BCM4908 (cferom and two pureubi
firmware partitions), so I think brcm,bcm4908-partitions with
brcm,bcm4908-firmware fits better. It finds the active image from
brcm_blparms, I need to check if CFE gives this on BCM47622 too. For
now I boot only from RAM, so I will try this in the next version.

Thanks,
Wadim
