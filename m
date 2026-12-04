Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410410;
	b=z3VEG1uuWzufJDPibwOUpBEiZT09YMslGNUaOhusoToWSCsw2Pn8Z4wCZsSrOUkIsX/j
	 oFn7hE4O/cTwqulRJojqkGc0Om1qLEBaPsoTUyqMNDQYTXEYV5zSjIpXmeN45w9BoCNYQ
	 uG9FXIeNaWdyDasmCRPupaIkJQJJirVnyLBoxiIG0At7i5DEGETEMdN2imP3aucWI2oYR
	 Qw2xn88jRTjNUKpH0YHLyzP1cw/NjzZ6MOL3VRGparXTxow7wLmyb2HwpuT8NHoXp+aja
	 342D1WmejJTUgYJ4ebKweuebJzyQYaUvUw142u6XpSUS53asHptdt+HwQeFjzu0K3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o12ZhHKqNr1jUUDEiZhYE7qn1YJN5fvgdJ1OQeBLk5M=;
	b=ML1zH0CnrrjVQ1EnE+qZfAqegX8YnsY7GIFzZqqluL5hCd9YyaW8sabDTtqHkf7h53K9
	 QDJziVRZonlc+BMK70bBf4QxW4XBzp4gx16zrqdIavUFgQD8IdZag4hjG3ITlgTfYs6R7
	 k71b57DAYB/Kz8bpmhakiFJt06gqs4vl0lGBywLXv6uhK6UYLyyZQRlcjtqvqMwTy7LOZ
	 7MqDlJFo5RZH5/20pxyjDMdmnGjxKhDUvYnMN5yah/ls88KJWutGg8+RrzvATibUKwlPr
	 iUbWVSbaJIJS3n2aVfbuFqrcXUJpt3qvvb8jhuBLoj3cOzbUZl47s0toCBKcrPCR9oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZF6mcE/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D465606A322;
	Fri,  4 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF6mcE/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E8E1F00936;
	Fri,  4 Dec 2026 18:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796410410;
	bh=o12ZhHKqNr1jUUDEiZhYE7qn1YJN5fvgdJ1OQeBLk5M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZF6mcE/cRiqcGbP8lFzDRPYgqApFzXQs/JFk8L/hOBVG4qGfFMhxzbcp+67clSL3b
	 cy87IL3Jt7pMYD+diP300XCUnjwXrHRx4n+k+jNCE2ZE73GDHWvJ4bs9D2Cz1hOC0R
	 3kF1LZkuMsBoOBssn2TtgTulfTvmF1Z/f3iDu6WvwsGKlcOmvC+Q2pBuVMOqddKvPN
	 3BjAqkVDZFs/usD+OtYAll64cfonXA/n4gNkWZXyRSfhPszdz0ZC/wj+8TS9wZoELv
	 f1J378P65Jib0Mmkf5lZVy0tjmvTHcx6dYiFDX0oVSF0ZyJky+ZaAMZH9SZw7I0mve
	 n3FgFpSquNjJQ==
Date: Fri, 4 Dec 2026 12:53:25 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Kuogee Hsieh <quic_khsieh@quicinc.com>, Yongxing Mou <yongxing.mou@oss.qualcomm.com>, 
	Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Mahadevan P <mahadevan.p@oss.qualcomm.com>, 
	Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] dt-bindings: display/msm: dp-controller: Document
 Kaanapali
Message-ID: <axMMELOneI3Dz0IF@zenbook>
References: <20261022-kaanapali_dp-v3-0-b5ae8e6083c3@oss.qualcomm.com>
 <20261022-kaanapali_dp-v3-1-b5ae8e6083c3@oss.qualcomm.com>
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
In-Reply-To: <20261022-kaanapali_dp-v3-1-b5ae8e6083c3@oss.qualcomm.com>

On Thu, Oct 22, 2026 at 03:19:42PM +0530, Balaji Kalkonda wrote:
> Document the DisplayPort controller on Qualcomm Kaanapali.
> 
> Kaanapali uses its own DP compatible string and has a resource
> layout with five register ranges and six clocks. Add SoC-specific
> constraints for those resource counts.
> 
> Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

Reviewed-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Regards,
Bjorn

> ---
>  Documentation/devicetree/bindings/display/msm/dp-controller.yaml   | 2 ++
>  .../devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml       | 7 +++++++
>  2 files changed, 9 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
> index 094a6383bb77..63e1b515a355 100644
> --- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
> @@ -19,6 +19,7 @@ properties:
>      oneOf:
>        - enum:
>            - qcom,glymur-dp
> +          - qcom,kaanapali-dp
>            - qcom,sa8775p-dp
>            - qcom,sc7180-dp
>            - qcom,sc7280-dp
> @@ -275,6 +276,7 @@ allOf:
>            contains:
>              # 2 streams MST
>              enum:
> +              - qcom,kaanapali-dp
>                - qcom,sc8180x-dp
>                - qcom,sdm845-dp
>                - qcom,sm8350-dp
> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
> index 9f935defd6b1..b4851d1d48ea 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,kaanapali-mdss.yaml
> @@ -48,6 +48,13 @@ patternProperties:
>        compatible:
>          const: qcom,kaanapali-dpu
>  
> +  "^displayport-controller@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: true
> +    properties:
> +      compatible:
> +        const: qcom,kaanapali-dp
> +
>    "^dsi@[0-9a-f]+$":
>      type: object
>      additionalProperties: true
> 
> -- 
> 2.34.1
> 
