Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749953;
	b=gdk6S3NrCoXOYKJOAnYxpiM4GEzwpbldm5eleTmsMavuKyg2jpSKqPqLFjoBm1MRJDMl
	 2xMSeEBHPlnI1lEgKNG9nGJ5xZtIKLV2QJS9YJ1RdsD69d+ab3Elsjk5aX+NIiT4YZzvP
	 7y81WWpYIOxW/1eKRwH0XvA5N4GBYL2mc+OBBglNNYoT4LviwTMT9ohG1CGH40Pkuhd3q
	 yt60apZ7zOP8A5AYTU7MAh20zi5PSxLGIfRYJ32tcIR6g8QB7mGLAX3gYr3QlGDpdpbe2
	 WrB5qNMyXt7okftlb6ihC/RWe1BnEmXdnVYqqW3aWYeNY4p1F1PqyD03fe0b4AWKpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749953;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nnYuS9kRXYa4p++gLVnkmVkGN5uNK+3zufwNrG4+vx8=;
	b=wws/7PcKEj0x/jR2Ff323Oo4WRLPwGoqcLuaxbWZlmhhBdy3tiXqQKgtcCdv1TfRc6+S
	 1ANNWSHA3xE83szGp1ii4n7xSUs9y2HWt69p6XmRnV32E4Et7oAClGsUNRk5TB4cNVkGZ
	 BHzXbVrshJY005u079vJ/B5sKSv4vUPxznb0rAFrqABXdTscHHRCuEfwjFx5a3b0oW1jC
	 EKHcuLZiHk5nxiHAJG189oZV4SyHt5XTjC6C3lapWeMU0OmhCEU3pjugVnXh4lzSiVyZF
	 6BKQzZkiJ2Csj7jJccxHO5wO/cyqFaV3B+2U+U2G2py+4KdSZI/rr76Lc7bZsKLgYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=i86KabUg;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B40606A32F;
	Tue,  8 Dec 2026 17:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B40606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=i86KabUg
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id F0DCD40E0279;
	Tue,  8 Dec 2026 17:12:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id DWNM4t8HtY7V; Tue,  8 Dec 2026 17:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796749947; bh=nnYuS9kRXYa4p++gLVnkmVkGN5uNK+3zufwNrG4+vx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=i86KabUgPiSBFTYzEqZ+sZVUjARrhG7RVRrPDvTOxEisxm9Nck5zsoEnrTK6dNgAy
	 j0xB4Njk0GIhGaNI49Hn9jOEm7xv47S7Ol5woOPTm70ga/45L5IkbUwb/Wcvlf3JN8
	 xHnDfqpP+ogUl0GwBPRYDt6JEZ7GAvvO4ZYWGaC9bDdBdLTHHZINeWgJG2V7VU58z3
	 J8HIFQG6SXgXItWRo3nOoPzUqZrwMJaUqfZ2pRV3mXt822NgHVWeVazGnnFNiC+561
	 Ilt8ltBZXe/FduYvqu3cQEKVy3exYDG/XTO1ZwmEwC0o4tCm5c9SKuTZixYrjupWV+
	 mbxJeiqMpgLhAET/uVeQT9X52NTgCd8a333+TQp8x4f/LVsht6FAHkH3u8r3uRcjqJ
	 jPCEw6U3IJ+fBawX64HOGJYEZzLLf40vkjhwUysdBD4bDzRKww3zk7efRBsvXbEiCT
	 Z8n9/5uOcF/UoDv1fBL8WWsfiL1Q7LUNZJ3Gv/4h+G48/RlhSVak/p3InUAhhCBl5l
	 zqwGaQtn66h0IAH2OZIIBXXHhUB7sDgrZb93WJ4v+YmT1woTaTR2YrsYKLnsDE0WQJ
	 PJ8VP58h5Az1cc8ilDjcG8XAMt5SLseRBG8uDH60HskrBX9NXcvbCQE5rkzgh56tOx
	 CNLoaIbM97x8jqzmQ/382C4s=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2DD3640E0277;
	Tue,  8 Dec 2026 17:12:17 +0000 (UTC)
Date: Tue, 8 Dec 2026 09:12:14 -0800
From: Borislav Petkov <bp@alien8.de>
To: Zak Brighton Knight <zakbrightonknight@gmail.com>
Cc: Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/mce/amd: Don't poll unpopulated SMCA banks
Message-ID: <20261208171104.GCaxg6KFLUHay4JvCf@fat_crate.local>
References: <20261117003700.4155635-1-zakbrightonknight@gmail.com>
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
In-Reply-To: <20261117003700.4155635-1-zakbrightonknight@gmail.com>

On Tue, Nov 17, 2026 at 12:37:00AM +0000, Zak Brighton Knight wrote:
> By default, the MCE init code will attempt to set MCi_CTL for all MCA
> banks on a CPU. This includes unused MCA banks which are read-as-zero
> (RAZ) and writes-ignored (WI). The init code will check for this by
> reading back the MCi_CTL register. If no bits are set, then the bank is
> marked as "not initialized".
> 
> However, "not initialized" only affects the MCE sysfs interface and
> later writes to MCi_CTL. The bank's "ctl" value is still set, and this
> is checked in the MCE polling functions.

Except that this starts as a generic MCA issue where I would think that
everyone needs a fix.

> Normally this is benign, since an unused bank would return '0' for
> MCi_STATUS. But in some cases, the MCi_STATUS register will have a value
> with the "Valid" bit set. And this results in logging bogus errors.
> They're determined to be bogus based on the combination of status bits
> set. Also, they are logged from MCA banks that have an MCA_IPID value of
> '0', i.e. reserved/unused.
> 
> Clear a bank's "ctl" value during SMCA init for unused banks. This will
> save an unnecessary MSR read during normal operation, and it will avoid
> logging bogus error values that may be present on some systems.

But then it turns into an AMD-specific treatise due to the SMCA thing and MSRs
which it defines, which is AMD only. And then I'm left confused - confusion
which will be cleared only after looking at the actual diff...

>  arch/x86/kernel/cpu/mce/amd.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/mce/amd.c b/arch/x86/kernel/cpu/mce/amd.c
> index 1cc20b855b7e..9e6fe5798181 100644
> --- a/arch/x86/kernel/cpu/mce/amd.c
> +++ b/arch/x86/kernel/cpu/mce/amd.c
> @@ -345,6 +345,10 @@ static void smca_configure(unsigned int bank, unsigned int cpu)
>  	hwid_mcatype = HWID_MCATYPE(val.h & MCI_IPID_HWID,
>  				    (val.h & MCI_IPID_MCATYPE) >> 16);
>  
> +	/* Skip init for unused banks */
> +	if (!hwid_mcatype)
> +		this_cpu_ptr(mce_banks_array)[bank].ctl = 0;
> +
>  	for (i = 0; i < ARRAY_SIZE(smca_hwid_mcatypes); i++) {
>  		s_hwid = &smca_hwid_mcatypes[i];
>  

... and it clearly shows that it is an AMD-specific issue.

So your commit message needs to be made AMD-specific.

Some of the blurb which explains your observations on the machine would be
good too.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
