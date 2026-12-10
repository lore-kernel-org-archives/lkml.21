Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918065;
	b=NLbTe3TlLu37vjnTpEW7SYb/nUVs5l3AYtl7j/4rNfk1eXPtSwXS8xNvniLiZOw1Dlmh
	 CAlyobHXfkGGhM4z/zSDuLPtt3f9rCFPhn41mrhanf896Nvcla5ZCvKmZ5uxAE59pK/RU
	 kXH3BkR1F2nTTms3rdQlNu9/t/p0aoZk4bWn1SixKYKhs6w4+xKRZLHyH6bWP4zIsJrvP
	 a3BfGbbSqT4Qm5RuzSdwvPlLBxNbq3Rb4CxmCSLin7XIRlniXLo1uLXcuEK9eFq948+0x
	 0VFDyrm9H89KUWsd5tnZC1FlVI71caSG01OpNfpY45+u2/X9K+oCRdBa9ohfB2SzjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918065;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xc0yRcPVBXT+KV1Fxy9J4Z60SbR7fwZiYRyhRA2V+SU=;
	b=mOvXUK8BHpIVCgxkdecYMe7Z0/01CbgsQbdUo8mk4T8R/Fclvt5JejleGFXQlebFiLx5
	 2rEUggkMSCg4JhhgRqPaqJGsf2El6WDBwt7JI+Q2MzeIpa+Vr1KfAeVm/4hpzbpkFlwZT
	 pCVqaPSPtE4tEr9COIIqe+gerkIy9C/65SAHFT46uHIkMaAkr0frk/ErmlkOgyDusJybA
	 7nMOLX0ajJ3xxkiYlhFdsakVJI2xDGu+dHSHRdHENsDlqU1XvPAZVX0OlZm9RR5Z5LNvg
	 vLSy9tjEgUPTTSwjXEk5SKd6bxIqW+E99x5lj1GLdCwgt2JihM2fRsjzGjvX7sENL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMhTY48E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467F1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMhTY48E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C1E1F0092B;
	Thu, 10 Dec 2026 15:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918064;
	bh=xc0yRcPVBXT+KV1Fxy9J4Z60SbR7fwZiYRyhRA2V+SU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VMhTY48EkyenfyiM+FRoYxnzsWawdlAbc1Mzmra4yNEKLCngesMVdlRs1lM+NEDgt
	 w9KL1slzRi7Ppv4I/sSISkmKv9VS+QjkjVy4Tlx/Z0y+5iXAQgrXeWHYcum9ikxCzE
	 K9EXNxDyW+BLYlO4/YxfqOW0wxNUA2U2MO9vpzdw=
Date: Thu, 10 Dec 2026 14:50:43 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: "Winiarska, Iwona" <iwona.winiarska@intel.com>
Cc: "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [GIT PULL] PECI changes for v7.5-rc1
Message-ID: <2026121036-ocean-collision-6634@gregkh>
References: <0a8aa8c84e0694d668242c06414782e989fa1056.camel@intel.com>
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
In-Reply-To: <0a8aa8c84e0694d668242c06414782e989fa1056.camel@intel.com>

On Fri, Nov 27, 2026 at 09:10:46PM +0000, Winiarska, Iwona wrote:
> Hi Greg!
> 
> Please pull PECI update for Linux v7.5.
> 
> Thanks
> -Iwona
> 
> The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:
> 
>   Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/iwi/linux.git tags/peci-next-7.5-rc1

Pulled and pushed out, thanks.

greg k-h
