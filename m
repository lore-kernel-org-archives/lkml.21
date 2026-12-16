Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402528;
	b=VMS41FdnP82210eqWcUDge23UeFw6ZGn4lPJZcrc3NYKaIN9JsQB6M2xOUbsm9k3lt9o
	 7Xuuf+k+5a/hhrFgn+v1kR4FgI6IyzwvTtdS3S+03y+CUF+jZNO55a8VUgn7ARmPjB4XE
	 2RN3TnLl6Iey6uVGXtu/HJpVyxGlh9VuLDdaaFcE/bW3XwTiuEkgH/BLq81mRQjobiQSi
	 6mEjRfiQK5yvTFN7E+RyTtUsrL9nlp+Iv/9fF1s55yHPor9u/o0ynrPFFhs5MgNNo/FzA
	 QvqFWjv1fzT0XD5GY6tHOAe31NNJo6s6Q/iMNDD3JEAjK/IZ2F+w25BhX3xLCbLe3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402528;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=b1Z4c8HXaGckghSom6Y+QWoruIKHPyTwAV0GMjEj0R4=;
	b=tVmuOzVZHz1RWC+on7BoacIU/20UyA7InlM6HfABLktZli9vtCyMMZMYIwj7bZJOWwV5
	 9+w++tCnKkhGLqLQRYet4uuzwldro2Tmh3aiPXzecvz8ASIMwxZbC/3TVwjKlBn8hhKoQ
	 Bm8LUpeHg7MUBHeZbcLCMt1w+KzzVqDh/aIy4XXQgSJFhpO2UDkD2vClNGwPdc9N1yWcH
	 nqTkh/a1KGm3hXBBHXIFm0GvNyiyCx1itfRM8rGJEAUEBdQhS1xChhg/o3oZ+/L5qUraK
	 rLfVVdx21ysbsOtbCPy/NAQWm2SndYRW7ybOXPS8GEnbQ+nj1Bnb97adtSTgUvoQIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxN2xlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A14606A682
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddxN2xlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033641F00936;
	Wed, 16 Dec 2026 06:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402527;
	bh=b1Z4c8HXaGckghSom6Y+QWoruIKHPyTwAV0GMjEj0R4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ddxN2xlSRtsBSbTAqRjVqrJcEiWgP+/sFVXqfPTlQAz3YdE5Dv746xP6x54gFhjqQ
	 yJNnb/WL939zZHcZhT924V3JcMlgXeezdpK9Xn+TheF/nfPwnlyvFHsNyKOp7Tt1lt
	 wvWFSECxlGohPXXy6zWtmUOzAlTDvls/bUMvgDP9EKmaKYxD6E5RPEeIPkQqd051uW
	 HXfIwnfkDnD4c1XlGJ8BAa2JRqkMjctAE+uQ6qrXBIDWGTGaul/C/f6pCI5zqyNm1H
	 02GJ7wWRp/TdQCezsPWw4kzLK6efulu3UCtrAaV5sRwgQYowxmp8EUpDYt8ILCEmRA
	 xZ5IOEgogvB3g==
Message-ID: <9bc010cf-5160-4c20-b34f-93ca40d044e2@kernel.org>
Date: Wed, 16 Dec 2026 07:28:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] powerpc/vdso: Add support for vDSO installation
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
References: <20260710-powerpc-vdso-install-v1-0-3015af1aa354@linutronix.de>
 <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20260710-powerpc-vdso-install-v1-1-3015af1aa354@linutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 10/07/2026 à 08:14, Thomas Weißschuh a écrit :
> From: Thomas Weißschuh <linux@weissschuh.net>
> 
> 'make vdso_install' can install the unstripped vDSO files,
> so that they can be shipped to the target system for debugging purposes.
> 
> Add the necessary variables so this also works on PowerPC.
> 
> Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> ---
>   arch/powerpc/Makefile | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/arch/powerpc/Makefile b/arch/powerpc/Makefile
> index a58b1029592c..78112e032c50 100644
> --- a/arch/powerpc/Makefile
> +++ b/arch/powerpc/Makefile
> @@ -391,6 +391,9 @@ vdso_prepare: prepare0
>   		$(build)=arch/powerpc/kernel/vdso include/generated/vdso64-offsets.h)
>   endif
>   
> +vdso-install-$(CONFIG_VDSO32)	+= arch/powerpc/kernel/vdso/vdso32.so.dbg
> +vdso-install-$(CONFIG_PPC64)	+= arch/powerpc/kernel/vdso/vdso64.so.dbg

In the previous version [1] you also had a line for CONFIG_COMPAT.
Any reason for this difference ?

[1] 
https://lore.kernel.org/all/20260320-powerpc-vdso-install-v1-1-b4b551689709@weissschuh.net/

> +
>   archprepare: checkbin
>   
>   archheaders:
> 

