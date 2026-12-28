Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468659;
	b=E5/Ub6/A8Ti94uN6axuzumh8g+Oc0am6d2ZOWNQgrce5tZxKdQFEB+aeKV0FNkI3OfQ0
	 wca3F3QUwetrq/2Jb0qhDdUwm/z5vizWEH/Xb47bvyUOpaz6K+OECA62Wukl5WSFzgnpR
	 SVS2tjXHZPzwz3NDeedzQC6vfNjvbPLY6E21DRioyDIQ5piaTZbj9CGF37gngbVnz316l
	 2ekBBmc70ZX/NgGB8qyuHkImoC/5Evh68FWNPUaKDp3Mj43CEx2hBxWfU0enFtxXoS1C/
	 h2yoBgWeYf2oXXpD39f++ybvtmkxPzS5Z77R6F3hVvk9ra1ik2cYLkzq8sCih+4kTaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468659;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wgr7SHDp+4byBF79PCwfRlBGdJvu1DlRKfU6fqUGRxs=;
	b=l6Jk3OrazhMswpdtQLnWkrozb8fELLqwOCEpFjh/4WHj/UsGt0eqrMjNb0/Dh46o7Hwy
	 DGv1+z/hhdH6V4steBUiq73jHvkfoq4grL5GGOwLRmqS8SCIfPjFbi9qaJ6LeKaUTtqF/
	 nEBpq+SG2ZneDVh5b9cT+wrO0nqxd5b+7IqP9pFDv7tae1onddDLKmdNseneYCi3iwx5g
	 K6dtDTzTzuETjGH8fXIegtEGSOepHPTb28B3p2iKArcELGwUAemJy7u+vua4qxvHFxIxy
	 GNOyPLwHRuNF71G6Uz08HALrqU4LtbNOUidJOdVGRR4NTebzWY87DQY8H9bk+4g/QKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrG0i8Mk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA3A606A31F;
	Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrG0i8Mk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E72C1F000D9;
	Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468658;
	bh=wgr7SHDp+4byBF79PCwfRlBGdJvu1DlRKfU6fqUGRxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PrG0i8Mkr3NBVVpFKFTc6Oa5XoJmWUPSg8oYsLlh4Y1190UpmdGC/VDNEuWvyT/03
	 gtfsrVOUR0SFYsHlEtDSakBkcLC2ii41ZKdXNJunHfVXb+27JIw/FRCE1DVyxCNXKT
	 JBsmFfTMmBsu4eOCLfftgvrTGSG0Bd51qgnZSoobwHfL4Q6EzeYP0ZmspPDuPO9s1X
	 TIXWjRdPXDAZOvc2Wvd3F354JVwRf+3H7JXd9s91QYZElgcNv61TttDzJrtd/cP+5I
	 r+BLO6AL3N/5164kDjn3eLeG2Qkst+QQg5ubFGVUEjAIRGvJmRn2dgnGpFFZIPSYwF
	 taL9iwAswfLxw==
Date: Mon, 28 Dec 2026 08:37:37 -0600
From: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
Message-ID: <20261228143737.GA3947611-robh@kernel.org>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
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
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>

On Mon, Dec 21, 2026 at 03:03:26PM +0100, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
> previously present in MSM8998.  There are just a few differences in
> hardware, mostly about handling clock reparenting, but more notable the
> old binding looked incomplete, thus devices could not be considered
> compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
> not include it in the new device support.
> 
> Document also VDD IO supply, which is providing power to external 5V
> elements, like HPD pull ups.  This is not a suuply for internal HDMI
> elements, thus it is valid for older variants as well.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/display/msm/hdmi.yaml      |  67 ++++++++++++-
>  .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++++++++++++++++++++-
>  2 files changed, 171 insertions(+), 5 deletions(-)

[...]

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f..df2e8143fc1b 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> @@ -63,13 +63,22 @@ patternProperties:
>          contains:
>            const: qcom,eliza-dsi-ctrl
>  
> +  "^hdmi@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: true

blank line

> +    properties:
> +      compatible:
> +        const: qcom,eliza-hdmi-tx
> +

required: [ compatible ]


>    "^phy@[0-9a-f]+$":
>      type: object
>      additionalProperties: true

blank line

>      properties:
>        compatible:
>          contains:
> -          const: qcom,eliza-dsi-phy-4nm
> +          enum:
> +            - qcom,eliza-dsi-phy-4nm
> +            - qcom,eliza-hdmi-phy
