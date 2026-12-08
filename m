Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755297;
	b=ogBkp0lS4r6Ywc6jwPnmO5A6tsXKnZuePn7CWCTl992mOVT3wlLiHXZc3XZDteXdEcRS
	 v/Vrhdfnm/yYLDYMHC53CY+SFalELPnf2msDK7jT/49CWZHwec8IO4cOogGKtl9yNjZcb
	 K7KvNmHNmaBoxJVbcDYzz6FnQdQsg1ovnoyUFjHM5/3Eczly8TQpGiVCEN//jFOtGJS/j
	 2jOGgDe5D0dicQjjiMMhdhOv72zD7+A0PwxYU3DQIEXScEqU8b1NOt4V84dKCSFS6T30z
	 VpHMu5FHXGM2UTMaBSfSTNN+SFZXZUa6lrRFem49hHka3nwdfpMzDNFPjGwLSXDJTeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755297;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=;
	b=e660hObahoCcNJHJ3tQ0Z8dUWPZFv/g0eNmeLxVfryQV0T/j/9S4bTvc0Wmj/A09QDz/
	 vlylrylXHYSyaQrmYaQnwjS2IZNLOh78OqDLFe624IjXWUFUZ3F0FnG/eIbXJwv5V+LAN
	 yfw2fcdhq6mrofk2fo9Ul7kf9cy0Q6ltJfON8RMBROcKmu2xjt0jH8CP8QtMX3MTTfS90
	 nNZon3vtq/Pn6eexwpzp0Bi6DPRFvPFTy7Jx+A4wZMMALlTldeQTI3ESQFjtPIi+3LsQl
	 f70ysssXQ4MMZfgWnGjL4tLdaRMrxgac4lbckbV9urJUdgGs7Ajuzay9TkVmcqFdsMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=v3b2tczd;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=hHrSrrLA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB53606A32D;
	Tue,  8 Dec 2026 18:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB53606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=v3b2tczd;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=hHrSrrLA
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796755296;
	 b=V+SHT+g5uKYcPkOswI4g935qb9nve4/MDmJ7xQgvMAYBNVg6Hbu19YlUy3QQ7anfORiFtu68xP
	  K4pVak58AYB1nnx/3kXk5xop7Qal0+PP8XoJpkV1K04O7Pt1tz293TiSuEduf4y5uV5OnrykLk
	  zEojP5PI8QgQM78VNbWip8qyMtcKmOgSXCH4JtqA+yz5CuBS8tJuME3YpXWcerSFzxUXUfM0mF
	  3vk3/JQzFWjsI265XxMS81Zb7+nL2Ih8ZxPxCtWtPsCdz9opUQfYZzcbsQDe/31KuVopRctvpp
	  PR9hJTojnKdvrXUaVwY2dRJOM3qL0sSTtxQxSK0oEIP3Qw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796755296;
	bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=N4fX26ZjHIgBbvT044GqhoDLxPHiG4eiSwPvStKTE5kVXCFO9D3i9H9B12CuKcIbqEknU9PlQU
	  Vd2KEd8Jf0SNuisHLsIXsPGkusBfV7reI+kR6l+so5cXW00GMaw2aUYt/1YX8HcbdHkNQ1CP79
	  cUpkVMCU4x09YN96OcAXQa8y370jNf8cGpWbPT7IpchucPkTxleprZCuyIgKIMMjCKQnQBeMbI
	  rrDK36Nfb2nIqITqmlxZWzhVShhPEeBOvN+g9C/BnBMjEMzK1k5939vm7eKmE5aAua7rNAVygE
	  ds/jeip+KdbhwpzNSe+zABN2kE1QLYHFJTjqPUeilQJk3Q==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=v3b2tczdvYZG4zEX4Zi3ob1uzZ
	BUzig2w2P5cObVF2vWanbgEX0zwzqS00MizuAwdid2bfXgp7FFZaTwSTxG94TDQjI/v5DBkb4B4I2
	rkhxqIuCmV1C1Y7s8A32o7zqQdrJkravdc3QV88il6tbFXVaTg6gA8sgBhBto87XYIRE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb080-0000000EdP0-1LLD;
	Tue, 08 Dec 2026 18:41:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=uBrnT0ORjAXW4buRIEaingYdHXxF7/wKHo0JQ009260=; b=hHrSrrLAZtRIFx+cu2W4GIP2OT
	ZmgjfIx1NxI2IOm9kV8vjFWrHWHmdgsrBLWdxOSp4CnynYhLU6jGkIEotMWbKvYQXpC2HZKNOTn7E
	orCiSS5JVZgzDiqT5HbJqJ6OjEiEMMkL4DwoBT95KTBVz6rmQ8yoVcp7cAwBMHwYA/s4=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07q-000000003zs-2UxQ;
	Tue, 08 Dec 2026 18:41:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/3] arm64: dts: freescale: Fix i.MX93 FRDM hardware
 descriptions
From: Francesco Valla <francesco@valla.it>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.15027484832102166471.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=588; i=francesco@valla.it;
 h=from:subject:message-id; bh=ZkZcNWMFsLc8JY/CrRwiZnrHAfIIv80QPo1gAc1NMiA=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/p4WDx/8WR5mrxjFEX1ZiZd7bdDb8vNMq/tSDrg1+
 K9+xXWmo5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZiIfAPDPzU/Db3FT+e/1dh1
 pneC684byT9rdn5yXFy4LTrC1zVP4x8jwx6hv3/PHNp7TuPvgaW2j/oO67dwZ/WxCG3zcXVNdeL
 5yggA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 8a7c3735fcd3ad21643b0b75005ac202
X-AntiAbuse: ID - 8a7c3735fcd3ad21643b0b75005ac202
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb080-0000000EdP0-1LLD-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

On Tue, 08 Dec 2026 14:34:37 +0100, Freimut Diener <f.diener@pengutronix.de> wrote:
> arm64: dts: freescale: Fix i.MX93 FRDM hardware descriptions
> 
> This series fixes and completes several hardware descriptions for the
> NXP FRDM-i.MX93 board and the common i.MX91/i.MX93 device tree.
> 
> The changes enable the PMIC's I2C level shifter, describe the USB2 VBUS
> supply, and restrict USDHC3 probing to SDIO devices.
> 
> [...]

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

-- 
Francesco Valla <francesco@valla.it>
