Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421059;
	b=3q2bnfT1QIeT0tZzfID90QYtTrQ3eXbqpZ64BZWbpyWAAJv+QTGAorduIWFHLKw5Hsq1
	 vYGl5u+mV29sVpkTg4vtSd+kC7ZidXRMSu6SuG7isGTYIqHUosLDpXPBcAPLf1x9ENGuE
	 msGsryqF3A9fdBBWkaHNWRi69+sKs1OL3ty8YoNVtmRUzh2wbQP/mJhmSxqsR3KUbyBJv
	 Vo6KM51TzXAYFrUNNR/Hq8miOnguljTJmHzv40a0SlGnqtZbLNQb63xe7Pk9Ku34Yh0eI
	 fbzvr8X70CrC+FG8W8wR5Ezmi+HGiWkmcUkOuxHpEKFAuG16R7cDCKoiZwFOv+SQt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421059;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=qWnpmeYjtohZmde1kJj97RGIfyqx7Pl8x4DUdE8UvIg=;
	b=qldh+reBARGAn5OyZhTNNhUognjcoz+LSHtsflxLFgd6kYbUEZGMB1xE/FsyEekgJoLR
	 iEtOPZAud+BG+U3BCdU/QGmPtresc+gsOw75fb1RaDnAIlNz660E8H7F0UtsX2s7bZtaZ
	 EDaKV/8KWwmLhpaHnjeX+3K3Ij7cQgBmEu9HLj1w6kcPaIjqBPyU2ffxl1e44hQzuvAWV
	 Zg7Vxe6/x6m+t4bgAQpqsrWifGfKI+8og/x6EfZeAQlJ/Z4bJbzFP6koYfMbU4GzBlxkn
	 twD0Olo6qDWD9pI9joo82n9h8TKiBjfa76nj/BllDCCPhwSsfcZPx1fxzGRxJyx8XgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MenefSdj;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C337606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C337606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MenefSdj
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 11622C026E3;
	Fri,  4 Dec 2026 21:51:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F44A603C4;
	Fri,  4 Dec 2026 21:50:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AF4C111EA17C9;
	Fri, 04 Dec 2026 22:50:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421057; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qWnpmeYjtohZmde1kJj97RGIfyqx7Pl8x4DUdE8UvIg=;
	b=MenefSdjyOvzVemN8T/02AM1L227VVuMn9U8n8buIzzw822L6DcB/ApWwRKN/ExQiK+c6H
	4O8dNyBypM8IkPe/oqmzatvLGgK+7Qr+WInmT87bqMTqlSktZlVp0tzI2JE0dJg3yiIU7Z
	6R+NjZ43kKFp5SbBvtgH9bRYGXfKEXvzxXmcun6eli6ksq+/1XTS9tQE2S1Dnu4zeG1WQp
	Mfkl4Hi7+0X7M0Ah/VGLYS7uvnFf+DEVoFe256VRntIpsbsWgJCr2NY2s1oAyMzIQ1zmue
	u7oWsJUnlVnVnMukE2JVAGbnQ7sBO4CFw2n+YEkN1QmIiZUMtKOFGMq221v/WA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pengpeng Hou <hppiscas@163.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <179634923561.74470.5343395292020239968@163.com>
References: <179634923561.74470.5343395292020239968@163.com>
Subject: Re: [PATCH] mtd: parsers: bcm63xx: depend on MTD=y
Message-Id: <179642105507.1389060.9207896176505226348.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:55 +0100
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

On Fri, 04 Dec 2026 09:53:55 +0800, Pengpeng Hou wrote:
> The BCM63xx partition parser is a boolean suboption. Selecting it below
> a modular MTD puts the parser in obj-y in a directory entered for
> modules.
> 
> Restrict the parser to a built-in MTD core. Keep the existing platform
> and compile-test dependencies.
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: parsers: bcm63xx: depend on MTD=y
      commit: cbfbe74569ce290874e02ebb0fa927bc48d03be2

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

