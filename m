Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024619;
	b=5P2Wka0LMBCvujyz40QNQ8fsnl0avzf5CiuRhJqIZDoXV5nDC4vWn27Hrm3jFdNwCx+V
	 F2cSN9beZA7x7MqkfEB+WPS6gCsPoEWyN9DtyRcj4c+OGVJiXCqL3MSYhvi+ufa9Ht4Ng
	 uF5knE81MmMNM3QYfsWUFYbxXjfe7EEH6VUEHhVxNC82bupBv/qxcnT7Bl8xjIo8hcqLz
	 UTGuOCls7v+IMGvMtxslzkHH1uozGm8SYJhwK2Kk5+7du98Pn60qLOr7tRIdu2OUd5vRi
	 jzdujyhV3VB2zUee7pDez7YCU4x2ZohQIbBiWZt8K8zI7F78FJZi1q7aAEsj7svOK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024619;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T8SiAQ05/s4qYko/4dpLEd4OEobpKnMxBBiowUBd4Lk=;
	b=SKywsWFTmxDyFR+LJR4ENvT4W+KQ+mU5UoS810i4px6jNvgo8WHzH/d/d7xZPLZdXvOn
	 RaOuV8V+wZE31WJGbtHNAahP+bVn4UxEDA25LNPrkhc5wjHOq0SyIZq6drdPKo3d0kVnh
	 ewtgHFsnkVYs20h6PoOsXB43QwTbWs1Rz79R+MeKyJ+33OavZpmRY3hn9rUuyRc46zs/6
	 S13OjyH8mBzvAasHXFBn6u0YkOAP8e9BU5BE/wXsAF0Pn2uFJfFeKPiWD82X0D4Ig9/eG
	 6g+dmr/GVlDhbkRL7DFlYFlolYuGJaueXe3grVu8dQgbFqOynemYBJpE18B3uWUjP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=VJHez5Da;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65816606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65816606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=VJHez5Da
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 83A4140E01B5;
	Fri, 11 Dec 2026 21:30:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id u1UZqJ97sIUP; Fri, 11 Dec 2026 21:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797024614; bh=T8SiAQ05/s4qYko/4dpLEd4OEobpKnMxBBiowUBd4Lk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VJHez5DauDwee4OgmmPHZM3zS/NdBsRukCkh5EQzME/558onk2cUtX68zGb1tv1PX
	 CnmqtQWK9FCHcJyMxub6cFOuk9TCA+8J452ix1DWcytBeZvHNbQb8pQRveMZIGVJaj
	 xkyi0oB4p2pjLbQHViSJVXzipP9SXNWGW5evwqMAxaqhRk3Zl/UUdojOz5BOYRnF3E
	 DotoXScjqDwZP5o6LmR6gKwCWfQDktSxeQWW2bRspM7Tyj5ZdUOT5nhMTUg58KVNeI
	 rcoWdj1pwtchXpPf8oP9ah2Kf+wISDkzju6TUmZw6uiX1OKUF++rKZUiB+vUHvB/nE
	 Vx+UIlimte/aWs4Buqi1AHaggYq065ucGHoUhPIbhuZxj6DXMFyF0EysHpkVXNrAvg
	 BprJJH6yTjn0ylxIREMSSxjAsV+w9ZcmJ9ep7fOupPPGP51wmS6Db8OIoMzUzfihzz
	 o18BdjLiOrdPCMuK4f07N1FBbeJFcX8nr9UdOdRs79iu2SXlHljme6pL0UM+5eUgfA
	 xp8gxPz7ZD0JKdvxYuGole0w0W4nUDqtPxMZEg6GC0+GMWsnbar4XdYNVn5Hg8cFmQ
	 s4wqhogXwZMGaleZJgN2Yymg5I1gmjXazUyyd214Q3aEVEA2LUtcGbkIDyqLgkT3f2
	 ZuchB3ArrzDnkT4wBPqLXc98=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 1029040E0225; Fri, 11 Dec 2026 21:30:14 +0000 (UTC)
Date: Fri, 11 Dec 2026 21:30:13 +0000
From: Borislav Petkov <bp@alien8.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <20261211213013.GCaxxrZRRza8QUy520@fat_crate.local>
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
 <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
 <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>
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
In-Reply-To: <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>

On Thu, Dec 10, 2026 at 09:18:32PM -0800, Paul E. McKenney wrote:
> Yes, you are right.  The *NMI* handlers were just fine.  The reason
> that they were running so long is that they were in turn interrupted by
> completely insane long-running firmware handlers.  :-(

Lemme guess: RAS...

If this is on AMD machines, I really wanna know. You can send me private mail
with stuff.

> And that is what we needed to debug, those firmware handlers.  Catching
> them shortly after the enclosing NMI handler completed did allow people
> to do that debugging.

Catching them by panicking the machine because there'll be enough breadcrumbs
in dmesg/kdump?

> I would love firmware handers to not run for even milliseconds, to say
> nothing of tens of seconds!  But here we are.

Yap. Ain't never gonna happen because of how people think about this whole
crap. We'll talk over beers.

> Again, the abysmal handler is *not* an NMI handler, but rather a
> firmware interrupt interrupting that NMI handler.  The NMI handlers
> themselves were way sub-millisecond.

WTF?!? The firmware manages somehow - SMM or whatever - to interrupt the NMI
handler but to the OS, the runtime is accounted to the NMI handler because it
all happens underneath, or am I completely off here?

> From where are you proposing getting the value for max_duration?

I realize that dynamically figuring out some max duration won't fly in all
scenarios.

> Me, I would use a larger number than 10, and spitball max_duration at a
> few tens of milliseconds.  Which gets me to the cutoff in the tens of
> seconds.

Sure, let's make it static. Something insane like, NMI above 10 seconds means
panic.

> I could replace the kernel boot parameter with a hard-coded five seconds,
> if that would be better.  It is some orders of magnitude longer than
> the longest legitimate NMI handler execution that I have personally seen.

That's what I am thinking too.

> I am back at offering the current patch, but with the cutoff in seconds,
> specified as a boot parameter, defaulting to zero which means "disabled".

Are you really in love with that boot param or can we drop it?

Thx.
