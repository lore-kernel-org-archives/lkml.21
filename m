Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110232;
	b=DFUfbhDko2MqVPB3M3wsrY5b93qMgzmBJTGBEHvlH9VG3DdjFhCVCubnMomvDUovRnQz
	 vO1wYgfaNarAMu5wVDLh4rukea7+/cZh/9VuUJySC2BVxQo4IzBKzcM5/SiwsOY1Yor5J
	 NxFq8gOyzMl2buEdDhabDCDb3sXjzrSj+fb6c7Wy4Rx5LU9JS3ri1C+Tq9Zj6uEfp8ctm
	 I03+RXbQ441ZiJwd3B16sAmER5wG0wPbMWsPfSRn/WnAnDlT09GTajSI66QlnJdQDW0/c
	 Rdwe4wWxOlyv7pd3ZqkOLQkJIXioe68zPV0ecDKK4qaiG9Tbl1brCnayMmmIidTAozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110232;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yNsKsLCsn/SMj62THueykr8gz+L8fyS9BvpnVBHISAE=;
	b=sx69lxLo7+LjX5+MsYNucH1QL+VlY3pqy0fRg8VenAelZIfnYK0eeZ/hu1by6T8l9Ukd
	 hcky+cZ7RqtJQUN5lyQ+wBSk5QjVh6V2lSOBpHunzheKfo3R13iTCHCfUNVjr1/ElLOGw
	 Qs4ZS22SyaPoZZYlUiz5c1XCB0t7uurLoyEWYVa5ImhOJ1gQzNdL0OjXyh6+LB23doied
	 5vzELU3n14DIoIeEJpVvbfpoWjtgZR2QNdub8Ua8x2iY6NHn67TP2W4ctrIyk/KP3n34m
	 BsBCtoEVVlrb8c2mRC7nx7reZ3L4pbuqdWu4juynNnSCYTRFb/eB6H/SxOB6FhyribQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AfDLNPNn;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C02606A325;
	Sat, 12 Dec 2026 21:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=AfDLNPNn
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id EC0FD40E023B;
	Sat, 12 Dec 2026 21:17:08 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id AtjtgXqM9V1r; Sat, 12 Dec 2026 21:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797110225; bh=yNsKsLCsn/SMj62THueykr8gz+L8fyS9BvpnVBHISAE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AfDLNPNnuinU2jIfC8+HxwBdJdLvQZw92BSDHd2uJ9vnZ5YE0nIILFM3xYMinXXC8
	 csZCxP8PjI8IPf/yq0Pas0glokycQcq9+cPOoaN88OELpFEvsHzBVeWUnMKcFEVa/7
	 9OoKH6MdPYdHHfwHkFukn329YN94ApZXD+wTDQRRq6Krl+I11rrWIdSsEhnmWES2Pj
	 m6Kc4v5KYcj8eGh9PqbmTzs7GWKFReMblft7Vl27O74xkxArUdkY/mycrRShLy63Wm
	 AXCle8SbekIM6vzBypRaqyzEqBufZQbwky+8wkNYtDw3fTfghJE3hBLuAvnAqX2m6w
	 Q3sEnb9cA6jpFN4AGHnOQuVGJuRnh9Q4p1Ixs9ug8eF6UzDm+MGDnR8V9IyDTj1HPV
	 680wfOd9oNeWrevfME1BtavScLFT3/we/cuXVI7OIrUFS88vJ8q9JWWTFAEP/soSIt
	 dyCLrEXUjj4W5HUZjgacE09Evrk4rbKcHVfh9rpIX9dZK4Na/TPa7uP/C+g9xf97Q/
	 depfIrJBv3BoRiH1qbEqVSwRtNq2AJJQJane+keRcmW04dpM7Fk2ckE8pKle9LmNt/
	 DXeDlnu1pfWUnZ4eRhJu6Llw5OHNlkbdIxoYb3u4ao41kWvz0qU8ZDuDRc2SQ4y952
	 rfoFn+ZDgr+Nykv6oK9g7eLk=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 62EBA40E0217;
	Sat, 12 Dec 2026 21:17:00 +0000 (UTC)
Date: Sat, 12 Dec 2026 13:16:57 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Farber, Eliav" <farbere@amazon.com>
Cc: Tony Luck <tony.luck@intel.com>, "Shenhar, Talel" <talel@amazon.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] EDAC/mc: Add device-managed edac_mc_alloc() and
 edac_mc_add_mc()
Message-ID: <20261212211657.GBax25yTTs2cJEsD_R@fat_crate.local>
References: <20261212183112.11059-1-farbere@amazon.com>
 <20261212191622.GAax2dhu_aQ6eQ1uo_@fat_crate.local>
 <BY3PR18MB4722AB57AEA07F010C8C3F22C6522@BY3PR18MB4722.namprd18.prod.outlook.com>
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
In-Reply-To: <BY3PR18MB4722AB57AEA07F010C8C3F22C6522@BY3PR18MB4722.namprd18.prod.outlook.com>

On Sat, Dec 12, 2026 at 08:47:21PM +0000, Farber, Eliav wrote:
> The why is the usual one for a devm API: the driver does not have to
> undo the allocation and registration by hand, so remove() and the error
> paths get shorter and cannot miss a step.
> 
> For al_mc_edac this removes its two private devres callbacks (21 lines
> deleted, 3 added). The helpers also give future drivers a single
> probe-time call instead of remove() and error-path cleanup.

... which means, there will be a pair of mc_alloc/mc_free functions and no one
will actually convert all drivers to the new ones so we'll end up with both.

And mc_alloc/free has caused some corner case issues in the past but those are
not even close to justify converting them all to to devm.

So I don't see the clear upside here...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
