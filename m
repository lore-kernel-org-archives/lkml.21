Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318990;
	b=A8fZyxdi/ChJ5+DPRF6LZSnf93ICLXHNr0Ea/620eVkdhH8xzfkfj7Atc2kADlUExqd1
	 SFae3EG/1QuserpD11YL/v9cUCi26lDksvt6jiFm/sGYsgjvkWaKwau7fKpsVU0wsQOWI
	 znjvW53sdAGKS0VRsfeCRdH8ZZB1+sNjRw+hBIrUZvtmcfeFMB8fFQg4tz2CKTpOaVg7u
	 1vYxOFX5+aTe9mgdp4QLmAGxhzq81zNFW4ArKLyvHpv+6HV488hVz0abosgkFHy3GIayR
	 WxPkX2jJdPEr8sXUOGI/Ykwrkb4paW1m0DJwYDUWyuAM8vF73ZhNzdRanP+U/ASYP6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318990;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=T1cqITeLCYjce8+heMO7oLHZ1Mqu1aXwvmJ7KXNxeLA=;
	b=eC+PpbUc+3PfOhfSQmXSXemMRVPhG5d9Mb48AyQ9euFl0DQX9u+V7HxkmEncgM0sX261
	 ZvtDwQ7EK93ZtfNrzSO/XgeohvCl2M55A5z6lZ9Ivc3MIIIILKwZvdJjvyB9C7Izq5RGQ
	 PkecHVbBDe4YnuO1a4vLhHu0PArTDntOyY6icdRIpWT0U6/P3fkPGMib3OupTwJaVKmcw
	 0R1jZ3uKvowSjRHoD4OyZXQ9z+HVqgarw0TxuqNwMEZpI+V42k4eFqcw2LHnr0J9KVeeb
	 r5SFA2Y8izk/wMDGT0pgFsnv52AOM5IBYavMP2ZRUbRT2lO2RNMBkoeDuqG+vksFtpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyZJ+Zvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05653606A31D;
	Tue, 15 Dec 2026 07:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XyZJ+Zvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49ADC1F00936;
	Tue, 15 Dec 2026 07:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318989;
	bh=T1cqITeLCYjce8+heMO7oLHZ1Mqu1aXwvmJ7KXNxeLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XyZJ+ZvdeItNdjQoOtyf09c6vVM0i1Yf6VMjlkax3HUPYplgytdj6owFIHKrHxg6z
	 6OgJO6KPWGD6slzahIgrPh0dy3lzOugL/73Mkt9no8xkAwYrM4Pvaq2fU9nF9m3TzQ
	 IQzI2ViAT0oIhMAU5KCBc485Q+DMRSpSBzE7Y6D0FGo4KqYZcK4eQsB3M7xnDbQPAM
	 2ttK99PILE3pbXnUkcdbpW6TJGovhovVFCvyeRfJboizR+rLqVQ6MlpnhIfbTilEzd
	 TZrTuoaLxY6qAtAubIz2YABPswRaaMo1bMM4vXUzEWzU4I13atCjXb+ywi4IBcj0kM
	 C9ApYG41RlgSQ==
Date: Tue, 15 Dec 2026 09:16:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Subject: Re: linux-next: manual merge of the liveupdate tree with the kexec
 tree
Message-ID: <ayDpRzAOcwBOMrjk@kernel.org>
References: <ayAg7iKLTVOvrnkr@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAg7iKLTVOvrnkr@sirena.org.uk>

On Mon, Dec 14, 2026 at 05:01:34PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the liveupdate tree got a conflict in:
> 
>   MAINTAINERS
> 
> between commit:
> 
>   e2ef83e90f99c ("MAINTAINERS: add kernel/Kconfig.kexec to KEXEC")
> 
> from the kexec tree and commits:
> 
>   29ec807b9b497 ("MAINTAINERS: add kernel/Kconfig.kexec to KEXEC")
>   bebc593e2caaf ("MAINTAINERS: Add missing files to KEXEC and KHO subsystems")
> 
> from the liveupdate tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks Mark!

I prefer to keep the conflict rather than rebuild the trees that late in
the cycle.
 
> diff --cc MAINTAINERS
> index 394c2d212aae3,bbd8d7748bd75..0000000000000
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@@ -14559,10 -14430,8 +14559,11 @@@ M:	Pasha Tatashin <tatashin@kernel.org
>   M:	Pratyush Yadav <pratyush@kernel.org>
>   L:	kexec@lists.infradead.org
>   S:	Maintained
> + C:	irc://irc.oftc.net/liveupdate
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
>  +F:	Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump
>  +F:	Documentation/ABI/testing/sysfs-kernel-kexec-kdump
>  +F:	Documentation/ABI/testing/sysfs-kernel-vmcoreinfo
>   F:	Documentation/admin-guide/kdump/
>   F:	fs/proc/vmcore.c
>   F:	include/linux/crash_core.h



-- 
Sincerely yours,
Mike.
