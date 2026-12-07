Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636618;
	b=I4DaTqifxBlDgenaDqRV1rzRfFixOuX+lbFByDmmGKMzBiz4PwUyR/VFI9dskEzpXiwf
	 mn/FjA6fKaGmug7/U3aaHdNnbqw1QzV23fnOqH6ZRPy4n4K5srzz73sFhCCIE3aONP2oY
	 fTKean3J+rz1HwV/QqJSRjuLpgVY1PKetkjTk+k7Np1mE/SsY9JAVYpcjzZFEZiUk7Q6q
	 96tl9tLsytFlN4ulad5Q4L2UEQYlR1LIxhmY77sGXD/WBa8/mZN+UUeLLb/X5ZQSMcXPK
	 e+QM2cZKNt004cyOZLoh+kK55YvTtvUB6oUdSV2QT5zgu8P+9zP55PLWf2YnFapCEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636618;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ZscaLgEKj6vNqV7zBNsvXjlSUuerVrZ1HooA/55p+lg=;
	b=ofMrmOnzb9x1l1GggZNWvo1zKQKAX2ypEfrp8vTF2bxHUwfbsq11Ml/IoU8xdul43pIP
	 LXLtfwK5+Gj4stJEKUriUImGVnzxKeEh8e828xwYuQQSjGrq4VeDTOhLlkt8qPZjtbv6N
	 dXUPm6CmmFt3W4gCjTSl6uZRpi0V9axge6n4vDUHgkfwvN8hJdsjwJeW8urCsxGsYxYY2
	 CcVBk2/VhSB+0gJivmRn81ybM4xHF86WsoBEz4bEUF6W17FdadWrPCVIsnz9qhwO3A2Zj
	 zr0sNakKP/Sq7ciC1DRvOEjzKBimZLMnWZa/46N5dK9vUrcnw2i6oczK9FUs/krc0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JOv432xR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6CF606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JOv432xR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 592481A19BB;
	Mon,  7 Dec 2026 09:43:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 26BCD602E2;
	Mon,  7 Dec 2026 09:43:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7EFEA11EA0DEF;
	Mon, 07 Dec 2026 10:43:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796636614; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ZscaLgEKj6vNqV7zBNsvXjlSUuerVrZ1HooA/55p+lg=;
	b=JOv432xRHc9OCwZm3usxXTa60oNuGqqv7naL2MEx1VB+bEOfwRvN0sE3/GZoPwYep3Wr/J
	MWNnTvcFzfdtDr+qef8jzfBi6SWTi4iwpIM/RRoRochTbUR43Dnifp+WRAusejIZ6eVZpy
	s7tHd/L+/dASbgDpgBSmQ1z2FpcVRjTvDWqDVP3d8o31F+n+aC48w2Ge6hkJ+pa3XsTO2n
	6JXF1yl+DjrJ2jBY4XgYLtkmQctJaiHyidWIywZmjkV2PQGATiEVCH3QyR39dcpHwlwbn6
	+rDkSZfcqVL5Mia6YYAzZALY4qj6sDN2NhehCOPOZuPDfzGO9lbQe6GPmIz8Tg==
Message-ID: <b54314af-b76a-4793-8fa5-5e8589a62cae@bootlin.com>
Date: Mon, 7 Dec 2026 10:43:29 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] arm64: dts: st: fix ethernet2 PHY reset deassert delay on
 stm32mp257f-ev1
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Christophe Roullier <christophe.roullier@foss.st.com>,
 Marek Vasut <marex@denx.de>, Andrew Lunn <andrew@lunn.ch>
Cc: thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261206085434.77855-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/6/26 09:54, Maxime Chevallier wrote:
> The 2 network interfaces on the stm32mp257f EV1 devkit have the same
> characteristics. It's the same kind of MAC, and the same Realtek
> RTL8211F PHY is used.
> 
> However ethernet1's PHY has a reset deassert delay of 80ms, whereas the
> one on ethernet2 has only 300 microseconds, which is way too short.
> The PHY needs more time to come out of reset.
> 
> This causes some bad register values to be read at PHY bringup,
> especially the PHY capabilities appear corrupted.
> 
> ethernet2's PHY reports 1000BaseX support, and no EEE available, whereas
> it can do EEE but can't do fiber.
> 
> Bump the deassert delay to 80ms, like on ethernet1.
> 
> The value comes purely from the ethernet1 configuration, not from
> datasheets. Looking at other DT files for boards with a similar PHY,
> it's always in the order of 50 to 100ms, so this sounds about right and
> is enough to get reliable readings from the PHY after reset.
> 
> This has been found while trying to test EEE on stm32mp2 while
> implementing kselftests for this feature.

Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>

Thank you!
-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

