Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020042;
	b=Q3VLb4cH7KL+6WEsHlGAqT37JOxTPz86SINqay3fAZ6+pa95/Hez1VmEL/Wchr3fqWOA
	 oTuS27RiBqiRnXjbm5vpu/JmJFeCdE0OyvUYYHVVEKetAk8pc9q+6y6+z0r/LOZ9XHI9/
	 oS9NNvtGNywPjNm9ilCAWehtdcLLNyL42qQq2sWuj+dFCGmgEtduPv5GNF4m/fdN2kCI7
	 kQ+fcZkY2rmYc0/xxZlHI/ytezlalXR38Zs+HGziK37ss3qNiFLhsK2ScqMuN2DeXPgkH
	 co3r58POWcAXSiFdBpUbhNge61XGiVKJwRfq+T8LIeSq2iQ2vvFIG4oKmLsf8Z6h6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4dVVp/bNcAxY4vaoDeZpRe9DZ8jwp7AMbTNDP5Xes+I=;
	b=X94MIaR1ypsZuZaSsZnfNup3NFyNVTQHyRzAJaj1R3XYZKKEvynp2+oFAnOAR98pVCH1
	 O9cGryM+d5yjVN8EAw36K6Sw2e6102AQnqC8ACizC3AelchnUj//M+aZOlHlIEvMZixSl
	 wtGMiGTPZSwe8boS07TP2zNzcKgwrc3fgZDJoJTdtw/6viU/rxJ5A44L70a7MsBBoibBb
	 SMSH0Y0AVEsoEq4YX63X05l28Tu6MSJVJthmfglDM54idYojHfec0HQO34cY1RwrTiMBJ
	 +6cuhGu+n7Vle1RymPthKw/6Hc2heEfkDGpRe5tOsIzuBlpjZGhPduCLJ4I0Vmyg1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ3GyesK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F57A606A334;
	Wed, 23 Dec 2026 10:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ3GyesK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D22D1F000DA;
	Wed, 23 Dec 2026 10:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020041;
	bh=4dVVp/bNcAxY4vaoDeZpRe9DZ8jwp7AMbTNDP5Xes+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UZ3GyesKZeKmw091GBMffKBFZWQWZED3qArrwr701ULBcXe8w99W+r4qMXt0nxtbh
	 gkRzsJWhRZTAgT7wDAUGDt7WGZAS+gClChpMSgXdPOVFQw4tBRfRHobIVxaCdNvv2F
	 DtGJWWDh9WfWXsBp6HDsnqdLde4kmx6UZTi5RceVYmIX/vMTHLQ9Q4LTfF5rVZElBj
	 oKrlcpD9lxAfxhj6i5yvFyi4RyP1IAGPEOh8WiVXpskvEA2fE9pb1W6fl3alGvFCEJ
	 LO+27hh520NIK/IOR4SyqoWbEB6hPxUFlndCL9mHnGrv7jYDQS7pug+pKiqN/hp4R/
	 2S2zLPTXozWkQ==
Date: Wed, 23 Dec 2026 11:00:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>, linux-edac@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Albert Ou <aou@eecs.berkeley.edu>, 
	Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Message-ID: <20261223-wise-tested-bull-941ef4@quoll>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>


On Tue, 22 Dec 2026 20:25:06 +0800, lianfeng.ouyang wrote:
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
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




