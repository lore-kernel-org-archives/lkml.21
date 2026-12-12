Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042736;
	b=eUa8TtZqdGl7RKvO/0a/wkanjZ2kxUBeDz9zUa1k0XN2Cgvc+NV8+EGyZAxuQze46ogx
	 HIu14PoqmegN31/FqBMoNEfzMBC9st2MzxijNX4H80pM52e4d5kmjZGfMxQUIb55TDLKd
	 nQrJm30ItWkRg6pA/Ri7vEH4gKKXaNKXjh+Br2RfOw4uQtJr0FbrK6jRwZNhw2qGZGB5k
	 dhcugBxwv+Z6pcgaqfv9y7RNv9n7Ft7KTRhm905fAgLc84WSJny8GZeOmIDL9wS3rehsR
	 6AHQBXYQFmgVmT2TaqBwcCPBzlL/Q9q6A6qh5mL3pSTrKjyUgcCSAUgD8xc9jTT6F+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042736;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sFt68vXs2SSMTkZjCMlp3yJxJi4d/R+o2oqntVzdF9c=;
	b=RQz55lIYvskcNieh1vOMEx3wngvQErntXQtbaek4p3L6aF+xO9ASY2XJWawcvIkOYyH0
	 SqhGDDfbUydOEyqONlR703LSus8JbOJI9pic08j2lC63cxR0bZufzvbfkuZc+QHYaQ0KY
	 xeohB+Yekt9d7oUey4nOK3sKHCqt+u4GR6AvjHXDX+yHpyeOYBlHtDk2Boru0HS9Oz7pn
	 yN9174mLcFqkblESuID5Ixn9cesDXMCua5sun8CtzOPR+YJAOuJyLlqThIoGRf5lQF/gO
	 c04nybV30dabQXwd6ftDxoam/mpZK/vCSzW6Z3BYRbKt+W/QD73i1IKjzIno1WtXcPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UDeYu1JF;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B131606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B131606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=UDeYu1JF
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 741FB40E0244;
	Sat, 12 Dec 2026 02:32:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 5aCn1oWYSmOf; Sat, 12 Dec 2026 02:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797042723; bh=sFt68vXs2SSMTkZjCMlp3yJxJi4d/R+o2oqntVzdF9c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=UDeYu1JFCLziU69+Ejx3SWBy6fqW+qfraEnUpOBwWd7GPWIfw0isO/qyyEWuP/JnA
	 muppLOazg85M1+7WiCS7Ogj9SffDOMmswryHY+4VM7yjPwSxnkHpzXeNTQxsylCosH
	 yOnngz2z7F0Hqp+0ZUbMiZLm03t1EC0HtsWBwTeEkeR7ize/T3eKzKZhY84/aXcEq3
	 /xkFsptBSBPplojvIIEYZLAEOrJ0bZVb9+fDSgTjwDgp1W29WD8pT+1o70fmsDXNQT
	 S/jDJSLjKaza67RGZnrlZ6jUz/6mhaKHN+WMG/ahLmJONPAkEdk2dLsvuonrgciceR
	 wQKX+GtYcLjY87jgzpUh3HKyBbnLoVawel3o7IN5gdXIbePxLlecBw/6SJ7s6ZGdj2
	 zdGQPz2Hv3WOTpL0kFh6crrEukpOWpNl9xbq9Kpo6qVBtwHm45ugUPUhErnV5KCXlO
	 zYIviNFSRM8U4lqv50SDpG4s+l+G9EuI63Eh4UGpvY8Igqpgg6HBNg8PRG2qYTNUe0
	 0uCca7IJyQN+o5a3wF7NvWtwEvqMnxjOQRNQ15O70jnwnbBzRF7WOSioMOWKFx07Fj
	 UzQFhNzrCZJY7d7Uf+DMAhvskawUJlOF5vZK41kPdiiwFhukLjE5il8BNYBZCmwuR3
	 mfnjSzcfmbdFc899FPufrY9Q=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id B43BD40E00B8;
	Sat, 12 Dec 2026 02:31:47 +0000 (UTC)
Date: Fri, 11 Dec 2026 18:31:44 -0800
From: Borislav Petkov <bp@alien8.de>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: "Luck, Tony" <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>,
	Drew Fustini <dfustini@baylibre.com>,
	Dave Martin <Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>,
	David E Box <david.e.box@intel.com>, x86@kernel.org,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
Message-ID: <20261212023144.GEaxyyEAUmr7bhBbdE@fat_crate.local>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
 <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
 <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
 <axw_cRam-BZt4V--@agluck-desk3>
 <5ad24bc7-9c7e-4e3e-b2f3-83565ef44f3b@intel.com>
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
In-Reply-To: <5ad24bc7-9c7e-4e3e-b2f3-83565ef44f3b@intel.com>

On Fri, Dec 11, 2026 at 01:32:29PM -0800, Reinette Chatre wrote:
> I doubt that this can be justified as cleanup since it also adds two
> defines that are unused without the series it was picked from. Up to
> Boris, of course.

Easy: I'll zap the unused ones while applying and you guys can add them with
the first user.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
