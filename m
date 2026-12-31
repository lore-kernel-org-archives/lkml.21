Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682348;
	b=lrn4I/H96QU5G1viE8d/YhjOBiuAO9jz/3uBRP87Wqgl+7k+2Q6umieTByBgniWnE9UE
	 fnitU6XCuaX6SDTdDIPFkmZM/Qy4TVHaaNNxDUb7SmA6tokILPMaaZvGYeZ3Qtqt5q34X
	 v+1IET50bK9YEnykrW4TaIRq4Baq+vcUVdW7CbWmAn5V0M4sv6Cr07x8PtYfW4W1sdK7a
	 cwnh9v9KLA85c3l998eaK4XNB6wLZ74PgmVJU6+ASX33k99qkYIDxAYm7TZF74cRKz583
	 t9uXVCLEEFpAHKRdohKmnKZw70xfw/ynUeUMcCUHESWSYRus4QFu4odtq4Xs5JxQZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682348;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rUG9gbGIxba/sghJu/QiMQE6e71M+RR75t/Ia9nAVXg=;
	b=F53qAC8no3yR5ybKTqD0+rYBXDjo469Ee6o9DRg2jnpU8F3unc2wBgkDLDNoiT+1pUr+
	 edcYk7LhgYqOe95n3pcCi0eOmWRZfh40oxXOAlftRjpKKzJDWUqdGgpcX0UrO6W9BoHQT
	 akYLd/trIKJcVnhG78/xlMvy5TIYcDUUQ91YrtJLn4r8j4cMx0+LWIg6GnM6I48+WrqUz
	 juKi5GKDJuDyWKnyF9S+yxmMSA42SSTNbryVD0hTT+xlQZANBFk0plh426mxk9OO6FhiX
	 lBAXqgQffNrRqNNRDgEUKR+Wcbm1VgTfGruHwr5W2YHdILZXy1DQWKvNR145LImRm9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PWU8dxxU;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E740606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E740606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=PWU8dxxU
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1EE6C40E00C2;
	Thu, 31 Dec 2026 01:59:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id oJuN3kERxXNc; Thu, 31 Dec 2026 01:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798682342; bh=rUG9gbGIxba/sghJu/QiMQE6e71M+RR75t/Ia9nAVXg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PWU8dxxUbxxKJLku3s/NO+7GOpkpnTa3e0i068YBEsxc3mI5hT0DB8SjHCfK4p30Y
	 rCECK+M3oWnmaUbmyPBoz6Q1I1NhY3UzwQkqxjrTdW7QVdM27lNLjPxZ3RQybBymzb
	 W4TN/Q4okZ8VbNiijUuiMDEbxZYsa3+SP/y58seYxBnllUwxOGxk1m427vI3dW4j/x
	 qaGqSwnfvUzIBArXHDzTU/lngMSG0RXTMkM+G+qElfEm9gxXyBK4AV/qiEhcDdkpKL
	 OR84MBZV/ZzgOvV+C+PHyU9pYO3smMu1GhPmf6hLDBsHKQw5qh2wmoXN1u6NT+drA1
	 HZ5UQZnaOPuPP0ajWfcE2CnS7b1KlLEjzsV9TdZdfcbqm7eIHk6Gthk4h1QSmGxcPq
	 4MeyaGBX/x57wD+bV8G3cGKuJrZHQWhaenAtlotkfbcFe4HZAlvW+15uQ0o9OonZrh
	 ljhnB2uoz4f8sEnQsMehijK9pjJKmkwfSxLXPRzi87/rm8YjPXU2EVcUPdjBTR6wRQ
	 InIyiUW+hcjKZzO2nIsLvOiBADoqAd/FxpEOV1lG3KEeVRyvrAh/x8nugb3iquLS2c
	 j9iLO0mG8oshsv00YLNUZHzXH9ykFyuwIk+iKkr8nENTZpBDvpn1LpMSF/AS9MKLKs
	 vUWnVRjeociF2lshTrJq2UuA=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 32C7240E02CC;
	Thu, 31 Dec 2026 01:58:49 +0000 (UTC)
Date: Wed, 30 Dec 2026 17:58:46 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Ahmed S. Darwish" <darwi@linutronix.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	John Ogness <john.ogness@linutronix.de>, x86@kernel.org,
	x86-cpuid@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 000/120] x86: Introduce a centralized CPUID data model
Message-ID: <20261231015846.GFazW21ohFOqKJY0ch@fat_crate.local>
References: <20260528153923.403473-1-darwi@linutronix.de>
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
In-Reply-To: <20260528153923.403473-1-darwi@linutronix.de>

On Thu, May 28, 2026 at 05:37:22PM +0200, Ahmed S. Darwish wrote:
> Hi,
> 
> Introduce a centralized x86 CPUID model, tables, and API.
> 
> Rationale for this work can be found at:
> 
>     https://lore.kernel.org/lkml/874ixernra.ffs@tglx
>     https://gitlab.com/x86-cpuid.org/x86-cpuid-db
> 
> Refactor and convert ~85% of the kernel CPUID call sites to the model.
> 
> By the end of this series, route all X86_FEATURE queries to the CPUID
> tables and remove x86_capability[].

Btw, at the end of your series, you should not have any use for scattered.c
anymore either, right?

So that that will be whacked then too and I don't have to do that now...

Or am I missing something?

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
