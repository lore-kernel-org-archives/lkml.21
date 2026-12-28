Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445837;
	b=B/hJmnIptxZKaAoBhv6KL29B/nTsG0tC/VYhurVj3cGeHDS1zVtUChyedQth+1ENO0b+
	 XGz2zD3hQ25zj2Lpc4g3m5W6guX3CHKDKxad18pEucO9i48iTCeoP45T9Y4ZgmZpN4riP
	 LFQ6h2Gvfhz15wInghl/UAl7ECwnU3DWfSTd8PO3WVlFFxxrvvUd94NUNslNYScNWzvH9
	 WIRAslBSiybuMIuGZmhTUaPq3E2DKm4BlHfS6UFyRODhVb5ZxxxvXRsga2iRDnYvtn3Ha
	 NG6p9isXtN0k6IQId1H7XMBb50Yl1ouHeTtbGGtxckHhk+wuBzVxHgSixwullHDaW2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445837;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pNVZvtGMhQuMUkMaOh/xiCUI8tJSuQgNd2Gk0+SNFLY=;
	b=cuQgWuju0RMDRTRaluuGt9Dfqk7o0n6ldIXPFS62ghlD9FrnLEee+BfkEOCaC+ARgDWb
	 NOoKxw0SSFk+zl33NY87K/BmICD+lf8GdhgiZO+3LWj++7Af9uUyIGXqpQ/umo1Ta6JsO
	 GRq8v3BXwApsVXakGiH3uPNFHahqoJuVuC+zFLK/fbdIdS9ltz9pBugmKF6nUyJLkJnlz
	 MsAT9q4mlNUZFaH6yZJ38Xy9RGWgpAnJdA6eD8AdfxSRRVzq+qZtUMX+eBfZWA88CWX9g
	 DZmYx3bmdx+UB5fH1ZTR7MnVtfOEXKw9fQJ6AuCVW7ydqKccEZadBxfdwq0IHQNc9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Ml7ULg0M;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565DB606A31F;
	Mon, 28 Dec 2026 08:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Ml7ULg0M
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 37D8F40E02CF;
	Mon, 28 Dec 2026 08:17:14 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id yl_9heKLcNIx; Mon, 28 Dec 2026 08:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798445831; bh=pNVZvtGMhQuMUkMaOh/xiCUI8tJSuQgNd2Gk0+SNFLY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ml7ULg0MREJQy0KKonKvm/N6j3i5EuzlRj/dEqL2C5FA8ZvQom6fNkxl9giyGsL2Q
	 dx9ooOVPGVClvU2kjoe+eKOidjvehAC9AgjXKiPZcZrH8AdqVx+Y/yBBoO6DwEwpil
	 Sp7tx/txDp0VJVjSnrP6EuegnH4I27fPuP1FzLTIkgF88PBSafYh8y15/tUUaIAY7Q
	 qgOBLTpKiceGiYC9xR0Y2e+bfhTPnQyIlDd97TYX+tR/uZFmbvusuVJcOTwxPX24/8
	 v5KuIzWxJZ37uSoqHpbdi16DWRkorc67wKIAUyTQU0jIFjPxsbtiwt3RO21zvlV9CD
	 HQUwSvs0ciZOUMg7wM4u/er9Kf/mdbMGTCfwI5nsTysynRnei0jZhCzTYojwAOWSkj
	 qhgoWHPxQ6krwpQLaSQPR41irlElUKmu5AtwyQPBi2LtkKeX8h6Y3LSEoY6sSYR4g1
	 f5Jc3FzyXDZh7YuNWFxJie9P0xEfqO+OJ5thipDBHKu8IX+enHEzWcQHaqhARcvAmm
	 PoDlIGzY5Vi7APWiWqFx8a5Ljt65LXaUYmqpsGUF/bjzW0wAsDY7/lWuKlaiEBXLaV
	 mpOSZh/IjqRO+i4Lm3FYhbB8OlGOKrkxjkVZsh09ZkTM7M0WIranAo6pjGY4awu/a9
	 DvOVOUQzA9K+KnU7i7IrC02M=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5956440E015F;
	Mon, 28 Dec 2026 08:16:57 +0000 (UTC)
Date: Mon, 28 Dec 2026 00:16:52 -0800
From: Borislav Petkov <bp@alien8.de>
To: Rama devi Veggalam <rama.devi.veggalam@amd.com>
Cc: tony.luck@intel.com, michal.simek@amd.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org,
	devicetree@vger.kernel.org, james.morse@arm.com, mchehab@kernel.org,
	rric@kernel.org, git@amd.com
Subject: Re: [PATCH v7 0/3] EDAC: Add Xilinx XilSEM error monitoring driver
Message-ID: <20261228081652.GBazIa9Lr3uJ_vlxui@fat_crate.local>
References: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>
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
In-Reply-To: <1798443135-2867654-1-git-send-email-rama.devi.veggalam@amd.com>

On Mon, Dec 28, 2026 at 01:02:12PM +0530, Rama devi Veggalam wrote:
> Add a driver for XilSEM (Xilinx Soft Error Mitigation) on Versal and
> Versal NET devices. XilSEM runs as part of the Platform Loader and
> Manager (PLM) on the PMC and monitors the Configuration RAM (CRAM) and
> the NoC Programming Interface (NPI) for correctable (CE) and
> uncorrectable (UE) errors. The driver reports these errors to the EDAC
> core and provides sysfs attributes to control scans, inject CRAM errors
> and read status.
> 
> It is a separate driver, matched through the SoC specific compatibles
> "xlnx,versal-xilsem" and "xlnx,versal-net-xilsem". Only monolithic
> (single-SLR) devices are supported.

You have that text boilerplated to every patch. Drop all that redundant
regurgitating.

I have a versal_edac and a versalnet_edac drivers. Now there's a whole bucket
of abbreviations above here and nothing explains to me in plain English what
this is.

Apparently there's configuration RAM and that can generate errors.

And that RAM can be on versal and versalnet devices so it needs to be
a separate compilation unit.

And this is all I can decipher.

So please sit down and explain what this is supposed to be. And why this needs
to be a separate compilation unit.

And while you're at it, you can also explain why all that sysfs crap should be
used in production, and especially:

	/sys/devices/system/edac/xilsem/xsem_cram_injecterr

How are you envisioning injecting errors in production won't interfere with
normal operation?

And the others don't read like production nodes either...

In any case, I don't want to see bug reports after someone has been injecting
errors in the hardware, no matter how reliable this is supposed to work.
Especially if firmware is involved - then those better be behind debugfs or
not even in the driver at all. But we'll see.

Then, all your static functions in the EDAC driver do not need the "xsem_"
prefix. In fact, they don't need any prefix, so drop it.

That should be enough for a first review smoketest.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
