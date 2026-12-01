Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167956;
	b=DO+GbX44ExI0t/8KkqZEUtp3xU3Oi2kwLQbo6AgqLyj8M/FKUunnlPzlmipWL1X0wIle
	 oLdJTHziTBuwuAe3Yyv+UeJU1j6hFY4Qwx5RY1VrxI0WNhKZQnHw/8Vw86jL8pvsKtp3y
	 PrhzewJhh9hOgU5Mq5iMnmAhnylxlqo+1lnJqDH4mEOdvy6UBbpq6DfAikOUlzVDECnHO
	 stXSc0LbqkioSdo28+n6YZXmusvHntoOu3ZS1KkTXQOGvfmuHcp/dN5mb/Ln93q67cwEU
	 fTsYjxvLXz1vbHeBwe9jEoD3Oo/6+8906A0Kd7kYBpxRDNQVwChQf/b5sx5GpK52g9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167956;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=zDZmNGILwgpHCEXCQ75RmBAPtCeC1RIV6vUE+YvmTkQ=;
	b=XgD7As+1NcvuxUwSolgn7qoZ7yLVUVpfm6/I0OMa5B3+qTkJW6JcqoRyAukXijqwJjTd
	 I5TM1WkcSwy3vYZUClizLneKKySsE9nc0IAEkxJjK+SCiwrm8kRlPvpdSQ6PlVc9vBGgW
	 l+h+AMfMh/X3gD9Dmq1qYYfQ77T+XwmcrUymgAsgLi5Hgl6GZNxiqlDM4QN1/e6JaGzzJ
	 fLq8E/zcnkZ9gKwIIKyFjik8f6TUcSDALFTxqWhUrBDYva/KXpWBZ9UaLIXKB9TaCltW6
	 fm0fS7Y06EDeXkFbP/re8n1f0cu5LGHbzbtmwE0hkRHafs13W+710T805PI+mTdUjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv3KaGYm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A93606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv3KaGYm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDC81F00897;
	Tue,  1 Dec 2026 23:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167956;
	bh=zDZmNGILwgpHCEXCQ75RmBAPtCeC1RIV6vUE+YvmTkQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Sv3KaGYmj3RHjKN73K8XksNX2ifNGI65EEbJhnMo+RAti1x7dW6ZhXOb6QLNQzyi/
	 Wd5buywkftnvSqK+BKo5NKdZ33uayrkxzxNznnbHriD79MuxFStMK2d9GptzR/e+GI
	 FfL5pQWS57rvpUjPaOZv0SWz6Xnkxr0K1Y9P8mXzeWApMpZvON+jE8pO3ePhYzJnIp
	 bkjdNnve+VIC2bY7K8QQVctoHixQU2dZMHxcCLzVk+13ZJCh8LoJmvKW7ab0ARwavP
	 B/69lUEAEq6atKvNx61DpdS5gxPbzkwEDwAOZ/ZaSXj1Z6cVzTexgeJ4lp+G+XO+do
	 +Ha1ADeQOoTLQ==
Date: Tue, 1 Dec 2026 16:32:35 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Samuel Holland <samuel.holland@sifive.com>
cc: Paul Walmsley <pjw@kernel.org>, Anup Patel <anup@brainfault.org>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 1/3] riscv: Drop CONFIG_RISCV_ISA_V_DEFAULT_ENABLE
In-Reply-To: <20261007085126.222688-2-samuel.holland@sifive.com>
Message-ID: <44e09309-b110-9f03-778a-67ee6e41e5ba@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-2-samuel.holland@sifive.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 7 Oct 2026, Samuel Holland wrote:

> The ability to prevent userspace from executing vector instructions was
> provided as a escape hatch for software that was broken by adding vector
> state to the signal context. This appears to be unused in practice, and
> creates confusion in the extension support returned by hwprobe(), as in
> this one special case an extension reported as present by hwprobe() is
> unusable.
> 
> Since we believe it is safe to always allow vector usage, start removing
> this functionality by dropping the Kconfig option. It is possible to get
> equivalent behavior by setting the sysctl at boot via the kernel command
> line, but that method will also soon be deprecated.
> 
> Signed-off-by: Samuel Holland <samuel.holland@sifive.com>

Thanks, queued for v7.5.


- Paul
