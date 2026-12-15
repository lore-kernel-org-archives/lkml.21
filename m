Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319032;
	b=AAQ8yMzzZLxhe8JKh0J+4nQrbDR7Rm9KbNtD9CMdUT+GRcUvNC5Xu0zM2KnAyPnEfT5f
	 DBg8ezUHZk6asUtOH9GlqIn1gg1a2z10VMJKzIk35H11P8iIM24P8o4iaFH4EeaBucSwN
	 JhyTk2dQF0SMcVcF6dVMrpPdmPCv/y9EPXuRJdumZDtByLFlgOhvpiGrUdUoqEZRp1qaM
	 rEMkjJCU0ry173cg4RopR84STSll71FmuCzL0fIqDg8TPNd7aKMiWjUc/CwjvA40OOGkl
	 RQ+tYgP3Lgl8j8PwOOpoLZc9SN2njCkx2j9ly0g9N9nfnDPg7NuWo4UK200YDFMTmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cYdnI+eBRwoMexNvzGZJSv5B5HWhvdcFqAtPo/ilNEA=;
	b=x7WYx+yPABzEwpqDWN/vqSakpTQr6pqIRugL0hLVErTlceGWEll0LrCInfY6LnLDKf6W
	 dY7Maxtr9VXEJDtvpk+OZRs7X7a0bZSFfPmhEAhVg8NYfJsFwhm2nqVyEI/gTKzHa0zL9
	 4FZLx5XB9rAAu2LNp1pwIfqe9oNmHQKGGML77Y9WCHS9oUsyxlRTcEsCVrecKyna/wkj/
	 GugnhVWyIxliMC6tNx5/c5mTeJxT4JEUmmXAuqie3zhn5vaXYbUnPZz6g4XCUwsFoIAYY
	 sxwO6hzmBbrFF1Juujp+8w29F4SFxdLnon9wF1kaQRqYe4ry2pacfkOU8YhHtn1th+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUAfq13d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090AF606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vUAfq13d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367841F00936;
	Tue, 15 Dec 2026 07:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797319031;
	bh=cYdnI+eBRwoMexNvzGZJSv5B5HWhvdcFqAtPo/ilNEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vUAfq13dCR6bc+hSnOPJIbajHgjwo6Rl+SFO+1133YvBDjSW0zCM3qp+bQOazhUXR
	 XpU6JFFzImrS98PeCxAyrJWSp1yANP+Wz3DheYwVp7SYgX2SLskj3ne9HcZ2IoSfFC
	 QERdEP0TSFO37NSKZ0qWfrWvu7o6nNpYLdok9yzo=
Date: Tue, 15 Dec 2026 08:15:58 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] w1: drivers for v7.5
Message-ID: <2026121550-pushup-create-99b2@gregkh>
References: <20261215042242.11035-2-krzk@kernel.org>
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
In-Reply-To: <20261215042242.11035-2-krzk@kernel.org>

On Tue, Dec 15, 2026 at 05:22:42AM +0100, Krzysztof Kozlowski wrote:
> Hi Greg,
> 
> A few improvements for w1 for next merge window.
> 
> Best regards,
> Krzysztof
> 
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux-w1.git tags/w1-drv-7.5

Pulled and pushed out, thanks.

greg k-h
