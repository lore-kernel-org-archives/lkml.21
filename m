Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632202;
	b=d3noN3XDUyX/Zsk1a5V76dYc0pJhsQFPJn9VbQShp8xf4hk9gNjbw1k1Jvjj1fwpoS2L
	 P+wjgghxc1FInl0/TR0xU34Ub0lmxnnIf556o2qDovvd+Sxm79wjR0r4mYvmN67ns1pLf
	 gJBaXomdMpX+OSJHVkempi9kY74oBN0DknLfD3jU9Fn2hmTnJYvpU8Ie3RZIkDhFZxz3g
	 /z54vANr1vJqzlCN7BKVktFo/Q8CEnqgVhdngU0KPoGsXkpdWJ+dQfDA3ajWEBN95CCxN
	 8lXk4sCXAvNyF2RUEfiB9EgxSdfrPuMm2Sm8F1gnqkLCIhCrAZwcezw8R1NQP46LBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
	b=00JOthE2UDvyZes/lOFtQu85w+Glu+mM2PxWwk0olzSvIhFlITRq8BGixTUMva7pp5L/
	 yg+spWyVzubl8XtHi7dfg6wB8JNXx+RF3bIJidGlWk3DCbHcZflK9pTYB1P6HdIADjm+8
	 c4RGaoWy6+0eb45Tdt8mw8IEGXuFdObB7S5k3BCsIiwlYt5su+h0WdVxYcYteij4MsSGo
	 OilRZAbMuzIkRhj9JJPkEp6OTvm9K2/xcVPWZ2C5ga4JDPkwWEVIEex3Ea/TzIo6agqTI
	 uuJosmxOEvdh1odqano5FdE+WEoq+PdQap32JNl5BP5JSGiX/fNe6sKQ8K5ywY8v/0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4AizFUT;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDA2606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDA2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4AizFUT
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f22cb83019so3378296b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632202; x=1799237002; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=X4AizFUT7Z3J1n6wq8jncL2NJJ3X4JFhawUfuu1sZse1qr+PNRNro0hsiSB9TYprjs
         rLMr4diqiGw9nuAz2UrRSAkeEMiF61w0tG8LZFeb3oZUkfPHql5dj24PeL7qcQU+KDwb
         05nsoGx9jMo0CpT7Sb8fMeVeFAKo20cQRzg1UZQzhyqZMp62KMw2zHSkJZ5XVMzmQemk
         yj7hOGO2J9UBRdnb8PTiRAx2K8iOOj6TRgrh92tHKc7/iBdq8Gmvd0zokpLkEvR5Wajp
         lOtTsQxUkjIlQFfOh9LydAQWKJZQ3rX+923pRiQeaK/comKQ6zap0ggDdCXSlJF0XCE/
         a6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632202; x=1799237002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UQFKdP9iFW+A60qTTTz77/PzMW9kclyv749AkotQiNc=;
        b=bY90nACSexZR4imO4hA5w3TcGjbi5GgV9/AK73Di8NFClS3rUZECHcEypGL0kM9TUU
         /s++7BrlvPwB6tSHlUuKbZoHjA5gGmB3QEyMvkPVlG3KV/R+lIspM0vFqhb0nIOYbe6s
         hz6tsSLAD0f9a1W99E8stg9rqKlyjRBvTw6w/143bkVBs1cH14hhdc+A/31cOVCJc6v8
         rTm31x2NFtCCiLEVT+6ru3+Su+3OQtOmUj7eRJIOenWyFRC8y6BZb9aYTDKI/2Aeqq+w
         Zqe4PeuYFh+KET+aJA4AFBO5h/DrQMt9osjlOcC2ssKeF8/uCHXT7qOYpN/CFbq3kcdw
         5u1Q==
X-Forwarded-Encrypted: i=1; AL+hErHCTtZMS2f7aTd9zhjSauF4BT4wbQ6UEz8JwTXI5tXO9RCjTlLuARBjOO/WjZeNadQqVkjI0fSqfOFUIaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+lC50t4NVRSZhKWdQOQpP5mcUdX4bVcSXPafY7sgkeIpn6AK7
	eT1B9FszLTboT111UEogrYyI0sUUQZmlWU++9nfjPpSS//hmbwYOBNd4
X-Gm-Gg: AZFdTZftxhW6L6GB1glqJ2EDece/BCLk4/R52rGU/4AmeGU7Bpp5KQIeb0DM71aNbta
	kSAbm7MqXIRWrDUqlv7fB7+itl2xh0dqmnWdidi6YCNknWWtToKb1HwJNsXu8kYuUS6WpV6u1zj
	qgaGYPimWAmtyC0TTck7vfOIj8jEHIVzQuedKMXgP04nWM70srskPwV206GaCtDqpcbH7oAh0JJ
	DgLSJOUrm2TRasWKxmXFp4NDg5rZdO5TpMQfT1hpgesTeCg2Y1IJ4eV8KnHD609jYvUK5et9jlD
	OU4lSX2tARPrcMdBet0P3Fg8cKX3/5zc5NfbBp7+53F8RC3isnUiHAU2Gy6mrtlSIZT2S0sD6eX
	1zCqSjiTlbS5/ppjPA9dfLsE2Ndfr9ihykCWP0PgNwHb+M7Bk4R36feiFUrWYf22wxf+kv6o4yY
	m462Sl7pO8zhRLmMGv7JhCVpvMbnQthNJffKQeIv67j3y3PI722Q1Evwqg3f2m64xR0MKRE64I/
	s0LAiyFBdtxvw+MoOmlpBd6PTiain3ZM+5nvbk8LR/XtGkXH2rj2xXw4CRm8pM6Vy3N5D2sE8yf
	8zy+kAYUQp6T1Sj+Z5ZdfHCv7GWAknfZKHTrR9o62xV+/hX5Zw==
X-Received: by 2002:a17:90b:2749:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3bbbb7d5318mr17049803a91.42.1798632201681;
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm12038823a91.3.2026.12.30.04.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:03:21 -0800 (PST)
Date: Wed, 30 Dec 2026 20:02:44 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azTyEARkeDs4jrC9@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>

On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> +static const struct phy_ops k3_usb3_porta_phy_ops = {
> >> +	.init		= k3_usb3_phy_init,
> >> +	.exit		= k3_usb3_phy_exit,
> >> +	.power_on	= k3_usb3_phy_power_on,
> >> +	.power_off	= k3_usb3_phy_power_off,
> >> +	.owner		= THIS_MODULE,
> >> +};
> >> +
> > 
> > Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> > 
> > IIRC the type C phy and the normal phy share the same backend
> 
> Hi Inochi,
> 
> The backend register init sequence is indeed shared—this driver calls
> k3_usb3phy_init_port() on both register copies.
> 
> The phy_ops themselves cannot be reused directly, though. The common ops
> operate on a lane group (one mapped base with lane offsets inside the same
> region), whereas Port A has two independent register regions (two reg
> entries 0x10000 apart, 0x200 long each). 

IIRC, I have left the room for initing the type-C phy by registering
two groups. Is that possible for you?

> Additionally, the common ops only
> implement .init, while Port A also needs .exit and .power_on/.power_off
> to manage the power-down override and the LFPS RX filter via registers
> the combo driver never touches.
> 
> Because of that, the driver keeps its own ops wrapping the shared init
> sequence.
> 

Good, this is fine for me. According to my knowledge, the combo phy and
the type-C phy share the base things, maybe you code can go directly to
the common ops? So the common thing can also have this feature control.

Regards,
Inochi
