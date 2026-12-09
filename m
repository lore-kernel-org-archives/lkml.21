Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813836;
	b=p8NtUSm+O9P+Y89rXlVYaJug8PafZAXfASEsz4vFuH+zQ4vd46vTB01wfaN1ziuUEbRx
	 vcGOmkos29sIOMF3v1qQrOhKQmC5ztjbnB84Vz5w6aT1h6CeiKIRU7xUXYq0Z9+zUTt5K
	 ldaCiF8odv58dDPTdDtA7a6fVO2reGvvIsMGQ20tcTGijDJxJtuuzyYqNzXsPmCiYlpQm
	 ld7nBrlaQ7L3HOP81/8irw7xLD2j//r5pbSMA2PE1k+JkCfZC3VPwxcSD8Wcej3Ln6Pb+
	 wE0doZK31QjEVIUpECrW3XHWgvH613mSZSBWPUALjkxQs9h3H4PUkkuZVvlKNbR+b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813836;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=PLIi41PuWbz0tJE1BOVjhoU8/BxK5oENIwjAvUH7T+g=;
	b=5J/nw+mmngW5B8OY/wSL74wBwj7BkRXGGHHKMFQ7NBNZiMymwRNUKVBYPcx6LP2aKWHN
	 2ugr6/tcYe4jCUfcHWYXOXr60ncYIThBVeUKDHcZ3CGHoCjfPUavzaixIBqmwpMOEPIPh
	 Jerr54b5zcZwPLXkcPci16ZqG4U7VfzWjJZFJCDS2AWBEFgWv2iggtDY33h+xjbpHG44u
	 cCXiYDehUx3q/5DTwDu5FMfgHMXdIBLscTYp3AYaY8FiBcMaq85M8ay+V4jyZJ97xrwXI
	 XKGLIpc86YJNQBS3qgxoLKmOPDYfyPR1/b+rzUUiujJImRHdO/k0flbsELSdLpQwvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="wwsJ2/6R";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C84606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C84606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wwsJ2/6R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F3F041A19E4;
	Wed,  9 Dec 2026 10:57:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C99DF601DE;
	Wed,  9 Dec 2026 10:57:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9090111ED0A3E;
	Wed, 09 Dec 2026 11:57:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813833; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PLIi41PuWbz0tJE1BOVjhoU8/BxK5oENIwjAvUH7T+g=;
	b=wwsJ2/6RRtBzxIGwuphRJFX0ayXPxNxbLpxRhPtHHQB8P765bZS/7AtupZ0A6i50iBTeyh
	KCUQ3t3KD262MZywk7XCamNldLQkDBYdvjdazinrfwlT4de7jCflVXnotMSAg7xzOl3rm5
	mFtQiDNZlvmwAShyEdfruL5mQJDl1cbwl/7iMCdXiG8wXXmAwLxMvGEurap5ND0s8CmLEO
	eQOwwawdmMhwYhK+/NfTDW6/cRPSwLUDxlntM0LJ6Psn6zKcyTr+USYcGdqM+1bZMb9nRP
	aVBTqLDbXt55WSwev8fX+3dgsVMZSVLQx/JRXi4qN2TE5AlvvnEQijnoJE3zpQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Gabor Juhos <j4g8y7@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
References: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
Subject: Re: [PATCH] mtd: spinand: don't refer to the STATUS_READY bit
Message-Id: <179681383200.2410270.4071690520349221876.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:12 +0100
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

On Mon, 07 Dec 2026 16:24:06 +0100, Gabor Juhos wrote:
> The spinand_wait() function checks whether the STATUS_BUSY bit is set in
> the status register, however an internal comment and the kerneldoc of the
> function refers to the STATUS_READY bit, which is not defined anywhere.
> 
> Update both the doc and the comment to reference to the STATUS_BUSY bit.
> 
> No functional changes.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: spinand: don't refer to the STATUS_READY bit
      commit: 91d67e9cb907c85ad19e23bbb5657f467833c532

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

