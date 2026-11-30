Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036282;
	b=VyowiVIPbrfMafSWn+5+Pbk6PhJaIZ9sBSd9fBsjNPbc/1cy6sRCipeqMMicHTH6ZDTy
	 DU941eBF8zS6eQ3WG8oEP8TJop8DkBxWfnazF3ZY6jAQu4IkW1GymUfvvDWr5GJdUWDiF
	 opJS7GS8RJ50fbB47fpIQc59UdkzNFoqLw21HHxkrr6iqqWfT5ThwVkHWw+kuOmSaSt/d
	 5ZCvo+kY89CRzeI53Uw0YEA75zM2rAURpQr//HaLMQXtCUjpdLIKNqgrg8TU1TCCDo0zU
	 tfAjHjZXRA/tnqFhJNhs+CNWUcykndUDepYnixWCo8sy2+2ieQtLTV0fWlVjVkXQ5tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036282;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iEse+yWjCBQojxbBybJTcvtb7x2IxaUpn0MG3yr1aDg=;
	b=WlmFUMLK04Ir1ojYr2EeqDsUkjmoYinjUVYKszJgCRcJPrdiCegOJGebmvk2evH15w8d
	 x/tI3JL196xAHJqWNOLBSjPwjdx/BXi0pSQaFzoT79b7C1onRVID9khbrdY1FwOrs3LOE
	 meF0AFX7TpbHQspCSuUz9DrdMl3pEz+7YBVYYOhdLExxR/qOS+vUSLVp4DAtCEWmEcwQh
	 4iaKP0ghxoGnyyfPJx53FyVb/fIuYhXiDZUR7sJ4+RKbCm/qGGhrIcT60TZj94/OuSy8e
	 9itkAoCnocRBDLcsL6U/gVbxiakZBk3sm+BiZvdto/wjBy9oaESlDvz9uI0oq93Gt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o7NjyJQ+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4207A606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4207A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o7NjyJQ+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C22F41570;
	Mon, 30 Nov 2026 02:57:58 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B22C73F86F;
	Mon, 30 Nov 2026 02:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036281; bh=3lFmPoTaWQk5yYTMpTnvdouSWdJHNfW739vHEhJK5aA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=o7NjyJQ+HTNBuiea929Yzk5htvQpLbxZuFMyrJM1jWdV4+NFVFy//ko6y00+jFLle
	 BV/zM7xGkTvNNs2vMDELKUjno0DG5ijh/pZTS/q6KhefxoYFG8Ig4HVNKi8PoIf1yY
	 QQm7E1zJ3N1BBIkDBoACOpYISJfBqgjUYbL5WfMg=
Date: Mon, 30 Nov 2026 10:57:57 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] arm64: cpufeature: Document BBML3 exclusions
Message-ID: <aw1WtSI5iwsXqZN4@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
 <20261127151157.406111-3-ryan.roberts@arm.com>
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
In-Reply-To: <20261127151157.406111-3-ryan.roberts@arm.com>

On Fri, Nov 27, 2026 at 03:11:55PM +0000, Ryan Roberts wrote:
> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
> index a8a1a73ba1b8..710d44a30d29 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2010,7 +2010,28 @@ static bool hvhe_possible(const struct arm64_cpu_capabilities *entry,
>  
>  bool cpu_supports_bbml3(void)
>  {
> -	/* CPUs that support BBML3 but dont advertise through ID_AA64MMFR2_EL1 */
> +	/*
> +	 * CPUs that support BBML3 but don't advertise through ID_AA64MMFR2_EL1.
> +	 *
> +	 * The following CPUs advertise BBML2 and are known not to raise
> +	 * conflict aborts, but are excluded because of errata that can cause a
> +	 * load or store to livelock when changing mapping size without
> +	 * break-before-make:
> +	 *
> +	 *   3043240: Cortex-X925
> +	 *   3043263: Cortex-X4
> +	 *   3053180: Neoverse-V3 and Neoverse-V3AE
> +	 *   3683289: C1-Ultra and C1-Premium (before r1p1)
> +	 *   3696239: Cortex-X3
> +	 *   3696242: Neoverse-V2
> +	 *   3696244: Cortex-A710 and Cortex-X2
> +	 *   3696250: Neoverse-N2
> +	 *   3696285: Neoverse-V1
> +	 *   4196850: C2-Ultra
> +	 *
> +	 * Cortex-A510 also advertises BBML2 but can generate conflict aborts,
> +	 * independently of errata, so it does not meet the BBML3 requirements.
> +	 */
>  	static const struct midr_range supports_bbml3_list[] = {
>  		MIDR_ALL_VERSIONS(MIDR_NVIDIA_OLYMPUS),
>  		MIDR_ALL_VERSIONS(MIDR_NVIDIA_RIGEL),

This works for me. Thanks.

Acked-by: Catalin Marinas <catalin.marinas@arm.com>
