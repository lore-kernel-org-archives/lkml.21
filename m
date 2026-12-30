Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620104;
	b=KxQXD5ILd8D7oUj+HpbVV3dhNSFxBooiBZPkMdEuoR0bGxUAcWIym0Xe6E+v3irHTWSK
	 SN7rKkNhJUibX0w8Uq/60duuwSuA0HSsLsIf65FUtarPcpSt8kGuAOZXs7XYpbetW2yRc
	 YrOdJQB6LWbR5OvNzJSC85AMH7I/y+XzNn93EQLy1kzVoq0LFCGx5yKskeoxumPR6dUZJ
	 1ZQoznGpJLnY0Arju93hQL4JeeDEFDWf1kinbtZazzaTouFAvD9cQPfTPQTZdOtT64kkO
	 RLpHFUFmHh+AUM0dnL/QsYmMt0Park14jaeGBbbVK5NmLPJxoeTe6HNpmKT3kLl0PTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7RfiCbg4kUAE0MNUrORVzgCbUOaPxWGNEQVoCovpH/U=;
	b=pB6zrNFtqxiQzLZfPELdEN7Um+Univ4mN2X5U/ubBFTh25B/r+TXWR3beurgTcgn2bWE
	 piXy19QuP3cKj/fayFxO9LVwWRL/dkQQML3Lp3ecEaQjAPlcxW7udxgu5b63AcAI6Ye9E
	 Beq1ujRHHicGI9pdQfRe4rMhGnLTSIfwijMlydECKDWAGJseNBbDbkfdSJxm5pHmvOFja
	 icW9EnGCLWNdV/ILzgkasctkxs0NSZsp8/McwxXVh51dNu4w5qs+vswjtmuw3gNxyxz7z
	 Lh7geeht5ElgnPYLfv4qKOa8LkaOAADf5wop04wWI/6i/9XrqJUc736Qukbqk4RYsEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMka7ptq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3849E606A682;
	Wed, 30 Dec 2026 08:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMka7ptq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF7D1F000D9;
	Wed, 30 Dec 2026 08:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620103;
	bh=7RfiCbg4kUAE0MNUrORVzgCbUOaPxWGNEQVoCovpH/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nMka7ptqV0tS6jVBcCaaUR+biYBMGWN9ZDBoEP+tQ5i6W92vLzmt54NK9Bs4eRwn7
	 ttnuA/zKRITNuEC3Uf/3AyZ/KBn1LKS+S9gM3Ml8kECROl79xFhdblC9axieY2kXdc
	 0EZaRyLMxdv7UX6e/7ON1VoAiEGk6NPD3rLxb1G6vwWtM1CbEVlzgmT12Q8u68EjcH
	 baiJHODeiVMaUHKTdFDUEc34UYxJbcBSCIoevXHPy5tOjJShLz8cDg7E6Gp8tn0iJs
	 zw07QnZcIbHtA9b7JV1SSbgwlW+PQCCRGSL70iODKtgbv5v7ruB7OBJgBBriHE+6Q7
	 xBkz9BdIgUNWg==
Date: Wed, 30 Dec 2026 09:41:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: robh@kernel.org, dri-devel@lists.freedesktop.org, conor+dt@kernel.org, 
	maarten.lankhorst@linux.intel.com, airlied@gmail.com, linux-kernel@vger.kernel.org, 
	jbrunet@baylibre.com, tzimmermann@suse.de, vkoul@kernel.org, neil.armstrong@linaro.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, mripard@kernel.org, 
	martin.blumenstingl@googlemail.com, krzk+dt@kernel.org, mani@kernel.org, simona@ffwll.ch, 
	khilman@baylibre.com, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v3 3/6] dt-bindings: display: meson-vpu: Add the CVBS DAC
 properties
Message-ID: <20261230-colorful-crab-of-fury-fef936@quoll>
References: <20261229-cvbs-community-v3-0-04e920cf14ea@amlogic.com>
 <20261229-cvbs-community-v3-3-04e920cf14ea@amlogic.com>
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
In-Reply-To: <20261229-cvbs-community-v3-3-04e920cf14ea@amlogic.com>


On Tue, 29 Dec 2026 08:50:36 +0000, Cheng Li wrote:
> From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> 
> The CVBS DAC converts the digital video signal to the (analog) composite
> video baseband signal (CVBS). This DAC is part of the HHI registers.
> Add the phy and phy-names property to describe the relation between the
> VPU (which outputs the digital signal) and the CVBS DAC.
> 
> Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Signed-off-by: Cheng Li <cheng.li@amlogic.com>
> ---
>  .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




