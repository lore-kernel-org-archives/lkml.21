Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867422;
	b=PEP8GzuADF7GdyOJRn33J3euYDvvabWRby32bmvVVmqG58aaqNSvvTBO0/eXLu6LfPgz
	 jiFV/IOc3qoIrxJar/boNABRJrqD6sC9fz7Ig8PsbBiulZid5IJVWiz/OnwkMLDOdeGid
	 smU76ffkRxuPYm5BtLwo9qWg03lL2g3FxHhNX6ehk1i3tCrg9OynyIbJ8xmOx91giNSQk
	 uXIzAhEEVAhsGyeZwnlXQH5fF42ZppUwCwqMKIY5J6c/NjI+fIVComyn3EQYQQLduCB1p
	 NkemqtLCKOLRtXwuBoMoHWx0ibj0Xn5/IFIHW/XTGWDMN2i2MDH28jOe/YPXPo1KCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867422;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=igwkcZyxUepGnjdv5P6hpy4+rZ7CVhnS7guqoBOJruA=;
	b=xb/L22U3dfioaIA9jMyWFwG7fAMvcGnyCtTMRrvIDnuUeuqlpeE2pE3iQcqscsEK7a4f
	 5Sl8vzxeIaYlPR+DlIyUfk5Va2uVEk64IBiOrEvSoRRXIFwMjNVGyWvycAF9eRspAam2i
	 g9wHOZ61UAFj+MmFO0F9BvKfmIRokpKDk+nMUZM5DcsprPmaKq43ydkSXIP9T0lC2Zcv6
	 OS3c8su1ph8djg7AMOAJZljCkPw3erSSDvjI4S2soRfkXdTCJcdgY6p/p1xyy24iEPyod
	 E3UhMXH1bMQ5uhyo6TYb9S6e4nrU2taLielVmSyW+EQOp0p+6QB9pYk0tU6YMDjqetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="bmmRb4o/";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02630606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02630606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bmmRb4o/
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1419140E0277;
	Thu, 10 Dec 2026 01:50:20 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id VAheggJAjXq6; Thu, 10 Dec 2026 01:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796867417; bh=igwkcZyxUepGnjdv5P6hpy4+rZ7CVhnS7guqoBOJruA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bmmRb4o/m2kqVj+vol0pkgE65Wp6cOg5JSRASctBaXSrCoMQwydmuiPV9cB8qUbnk
	 15JHYvk9I4eqDN9dWkt61S0nBYfsAn/jr4+ub6r6LEdTpQdCl9wK7ebiCXbB3/7o/8
	 BJCy/Gs/i2TzRnizC02Mi2nekl9oFnIxhcjEtu2822ANIMRxdHmqtaYtzo6aaYG9x4
	 dd6s2u3/kPhCrgLCwDzyv7u78TNtYXjcnfLg+g+hpjj5DdDBwj7efpc4wF3riKBKJs
	 R8ecRLO8YQPzgDy+iwXvOwAxp/bllIGUdJyxpv4+S6sCxBhCE3lC8CDyeasXUbWVn0
	 ZyfNoXBE56xHr4ZxdG0X3/WpPLg+0u7FwPOB35mLbQyGaN7zP0NxZBym8CQRvqDd2k
	 R4CO0y4GYse/YfXrP4jACuGCcW1RXSnSkXmcde2udZ1lOJuUxY8EbGJX43/Sd11cDW
	 d1SGE92Tilr3UK/yF8vNzocegjSjC0Q57E0+zjj9WfWoPfAqLzR3bpUFYQbNim1WbP
	 PIeNemwfKmMkpCwnlqoIsqg/E5/kXtrRM6pvczZgoU6ITVLrJv4ct/5/cEH8TYVfDt
	 DYftvg4D1osp1j5QG7lN3aEnqnMD0WgBf/dZzisF+c0MNaMmGYDsurYZPpA25xTelx
	 L15D/mNYUV+qDJZAhhpc3i3Y=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6825C40E0222;
	Thu, 10 Dec 2026 01:50:08 +0000 (UTC)
Date: Wed, 9 Dec 2026 17:50:05 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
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
In-Reply-To: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>

On Tue, Dec 01, 2026 at 11:06:40AM -0800, Paul E. McKenney wrote:
> +	if (toolong_nmi_panic && duration >= toolong_nmi_panic)
> +		nmi_panic(regs, "Panic per toolong_nmi_panic");

I still don't like the aspect of specifying an exact number of msecs: every
box and perhaps every NMI handler run executes a different set of
callbacks/handlers and each handler can technically take different duration
each time it is called depending on how much work it needs to do and yadda
yadda...

So how about we try to be a little bit slicker here: we do record the max
duration of each handler.

Now we can say: if that handler took excessively longer to execute - duration
which is not normal anymore - say, perhaps, if the current duration is 10
times higher then the maximum duration for that handler, then we panic?

The idea being, yeah, so this NMI handler runs for X msecs max. So if it ran
10 times more - 10X - then something is completely out of the ordinary, it
went off into the weeds and we can safely panic because it is not coming back.

Hmmm?

I.e., my angle is: do a scheme which would work for most machines
automagically. You don't even need to configure it from the outside.

How's that for a fun game?

:-P

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
