Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525602;
	b=IGf2Ah84zwD2xxBNEXOtYwgTXIXI+dBM/HIWvSdJ/tygxQBOFmQBn508M1DosvIBSx+k
	 l0xY4ejkrLtllf6oFpSJwqSzanj7WHbziKbMqTIcjVsKs7h/bGX4A5vealwI3KC7Xpv3Z
	 MXYousLcnxTKtFiiYQzOPbA+K/U2Ae/mSSIahltlTpVUNs3lV+qEfWKC7a7JYSg8fFKsr
	 Qbh87Cuo/CqmFRActEmCk3WsCNn1JVkuqIpwteaTs/0cvAWwQCDwQg9agsV6Q+Z//2osc
	 /bsXpXaBMod3FuOZ0xoK6nZ+JNDCsGhH8wGWW47WfvoY0WJyDV+Y4x+Mdr8LT3n+bqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525602;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j5jMoqMF75rgVouyQvN4ENnYPmvFkrekSzJvdN5+TDQ=;
	b=t0nEXrr5SDGGvqQO4xq6zVexLAn46G2ea3CABTddEemCs/sYAAtrlUgyUQicbRod5FkL
	 0rNzRG6CKzMqcY4QLttBvzJBPZvOCBaf67XbXm7KwY1oeJGiqCjc0YcWjxaaX9xzKlLy2
	 Ajon2FC+VPaHUc0msTJbdWJ55rLAeiNawDTNRoMEjlGPwiX53n3tAoV1g96rYfGDBtEB7
	 xABUkYhY54LKz+0As8GHz63qhEkBj97KyMSTBPfihW32rtn1psHBVEWNgrrx/d1etGO0H
	 XIMeOaprqYM0CkhcH3IrQcCXJNTzr7G2awHSQSgNGL2HtRUK0w0znLPZiWz+qZQv8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPzhZlJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29F1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPzhZlJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEB91F000DB;
	Thu, 17 Dec 2026 16:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525602;
	bh=j5jMoqMF75rgVouyQvN4ENnYPmvFkrekSzJvdN5+TDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPzhZlJYJ9cAiAf/x0N2xzaNIYjTCFcvCU7EEAVxE5UaIwiqb9Km1RgYy2FLuZIaD
	 62dkc7dHpbTqlMJmo5a0kT31dxuwEOcKv93p1KmM6uyFPpL9/cviF2kt3J3IZuibVi
	 i7TNFPUpfp+oU5+rPc6ws/oHFHOgDFfQrTv60W4nuKg2M5NAXldg6LoSBPdWAraNNO
	 22v8EGKgX/ESq97sRmCEME0PdZsqbDWpysINlFbX6uaGEbnz6g2OZl7euSJTGbkhyQ
	 jhCWqx5cnGKnjBeM7wFMSBpNkKP+7IboR6PSimK5oUIH0kCKlHupqYjLoS7DPADXzT
	 vMuzgXahrlYPA==
Date: Thu, 17 Dec 2026 16:39:55 +0000
From: Will Deacon <will@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 01/20] arm64/sysreg: Define TRBSR_EL1.EC event classes
Message-ID: <ayQQW1ndGqe9qd2G@willie-the-truck>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
 <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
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
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>

On Thu, Dec 17, 2026 at 04:02:40PM +0000, Leo Yan wrote:
> TRBSR_EL1.EC identifies the cause of a trace buffer management event,
> but the sysreg description does not name its architected values. Define
> the five encodings as an unsigned enum so TRBE status handling can
> refer to each cause by name.
> 
> The values cover other events, Granule Protection Check faults,
> implementation-defined events, and stage 1 and stage 2 Data Aborts on
> writes to the trace buffer, as specified by Arm ARM (ARM DDI 0487 M.c).
> 
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> Reviewed-by: James Clark <james.clark@linaro.org>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> [will: Added BSC codes for other buffer mgmt events as well]
> Signed-off-by: Will Deacon <will@kernel.org>
> ---
>  arch/arm64/include/asm/sysreg.h | 7 +++++++
>  arch/arm64/tools/sysreg         | 8 +++++++-
>  2 files changed, 14 insertions(+), 1 deletion(-)

This is already queued in the arm64 tree, so please don't send another
copy:

https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git/commit/?h=for-next/sysregs&id=9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d

Will
