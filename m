Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616836;
	b=QESwvy2GjgwLS70SqrH7OBv8s2ifF6kHSWF6FECRSVAmaiZZvzjOPc3PRE3DXA/GfLfC
	 AchSMUBa9M/5Jso2lf1IclfhZomOn96wzXfjiFga7isKHo/eLQhSpViN0NqdDb3DFZaxk
	 D5xNMzV1jsSL8ZlF6FjCV57UTsd2AYQU08qwWoWgJgIEZxIVrhr4BuW3YXJ8GxYCLMgji
	 CIpQmcAZkkZjqV6k1hcVe9AYHk789KA8TdoOxhfFIpRzC5HYrWaVG6tbgkJPNjIGyVgpY
	 R2+/Ma66JCPnp4FCtssHgSyFAnV9ZCF5jJGFSkukG9DhGaw2jr/jmL/5NJ4Kf/yMIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=U/u7Oyml2u5hZ7bxdsJJifNYfspTPrHLyaoEp9f89g8=;
	b=tf5eRl5P58DyVkfpZWJJ2buc1LP0PEt/oRwCemST5Uym/GDBcfuNvsdsDqgmVJ+c9W4i
	 pbgGuoKqSUL1suMtW5EuuFJhTcLm7yTuE+161NMY/KNyZ4VnriB5TleQ/0vmUYa5jydIp
	 w6BmHOqvntjbWkj8pyfl0x4cKoLLggDry/uLGLZlXauIP+yr9FN7+VIrq0ykte2KCV6p2
	 8zdt/F5rBQ5yIcMMRd8N5NAooCkc2dsE8+29smRUXIZWRars9gAqdu4NAfs88XyAvSJ4/
	 qduOaCy73BzC50y+cpEacXhmEdOdq1vb7t+EyrGt+UhLlD8tKNuJuLIdoX0FA3NkygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONXZN3+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913DA606A31F;
	Wed, 30 Dec 2026 07:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONXZN3+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB58C1F000DB;
	Wed, 30 Dec 2026 07:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616836;
	bh=U/u7Oyml2u5hZ7bxdsJJifNYfspTPrHLyaoEp9f89g8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONXZN3+Gq/IfWa8GlLpcHVMwQeygYOv9e1ENMyz+EC2C7afrL7CROh1FyihBXRBtL
	 EcCuwdQdITTMqjqbC4a4GCg1OHrZ/KMadOgPn8YHWUaBuo8OtGKWCBJmrY+Pka2zxL
	 0JK2Zl0iHFtyjg8QhMPNeiFvcagxuuhLok7xwyiLU4kyteng9bMxpMX1wD5+WDt/Yb
	 KRnIeZAZi32ssHwK/w5t1Z/HnlLi09hPY6x2XtCGitgVxkg9t2eX/PSWHqlHunNSRm
	 JeS/mEvrmZuX9iiB3CndRmz+YfgaldsyJaqHGXaCZDKDW8YNQEgmwzsz4vUGnnnfB5
	 LboNOkrpPl8eQ==
Date: Wed, 30 Dec 2026 08:47:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	=?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v10 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
Message-ID: <20261230-first-infrared-octopus-fb4fda@quoll>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
 <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>


On Tue, 29 Dec 2026 18:11:32 +0530, Kamal Wadhwa wrote:
> Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
> ground instead of to a real rail, so there's nothing sensible to put
> in vdd-l1-l2-supply. Right now it's in the top-level required: list
> unconditionally, so dtbs_check rejects a node that correctly leaves
> it out.
>=20
> Only require vdd-l1-l2-supply when the regulators node actually
> declares ldo1 or ldo2. Boards that use neither can now omit both the
> LDO nodes and the supply; boards that use either still have to supply
> it, so all existing in-tree users keep passing dtbs_check unchanged.
>=20
> Cc: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++=
++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>=20

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




