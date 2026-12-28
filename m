Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467960;
	b=rFH/ZrJhKrLvYikWsiGgcIj7y2jA0MPgluXWthSViHvg3tjD38iWuJY9ZetWkZ3gQWH7
	 p808HCvIn3EJ88LiwhgI9PtMiu44sHyEWokqCLqzTbXZ9FVuPxTUETTPUzJDu/PllSK7h
	 3ERzUnO13AGEMhHOg72UAJp4UrvYnKc+6yWEJS7c7Gbg7WNSllY0tMYqb8e7HOOEJdHNI
	 JuqacPhIO35CGlEq4DpzNHZCLmvMOF8wIM4RQm8XLkuRBZZuj6RprzOsHBs0l8RZctg8q
	 TN1zwX6WKkgDuQs5Jd0Vmh8itkT2HVZyp32oZRxtxgGGx5x4SZ2jOUPC9RxnYB3RHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467960;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=BbH88uPvfvfmYcEYgsWw99e280PbO9SX9Brv1mIXJbE=;
	b=OFLxLSwsZqMZ+Gc7Y98wk6CCfuI7XU3kIjToeFTtMeUQzHpuvAyz7cNT503FZ8ogcoSX
	 E+/Pm+6ZLLZX+W9GP9DD08x/rcNM+PAF4R0Z+zsxF8SUrrQhiOxBjI0a+s4S4MKXeKsvB
	 SjLn0ye29jfREbnxB9zrgxj4aHOkzW3nYejB1JxaIHni9jwMgGDBC9OtYaJ3UNpiInWss
	 aIhaGbHKmYccahCr+XGGeVR2vncI6kN4auJ92C/BbOrg2AN5aiaURp89gGqOQ9EgGVnYQ
	 Et7eHYpig5g3jCw9Q5H+rOPQxgoZ8f/m53NII7aua6eXQWfr/Z7x9nASST60hodElYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CSP3sku6;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18D3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=CSP3sku6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=BbH88uPvfvfmYcEYgsWw99e280PbO9SX9Brv1mIXJbE=;
	t=1798467958; x=1799677558; b=CSP3sku6035Ou+LKzajZgQyXvBDXavOWphrTcaHunX+lnam
	gq9O8EXccSBTc8B0xo5ECfMQZOp4IMhaGtXtDpVHeEVifrfDFCz4tQjeFMVH+N28oQBjgSMSza0Pw
	YkjbiBE2vHFATASIk7yAt6AIrKxSCQIsjgNpJQKVJB4H70lu8W0sn/25cm0NdcBJ2nFYzH7SHLsay
	F7ZzpfIkYM9GGI7P25SxGWQ+DorG6rqJDwcBIsHmNQlFh78pwGhP9PYdVKUKH4R5yV9vwuiIqbtx7
	J+wMMRMoTp6KRttsx9DqJrZIveECm9ePD+AVeHKxp+/n19iL7L4aX3iMkkkW2M2g==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiBfe-0000000CC9s-2Z5Z;
	Mon, 28 Dec 2026 15:25:55 +0100
Message-ID: <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
From: Johannes Berg <johannes@sipsolutions.net>
To: Thomas =?ISO-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 15:25:53 +0100
In-Reply-To: <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
	 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
	 <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Mon, 2026-12-28 at 15:05 +0100, Thomas Wei=C3=9Fschuh wrote:
>=20
> > +++ b/arch/um/include/asm/common.lds.S
> > @@ -11,6 +11,8 @@
> > =20
> >    RO_DATA(4096)
> > =20
> > +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
>=20
> For me this bit has the reverse effect of what the commit message promise=
s.
> String constants end up in this section, not in RO_DATA() above anymore.
> So they are outside of __start_rodata/__end_rodata.
> Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
> breaks things like kfree_const().

Strange. So before it wasn't even considered _kernel_ for me, maybe it's
just two separate issues? IOW, would you have noticed at all if it was
not considered kernel? But given that it's is_kernel_rodata() it seems
you should have noticed?

johannes
