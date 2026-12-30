Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663860;
	b=Tf/Wy1MeqvjV2iVBgoHHIFowTVuagOssKwNoC6+HET19GBMF6YF4wDR2LhWTF+DqycP3
	 kCPEWu6QsBet+1b/jEjTWfcMXfgXywXwnY0ATqL6uvNeTdCkbPMKGthwe7hwDTH/54X0z
	 vrvm/FTCpK9dtPNaI5datAQeUxbqFzn64wJc7RX4hwDdMeiUeSFenYfxrOXOWp1l3tAE9
	 nrlZsI4gn2XTHAKD+8Z39xmwB1JXnNxdMkxlzMYJZWMt67VGcCx61Npz03/JYlWYN9nFm
	 igLGewFXxkWUOvsleppVbi1B72LUJGf3pF3jVXkKh7CaUfU0exAVLSHlHDDIB7k9YeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663860;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Peku5I94zjkkPyY7loYtLh892n9xIbyAoOOKxDK0A1s=;
	b=CPR10sUrhOh/inYCp3iCRDU7fPvP3tlnriiTw1PWDkzapL29thhUgdTcjrb6cgW6Jza3
	 eMkiAn7PTf224UzvVn23SkabJdl8kCuoMwNkBd8EB3LdGWHYhQa9SyBwo4zD97l1/mXPP
	 Zff12IIbMBTPM8s8LktZcZd28SS5dYe6sch9izCP7xKgnQtT2PxAPW6l5mEvNo4bX6sWZ
	 DVX4o3RNKNGaOZ3gO2VED4g6Zg1/VzfScyAyWnCK/sJrQWdR9WnLgKwm3utuPQ5ZMqCdj
	 GIPsahB6ldezAMXZC2d1nHdwjJdnQ3MXhzNeeP5WDxyHxXBlCYCYHlSiOtC5euR+10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CT9qe6mg;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622F2606A31F;
	Wed, 30 Dec 2026 20:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=CT9qe6mg
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 15CB340E0239;
	Wed, 30 Dec 2026 20:50:57 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id IJlFjPPgn7L8; Wed, 30 Dec 2026 20:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798663853; bh=Peku5I94zjkkPyY7loYtLh892n9xIbyAoOOKxDK0A1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CT9qe6mgrGyrMnX5wnMORkfgeOMOfAMZNGP6sxgAcfds1x2nTo73a38tWBEJ+LqaE
	 f9jRdmEVy7Fa9HunKvH4KYfckdDSbTvIW5IuiiuQCl66HS6porsI8gq5h6Jf2yvlAW
	 Bj4qZMr5AxPrgTP0CpMb8hkD08Pcqwp0DpkPAhcPp++Xe5PEVHH8ieA6GXT7QALoS/
	 +SQqn1p+/TLJglaUMdBSxkAx9A4UKszItmhFkpQJ4K0uG0YsvEzkmsPU/Ijg8X4qo3
	 EP7xdJaTPuz6OxSKCuFRswoZjC30VJcc6YxbH8CzOS7usR/P25HAmrx7r9KorAMU9F
	 639HWb6rP6JxPtP9ovWL6TIQrvfwEFPghGWdHZJEwnY2C8zWl90sDQfIfdq3/aVRwJ
	 c/tfQkO2LXvVIy7V3ra5R2tr4xh+xF+ELA4W7VoexdhDhUezeR/KCcTtDNbK0L/rwl
	 tSktpjzp0KKJC/uSDaylDhU0siM443LjW5TOtubPXa9Dkc7PwOZuoymw7jDAYOovFo
	 Snoij9MYmzZGfbVIyd/HVRrV7Syw69JUhEdmXFEnAJf58G9iSnsT6HzysqRGe9UEDB
	 am3sfdBlkOl0MD6zUYHCPtmDj8gihfMDhRdxMWhqxQd2BYfhSz97PQWu0vpXht60pH
	 rAl9f5JBSGVeYZQldyqRVIss=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id E361840E04AA; Wed, 30 Dec 2026 20:50:53 +0000 (UTC)
Date: Wed, 30 Dec 2026 20:50:53 +0000
From: Borislav Petkov <bp@alien8.de>
To: Shubhrajyoti Datta <shubhrajyoti.datta@gmail.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	linux-edac@vger.kernel.org, git@amd.com, haydenrinn@microsoft.com,
	ptsm@linux.microsoft.com, srivatsa@csail.mit.edu,
	michal.simek@amd.com,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Tony Luck <tony.luck@intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in
 mc_remove()
Message-ID: <20261230205053.GAazVurXV7Q2e13j9h@fat_crate.local>
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-2-shubhrajyoti.datta@amd.com>
 <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
 <CAKfKVtE6_VX7hDbK5AtYz-pySBzgFwCVv23QXW85bAxSWtc9aw@mail.gmail.com>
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
In-Reply-To: <CAKfKVtE6_VX7hDbK5AtYz-pySBzgFwCVv23QXW85bAxSWtc9aw@mail.gmail.com>

On Wed, Dec 30, 2026 at 04:26:55PM +0530, Shubhrajyoti Datta wrote:
> later in the series
> https://lore.kernel.org/all/20261229074327.1526185-4-shubhrajyoti.datta@amd.com/
> 
> that loop is removed from setup_mcdi and moved to probe

A fix which needs to be backported to stable needs to be minimal so that that
backporting does not cause unnecessary churn and effort. So, you need to go
back to the drawing board and minimize that fix and all the other fixes.

You can postpone cleanups and add them ontop. That's the whole point of adding
the fixes first in the set and cleanups and new features later.

Thx.
