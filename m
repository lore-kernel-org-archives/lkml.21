Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420040;
	b=mZ9E4N8wZ+dqRSK58ugBnEL4172YUGAALQMpsRpaBQhhyTC/LldhnAB1xq7MGjbgQQek
	 CtF4aZXjcQdkkRLyEt7SuFuQ5364TYoDQ7FEiCOeYgPEa2h9xvwfrK/fgr3mdbHlxTUJ5
	 Xc3vDDmCivsJ/AGT6QLZXmLud8hBwRmFcLc/cwPczE8w4vpIrc9w7BhtuEY0uzzslMQ2r
	 NEM754aIXfl565GANfN4NIt5BVmM9UUo59vPIhdJSP255fFRls5N7w58NUwZB8hCu1FIX
	 NavvMLCSkctuUFIosSZ1OWhGqk/aZ85HVePvajYyrUbhkOIlEmBCoWT/k1BeHbXfN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420040;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=6Bl9ckZtREe1RH6jLBOgpkm9DosVd9r95j/SDqbnw+c=;
	b=4E8B9Xp1xLrxn5LKI+NV7Lio37+K3krnatS0TMbVwRs17A60sKoUVt1O/1RzRZNDD1Nn
	 68rlsIAshlNFj/Vg5KNrl5CGIwzgkwIaZUuwxun8FCO79TuBRqUYqs1EJrErd8LkUPdf8
	 KR0OiNZgpNgeKGKxG4rt0SCSz7vm4E3Nkbpu1AyJSEZHsCicK6zSIvFaYXm+GimvKYC1c
	 yXn7MtnAaT5laR8qnge+ajca59UfY6iV63MS9BVxqLT4F7iN9+8IW9VQOiqKXwnmPdG9J
	 dHd1RaO47WLEmF2yzwf0nGMTjvqoJbWmjhK5t6FAM4bhehs7fcbmCcUTAvNv+WN0ipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=abXspohr;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F1B606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F1B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=abXspohr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 25FDC1A1938;
	Fri,  4 Dec 2026 21:33:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8BC0603C4;
	Fri,  4 Dec 2026 21:33:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8078011EA1870;
	Fri, 04 Dec 2026 22:33:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420038; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Bl9ckZtREe1RH6jLBOgpkm9DosVd9r95j/SDqbnw+c=;
	b=abXspohrY/ttiEPxtmU11EKFT22SzEQlFs8j1QTgymWFa+xvco9nA52pH6LKNw6YUkAOMT
	Ul9jqWJPTtujij8Wb6tVjM5dh5sqE17vfbtdQlCvDUoEozUrlOXZsEm2xSnN3mF4311AL/
	m00ZeUZ8XH6qNeD8NOpEBAdGlEzwG9/3jW0Rkwm9BA7X/BssEwsgIdfZRiVFAlwwD8TG+Y
	G/0ySqml7XiXST2fcpGSTyynRTngix8Sq7LQY69Ffq7ktr+xM9DILRiWIMnQR3rrnzBjji
	T8VcFTKxUMAth0BfgeyhVM7iyCSwLXlAOVCIDg0lZP8YPi+MNuUQ6LRf/00sqA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ho Jie Feng <hjf3108@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123165702.641230-1-hjf3108@gmail.com>
References: <20261123165702.641230-1-hjf3108@gmail.com>
Subject: Re: [PATCH] mtd: spinand: fmsh: add support for FM25S01
Message-Id: <179642003640.1379194.98006364775263230.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:56 +0100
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

On Tue, 24 Nov 2026 00:57:01 +0800, Ho Jie Feng wrote:
> Add the original FudanMicro FM25S01 (1 Gbit, 2048 + 128 bytes per page,
> 64 pages per block, 1-bit on-die ECC per 512 bytes).
> 
> 

Applied to nand/next, thanks!

[1/1] mtd: spinand: fmsh: add support for FM25S01
      commit: 390fd2b83044cd4628049a09fdb80e97cc641f4d

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

