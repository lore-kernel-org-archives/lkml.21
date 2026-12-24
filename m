Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110171;
	b=P7L9ybjFzPPtuespSHyxr43Z4JrpP2fsPUjQ750brh5OrCH1KLmwVaMkUTilhS90E6Ea
	 qMY23SgX021Iv+3r2EdGcmpk9N9ctH4FTEoJIKGoB2I2Prji1H5PtXtAjNX+pnGrDx31H
	 XXTa8SZgV9R0zyNzn3EZmaUw36vrAr0KwTQAmtu2H95cxKj4oLgt8L0hgDzABySEmxAtj
	 UYolrFBwoThMasfBu7dOeV6Dc57edgxcdorQNL1gJUvE62UozXqxFvLmdfG8A2xajdu5e
	 H06QuED4sLgIn9lHy1U0tKLelTiF8KBpzeMqeISsZtwEepitld/LrU0iD+Nsp3IjA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qrwysmliE7hNMjIPiF4cz+xMC82M6OZLbGaVfkTHWuQ=;
	b=HwZf20X7vLpAtyH6luDRZEerrfWGaxigMq8EtMzhbIMpEF451tsKX+Ws307dxNpSzREk
	 JEpNkqimXwKvGD1FbN+HWOTotCSp6mVojGn7E1V7TFeOp46kRPFy5gDsOaxF1fNo7RlwY
	 3U/ewkdxjQ/ZqendmRRslBYPRIWUx+mImRzrLG+ApSmr+F4iMqchVGcqwvGorJmoIT0es
	 wLPRAfq1308dEhGn4KHsJU4XnLlsqTq3MDSb1wsIZlSrYMTZ+CdGON5zdbIKWTykx51FG
	 TZqME70c1u3GXS0+Hq2Y++TUdFH7FteV4uUiuwpG9laRTfSbySjfSQfESvC6ULDpe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GO/Qw4Ib";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E5F606A31A;
	Thu, 24 Dec 2026 11:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO/Qw4Ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A67C1F000D9;
	Thu, 24 Dec 2026 11:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110171;
	bh=qrwysmliE7hNMjIPiF4cz+xMC82M6OZLbGaVfkTHWuQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GO/Qw4IbdUdzP+XmdDkWiyftY0VoNAoygOGpvIPhViJY+PgOO8jZB0j8LEcxOocX4
	 0US7C4QlwEL93/IDxzxv4smEOILYuFx1ioU5L08rNIRtDbmQbto62iZf5saNHriMQu
	 h2O84nWzgqdudYwiwmBx3bLB/vTKPV9Y0NCsK1Zl8y0JmdYBXRB0aq2Mi+wbE9TN+u
	 QqN3mTFv7AqzKu7pZZZvgz7ICOn+X1mNQnPuKAMc+VBwYdRoZhGGN2YGYwW5KcCq9w
	 obP8oNTXdErZ2OORAlZ2xKUJVLFb/RwHT9r9f9CyAGDOBrkNiCdaCxOu6efulJDT5F
	 lR7ZaueEiO3QQ==
Date: Thu, 24 Dec 2026 12:02:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
Cc: linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy A20s
Message-ID: <20261224-pastoral-hypersonic-skunk-cadd01@quoll>
References: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
 <20261223-a20s-v1-1-95a8f829d0ca@mainlining.org>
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
In-Reply-To: <20261223-a20s-v1-1-95a8f829d0ca@mainlining.org>


On Wed, 23 Dec 2026 11:18:32 +0100, Barnab=C3=A1s Cz=C3=A9m=C3=A1n wrote:
> Add SDM450 based Samsung Galaxy A20s.
>=20
> Signed-off-by: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining=
=2Eorg>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




