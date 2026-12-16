Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411092;
	b=QyuL491BkkceEk2QqJZ0735tgLYZRgi10VVu9X0uSMYRXiA2ebTXgr2e/XZK/kUJIQHU
	 FQIQETqdDR+Ow3gPPZWRebqUg9XSCq2GQjOt577n1013uQc8VGYS3G604uL2y6byLjyDd
	 fWfVCzNnC+PtHzBR8RfiomRZQrVdqY5xIanikKNLHDGIpgD3Rwk5ry/pBFQNmTdq5rIDl
	 pjSGiAuP1tihiQjBl/L8EQRwfaOyuAGgHP6EQPa2v24rIJ5yHJJuWQDTXsMCBUjWB8XqZ
	 REg39UIsIxVhRfU1TO1ocIR3uBor0QBA/uxz7OcsOP9qMw8LICt2xdVQeDA9KZCo4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o4Q/r2QxNPqn/MojZ4bCJOZNG9npxJcqp4s3GnWpiEA=;
	b=DPmqepX8tJLbzfexVPI0Vj+HhUi2KlRDr8l7IG40ec4wF1MVE23R/OpfE6fWYdsqZOeL
	 fwR4rSjcDKN3/3VONsrpzRGlVmvCLlN3jrIXK7flz7OEcYv9tpnAu77MwI7dPtjNBCYXS
	 sH4Z28TTSBJnIMQZz+3yMXttu9ikYWjUHYB4PM9kQYRenLnt2BD/+CKsR7+DTxXXH1fP1
	 Q64HCDfap+8ChywMXcIycdyTJp3IRcZ6KuiN7UPckh007sILz0Ix25pKJ+ss7i9sIE/Wh
	 CB8rWJketKh2cfh1DvYH4OXedhi26tFpRu/6uIqOR9qqlmgc3odxYFXdPVbEESi2fmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LQ/IED5f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F0B606A31F;
	Wed, 16 Dec 2026 08:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQ/IED5f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264601F01562;
	Wed, 16 Dec 2026 08:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411091;
	bh=o4Q/r2QxNPqn/MojZ4bCJOZNG9npxJcqp4s3GnWpiEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LQ/IED5fP2EYY4RBpF6IhVr3ZP8KMFfKfYgFo0dq+2fHZAEIXZFVlSfsiG1JIhvox
	 7UTtI4bSTdgYURX77lZ9F5F30+khJ0r8GL9rEY4ftK3YtLCWIw0KvPWjyj0fN0ZUZI
	 Cvi5TQ72XZPFnGOrBWzz7+5f03prMY/mRnndKkaHAFzulboY+30UDV9r7ns5zpsUb8
	 uswu8/gfW3c7yQj+KuvqFCJFX+s8SzIOI/30838a0efblLDnPoC1I3Lb3PkjbXphud
	 J1RwOLxKOmoSIkbR3HaKHHAy8v1dV0dX1bPkdHf6a1wur5pPt3ldssxZm/ok6KU5Sp
	 J8Od26WDyutnA==
Date: Wed, 16 Dec 2026 09:51:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org, 
	robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev, 
	jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
Message-ID: <20261216-resourceful-fat-ara-a2adee@quoll>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-2-admin@mswin.me>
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
In-Reply-To: <20261215115827.1302369-2-admin@mswin.me>

On Tue, Dec 15, 2026 at 02:58:26PM +0300, Roman Linev wrote:
> The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
> which selects the v4.1 configuration. The downstream SDMshrike display
> description identifies both PHYs as v4.0. Using the v4.0 configuration
> restored readable scanout on the Huawei MateBook E Go LTE.

So was this ever working or not? Are the devices compatible? This will
have impact on the DTS users.

> 
> Allow the existing SM8150 v4.0 PHY compatible and use it in both
> examples. Keep the old value as deprecated for existing device trees.
> The generic 7 nm PHY schema already describes both compatibles.
> 
> Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> An OpenAI coding assistant compared the sources and prepared this
> change after checking the DTS correction against the parent schema.
> 
>  Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)


Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

Best regards,
Krzysztof

