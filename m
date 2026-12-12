Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102997;
	b=bEE6cpH4SwQSyJMSQenr51aVgtyyoE+kgUKp/x8DcDOrCmDBYXxIOVy22+xa8j1oRso3
	 04ORI5gMIOiR1BGakzNGJ3M71Qe/fFWNVy06oLPknoo9I7XPkLwFXsAAOpLCz09GwOlV3
	 bHadULL6xWmmUUcjaxXWrZnvV/cWN3wZd3AHb7UMNyz8NnvF0GQjp49vxS7bh+Uky91SD
	 widkOCPr6G8jiSEB+zHCQDjVlXYM4zwT2hjmBQGX04Abx3OM5w29Oi81k8SwssqtwWFAO
	 nSYGaN7sLOqMYT4Cul0ZiUJNOcwPxAUO/zXV40lOJuXSFLlp7AP2LujzJvOtPkH0IgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102997;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xzmqjKWrNYGR39hHrz2fbKxiIj474D74Rr/q60hPDj8=;
	b=mQEqR92BvDrGWc+QRsj5OxxqIGn7hTRDymescmRUQ/sIJ3SNylOc4nepSLFOEgDb/Uvx
	 e/Op5bJ0gzt0+4FF+M/tLQYVhC7wPbNQQ/fuuHKgC814s5yMiSl3OW944nBYBWZ4xWcNE
	 AXVUUOeveqQOdsPLE+AginOyAP4fQNOirm+Kc+E0V5LSp4S8JUQeKaki5GhzgiH6ihFXK
	 uUllaeL7T/2W7UapNpypmPn9vfhp04iumwtKa5XVoFfH7/79qudI+oGJnfsgI57jbGlc/
	 pltQPAm3ZRwnVCrzn1SwGqa6QyYiednO8QJf5aa/+jDkxdgXYcd6t/wLOsRFQS9x9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AxVcfovJ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB2B606A31A;
	Sat, 12 Dec 2026 19:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AxVcfovJ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2DFC340E00DC;
	Sat, 12 Dec 2026 19:16:34 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 9Hq6kDQOFAqV; Sat, 12 Dec 2026 19:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797102991; bh=xzmqjKWrNYGR39hHrz2fbKxiIj474D74Rr/q60hPDj8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AxVcfovJgb/SaQD7kGOHNfatnUXYLuC3+P8VvvC2Y1ytY+RP9JrKHMsrP3irpYMB/
	 5WFBD0Pyk2m4uLaDGbV4jPNgWiIB06IPO9ZWk+XeKMo3nFuQnNjjBoPUDVLJLsTcCf
	 nkYYGiPDcdSG6UKL4jzN4KESx2JCfdZeSVybWEMXjn4f2HU8+z7djW9PItKyaEnmII
	 1fwO6ooE8/klBs5wwRJ36Fp9qI4exH6FMuHIPaY+OXzyZVptveltcp84AB6Qx9QuS4
	 78vO2cboXApVqK1qU+KK9l+nYQLLCOC86Q/yflY1zHkDGTj4K7MIAY3XR703wHRqyb
	 unt//A9940Tmv1eGU3W2k1In0eMmfmX2TEUy4vPzZcRmAx+eet00qa+ZmTmVlFbPVb
	 rV9RQsjy6M9Od/F0Y8ggMjoTBNEr2IAUwUfsxs2OH+4IxDwT2/KZoT1nQdUiaQjrG1
	 1CfGfVpVxplyUzD8EhPwMTgcsBSYCliXyJutYCxouWitsfkrZzUJkw6nvtp8PfKbwp
	 FNXVIK9Jl4pop+dX9dPfXLfD4QEMryOSJ+p51AhURCveWvZmm2O0GhaZBtXesAblyx
	 WIMOYygL/HeG5bWdpLi4K/WHtqwBXBgYL8+FtT7X9KvHRQbEbYyHqGDay9ovdjNRU3
	 9t4QsIopmHXDfqTLieFn5T68=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9D4F640E0217;
	Sat, 12 Dec 2026 19:16:25 +0000 (UTC)
Date: Sat, 12 Dec 2026 11:16:22 -0800
From: Borislav Petkov <bp@alien8.de>
To: Eliav Farber <farbere@amazon.com>
Cc: Tony Luck <tony.luck@intel.com>, Talel Shenhar <talel@amazon.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] EDAC/mc: Add device-managed edac_mc_alloc() and
 edac_mc_add_mc()
Message-ID: <20261212191622.GAax2dhu_aQ6eQ1uo_@fat_crate.local>
References: <20261212183112.11059-1-farbere@amazon.com>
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
In-Reply-To: <20261212183112.11059-1-farbere@amazon.com>

On Sat, Dec 12, 2026 at 06:31:10PM +0000, Eliav Farber wrote:
> This series adds devm_edac_mc_alloc() and devm_edac_mc_add_mc(), the
> device-managed versions of edac_mc_alloc() and edac_mc_add_mc(), and
> uses them in al_mc_edac.
> 
> al_mc_edac registers two devres actions of its own for this, one to free
> the mem_ctl_info and one to remove it from the EDAC core. It is the only
> driver that does, so it is the only one converted here. The other
> drivers still call edac_mc_del_mc() and edac_mc_free() from remove() and
> from their error paths. I did not touch them.

I can kinda see that from the diffs.

What I cannot see is the "why".

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
