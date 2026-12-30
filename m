Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653452;
	b=Z7Wk5jhGHjQyfZ0qoFgLWK5SqqzHqqkzx5IZaM8+IHEksgHTmBfYiGJqgTCzuuzPd6y5
	 UPBvW/8UdmUMabLh3XzDQ40jGAmGHYjDJnCeu0HyzdPg8jiub0IGFvB/x2dJ5rV0twMjo
	 PLe5bkgcHMkpL557cR1nybBE5cIwH9LIFO8KzW7lmHTb8TPhID537AC09I8ZpVlzr4yIN
	 ABfJgY4C46X85VYG22Jy/i0XO822W798tGDVcrgx/ABOzMgKQKIDPyWdgRDMepoy50u7M
	 Jp4GnI9zJF/Efnr67ufVPN0eME2vWfcZMCnrh4VVIxzW30l3yrRf0KBpwbfhjVvq2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653452;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tYwidot9oj0nwHwpVsF8jtd5U1tM9DF7lc2H8sWMoso=;
	b=J2W8atD68mdvSENcgutykusOtAcwfW+v40QKp6Fl3mjFjUIoKT3DtQ4xsMGtj1t4JNOq
	 sdQnjRDfrEwzZ3eDmKe3oOCu6676GHrNaIFW+OCI8XY2xQ87ofSEFuYSCJ1rDC53847uj
	 9gBjxzXsALlQFDL8N95k0uK9OoCaX3LEVFVg1ML5ZgERMJ3w7cZvK7xqz5QCThOoUmiFB
	 0tR8fQHSZwxn3kOiHJ/AhCUIjTQOt/cuUbTwzzh7DFGhQs6e+nZUhvh4PvSVq91Rm+w97
	 kb9Xu6vOOwQTwPqEraIDwbvgO/+hZmSHkSLOIjaDUJ58pstYyFNzjbWzX9bZmlNZMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K31UMFnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0BB606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K31UMFnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6AB1F000C2;
	Wed, 30 Dec 2026 17:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653452;
	bh=tYwidot9oj0nwHwpVsF8jtd5U1tM9DF7lc2H8sWMoso=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=K31UMFnS5R/EsR9yqd292dKOmlG10AMJL+g2n+aq4ovHma6cJ6S9R7GaYM3lsCAz5
	 IhST6ZIMk2ItAVvJ/DLUdQBqeaPiGAyayCN/51jr+kHSODY29V3Zx+bj+x8wWyCTnz
	 Ep6mKW0BdBlqaTFbpRHI11QuUo36h/Tf3lUZbF+epIXGKwqfI6YWbXhYobU8JOVCTr
	 Vlr3ljJeguldtuvJkHhau0VBoxjuU3feUXvSFGWT80zlxBGDRyTTmIls3yKEVA+DhX
	 widR3CTB2Uok7sR68M/Ku1qC0QuI2nFORW9Yc53ay6s+LnugxGFsbVEGLjbj1gEH0b
	 5yu1r8mK1VuKA==
Date: Wed, 30 Dec 2026 19:57:28 +0200
Message-ID: <d6083d3a1ba4f812f846f66af296224a@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: elbaz.koby@gmail.com, ogabbay@kernel.org,
    kees+treewide@kernel.org, oshpigelman@habana.ai,
    dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: add missing unmap in map_device_va()
In-Reply-To: <20261117092320.1267136-1-haoxiang_li2024@163.com>
References: <20261117092320.1267136-1-haoxiang_li2024@163.com>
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
Content-Transfer-Encoding: 7bit

Hi Haoxiang,

> Unmap the page pack and invalidate the MMU cache under mmu_lock
> before continuing with the existing cleanup.

This looks good to me. In both error paths the entire page pack
is already mapped, so we need to unmap it before returning the
VA range to the free list.

I also checked the rollback paths under QEMU/KASAN with a mock
MMU. The tests passed for both cache invalidation and prefetch
setup failures, including a case where invalidation failed
during cleanup.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
