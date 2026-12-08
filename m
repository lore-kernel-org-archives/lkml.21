Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768795;
	b=XVUdZuiFSQjykIb5xvAuUSzWdF8opDRkdr9WJgxdpizeSSLgfNakIo8+28xqc2OOMvhJ
	 31M2vaKhpihLwFFwCbjYm98ALtllzEG8Oz1W1IpvK53yUPX7leK8PvOBh846RXNMitGhk
	 K0w7czH9dn2q7P6MZq3ADvjYrJCG7hjWEEgB088bncxFXVxmQqJpwcbBm3z9nVw9+0mDa
	 Y9wSdmSNLZQThKt1u/JwIK5sqQscuvlTmwSGUq/HbRuMskz1iznH5ptnbUgyszk/PzP4j
	 kmnNTLZQGb+VD40zpTjNIRhGIRe+r7d98Fg6F8rPist27NQSdB1xxYk99LvhhNuON1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768795;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=pzbkB3tQQjVaX+LlV/YrdRPnAkeGmTMR65niKt5vUn0=;
	b=v86UEDmRm9DROH+dfgfdRala6XGtgsgyKZLkbdEwgon77NCRLrjFs/bbNHcalJPAbj/b
	 lzNSe6cDH/uaavIcWaIDzxDIcvlmzI1TdNvnZB0uU7GE8VyVI0uYqYxjPNOdx9FUV5O1A
	 J3SbkCPAFy7CasuSJrpxTHpD8zILdAOTfLydx23MduMmt4Rp4Q1pVheVAJtPwQfPc3haA
	 0+Xvs6Rt4qbMCIpngBCTnCKycX/CmbrWPHGmNSA+810GRGRfQtSMK5tbiLegfL9lPHl3y
	 t678x7Hbu+1f0pLlwlDa3J1UQNttS9IJZC9p4nl28bV98q7fGXZpajZt2jhllTngbnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y0hkpydf;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA79606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y0hkpydf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A00DD1A1993;
	Tue,  8 Dec 2026 22:26:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64D5D60259;
	Tue,  8 Dec 2026 22:26:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C05C811ED0183;
	Tue, 08 Dec 2026 23:26:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796768788; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzbkB3tQQjVaX+LlV/YrdRPnAkeGmTMR65niKt5vUn0=;
	b=Y0hkpydf6aJQWD8vaMQsTaY10p9vctTKr0Krap68lgzaJlnlR+NOEmHIx6ONpvhs8DeSla
	ExwLANrLQ7JISgQXjIBEFkBrOT1LVRvs+q6ILPojWgPi+dnlyhRvtQxRY5MqJeqVHFX/Uf
	pl4gJNdvjednjczdkhwH4N+2WlFhDCM8uei50ElzlEa3UkQ+J0ObrUWrrDpOooGpu+UuEi
	baGJ2nnzY45TV9ZSBGRDuYGmjV3bhvzazvD0Egp+fYLsRjYGK+sEu2tsvla9swWnARvQkk
	Wwjted+pEkWleXK25nhysL/EJqPmjsqHezaeBt/ndTkBJmX1pqJvm/alCCr6gg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:50 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:26:25 +0100
Message-ID: <87o6av5rzi.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 06/12/2026 at 02:58:50 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> A MEMREAD can return the same spare bytes twice if a chunk reads past
> its last data page

I don't think so. I'm sorry, I'm not gonna bother reading the rest. If
that happens, then the fix should be to prevent it.

Miqu=C3=A8l
