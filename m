Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403622;
	b=t9JUvFrdp79Tit+Yw+xI2WXBWElvedcvYH85+SRSOVFuPEA8zigW1XAc5xhxcmg1xpgY
	 SlOGVa7m75qmeBV/HjIGrKKrQ0366GlGqMd9+642ob8/S1QTNPZoLplUeWOGz1QWN82zK
	 A3D2CL7pkBIq5D+5yg1U0z+88OcyU5wdj4P9jWe7JDYYTnYrwS3HoHcowiBk3OmCc6epz
	 0Q5BcrHi6JUrBjIikZJEVBOiSB7mEOabbKGJOLVDLrUJpofJ0SwFP9c/AR5N/5n0DIr25
	 Njgf/53d6EEBT1orFWtwnWUizIhGM/ZZgYzoIiOVcGDU2TGxTGEWKGLGybc7qk7d5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403622;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FTkY7NoclNNCWnqyCel56qqmZS6zEqVXgB3xmteaJh0=;
	b=FVkeF5BH2vkJJEFRNHaoRlukMwaCdSygVrp9tByC0Gl4a5k8H4mGgnQU+6RIA8rmKRgh
	 s6+xNuIaudFiofTjWdTHfvMEfKug2HKCmSVRrlzp6gG8dqjToRz66utol4ORKJc+Yl5V5
	 uAYlbArAtZF1zod2nhgL2lCvxTNdf43nIR8Tu6nvE3tLykMjlHgYim/mbon51v33keja/
	 k6JKisBXNqL+OJsN3tFuUfqsWLWt4sAyuQyb5R8sigb9dKtiiAb5TPxEf98zCRGDuXylw
	 E05i1+nSWtxa7tBP5QvjGd9mR8sZlDvarOSkB4a9058Y8vtSY7VhypURKF94y0dozAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="YJ9/W5bj";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C44606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=YJ9/W5bj
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BAE0040E0276;
	Sun, 27 Dec 2026 20:33:39 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id WvXOe7nVeKD1; Sun, 27 Dec 2026 20:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798403616; bh=FTkY7NoclNNCWnqyCel56qqmZS6zEqVXgB3xmteaJh0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YJ9/W5bjyhjEnf3ZwjXv3oKzJoAPfsGr1ZRltXxD7PIhXDmI6lfPxXRHEybNN7Pl+
	 acPec8XJ9otAdmgTeYFcyqYmPTEE/hr4ObsCjZHEbr5BxgL7B8Kj9EvJ/mgL7tVlHR
	 vR7H+fCChU86bXMnenVFKDllLkAWWVF4RSw+h37+JaE+u/enBEh8GGS/cBFWarQScf
	 iwaWCKmEIkvhm4ZgF60/LbChSZjf1RkMP0E+NJcbOAh2Wm7h3KfVfA1dcrvRVLXkq3
	 3ThRmhJrGrV36YeAPBZPm8cQKQshau4HeE9/OHB0YXq8HOy5M3uqQIDmcRZe1m7t3F
	 oX8m/PVRw0lymrmnXKmoRlYC9XWNq6I2Nbz1e7eVFksw85cfaMxzDxrmcVPkx+mOum
	 VUnEyaXNHbnmImBwiphwL5GxQplXPhyAAZswwONh4BHpezq+C9ycw3v6Yme6wVScbe
	 EECWY+3wv+OrM+hcCPUD/rcWDOG5Aegn3gJvBVwWm2BWgvlUssnQKeL09QHl8taYGg
	 Xmv+ImINimWJkZjH5NnpVHXKplfi6U2aSzV2v3NIEIJDyY+vGsho/74bSvd5r0c2Tj
	 sego8iyD+roaEiN/ECFw6fdSjyNQTn+tyLHjnPIdLxNYQrO1h1DqU2Enz/3quZfXwj
	 nFaZhAPz2ThBbdJqitWSoPpQ=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E984F40E0256;
	Sun, 27 Dec 2026 20:33:30 +0000 (UTC)
Date: Sun, 27 Dec 2026 12:33:27 -0800
From: Borislav Petkov <bp@alien8.de>
To: Melody Wang <huibo.wang@amd.com>
Cc: x86@kernel.org, LKML <linux-kernel@vger.kernel.org>,
	Tom Lendacky <thomas.lendacky@amd.com>, ardb@kernel.org
Subject: Re: [PATCH v8 01/11] x86/sev: Add per-CPU CA runtime data and CA
 get/put helpers
Message-ID: <20261227203327.GAazF2F5G4JElAH4zP@fat_crate.local>
References: <cover.1798253969.git.huibo.wang@amd.com>
 <9d49d5431777841e750cc965d5e505191beefd15.1798253969.git.huibo.wang@amd.com>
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
In-Reply-To: <9d49d5431777841e750cc965d5e505191beefd15.1798253969.git.huibo.wang@amd.com>

On Sat, Dec 26, 2026 at 03:23:34AM +0000, Melody Wang wrote:
> SVSM calls pass their arguments through a Calling Area (CA). The CA is
> per-CPU, so a nested SVSM call on the same CPU clobbers the arguments of
> the call it interrupted. For that let me quote Sashiko:
> 
> If an NMI arrives after call->caa->call_pending = 1 is set (or between
> -EAGAIN retries) and the NMI handler raises an IPI or self-IPI, for
> example via:
> 
>  irq_work_queue()
>   -> arch_irq_work_raise()
>    -> __apic_send_IPI_self(IRQ_WORK_VECTOR)
>     -> svsm_apic_send_IPI_self()
>      -> svsm_apic_msr_write(APIC_SELF_IPI, vector)
>       -> svsm_perform_call_protocol()
> 
>  the nested call resues the same per-cpu svsm_caa and clears

"reuses"

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
