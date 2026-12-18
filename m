Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558157;
	b=I0HjL8BZK0KEQK7ed3kxvUWyzLgWTrb3UYg7MKFiGPEawo/El5TuQ5zp/EZ1dk1G75r4
	 NLfzpADMfwuDdb4rmYC8cGdvx5VNdVAoLHzLh1zcNVOQ10cMJ0dl8iCziEc0Vj21e4Ns/
	 i8vSNOBXf3d1HUIP4EDfDVVj1mc2An9jcN/b89CNLDTRMZy3hpdvIM4Xxh3IlKqZmDzT6
	 6fvxtxc08hVyFWht5fFBa3d0Gp0vUmfz3jNAuHbJsXLPmTJd7LJfaCr9e7bX5dGLRKouP
	 w19uscPvGcz/3OfgGwY2mUOPSxkUGRROAdDOwlgV7iE4rcKAaipHApkHed+JzUrjLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HRkP0sY6iUpLz9zjGsycmUUXWYsQqQ+F7SBhNGf82z8=;
	b=ZL0T8Ica8b4JQ1SL0NhzeoXv4BWn86G4DQp0f4cD0cJPeOIrjRh5jiVvW0Fuk6nNEPL5
	 YwgdQ55BdII2yjubGxsFR1DnSCmBNhq4RNqZod8NNLRog7ZlUnNBLBaDDX8T/O2j9YfTo
	 EYiEE/mC9O3F8oq/aomP4pkoNypSjKZBn7yxVF2+1wmdHTUn4EfPAHcP1WZTfEupa9T5c
	 bRVCPXzS7NH/mse40GpN614bnTCQNQXlv98er2H9GQQi3G11fEtFzIdIwMBmUUF7++sF8
	 RPwmylNNV31Sfy2T/qxth8w9vAhhUfTn28D5GLbvTOL+Y3UGNUZV1s2G2R4glNZbsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2YV5Ve2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95983606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2YV5Ve2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8D01F000D9;
	Fri, 18 Dec 2026 01:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558157;
	bh=HRkP0sY6iUpLz9zjGsycmUUXWYsQqQ+F7SBhNGf82z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2YV5Ve2jHpqAXMQwwZzFxR8Bau8gBw0AdKT3ANoGgbggc+6JfPDGkIqDKzQxOHvo
	 ZHE58DAIBSYBXgHjXwsbCdFZQUjHsr0XKMlWHKHT4huVbbrCe//63jRp9ItXxdUwdD
	 wxpFDaxLH9CQ9RUpe8onS3x84ZCnFN5Mnsr2mq1A/KkRLWg7yYbYg8VRCBiVuIPbC9
	 snXACe8Ex/9yxU5E7aws3BzWAxU0Arxh1qmuWjsTHQ6X7oM+2rzCoicfyU5jm3dLHv
	 0DybD8UBt3fntBls/ZE8jIydWVT12D+nWI4qJOz4ZTAmHLHzZeyek4w8Vl3a9h8G0h
	 p9fnRvC8i7RRA==
From: SJ Park <sj@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	david@kernel.org,
	hao.ge@linux.dev,
	dennis@kernel.org,
	abhishekbapat@google.com,
	souravpanda@google.com,
	tatashin@google.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling is supported
Date: Thu, 17 Dec 2026 17:42:29 -0800
Message-ID: <20261218014230.181818-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217164853.3671152-3-surenb@google.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 08:48:53 -0800 Suren Baghdasaryan <surenb@google.com> wrote:

> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
> enabled, so every percpu chunk gets an obj_exts vector even when memory
> allocation profiling cannot be used at runtime. This includes:
> - when it was disabled with sysctl.vm.mem_profiling=never;
> - when it is not enabled by default and was not requested on the kernel
>   command line;
> - when it was shut down due to an initialization failure.
> 
> If kmem accounting is disabled as well, this vector is never used and
> its memory is wasted.
> 
> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
> instead of the compile-time check. The early parameter is parsed before
> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
> be turned back on after boot, so profiling can never get enabled for a
> chunk that was allocated without obj_exts. If support is shut down later,
> chunks allocated afterwards have no obj_exts, which percpu allocation
> and free hooks already handle by checking chunk->obj_exts.

Looks good and make sense to me.

> 
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
