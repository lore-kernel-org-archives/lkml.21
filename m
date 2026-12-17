Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492095;
	b=QJc4V/pw+/UEZTnJZMdQu/YDkFipp/VT+R2rlpODF5b0E6ODpQcx2s6QliGw0kKXEqs4
	 utzTWFrxA4GvFlcLejzhZq6TF1exvJziPwSnZy74QCd4HhbbodImgPGajpOs+FlVaKKlM
	 +aIjGffhaIcqjpb/JaXdZxshT/whPTkuMSZHVkiQMrLivDe+gOgttFbysShN5dzXwpqC+
	 b+sH3W40gm+rgqN6THHHcD/JZpDZIJQABoNfvnJlFlS9IM6RBAnAW6jh6syHxeggYdnue
	 ACdSlmgPmit5HpW6aZEWWKKKa3WkW3zVlSPw29wfr60dvqAimfA3yEfzBEM1dpKZEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492095;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TCmoKFctHVgAIx1HHm15t5DLkNctX9kP6FUD+2M0NBE=;
	b=Xv9BHgoZeBByqb4QyuMVvW1h78d7/DGNPILCqWj8tXYMO4rcTry78rZStoCddX3A7DZa
	 uVBrd3W4NnKrHuy4hoJ0cNsAxkfxolxEL+FLoirP1pVsK15MA7Xw5buIAxorT/YYp9OLL
	 8r7QfQnw/XqN5dTiHrxAriqtNRoW6BN51Pcp6vpLu25xTXbe5I6GsozFlyq8XB0MjBeFA
	 UqWuJSOLZ/HEoR3I7dhyG3MVVB9V7sanOcynsL5c69S8V2PzxOkkQ9gRw1rr2BouMWgTE
	 gCH0FfLmaD+WkeO95BlYf7wIrKE7Ht3gsvvJp7djLHIXcFs3PEBkFt9/dDqLGYcxgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9NvdoiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D84606A31D;
	Thu, 17 Dec 2026 07:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9NvdoiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA381F01576;
	Thu, 17 Dec 2026 07:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492095;
	bh=TCmoKFctHVgAIx1HHm15t5DLkNctX9kP6FUD+2M0NBE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c9NvdoiKSynliu9fThjllBgV6dVdZk74mapLU4tQcizX09AjpZtQFTT6M0+APT5FV
	 IReindayzu9RLtp1eUdpLTrm2nj1aAqBH9V5yxYmEH/RAYdB5zxq7tINhGhvipwBc/
	 54vM8mbvPCoUJiZlaCwqfvg4+vlJew2TmKQojRBJbSUrd4nBykGEze9INps6PtioAP
	 t+dlPoiwZCdExFeX2OGcDXV7hRAfzo+V1up72GyH7Ecu2FjJ+PDWTaDIDspEgr/CSR
	 2aubfj10U2iYzwO/g6PWCHaG9jogra2WwKslI6HF7dHjL+/Hxj8ryatiVxTab/g+Se
	 e2ONYyHFEy0aw==
Date: Thu, 17 Dec 2026 08:21:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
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
In-Reply-To: <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 08:07:54PM +0530, Kamal Wadhwa wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Some designs integrate the PMIC with the interrupt pin left
> unconnected, deliberately. That of course compromises some
> functionality, but the core function of programming the voltage
> regulators remains there.
> 
> Use an allOf: if/then/else to keep interrupt-controller and the
> interrupt-cells count tied together while allowing interrupts to be
> described with either the 'interrupts' or 'interrupts-extended'
> property, matching the existing in-tree qcom,pm8008 users.

You repeated the diff. Instead say why do you need to encode
interrupt-cells dependency duplicating one from dtschema.

> 
> Also disallow #interrupt-cells in the else branch, alongside
> interrupts, so that a node omitting interrupt-controller cannot still
> declare #interrupt-cells and pass dtbs_check.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
>  1 file changed, 16 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> index 19db1cec4621..e409cd7e7bfb 100644
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
> @@ -122,8 +121,6 @@ required:
>    - gpio-controller
>    - "#gpio-cells"
>    - gpio-ranges
> -  - interrupt-controller
> -  - "#interrupt-cells"
>    - "#thermal-sensor-cells"
>  
>  allOf:
> @@ -141,6 +138,22 @@ allOf:
>                  regulator-allowed-modes: false
>                  regulator-initial-mode: false
>  
> +  - if:
> +      required:
> +        - interrupt-controller
> +    then:
> +      required:
> +        - "#interrupt-cells"

Drop this one, core schema enforces it.

> +      oneOf:
> +        - required:
> +            - interrupts
> +        - required:
> +            - interrupts-extended

Also I do not understand this. Expectation is to require interrupts, if
dtschema has some limits requiring a quirk here, then your commit msg
explains that.

Best regards,
Krzysztof

