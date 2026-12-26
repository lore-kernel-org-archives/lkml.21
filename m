Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317454;
	b=r3avGarW9S5W8FgGJi3pd6yyYMA3HCGnRIPuLE5KS5Rpzvd5qeAsAs1Er2RzMtpO8SJH
	 vuP10ZwPYwemvu0O3tXniftuPmv9rl1d/vYG3zcWopRVfpojc3N3lApcWFHAyiIT50KSM
	 +Zq5hjpWKh+ryb4fcOMzqOCcoYdGViQiFziRAP/z4Xgmugx1XYPJjCcKv7W5RfFhOgc5A
	 fuhwBaQqDBD8Jl+oajJ5PqgrYimmuwWYpUeB/OPuvsBeTyMOyxK3Pz8EQ/Hw+Kb9/lI6X
	 qQTPw+oMQKYxlWvH6TGMjcfWojLRA/+yluIdw0J+5x052GItllwhuQnOCDIs0GiiuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317454;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9WhJiRABJVg5YiVC6BX6BJjJEZ5w4easez+qNCvNrjQ=;
	b=fIJ3gX3/P4CZIAXLd41BIuHQoSGLVTx56d7Jy0aaiWqxsy4qh9MQnFKFXlHxvYsDf0rI
	 YqrV1bvnAORNsJ8w26+TKPVSX8IfkmQa1MLwjq6Rn9VZ2upSwRa607BZ8sJhl6ONPWuCP
	 XQA/c8gujd2sqcGGgV1xoNFAugwpUDXOaCKWl9ophGfeZ4UhSjPem9Q9SVipzXMGIbaxR
	 8iJraTp9Q2b9aM7jkXNKKjQ+78yk6YnFRHMFDMGLg9YDVuyLT4Pn+N8gEeVfZbHRv/Y9c
	 ME80sBvIb2u43mmmvyTAPZ1uduc+eULWVe0T5nIWt9GNC69gRSKwg7lYHP4KxwM3axA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYGkEaFX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB911606A31A;
	Sat, 26 Dec 2026 20:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYGkEaFX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249DA1F000D9;
	Sat, 26 Dec 2026 20:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317454;
	bh=9WhJiRABJVg5YiVC6BX6BJjJEZ5w4easez+qNCvNrjQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iYGkEaFXoiFjMuQEdjMxvT1ZCazoRuS+REXtgWETisk4Ztc4VhqoETD150r9xr5R5
	 Ua0qOqbmzFsCC1/ugAJLoGyugPfX5LT0cV2mC3owiysy9vU4TXChKizUL+RdmoGHlG
	 tGD5+F38RErSmOPcmw/kNYIkbjwqRWk8xLOZn+5v4kJQqyo9BhdM1ZQ56ehUCmOj7G
	 evTH8nR4n67c7F1+Kv2gn2HUi5nYcDpsAtRZlmgPgDx8YTeklI80YBKRNkriH/lpgY
	 ku+fWQVFJQAxaCRt8ViLrgntBTQdZVOmwVsGDl7RRxaXYILgYRj5hjXE/0qvQWSqEC
	 ctHZ1Tzn5f04g==
Date: Sat, 26 Dec 2026 12:37:32 -0800
From: Drew Fustini <fustini@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-edac@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <azAljBndl9mbvFTk@thelio>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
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
In-Reply-To: <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>

On Tue, Dec 22, 2026 at 08:25:06PM +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> Add a binding for the error banks that implement the RISC-V RAS
> Error-record Register Interface (RERI). An error bank logs the errors
> detected by a hardware component in its error records, and can signal
> them with a high-priority and a low-priority RAS signal. Each error
> source of the component is wired to one error record of the bank.
> 
> The RERI registers do not tell which error source a record belongs to.
> Describe the component with the standard "label" property and the error
> sources with "riscv,record-names", one name per record, so that an error
> can be attributed to the hardware that reported it.
> 
> The first user is the StarFive JHB100 SoC, which collects the SRAM ECC
> and datapath parity errors of its partitions in RERI error banks. Its
> error banks are clocked and reset by the Peripheral-1 clock and reset
> generator. They do not record errors while the clock is gated or the
> reset is asserted, and asserting the reset clears the error records.
> 
> RERI does not specify how the RAS signals are wired, so only require the
> interrupts for the JHB100, which wires both signals of its error banks
> to interrupt controllers.
> 
> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> ---
> Changes in v3:
> - Only require interrupts and interrupt-names for the JHB100, RERI does
>   not specify how the RAS signals are wired, and use edac as the node
>   name in the example (Drew)

Thanks for making these changes.

[..]
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: starfive,jhb100-reri
> +    then:
> +      required:
> +        - clocks
> +        - resets
> +        - interrupts
> +        - interrupt-names

sashiko reported that this rejects interrupts-extended but that is not a
problem. dt_binding_check passes for me with dtschema 2026.9.

Reviewed-by: Drew Fustini <fustini@kernel.org>

Drew
