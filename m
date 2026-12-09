Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804065;
	b=BwLZfnw7GbLn9ObPOG+oslIGdX+UD32c9JE5AwLxv5PLymNXvxMimxrig5iunV9F8DX7
	 aYwMEfRUtGr3q4+UPFzmfCccI4CevmCv7LV/aEp7JMGLgIfFZk28QIsH9VY2U/VT0KUMr
	 nPhyXbOYCUXjqRyyuJmFmk4aLQPFEY1ct3p3pTVe9DsUCxtQ/jKMcFwsvni31grCTZBvC
	 da5Mxzlm8OGDFSnnOSG3rtjnka5idChQiC3OK7Q5krWZE5dqkfqS2BfyJyQ0LY19LWGLi
	 wGEyHSYgdtY0rgekd/QiddQtd0AIhkh2royAmywNjuRX7t1Z5qEz51LwA+0hFmHRthA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
	b=4/9PE0stcY3o19HdLhfznIwuSYywPBx4JG3Mc8wK9/gid6d9UMM9Gk1IeT7m3xi7cvCF
	 rMVLdb+uKTWE8KvL5h+6NLtq6grfEWxKNoWwBPXR3XuUbYjRuFOuhTd5nHRkQuDEa5BmC
	 nTEZ/x5CKazrrmMFbLIKYBLadwDlmp8WsKGVv/ITccr95ButNAcEKJ1Ca/PJPSQQtdfow
	 9fZzQLnt9BO7JI0uD2xgeSHlzdql3K1LwUkRT51yAi263C8g5GnIvtVfdeSexc49zWlZe
	 y+1izHuCWCf8zt4RFN5F1Gb4lQ8XYql9ddC8ARiVfHzkHGUXaUXKAET1ovnKUkezj8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE408606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE408606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEfGZv4h
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so93183966b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804063; x=1797408863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=fEfGZv4hhK+k5wrpWKRqX5qWUk5lC3wkDxDALXQyUmKjimFcSFJwg2RaHnLdvo5SJw
         AAaYXOUJBPSKBv5tigRgHtjCeFXanCV1+Fus2aTH9xpi8qKtltGSXMu1cH/xr8Pa5oSf
         fP9NSbqnxM6bNgjoPjuCbBYG2Wy5pYxkK+/6YD27670aVcV4F+icmwP2zzA+wW3IKQw0
         3ZSSsY6/VpKzvZ683TQv0n9pGqMG7D3mbslViOmOLIeVYs1JbB3yLDSD2/qL+KHBnFxv
         2eUyxE2o4uPHLAyVkDJrHZ/gSuxQRu8hw8c3nEiOKzBJctCXN8+3t3FIz7l/WZztb9PH
         RseA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804063; x=1797408863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NrbLJ49sYp5bZhVis/oQ0HKqOvd3PyFTFnvAOxCq1c=;
        b=mtL51Wi/tZpcjUQ5vSlPFDiz6etoVzaDFiEj0NcR+Au0rtGqf2koLoRExAUq0lSj/w
         vqF3VcZYzZvaJ5qBUVw7vR9D0CWpt0BoEIaxbNZvNR4H+mb7h1Faak7DtSXGrGHDXOys
         OdULbFJfRG7PYmreVxrlbnSKlhZ7lK3ixWwFDGmC5wx0vJc9078c5gn4YNq+S+5dtQ4y
         0EbBUt/NLR0+OWaf64XVL5zpy7J02Eq8Cx1ofRIzOkuvd5pWJg13hWK9CEnVaT1PT6WL
         K9qdoqX4N0P5QIvMoPpgzk8Wq+HqHuGVjRA8jxpKP+5p9CKOWUUVdBZTCpau8xLQlly+
         yYEQ==
X-Forwarded-Encrypted: i=1; AL+hErEOpDCjInCckf4YU3/5fP2sYFW+KQfDu6/0E2i+jRfS5VLLn8DQsON6cTI7cSOXyXUr5ekWQ+TX/47U5Bo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Y0F94+chvUSpNWlTzFB06lyvy87ptfSuAx1ezMOoju41LdSWE
	i/U2Bw9Q+T0YzkXhXvsl4xPfYBuwQnplDeAibww23l3saIruAuv9MwGWZomy/FIp
X-Gm-Gg: AZFdTZdgzRP4E7lQuNrFKIwUVakIecjMt/2ZRJFaiw8IzcYMOtwN+9XnAWOkLpaR8Q5
	1t49m2w9ps6cAsoPr5DclnKI7+nhvrSlbSPFG+1A+pqDAuoYh80FdjA83TlP3TiB/7c0vKDFrY4
	FgFcVUSnt9ssCVj5Wz1CRsr6+o5jkmVsyfI+/EpiR8S8fS7YoQBJsMSj3cl/E9x4EIuzKTuzsFG
	/ZbZkDZlX7RQIhhiF0+68iTvpesHHs5VYqyjOkxs4N3mh0WL5vLNBhbUlavat/ZvkDnT14UwPfu
	FtA0d5KVTyu0IhfoPHxHylomyz/3v+BrC4qalwje2RV40IIjRk2MfQaxmjotcHtlDjA+Bzzm5Ll
	nKS640C3MP1yRuLEnDmuaMlDBzOhb/ntj7MOkxfMBrVjk0cdh1j/d4zjcsOVi9C3FTafPwrT2Ce
	W2+dUNHkk8G0jptPl2Uv3jn3yCXv1KtmARPiszg5hKkWVjM574rCAr0PVJHm33rtFy0TgLtImVF
	NMZa/+uIrq+6lRV+vHvKfXtH5F4tRuBKYgaCsVQrpglUHUYoPq3rbbAnbHl+KWGDdFcOBWqdDgP
	EtxTxDv5HvK9Xj6qDL4BmJceXA==
X-Received: by 2002:a17:906:c354:b0:c55:8a17:785 with SMTP id a640c23a62f3a-c55961b1b22mr105986466b.32.1796804063156;
        Wed, 09 Dec 2026 00:14:23 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c1048dsm58099566b.46.2026.12.09.00.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:14:22 -0800 (PST)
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
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed,  9 Dec 2026 09:14:10 +0100
Message-ID: <20261209081420.26328-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
References: <20261207221352.64396-1-wafgo01@gmail.com> <20261207221352.64396-5-wafgo01@gmail.com> <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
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

On 12/7/26 14:36, Florian Fainelli wrote:
> I think you can use a few more checks here:
>
> SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and
> LNK_STAT, but the patch never checks them.

Good idea. In v2 I will poll PLL_LOCK after the PLL sequencer start and
print a warning if it does not lock, or if SPD_2P5G or LNK_STAT is not
set. I don't have the 53134 datasheet, can you tell me the bit positions
of these three bits?

> 0x14 would be port 4's MII registers

Yes. The 53134 has internal PHYs only on ports 0-3, and the vendor driver
(sf2_platform.h, "sequence provided by 53134 AE") programs the IMP
SerDes through this page. The writes do reach the SerDes: without them
there is no traffic after a switch reset. In v2 I will use
B53_PORT_MII_PAGE(4) with a short comment, and the existing defines from
b53_serdes.h (B53_SERDES_BLKADDR, B53_SERDES_MII_REG(),
SERDES_DIGITAL_BLK, FIBER_MODE_1000X ...) instead of magic values, as
Sashiko suggested.

> The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0
> DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does
> an 8-bit write of 1, so the macro names are misleading.

OK, I will name it DETECT2P5_CTRL and do a 32-bit read-modify-write of
bits 7:0. The vendor driver writes 1 there without a comment. Do you
know what the value 1 means?

Thanks,
Wadim
