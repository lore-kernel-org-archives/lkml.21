Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420057;
	b=rzxYnrJuBcn5RrtXHQm2Wh7kOdPbJkg/agcsc3B7G/mwz761zOlLcE8Uz4bYurxG8ye5
	 60eCF1L6g/j1KoeLH79L/VeSfIcKxd1qPVLFlw/tIYTSNXjsn6cofse3I5WIokEoMYfK2
	 DJxZ+WuBUWTtBouUHSFqD9dyJJ65zPNm3Dwyupol2njMHyF87U0EQQCkgxL4IC6v1RjLt
	 il7SjKzqnXaantTSFXlFs8fI9KHPPL7MwmWso6n26tlI/9K042UHBavlmCyyp/BhFHRvX
	 0EYZZdcm35KId19N7fnZfSOXhhea9vgs8Q3LHAJcYBh63OL4QqkyPW5zwb0XXW49VLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420057;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Xplkcj6G4FwDWuZKQSeacfr8HJr9uPY1njmxgCjJbZU=;
	b=keNVuj2GqJIcjDsBAzX1502IfvX05SvZTglR0H8B4oIyx1wGz/e4+VpV1c/QZ/lEYoWn
	 1eGDOjfiOxevSFLlTx7Gz8VWBpoVgPceviNpXPazClxBq3pNff1AYdILUKmOTplrvLoKA
	 KsazMnYKxsUZ3wX49/Mw/KEg7XwlaGKJDy+iUaq+sB6OrpwevB5rfQBZazdG+qpZkryqe
	 HZ2ocfnE7BfgpAA+317WHSLx57yPbgPNs0jbgs52YVjkhbAV1m6PdBg2DJMTJ0/+z826N
	 qSkvWMVwzFOnZdsH7uqcVO2RpQHpXKb5o21jM1pU0WS6kZenK7Ewo+AAkSRSAVwdqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="bPfl33/j";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D3C606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D3C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bPfl33/j
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 397F4C026DF;
	Fri,  4 Dec 2026 21:34:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 39231603C4;
	Fri,  4 Dec 2026 21:34:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E1B3B11EA18B6;
	Fri, 04 Dec 2026 22:34:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420054; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Xplkcj6G4FwDWuZKQSeacfr8HJr9uPY1njmxgCjJbZU=;
	b=bPfl33/jOlNGoofzWu74i0mY1Pyc5wQh6cuxgcBhKrSyJw1f/aZKIMz4LFgv/LHzZ56A5p
	GipiNtBLVGaEz9sxpayZyJGshjbF6/USc+hqR1D9n9rrIeWt+BNp+lOP5+AK0gLLbJbhF+
	DXJW7uoKcRvowTcZ3jyeKkjo2UgO3RRrDwbB8VZDxium3FcdN+M3F8JcuwpFxQP4zO9aPg
	bJmIqPeyO9lGfSRi/CmP5SP6ICtqG617DHYIO57YgV4vOsucQDNJSpK/xh1NgpYtLUubyI
	kkGuoRtliNbD/UpzGELQ0xdCdUiZ5w/Cg23+r+880mHZSRHdOYm+DfUWKJ33tg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Andrew Davis <afd@ti.com>
In-Reply-To: <20261203033133.56889-1-hppiscas@163.com>
References: <20261203033133.56889-1-hppiscas@163.com>
Subject: Re: [PATCH v2] mtd: nand: realtek: select REGMAP_MMIO
Message-Id: <179642005162.1379194.3819350089413452946.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:11 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 03 Dec 2026 11:31:33 +0800, Pengpeng Hou wrote:
> The Realtek ECC engine uses devm_regmap_init_mmio() but does not select
> REGMAP_MMIO. Select the backend so the driver can link without depending
> on another driver to enable it.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: realtek: select REGMAP_MMIO
      commit: 03d5bc3da811b79df0c180d681f295f6922c0a05

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

