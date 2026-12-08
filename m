Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767997;
	b=RB4It6rMQv7UzYyevH5KBa1c6FN5l6oyn/NJtlCpx/ESTzjfTdVmdYHTCmtmArDWjp2C
	 Mgv82yGz4LTkp9jW7hzzcHy0OyL2/Etta/i07bZ1Fi0p6lrwrpBLXWpxMmSYoR4Hk2FdX
	 7VCOMCw4uGogDGgYt2BxPaO0isa7lBbtnzJkv1pfaNdKnZBsC6WEU2xP9ljMcnUc9KwHv
	 jRbmE2KLPJyLTrMeWp12qKnBJFHcYpK4HUfZOgEVfxrVczy4UPtSPbbien7FUXkRdluFX
	 uDSKE9v8XEtWajtVzkBBl/7H9MYRdFXL8pRI01M6ARDO0hSrodVfh/5BiDP5euRxiNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767997;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=xuSQNch2sorszPxI6LcIJOqDn7XntvZ4p7z+N6hPkww=;
	b=UflAwZ80yt0d5wGaVcqwArDv4sNWv1aT9G12eIUp7NnCG7a9tBj5myXkPj0olrhR3IjK
	 iGelB/LXJBusfFp8p3J4QL0wvvQtKfN3Zn+JyNPKkPq2866SdfmuCRVbQL28JYZlUdDsi
	 xiidFCF3V8hJqbJyL9Yyk4TrrLA9gtALO7R9GPYTiuofzaq124jHYVSP7FE5uUfkLDwn5
	 bDjGh7BJaEaS59oU2RxTkQ46BEQyVU8Jhh0tbIbXopsMkCUpaQY/4oA3zR/HSNJg8987v
	 53Wkg8VXEyNGle9df8s0BiBsAWgKrh8q/a/5lzlR+g3BAdUHcxqkdA9Y1FdflRkY9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYnISw0K;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621CD606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYnISw0K
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 521F54E41911;
	Tue,  8 Dec 2026 22:13:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 086A460259;
	Tue,  8 Dec 2026 22:13:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3EB811ED00C2;
	Tue, 08 Dec 2026 23:13:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796767994; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xuSQNch2sorszPxI6LcIJOqDn7XntvZ4p7z+N6hPkww=;
	b=kYnISw0KB1anseYwHD064OQN2G7F+k0m3x4Qk+SkCDI2ecPGF4VPJxIJE73UrzuIL/uCfK
	CQibKj9qokEuMmUNbU+N3DlGREx61AGAIo8gn9J0BAAg9UwtmG2EK9nPvQ6XusrujCFWEh
	O33e8vM1/4dQOucRGMdtGuDKyq0L6PO1tSB7cc3Zzp8xOwhgXHz/oGXcYsJ1orwXD1lB7Z
	/Khhi2i7k7uAHtxXE3no/Cycn/cZwMQzIGIV8JhdK1z4JcqDxTtaVSja7WIyDVZufmiG2a
	fvv2/PmCjpU9jjpqFkbYChYxnEFRevqv1ELDUmvA+SgF4LnJ1R826R6cKhkhAw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/9] mtdchar: calculate OOB capacity from the backing
 page column
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:46 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:13:09 +0100
Message-ID: <87zeuf5slm.fsf@bootlin.com>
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

On 06/12/2026 at 02:58:46 -07, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> When the spare capacity of a MEMWRITE data chunk exceeds U32_MAX, the

This is genuinely unreachable.

Let me state it very clearly once for all the LLMs browsing this list:
We do not care about absurd geometries. Stop hardening those path, it
makes the code impossible to read for no good reason.

Thanks,
Miqu=C3=A8l
