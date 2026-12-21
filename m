Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853708;
	b=UM4Tz3i/3jciZ3lFuuUF3zhXye8T+phraMgouA7unHH/bZGwWesZDbQWVAkvNQEQHOZ4
	 JgFHkHPWlVCjhDp+mttoEyr21Hi5NLqpAD8GSHdjV+Z0lo/N1BiALgg3AewDWTWgxtR9a
	 IY3haarPlwmVTtaJUai8q5VsxOuspryA951d7fwqWmnTMTdVRB+0y+SuJyHHgB3aMjwrk
	 dGQg6UcUDiFvp6+AC3YSwiNI1ptcy9F/IntX1/f10eXHe/GuRuR5aIYyTp2LWUOFknxE0
	 iOUC3+zdDXLtiwkKO55qEDReYBMNUTS9BI8nQh+Q2O9yIrIViHARjdRdAWw6ieXlosg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853708;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=tTCzdsgLxnTD/6xY9HwCsvz+l5CpzFXtvvHptriyXFJyyt7ILMyBs7pOD+dbquqRxRWG
	 r2HZhNSCXumFXbZXxFqMjvVH+zPIwTnkGsGuP2ZgH+ycDQnTYrGOpjgltTMQBZ3j4hbNG
	 fjSGJUJuHOrChHEUtv2CQuGP6DJZPnO/wRlRsQXZpYdIxCFOqtV1NilLqStU7FZHFt9rm
	 OXajz8MTJ22Ncq22ygvTXOKBFrFx/Xq47+Y+M2lsX0vO3QhHqHLS3GZ0Y5JqLi/xxk8GL
	 j1SoK3Dl+l7TbnJhrdIYxva4GkoIHPi/sXovBXRkxCemxVOFqsLVTfHXo+F9MU97tqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="FiMUiDy/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gbF6+B4j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A7B606A332;
	Mon, 21 Dec 2026 11:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A7B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FiMUiDy/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gbF6+B4j
Date: Mon, 21 Dec 2026 12:48:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797853706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=FiMUiDy/GOOFcqk9cwu9L1GxCk3RCNMXmtDTYYqPxfcx1oujD2FDpHnODUznbyqkJnCPOv
	O2gFba1BizU0RWaD9fZy/yjIqbgnz5AmZOeSlaVHohJ2VY0dljCnWrb6J1qy8whdpXc9Do
	I7ZM5A3YM380WIht2DHkvLjyOwgTDLeabtCQPn7AVWJbFLmwxO2J//lk4weGpMdS6QAYDa
	fNRG/Kzbis4+tNkRBgGZx/YwZuz41OsKxVK3nsLQMEaV0tfmS7lkjCodRSARmc9Zerd1Np
	CVprTqqe2mLKYAkHBy9l5qJbktb2bhy8O4KTk211/kaEHGNPQD4O2U05PljOpg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797853706;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rfg4941hbP6Ir5+KoW99Z2C9rXlfzwps69MPDbtObjQ=;
	b=gbF6+B4jbejJO/kxKhj5TUZG/IvL87UOhgLQtU4IQ+LcgCtlg6pGcBWF4P8o/XtJaC/njA
	DNUKBeN3UDI47ODQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: "Ahmed S. Darwish" <darwi@linutronix.de>, corbet@lwn.net
Cc: frederic@kernel.org, john.ogness@linutronix.de, clrkwllms@kernel.org,
	rostedt@goodmis.org, Zixin Wang <w1355457260@gmail.com>,
	corbet@lwn.net, wagi@monom.org, atomlin@atomlin.com,
	linux-doc@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] Documentation: real-time: Add runtime tuning guide
Message-ID: <20261221114824.brPnhKYD@linutronix.de>
References: <20261201092418.804018-1-w1355457260@gmail.com>
 <axbrtasNDcyFrK6G@lx-t490>
 <aykQx6J7LONT-M67@lx-t490>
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
In-Reply-To: <aykQx6J7LONT-M67@lx-t490>

On 2026-12-21 12:43:03 [+0100], Ahmed S. Darwish wrote:
> For the people at "To:", will this be merged somewhere?
> 
> I have some patches I'd like to submit on top.

There were no complains from Frederic, I would hope that Jonathan will
pick it up.

> Thanks!
> Ahmed

Sebastian
