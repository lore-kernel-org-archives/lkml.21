Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109672;
	b=egwF4rZp4fAnG8wtWQ4BRm7VhnBjjLTkCA5xs7f6f9j4qQPBq8Weokak14fVEMYKWizC
	 M2A2bc2l33pwkh0LPHvWIlFHGz2fQod5Y1dQ6eF6YRKA9tTQKABvOuSW97AvYqOFN8GsM
	 6B+kkOGZ48oMZfqj/5tL3q9Jn4RsTvFCjgZOuHeqx8KD6d/YYHz7leNNg1ViQ/uPArLlD
	 3BkR4yhRUUYrpqv6uDhmtNSDMBxCcqW1A9Zw3v3H5mQvPQiVNG6FuAI3+DyyI7XV4Q+Ew
	 YWvGp70LB9yM1gAafORs5u9zn72sQXP01/ZJ/MPu2dWMFZeRBddMAIisb7GyTFS6IKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=;
	b=2DWI1sxnJZwSn5t1KopXNyiI96TOojb+2tZScwBrp7n+vuxmqxJRUKmS5mAp3T+NDBP9
	 /6CU5xy90J+tXg7/CSgmwhqqG/+OhUle3GJCMFH8gKCVMEhz2tdtLEfgsgf+reKAHNCjZ
	 T3Okc2qgHu4OWKC5tQDMvc0ZYYjlY3SCPNXwNBogG+Mn9SmobIhwMOlA8HuNE4eND7eCG
	 T0DFZ3XCKlmnY8b61DoORm0wStG4DVCctK3mAdD9pPJWUsc0yiHXZ6TYHzoOKsjOzwwHp
	 /8a+WWwbW1UpBwCEwtIStE5sY4inDl9zPPU7ZM40EMgiwsB0ovt0wprn1JNejNLr4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i7CW6e/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7CW6e/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6F11F000D9;
	Thu, 24 Dec 2026 10:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109671;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i7CW6e/8M1P0/heQrxCHmGPvs0HePsqxf9v9OHqY4wao+qrXptN9nfXEVw4OI4SrA
	 XV6LH+qOfCwk81kv3sl6ULkZQ3mYTXw4SShMQkBXifARItJRoNpv6zK6si/9KdNzd4
	 Yfmxb6IXyeJzHUP/bOlSFvvmLSnyblqUkAz6oXo3MpbCYE1NzH6u3nRu6roq5Vq33p
	 OSXA5pqR7mSGq63YuQzJVu9M1OyDVzx0rKa+ebdRzIqFtbOq+yVMAbczFIbbWd5bLX
	 xQ8h+QU6CRZC9+I4ASJFSCbxlyBEzSF2txg6+rsVe+ARVFTHxsYqaUJ33Hc7INkeF1
	 BewWBfCrXRx1A==
Date: Thu, 24 Dec 2026 12:54:26 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	pratyush@kernel.org, baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ayz54jSAgghuJmc7@kernel.org>
References: <20261222195745.1699770-1-tatashin@kernel.org>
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
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>

On Tue, Dec 22, 2026 at 02:57:45PM -0500, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.
> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

I'm picking it up for the next cycle, the plan is to send it to Linus in
the first -fixes pull request :)

> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..bec10df2bb02 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
>  F:	scripts/Makefile.kcsan
>  
>  KDUMP
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> @@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
>  F:	tools/testing/selftests/filesystems/kernfs_test.c
>  
>  KEXEC
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 

-- 
Sincerely yours,
Mike.
