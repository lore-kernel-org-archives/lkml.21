Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455547;
	b=piYtnHltu0C6rH3ag6GV71lmGoxEmX6NMzzLAoBdyHR3XYlBnOrbs2qw+iZXcK15xdbO
	 7Y39qnB+fYs2wTbkhfrJbtEL8DawFWRS6W29lnUtwTifj/869Unwi65BYbxm3uPRAi0ZM
	 3kXRtJgczrzkKs9kko72Y+ZHbFLkvfPUJs6lGJp4J2X3sz/yYRLa4I1IjdlYcVklCmWBu
	 MbZDS0DPHomwi7zm94vyGgj/qIiFqgqocqyR/JPF7PXI5j7vP9HFyzLNvfD7tduuQKeXx
	 tSAOn3uS9cqJDMAXh9sTzrKly4qkYWvl7gEhjtIOoT9Rk/xr7GSzptamKmlhKGygtmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455547;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W/8/js9CYO/8CYx3oKQQTBu7gogWwy5J2R43w2+Vn0g=;
	b=ItjmzNn+NjjMMOLapNQ6lMp4VJQp71gg6rp2nz9f9glSXu1yo6CBke2cclrm70Mm6Cgc
	 CojptMRPY86xUHkdKVwcJHgdk8piJFEc8Jjntj/lylhQwikdRKPog0vjoAyUUSDLElb6h
	 2lhECsrRYQItj5T6gIA4e6BGsicGUaamkeEY+tXYACc+NeA2Q/9OA72a11Sz75+AFg6X0
	 zXBNGzyganzGwLKuqVsqWUTHdvKlK9aEHhH3iSvYQQLBL11/Gcb/hvo4W0d0PCSJqtwmi
	 LotvJ8MgZveC3c1W7B0/CGcaeUvuIj+KGpcHLoTPKuw2EpERcU7SKDSUoItVSknJlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PusQjr7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B00606A31F;
	Mon, 28 Dec 2026 10:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PusQjr7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49331F000D9;
	Mon, 28 Dec 2026 10:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455547;
	bh=W/8/js9CYO/8CYx3oKQQTBu7gogWwy5J2R43w2+Vn0g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PusQjr7ZcgGr2ZsVeloz6Uu262cgpEDFvgIedP0uMjN9V4ImY5u9huCo/ogPSrsTL
	 MbDKEIXuzcU1StQ5Yj4NIGLf1sJsGqTNg71BrVWKga6jQXEGKGiPEEjjV0FZQsE1ww
	 v51JfBJF4cqb2sC87xofuqGDzuo8s9nm+HlPlPmtJf1FWGDtCvaPivcRHqwnD6QVno
	 bXTKikSooYMP85b8kyRUnse2bYeivTpHpGNNN1ILopMgeNiWsDHm8oweqOnenXUmIy
	 bIinQO4YmWZHIAYujd124G8u60KuM9cfQIofbQtu73nhQQmcyLqxoZIi4QsZSJyuwb
	 K4KaGx76vf0VQ==
Date: Mon, 28 Dec 2026 11:59:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ninad Naik <ninad.naik@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH 5/7] arm64: dts: qcom: monaco: Move platform resources
 into monaco-embedded.dtsi
Message-ID: <20261228-serious-fanatic-collie-1ef5f2@quoll>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-5-39a5230075c0@oss.qualcomm.com>
 <6334389b-225e-4346-9375-1c273831c3b8@kernel.org>
 <ebddc0b9-5f9b-4da5-8af8-df2f047ca936@oss.qualcomm.com>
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
In-Reply-To: <ebddc0b9-5f9b-4da5-8af8-df2f047ca936@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 07:14:24PM +0530, Ninad Naik wrote:
> 
> 
> On 12/16/2026 1:32 PM, Krzysztof Kozlowski wrote:
> > On 16/12/2026 08:49, Ninad Naik wrote:
> >> monaco.dtsi is going to be the base device tree shared by both Monaco
> >> variants. Platform resources such as clocks, regulators, interconnects,
> >> pinctrls and PHYs are managed by the operating system only on the
> >> Embedded variant, so move them into monaco-embedded.dtsi.
> >>
> >> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> >> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> >> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
> >> ---
> >>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 2458 +++++++++++++++++++++++++
> >>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 2208 +---------------------
> >>  2 files changed, 2461 insertions(+), 2205 deletions(-)
> >>
> > 
> > Srsly, what is happening here!?!?
> > 
> This moves out of monaco.dtsi what Linux manages only on QCS8300, such
> as the clock controllers, interconnect providers, OPP tables and PHYs,

No, you removed 2400 lines and then added 2200 which is completely
unreviewable. Look at this diff!

Best regards,
Krzysztof

