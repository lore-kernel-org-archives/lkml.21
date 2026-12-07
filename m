Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616286;
	b=bTv4g/Po7Zob53MV6XVnLDsIRnTB25qGKaGvGPuOUH5lqu0hSaoxmkMlU9i4t0dtmWT9
	 M99A8eFyuEuxgFS74A0CTzMNGzrEn7cnr6Lrtf6Dqgm2Jr41vYM7QXGO1NPejzDPVc4jb
	 uD2KuvuVcjL4ECp1AfZvEvnhAxrYkZ7Vl7fUiMe4j5OfuEioj3JptpzqF+1LKjQkO2LS1
	 9LZrmdw0Qj5okZK7PuPeZYLvWj+MHNAjN3jnThx5Rzt/A8YqeMsY800LB/bdhXsQLW9OX
	 1ox5yGK55GEtVhLhrhznqTxWDzR5uNKEAzLG8cOXKVTwCTvbnkyU9ssitdI6dCkZcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hNpwp+IKrj/29bkTS3JJlrvhp81zfD0Ffi94lrgQqCE=;
	b=hCUK2WcGBuoyjuXtYgkecTCFa1ZVf0X/YSJgFD4ee+5i3YzedyfKitayUHnsX3sE5cHQ
	 +W7khTaE0Rx5nvoQBDUxStUr4eBQ0vR7cqgY9ZNqZ70t1612kgvOBRIfk7fVJhUqKQatd
	 4AVL2m5sFLx0MjgWjjjq9ZBIIcZlQdzKlWLSG4jN6b3hkYn9v8aOYh6tYmyYGWMui05l/
	 G2ipaq8kNOhjyDdLxRjhbbe/MN5I7+gLR/8pRTv80b8bNXbBxX6LMEHbD20fvUZ1AOGlM
	 5Y4ZWa2fmXV8qbZ9njK+EXsP8g1YWctk3kOI8mPeAJXHvSvbUOK9pIYufRnM9CMIHNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJSVD8uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C223606A31D;
	Mon,  7 Dec 2026 04:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJSVD8uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFBA51F0093B;
	Mon,  7 Dec 2026 04:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616285;
	bh=hNpwp+IKrj/29bkTS3JJlrvhp81zfD0Ffi94lrgQqCE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJSVD8uwx7rlHSA1KzuWTiQsZmmtZmd6Sq/4Tlp4oyhHo9Pd0JIPaP1wdlMsZnNQY
	 3X3SQNt2V1mYl6OcV/sODiLEvc4TkdT14MTAJCsxr3ZxJKvGLtYWAZBlE5SF9sY5uP
	 qGkFuNrRROOVKc/xsE4RCaOCkqHkuwCa8NOuzk6GGiXPyta+f9jVWoclSSpU2/j/hk
	 l5YKpiDYFH4tpJM31PVnTlrDFBJ8WGpVTxzjgpHgPm9bYmNla+ljwHW7spaWkjSak0
	 /+A35rPax1wlhmOa5KNWI86iIvqeXXJhvtf30vO6dXKoOKznpRkCMpzhjaNp9WPK+i
	 nHOlSvrPV3r+w==
Date: Mon, 7 Dec 2026 05:04:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Dhruvin Rajpura <drajpura@qti.qualcomm.com>, 
	Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>, 
	Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <20261207-galago-of-strongest-luck-bbfc95@quoll>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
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
In-Reply-To: <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>

On Fri, Dec 04, 2026 at 11:20:04AM +0530, Jishnu Prakash wrote:
> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> index 2701aa755f31..64d4e26d16fa 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -82,11 +82,42 @@ properties:
>      type: object
>      additionalProperties: false
>      patternProperties:
> -      "^ldo[1-7]$":
> +      "^ldo[1-2]$":
>          type: object
>          $ref: /schemas/regulator/regulator.yaml#
> +
> +        properties:
> +          regulator-allowed-modes:
> +            items:
> +              enum: [ 0, 1 ]
> +          regulator-initial-mode:
> +            enum: [ 0, 1 ]

Here you explain the meaning of values and provide path to the bindings
header file.

> +        unevaluatedProperties: false
> +
> +      "^ldo[3-7]$":
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +
> +        properties:
> +          regulator-allowed-modes: false
> +          regulator-initial-mode: false
>          unevaluatedProperties: false
>  
> +allOf:

Please place it after "required:" block.

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pm8008
> +    then:
> +      properties:
> +        regulators:
> +          patternProperties:
> +            "^ldo[1-2]$":
> +              properties:
> +                regulator-allowed-modes: false
> +                regulator-initial-mode: false

Best regards,
Krzysztof

