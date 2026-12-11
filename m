Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011523;
	b=mWSRpiEZJT4Yr2FuBdRe7DOH36NuD6ABrYE4Kpk5QJDmAn3HhDDLE4OJa+Gbi1258zDR
	 HoKtU7m1c+21nyeZFFlnFZFWVoW6kNBtv3ptgYU9SwT8S4Pg2ta3l9G8w+mB7wNSb02eR
	 VT3g9wAQz4n6XOMOsxpXigAJH/WKgxLpXqJHBP7nxwge+Hf9maDHVK9UFbeeh5GCL1/Tp
	 KnOr+d5KbGrhKb8W2zvxBvkRjzBcQs4Q35DBju58//0Ny3qR9jdwVGx6RjaKjNKX1KbkK
	 5SuXCEU776a5acMzJ5sSE64FVK84X3O0530KeyNnqmyMmPP9v+9dKahbC54pNSxgJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011523;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NkMLWcmSilRN+DSJ2ykaynOWubhKPMwhxiE2ajgPH3E=;
	b=1ahOEIby9zqCKJwBnbvb4BV8BIoQsZDH1/fMqeFIEDMzCXSiecwvBTQZP8wP1tF/Loyz
	 ZsXK0GmWN7YMGpeFosd982C3wjoUUpVmaGlVxYpp8AHgL8DapjaLuyVsTJ/EpUC8SYi/Q
	 m5ANjl8wpy4A9hshJGmXszfBQIZHB6MVKOnL1kGAjo98N3Q7rcQAg+CJxWT7BpkChOG5o
	 EzQWl21oZJVW4sQHFjDI4IOVlMBS/7CyDHz6ajenGGzFp6v0UuQMLaQztlwlVovGxfgCl
	 ut7pkpZ4Hy2ru/Tcs+dVk/+O2XAKLhpeXIpULMQN8koykFGqrXIqWLCQKB8789FtPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=X81r+AGb;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EE8606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EE8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=X81r+AGb
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2B02740E0244;
	Fri, 11 Dec 2026 17:52:01 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id yWlfiM-lhz52; Fri, 11 Dec 2026 17:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797011517; bh=NkMLWcmSilRN+DSJ2ykaynOWubhKPMwhxiE2ajgPH3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=X81r+AGbCLjkJDkhZnPqxWJpWimotREmu+9TBbuBh650wDPBTUkLGFu8GAKBEBxCZ
	 iCT4Mlbg60aeJfnjo2bJBmtxYPceQN100FFhvH8eM53eihgLjbWXnDGSanhrqNrvqu
	 fZteuRSevpfrgFZ8t5np4WZRY2o0TcVH6uFQQ22BlXjKNNZWG2rDT3hxrbGDQOcBOH
	 bzVOpEIiz9b9qV88sbzmMxehV8zUv++OdagOBsz4MWQIxE8bUPuEKKvBm2LBKaBVS7
	 wVRPDuhjEg9WS4usm31TEFCeQ9DD0UZ/Yfycju/f6zT9S/8azvC5hgX/flq15w9bGU
	 w9RpvtZu7iVWJz/Q0CEY4qgcL14LICToirKaHclnLMvUJ+vYA2P3JRt322VfrwBL6y
	 f9z0zwHYeORiLn1pH58H9ratxFku52cGwilsfdInc5glCa3taIwWX6eh8QLlpJiDOL
	 NcHNyr5nJy246o5dlAy/PX/u/93KsQ0zHp6f8mST4DUPoOere136Bh1n9dS8GnEHNG
	 kKnEmzI4v9Mtijajsjg9TIxZv4e1dx9S1tB0X5FKuxs/g9g9mQeZi5hpaJiW67GXvo
	 TBWozZTk0YRFf/lG06u3e/5SpeCRQmT6x8myECCaaHR6sOihEjWmF+uIrXUedkjQ5j
	 MyjbjfyOFljhOdSarqO9dhzw=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 220AF40E00B8;
	Fri, 11 Dec 2026 17:51:42 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:51:39 -0800
From: Borislav Petkov <bp@alien8.de>
To: Reinette Chatre <reinette.chatre@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Fenghua Yu <fenghuay@nvidia.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Peter Newman <peternewman@google.com>,
	James Morse <james.morse@arm.com>, Babu Moger <babu.moger@amd.com>,
	Drew Fustini <dfustini@baylibre.com>,
	Dave Martin <Dave.Martin@arm.com>, Chen Yu <yu.c.chen@intel.com>,
	David E Box <david.e.box@intel.com>, x86@kernel.org,
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v14 00/24] Allow AET to use PMT as loadable module
Message-ID: <20261211175139.GDaxw4Kyc8bf5z0sac@fat_crate.local>
References: <20261019205031.16977-1-tony.luck@intel.com>
 <20261211022127.GHaxteJ3_4F0yF6jeW@fat_crate.local>
 <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>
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
In-Reply-To: <e04d4108-7d97-47b5-ad27-ca3758c6f178@intel.com>

On Fri, Dec 11, 2026 at 09:20:07AM -0800, Reinette Chatre wrote:
> No. The functional changes look fine to me. I added some feedback on the
> non-functional parts with conditional tags.  

Lemme work those in while applying.

> > We are cleaning and restructuring the whole X86_FEATURE_ handling in tip and
> > those 5 do help with the cleanup so if you think they're ready, I'd like to
> > pick them up now for 7.5 so that I can cross off that area off my list.
> Thank you very much. Taking the first 5 for 7.5 is fine with me.

Thanks!

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
