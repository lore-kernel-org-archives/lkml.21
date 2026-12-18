Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575286;
	b=GrHBsBO2i7I5Gc5j5euVcQWPR384+qslcDbm4ouqhDLqr49R7rg/Sv0puzqN7sff73ez
	 SWRReKZBiQN/Yo94a6/B81RGIsZm52UBOUc0P9PxBan/WUVVlZY7DoDS2WareHgAbDLOV
	 1rhrNUr3FRfLxBY5WRedyfLyn/M9bejqxxnGJX+NiYdROnFM/pCyJ4cyl8wjq23bC73OG
	 lOihFlMLt87MIOUEblzF8aFHUXCOYT5RGeExnib5EgxXuee0JtZOyCKz7yHohhDNYwGmw
	 XABFMcm965R3JjWot9o1q0mFew3IzIyWhfT7JdzjD1nZsUDGkm2OCzudMBi1aYjoq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gGGW2NT4FkQ7S4pOwiNjRhAtXH7uDrZyGkE5cku7YS4=;
	b=voZw0yEpemY7qGPpxmU/uNJ1criWiybitO1L0XDDqrFyMHBkRacXchZvfoPR2bZWjVWd
	 AbtLzjw3MRdTSFL1+8Sfn8qL/4fzhxwboDu/o5rhuPtuuD3GNTpzN5Np/46qf0zoQekih
	 EfeTGmZCip97Ej4o/Sx63U90Poc6a7QeQgnhqkLWbRAIMci1hnJKdh7O2ivV7K2yFy+qp
	 cN481OgaU260cBysAzOEVnyOPG8eXaAiYNuELu+ayN7n7fI+aJJMlJuFgL0+HJbJdhsDe
	 GTOnqDePc173XuJWOz80F8THrNiHgBEChWFB98SS4S3s0IM/TqQKAFhZmajGEVx2Hmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtmVxhZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB8606A31D;
	Fri, 18 Dec 2026 06:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtmVxhZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF32C1F000D9;
	Fri, 18 Dec 2026 06:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575285;
	bh=gGGW2NT4FkQ7S4pOwiNjRhAtXH7uDrZyGkE5cku7YS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DtmVxhZdI3f2m2XLKqWiIUL5i0IzxTrIJcILAlCJhGuQ1iEK4vyC7k2VSgkBOyKz5
	 EuQBLM6tBiW9nGzK6ulLKVMPeZsPCCUhYVyLmXp0c7Hq7ezndkDfiFKWtJWPVUBR9B
	 rUuMvvYAFs4f5EC5tPv1PUDVV49eV8Zinc0ry1z70K43Gfp8HvXmJKt3jl2PVeykV5
	 ryu4jDtpJkQNwtuPyoXpuM1ku1Kxfg4V1ab7vmeh5KsH8xB+Tl2IRaKKL7Xe/1hmN7
	 i5/7CtYEyMt3bFfVxneh6T48en78pednKPpz/bnpS2V/PlWekqvtlXmlhHXS1xOfJU
	 PoaN9tDYeMfKQ==
Date: Fri, 18 Dec 2026 07:28:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: reset: Add Synaptics SL2610 reset IDs
Message-ID: <20261218-terrific-thoughtful-angelfish-c4bd5d@quoll>
References: <20261214151910.16693-1-jszhang@kernel.org>
 <20261214151910.16693-2-jszhang@kernel.org>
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
In-Reply-To: <20261214151910.16693-2-jszhang@kernel.org>

On Mon, Dec 14, 2026 at 11:19:09PM +0800, Jisheng Zhang wrote:
> Add reset identifiers for the SoC and MCU system control blocks on
> Synaptics SL2610 SoCs.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  include/dt-bindings/reset/syna,sl2610-reset.h | 80 +++++++++++++++++++
>  1 file changed, 80 insertions(+)
>  create mode 100644 include/dt-bindings/reset/syna,sl2610-reset.h
> 
> diff --git a/include/dt-bindings/reset/syna,sl2610-reset.h b/include/dt-bindings/reset/syna,sl2610-reset.h
> new file mode 100644
> index 000000000000..909d63147692
> --- /dev/null
> +++ b/include/dt-bindings/reset/syna,sl2610-reset.h
> @@ -0,0 +1,80 @@
> +/* SPDX-License-Identifier: (GPL-2.0 OR MIT) */

Use recommended license from checkpatch.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

