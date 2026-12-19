Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695510;
	b=EMMIB5pHb1y31Ix4kN6wT2M+eBVAxD8I3NAjfO5pxa/cfDauuQCSD5B7jZ6dRT5gvIif
	 H3xaxE5lhDDGoc1ex2GeS5mwEHSfMhL/W21qIHLtz3eTBDp1Qk1s+aOoxM4U7hyYr45e/
	 BQgvXPTZPn4kmFUTxDr8LXmyad2Qs4gj3G5G4v4TXcvRhNmkEasbG89CWktRj0BT+ViCs
	 QwNbidgH+BQn00ZllPqYDBoX1VIhInuvAvLQuj5JymK++upRP1JrrkNkJRJFc03ILwFxG
	 psO8pONseiNGH4R9/CX24L0/V7RZY6o3eJb+b8SSTcMVc+jU/XMI2cqIikze6z2+ngQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uEmPWalBr0GH8qaZE0q7yx2l7Dqd2m8KDSBxM/PQLSM=;
	b=FkThU/uY7FD/EkutMLMNXwHvH7UPItQFE1AYXAjNfOrAjVxD1GpoJYJRW+DZYNOOIfT/
	 zEX+HUWmQaw7fBG6xMF9jSG5F1RP4YjgeeGHfZglWVWLHVRUqnRDK60JMLP+AEUDGsjQC
	 a+igM8bHq/wIxu+UH66bRbgHtG93bscdnilTFsRG0zSMtgD7FO2LzEnIzjSSa3EfZSCpR
	 YmMU3G4u/s1UTCRb3V+epG8ZAlJaT8/YzNQw3A/GQZIxTw1UZ/whKk8xwKbvSGO5Yi1t+
	 CSCOn4d0MMU1xFjqViVVXpURyaOqPeEOtrpPPiPYgqzLTcQbCSPOmpR87p7QJM7ixtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VinPQ8cK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354D7606A686;
	Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VinPQ8cK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625B61F000E4;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695509;
	bh=uEmPWalBr0GH8qaZE0q7yx2l7Dqd2m8KDSBxM/PQLSM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VinPQ8cKEx0ytxS5grnz/38SSlg1xiAkKjpjMHiMoyp66kQd2D8Re4kEKbfRyqfM0
	 onTa0NiK30tTI++OxskftifYcA+IbcPmyaWWyhvDD46sUVJecL5aCB3aQIxa1s4XXb
	 jb0WqBHgJ+9C494GSNCa6XIRDD5WklbOf8O6zfjSq3UXhu7apzpj9anTrn6e9eqa3J
	 l5ZWj1IM2a/QLgvnWB+SU9/3dO1QmK/jGHXGZLPtrYXCuRCDtBclKwiKKPRVsesu/i
	 zK3n0PQozd3nIh1DKFP45kqb8oRata3SIk+SCMpe7JGWJr1xDIz/ctb0qPU8aU3gKy
	 dfXmbtMTz+fpg==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Lee Jones <lee@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <20261219-gracious-venomous-taipan-44cdff@quoll>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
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
In-Reply-To: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>


On Fri, 18 Dec 2026 17:14:05 +0530, Kamal Wadhwa wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Some designs integrate the PMIC with the interrupt pin left
> unconnected, deliberately. That of course compromises some
> functionality, but the core function of programming the voltage
> regulators remains there.
> 
> On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
> over-temp, LDO OCP, temp alarm) are combined into one signal and
> driven out on a GPIO pin. That signal only works once it lands on a
> real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
> GPIO, which is what the node's 'interrupts' property describes.
> 
> The same sources are also what 'interrupt-controller' and
> '#interrupt-cells' let this node report to its own children, such as
> the qpnp-temp-alarm MFD cell. So 'interrupts' and
> 'interrupt-controller' only make sense together: a node needs both,
> or neither. Use an allOf: if/then/else to require 'interrupts' when
> 'interrupt-controller' is present, and disallow both when it's not,
> so a node without 'interrupt-controller' can't still declare
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




