Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888580;
	b=GYoIgW7L0DTT/AsNQ3W5atf5uKwdl+rP1SoOqxoYRC3hl76zA1Y8+M6SvI9Uo+Z0ap/v
	 09i2R8G9XwTyRWUtp8QkNAMpckNl6aR5iwsPbqAbZ1Pe7mXVJgUdyzDjwKMzu1n8R6Lp7
	 L7CMG6CQPaBP1WVszyEHgBOwP7r47xYpa9rH1AJyNSmuWChIbmnDxh6/kLVUeOaPh8jBr
	 sl0/JJW3rca63OQZydpHhL0nYoc6rhQYUMkK9vqzU6+DfXBTZyfCOVpt3xU/rlzZ5Eq84
	 RYwRkXUHIlIWD+oV2LlqIr7TqtrURNeFo5U8Xqn9nDff+gfJRZ+7hRpKXR3YR+vy2sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=siRxcxBQtnUvOxe9YiwAs430BYvHQ8oiDpjv4rJauzk=;
	b=Pg3SKt8PFaJLog1BLrDZDjWOpYdgA/0pxNKMGzOO1p9g/C1uG9V8xPFa5zSX72+rwof+
	 BQ8h7kogFfDRfoSlK/kwQEkyBgat6GnkGlff608qDwhHqk0orE9jaseQUoWV3widgCfDq
	 Pmc3M797McoobHLF5uxhd0sau/9tlPLlABZ1HsHTEi58ZUweb9w2DaWABFtoFdMdu7RVo
	 k8O0FekW5VE5zyZUCK9EkCoLLzTneJB92DI5Iz29QoenVNu4OPENNxebp0eq3mDJGuKJF
	 DNiyuA/Wda5xnFiJuBNQk8xAyHH7dyiwCbFLBWA6/a3CCxzsl32pL4ZqFz1pTFkyTUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKnobHHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7226C606A31F;
	Sat,  2 Jan 2027 11:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKnobHHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D08E1F000C4;
	Sat,  2 Jan 2027 11:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798888580;
	bh=siRxcxBQtnUvOxe9YiwAs430BYvHQ8oiDpjv4rJauzk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MKnobHHS+3CtFpVnIorRDDorjHHr5oGqQCEWKSP7hJDpizGBlFQiuZhfyfRc1E+lp
	 PqytkKzysCQ2sTzyoFLx0emoaLzlTtQI+/kTOuL3uHva4KqU6+5PY7zGwVERPbg6fM
	 valaoAqUkOgXQjwlPpQkS8wlOZq62ciE+RpZenQ2Sqvlp/+sxmKhV8XJrAmQraZK70
	 4WUsN6Q/JiTGLWLKNNSBY9k/hw6/wgX4FS9GfkOdjb7Q0pz5UF3n2TIXXl8MeubzZg
	 bs9uczpFA399nyF27XljgVdTUuHz6LjUO6WavVz79OGy0oUExXpqwnKXBKZX+eVbQq
	 2aDRw+NiZoFXg==
Date: Sat, 2 Jan 2027 12:16:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: HaiFeng Zhang <3168522529@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: arm: rockchip: document Firefly
 AIO-3399C
Message-ID: <20270102-furry-silver-prawn-28cc3a@quoll>
References: <20270102042755.113414-1-3168522529@qq.com>
 <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>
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
In-Reply-To: <tencent_96075C91BE972C23C01C8260AA4DEB59FC07@qq.com>

On Sat, Jan 02, 2027 at 12:27:54PM +0800, HaiFeng Zhang wrote:
> Add the compatible for the Firefly AIO-3399C board.
> 
> Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
> index 687823e..889f5ce 100644
> --- a/Documentation/devicetree/bindings/arm/rockchip.yaml
> +++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
> @@ -178,6 +178,11 @@ properties:
>            - const: firefly,firefly-rk3399
>            - const: rockchip,rk3399
>  
> +      - description: Firefly AIO-3399C
> +        items:
> +          - const: firefly,aio-3399c

Why isn't this simply enum with the other entry?

> +          - const: rockchip,rk3399
> +

Best regards,
Krzysztof

