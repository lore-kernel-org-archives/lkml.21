Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952430;
	b=E/UnNX4PNwuT7FQcZKcRq24MP5GbrPQOxhGsGfm93pL56MZMxD5y7QS4hqhOnFhlp2eA
	 sIk0tW9dUDupUqRXtM+uB6vyCO7Kz1WjzxLdaJwJ3Nv8b1wxLp0B/dqSd09AA13oNk/Xe
	 yjzmshzglzxwoG9NOtTarhPItshiMLdJD+BwTUmjDE9CJa2sIzzKl4UU8Jz/dkEwmExZL
	 e4F1pN19VeT5/msgMD74o9G9tlV2x8l8Jo553/CJeNe/KlDYrj59rcqv7eLN4JPExA2DW
	 3yIEwFXKBAC/DYouT25zdxNQ1Pd6G5fZQpdtIkYVSA0HXv73YBbrvHBpcWJ5yrdsY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952430;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mwz3j3Ua5ejsoCLUtpLJciiSi3Qdsuj+1X71qPveesw=;
	b=MKFBJiZcNZUAvlI1/ZEyqXpOMAAGaUGYWuIDkFVkJm4owLaH+d1IAxNPz5MzCiaQK+6X
	 NWAQGx/Yyvn7aiMQ1M52p5aySVIAuAVFovpA85NyPAxJ/gFnT5y9B/CScAPmoxGVPgu7I
	 tIXoIQom9CTYRnp67DNjPK4NG1iOFHv7VK0pOMZtnmmqqjlw8HJnAXiBKMk+ffSRifAlG
	 HuNCX0No6WjCUJX5k+yQyTi8cwPKcFpKPZQ17BYjcUqhRghKgju7ykcTQGJZBBAL29sco
	 q2TXMTw7ThOKdblxAFEhEMoc1zvXAt9azFfYn7rMFX6HZs8mCT7W2yRWW/PtZYyJ+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVRbysrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2A7606A31A;
	Tue, 22 Dec 2026 15:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVRbysrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7391F000D9;
	Tue, 22 Dec 2026 15:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952430;
	bh=mwz3j3Ua5ejsoCLUtpLJciiSi3Qdsuj+1X71qPveesw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UVRbysrUnbMG5gW9bGuj6eBaOdw1oIzJXJD0qlAmGhztwZxPDh1fY8IqUaoQio3gh
	 2ebYTgKx0u7mSDyyVLiV1DbYwyfZxy7GpK0zugd14hkaMiHlFj9DtD0QhNfCbBtezx
	 TOu8idCzOoKEm47OMfQ0Lp2UfCgpn9kS/FtDmcuVCHbdYpSQf/K8w7BKXLe7eSqZLE
	 gt42YL/14t7Da8u2HCfddx7mHVc3P/43Wgzlc+FjSclwEFIArjhWXneXhMKCF3wJqV
	 r6sC4hfarMvSC72N5r/hNhC1WtmOtf21KlQsrGuDkeU1I4sjzAUH81FcvPJvzfRvva
	 amkDwYoG7aILg==
Message-ID: <2d5c5ef5-fc7a-435f-8b79-22bed623cc17@kernel.org>
Date: Tue, 22 Dec 2026 16:13:40 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx
To: "William A. Kennington III" <william@wkennington.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Tomer Maimon <tmaimon77@gmail.com>,
 =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>,
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
 Benjamin Fair <benjaminfair@google.com>, Stanley Chu <yschu@nuvoton.com>,
 Jim Liu <JJLIU0@nuvoton.com>, devicetree@vger.kernel.org,
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261222101842.848164-1-william@wkennington.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22/12/2026 11:18, William A. Kennington III wrote:
> Headless NPCM8xx platforms that do not use BMC graphics need firmware
> (such as U-Boot) to lock the host-facing Graphics Core off via the GCR
> Module Disable Lock Register (MDLR bit 3, GFXOFF) and skip selecting
> GFX_PLL as the pixel clock source.
> 
> The host-facing Graphics Core has no BMC platform device node in
> devicetree (nuvoton,npcm845-gfxi only describes the separate status
> snooping block used by VCD), and MDLR is a GCR register. Document a
> boolean nuvoton,disable-gfx property on nuvoton,npcm845-gcr so a single
> firmware build can serve both graphics-enabled and headless boards via
> their devicetrees.
> 
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Notes:
> - Companion U-Boot patch: "board: nuvoton: arbel: Allow disabling
>   GFX via devicetree" (sent to u-boot@lists.u-boot-project.org).
> - YAML parsed cleanly with PyYAML and passed checkpatch.pl --strict
>   (dt-validate is not installed on this host).
> 
>  .../soc/nuvoton/nuvoton,npcm-gcr.yaml         | 24 +++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
> index 9f6f009ec991..8ee3cc69d876 100644
> --- a/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
> +++ b/Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.yaml
> @@ -32,10 +32,28 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  nuvoton,disable-gfx:

You described the desired Linux feature or behavior, not the actual
hardware. The bindings are about the latter, so instead you need to
rephrase the property and its description to match actual hardware
capabilities/features/configuration etc.

> +    type: boolean
> +    description:
> +      Disable the host-facing BMC Graphics Core (GFX) via the GCR Module
> +      Disable Lock Register (MDLR.GFXOFF) and skip GFX pixel clock setup
> +      on headless boards that do not use BMC graphics.

Lack of display connectors defines that there is no display thus some
things should be disabled. You do not get a new property for that.

> +
>  required:
>    - compatible
>    - reg
>  
> +allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: nuvoton,npcm845-gcr
> +    then:
> +      properties:
> +        nuvoton,disable-gfx: false
> +
>  additionalProperties:
>    type: object
>  
> @@ -52,3 +70,9 @@ examples:
>          idle-states = <2>;
>        };
>      };
> +  - |
> +    gcr: system-controller@f0800000 {

Drop

> +      compatible = "nuvoton,npcm845-gcr", "syscon";
> +      reg = <0xf0800000 0x1000>;
> +      nuvoton,disable-gfx;
> +    };


Best regards,
Krzysztof
