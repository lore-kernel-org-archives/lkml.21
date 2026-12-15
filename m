Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355384;
	b=Y54SDmP/Q2xngSN6wOZjUPg6Ois2nN4gG6XLymDvrsNeurH51iRVSjwbtv3Vx4pUgA1c
	 FnQs9U4Cfu9Zdme5iIzrP0OttWYZHAZ/1s94E/srPZ6sU1Jecjuje2gwyIqWmKuqqz3+o
	 RJ1r1mH3PAiV7JVuGkl3Cc2fC71TdWZKTS9xF5gYg8vQsewt4StruPc+H2hUgIySbpFV0
	 5hPxGyAvlN96bCfWsafLGSeue70j/KjmY/Gjq1pey6yisEr8ogNB3Sm68MQrfSu3lzVmV
	 e0uJ//1WXTPZmP9nuKFVcykiHy9IrCufdYqrSaX7tWjymqeE87MysHR3f0KwGJwTgsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355384;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zeV94eBLUCY00kHVeWI76nBMw4wbqmLgfcJz610pI4E=;
	b=TLt9L0JqaAK8uyfpCrXgtkDgmEJdqlge2A+EbkZHv530x3109KgA6xAN7UuZo0Q1QKd6
	 wk9k33hB/sA/f2fgAuf2nAFxS9pLV/iqthhWNb+f384JwrDAt+JoJNsc0l7TpamJugegQ
	 XDrVp4WqMrpLufW44B8pf+rZVnur2rkuFqO1M4DHVUlWTkmL6v2IynFdnvFAyhWi81HDJ
	 9EbGmB/pMsmnHbyLWBWYSb+Qzx1n8iWHMI26h+bCs4JoapCcqr+KtLSWZ11VgvGfiYTBs
	 tsZozdvyO/qZEIYjSgsdlz4BRc/bt4CfvqX3QTrJiwGD0QIGZ1bKqAhJM2Cr2bzjZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hDVVoUT2;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8E6606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=hDVVoUT2
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id D2B5D40E026B;
	Tue, 15 Dec 2026 17:22:54 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id H5k3JUSYHOwv; Tue, 15 Dec 2026 17:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797355371; bh=zeV94eBLUCY00kHVeWI76nBMw4wbqmLgfcJz610pI4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hDVVoUT2CxVOrljI4ruotjSeLGegcG7LxaEd/umJVscIFysqgQ2NDubL0FCpKuUJ9
	 dSHWGUhsqNGmjvYHhvBIxzp6ePZcFDE7up5qzqzpN6kICVjI1SsDP0Z1BKdBDtNOib
	 XwplBjVIB+rbZHvH7gAPTTcf5RWhaJujWXWuucMYC+Sd2/pKEZs+Shni1ibPdyCCeu
	 woABtWBLcgAV4TBdswPfeJYtwYT1mt2TX7D3hV47ugFStPUVQvZvY9znrlLx7FFHLG
	 r/kIBCid25n5M3C85icw7riBYXDrdyFRDCWde2TTeKyTQMY5OHCld3zsdRyzm450pp
	 Ia1HfKUQ2qCNiT43heD9pb3UqyRx86KJOs6mSTh4GSYk2X4pWJjfWkLcr51peCcKEs
	 XRfbhPFbq36rJJlXmS33r+7mB5f0gT0TegqpomM5V+Hf9a96Li1vkAf5xsUqoPRbF4
	 pGJ96PXHW7xeuCMzYg9dQo1/HnC1q8+wtP5M36FKXmwLsfKZ9QefhnIqsod5hbGuoG
	 cj7vCBBikN2PHNrqnLIoNBDbdQPReiuamimdY9EO2rQYi1Ks+gOppZu9EmXmESEaQz
	 4CYQQYOr1ZUHepW/1kzc/teJbtnZ4E+javmQf4W4/Hi+1AEOZPryjZRohMz2t16H08
	 sWNUs6DLSeopVXqqdZBEXnJU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id BB33640E0222;
	Tue, 15 Dec 2026 17:22:42 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:22:39 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] x86/nmi: Enable panic() when NMI handler runs too long
Message-ID: <20261215172239.GBayF3X4N_D-2d8UmH@fat_crate.local>
References: <12a8439a-c11c-4f18-82b0-f154914c8151@paulmck-laptop>
 <20261210015005.GFaxoFTeSfNEHX_YDb@fat_crate.local>
 <9d803ea9-e251-4af5-88df-251d88493aa5@paulmck-laptop>
 <20261211023816.GEaxtiGMTH0ij_CzXN@fat_crate.local>
 <c0995921-0f1f-466c-a163-3959eed8a978@paulmck-laptop>
 <20261211213013.GCaxxrZRRza8QUy520@fat_crate.local>
 <8dbd0eb3-8e51-4097-979d-52039a4ce10f@paulmck-laptop>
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
In-Reply-To: <8dbd0eb3-8e51-4097-979d-52039a4ce10f@paulmck-laptop>

On Fri, Dec 11, 2026 at 02:18:28PM -0800, Paul E. McKenney wrote:
> Yes, plus correlations.  If we have (say) 1000 systems, and we are getting
> too-long NMI handlers on at least one of those systems every day, then
> after a few days, we can look and see if there is a pattern vs. revisions
> of whatever hardware, firmware, or software components those systems have.
> That can give us a clue that we might be able to dig into dmesg/kdump for.

At scale, statistical debugging. :-P

> Fair enough, and I am buying.  The full-house remodel should be done in
> a few months, at which point I can resume travel.

Niiice.

> I cannot say I love that boot parameter, but I am forced into a love-hate
> relationship with it.  On the hate side, someone somewhere is going to
> set it too low and report a non-bug.  Maybe we require that it be either
> zero (to disable) or at least 100 (milliseconds)?  On the love side, here
> at Meta we can push a kernel boot parameter change out to 1,000 systems
> (to say nothing of 100,000 of them) *way* faster than we can ship new
> kernels to them.  Of course, making this setting available via sysfs would
> allow even faster changes, but I am not that brave.  Not yet, anyway.
> 
> Also on the love side, the too-long NMI handlers can trigger other stall
> warnings and have the not-too-long NMI handlers can have different
> values of max_duration.  The ability to tune the cutoff allows us to
> trade off false positives on the one hand against confusion from the
> other stall-warning mechanisms (CSD lock, RCU, lockup, ...) on the other.
> 
> Thoughts?

Well, 10 seconds duration is too long no matter from which way you look at it.

then, when you give users a parameter and you already limit it from the getgo
because they should not set it below a certain threshold, it already tells me
that parameter is not that useful.

And it sounds to me like outside of Meta it will have almost no use.

And this parameter is for some stupid BIOS bug which probably will happen
again only in 10 years time or so but what do I know.

So I still don't see the usefulness for the broad audience...

Hmm.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
