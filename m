Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933963;
	b=Nwlqsjf0E7pVKMav4ChICwyh1Ur0i0NQ6fxzFSCVZmxSdqHqROAKDKTdml5w4REqzswh
	 hOooB7m6D7ZDbsFurQwEdvClelBNAe24BiDJumrvG41c1UW7REoMcOzRVXLyc36wUs5Uz
	 ICUTYYQuM93F/db0df2AaE/sfE7Mjx3YUkQRJ4q5E5MR0DMp5+lhjq2rt1Vko/HSdR6fq
	 eKZ6eEBInSZv4XJtZjhRIZd862R+pJ6zwy7RWx3/KN53bjBgI8yBgEp3LZg1bZ/4Q3bWH
	 pOF+Uxc/imUtKgHGvay6O1+xZqnLMWXMwf2gkKMkwCpQzE3rUE93SzYN8CQJRJlblug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933963;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cudDhw5PYL6oTZi3RVe9i6HJ5+/NTlbH5Vnlowjmoew=;
	b=4mxGTe9FM0PHBVr3lcxZ0A21lsFxrYN7sEbPeRcX3IjkVT7fXVAIoT5vSEeW79PG0a3u
	 vkTCjmENLcSg1aQp1kobmWY2f/SS0n7nud4lzzbLKt/YoZfrr7ZAE7bLY5YrjoUkv7ivc
	 qu4IrZiC2pdlDwC/wwOKTaWbcmymUHbXaGuCKj84lNbmJyVqWqjuGL0aXJytHMGoNN0bE
	 bUWkGSBBYnQIKUW80D4ZZ4TZP3oN6LlQGdfT29sXC/DICRMcpTwH0M1VMkfDCuTwp5H0p
	 kzt+3FSS6HpiHpzDRtfoU7hOpMMjWAmN+NwWzumBUGsKdD3ohl8b/U9wS7pBQ2u5QvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePYf7de3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CEA606A31A;
	Tue, 22 Dec 2026 10:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePYf7de3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABFD1F000D9;
	Tue, 22 Dec 2026 10:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933962;
	bh=cudDhw5PYL6oTZi3RVe9i6HJ5+/NTlbH5Vnlowjmoew=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ePYf7de3Q7OR37nMKpR+rLRdqR6vRr+9HfQeVFl9vqwYw3W0FlvtwGolFw7S/+0ca
	 wKO/BTXs1zhpCg5hWSvMLYSUtvMQrrEem88McufvOm7t0pLYLx5LwIoaACM+dsqq2c
	 x0tlI+XD2zlabyDkqcmhebskynppSI0TlkKOwthKeA5X6099tLyljUn7wXsd8hyef7
	 +4xM/prEnyt1r13OUTCZde/tTJLyMc1h6M/JrzLDf+L/mXGPSSWaE5vMkHMr5JRe8d
	 IVwXMzu6e9lf60tS5fwBViXzpU84td1mna6VpNZBbtZQyQ5+ycSPf0un2uX3tvpsPp
	 EVXqFb4QBoVoQ==
Date: Tue, 22 Dec 2026 11:05:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Han Gao <gaohan@iscas.ac.cn>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Icenowy Zheng <uwu@icenowy.me>
Subject: Re: [PATCH 03/12] dt-bindings: mailbox: th1520: add definitions for
 channel ACK poll flags
Message-ID: <20261222-sloppy-satisfied-mussel-a17717@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-3-248d1d2eb083@iscas.ac.cn>

On Mon, Dec 14, 2026 at 02:31:15PM +0800, Icenowy Zheng wrote:
> Add definitions for the channel ACK polling behavior for both sides.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  include/dt-bindings/mailbox/thead,th1520-mbox.h | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)

That's not a separate patch. Where did you add cells=2? This is the same
change.

Best regards,
Krzysztof

