Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023080;
	b=fNJWU7XVouHwb7mAHCBHl3k8nEGPCOI7LQYBvnGJr42EDOPY9iZROKntDydsHnV/lL5w
	 kmZdz5E1ADh+NAp73dBXSnv41aRVq/DqdETQMn8k7HGwBE00ZgsXaEusI/5VUu/Yzfx4V
	 v4jTXwu/Nl/VtsU4i5XDrdOs0RISVQVqZrIij/gJSMd4nkz9P2x3tpD7JEU4IsQjFbeHC
	 Ha1wTbv6yDdyZbRA5NL57wkjYnu8E5/d8k536Ev8Z4wpz+gco2NGAbL/KB44m8Vu/LlCV
	 Hz2F5lbSBjD/onqBK/T7smw90JPyhU6WexhGOkoP3EoAIT6kdhxRlfcldBoqPn+hxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023080;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6HylqXMRq+7Cvy3CJMxMTptHeU97JMVI3wXh7+KloI0=;
	b=oNkczA1p2AR2Ftm0l5M2uNzX4IIwu3Xzv8+J69yEDhtY0V3LkIDDR5sDqgSpvH38ijOn
	 IBk9rLsrLJNHg3nQeNyG5owabJHnhv9+EYkAZXnzzDu+4BsB5DzYfzS0fiZETeufukNNF
	 Yzc/7z5575+WOgSM5fkOAdgpdoxkBJXoDYGheoSETEy7nSu/8mf+eSNNITzfXVTdyRaEf
	 G17s19JMbIeM/GirxMQsRPet7eGJQYoqF1nFoVf5ckOcEjZO3qsQgTFwg29fLvOy5omzb
	 sjkI1iN6yPrH7tO0/qzpW9KN+6jENuyIQkdqdMDBysMsUnKaRf1btOg5LZdOlJclpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYFXVooX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2912A606A31A;
	Fri, 11 Dec 2026 21:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYFXVooX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9D041F01563;
	Fri, 11 Dec 2026 21:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023080;
	bh=6HylqXMRq+7Cvy3CJMxMTptHeU97JMVI3wXh7+KloI0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SYFXVooX8mXDrIeXg9lwKQv08zlzdrsKhZoc/PTJypcIfVTBsG18/5ctYPuDsxFM0
	 3sZXhQuoFQ0ePHr30TDAN8dLpgRXB0KJmcUX9zK5g3Y3xOjnXnHCLT57Ctb2OtoNFt
	 hi+VEIj2D9FGRI6DT67eXGHHRuGA9USwOxm4NSCLpwewodJanXXczEWwWx3WDozR7x
	 hUBvR4lzXbD+fqFOXkxkuO6DODeudjdC2BHDMY4o7MDJjG4BnWTwdJniESbgSnNa0m
	 7lndULOIyKZeCXZD7ZzpwSP2j2k10l7B3lTXo6LPXMl21mNVoog+Iq8R/zgTSxH6vO
	 Ac66HHH4YQ35g==
Date: Fri, 11 Dec 2026 15:04:36 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: defconfig: Enable BINFMT_MISC as built-in
Message-ID: <axxk-VY-RBOPXclw@zenbook>
References: <20261210-enable_binfmt_misc-v1-1-f4f81c7db2e9@oss.qualcomm.com>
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
In-Reply-To: <20261210-enable_binfmt_misc-v1-1-f4f81c7db2e9@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:51:10PM +0530, Pankaj Patil wrote:
> Mark binfmt_misc as y to enable plugging in of wrapper-driven binary
> formats in kernel for arm64, E.g - cross-architecture dockers
> This config is marked as y in x86 defconfig as well
> 

Are you actually running such use cases on the upstream kernel?
Typically this kind of adventures happens on systems running e.g. distro
kernels - and this isn't the only config necessary to run Docker (if
that's what dockers refers to).

Please help me understand that there's a benefit to have this in the
upstream kernel defconfig.

Regards,
Bjorn

> Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
> ---
>  arch/arm64/configs/defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 815d609dcab7..06beb3641bdb 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -16,6 +16,7 @@ CONFIG_IKCONFIG=y
>  CONFIG_IKCONFIG_PROC=y
>  CONFIG_NUMA_BALANCING=y
>  CONFIG_MEMCG=y
> +CONFIG_BINFMT_MISC=y
>  CONFIG_BLK_CGROUP=y
>  CONFIG_CGROUP_PIDS=y
>  CONFIG_CGROUP_FREEZER=y
> 
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261210-enable_binfmt_misc-bda118ec1680
> 
> Best regards,
> --  
> Pankaj Patil <pankaj.patil@oss.qualcomm.com>
> 
