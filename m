Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230808;
	b=gV1u/sKVAo4SlLCF3hSnmicZU94hIo4cY7lcfPn30lCdyAew2ppMYKjCs/TnYGYqIMy6
	 TWouR8RTfmU50G+IQSHVi+ymfjRC7YKhj/+CkWsEXpHKSmawD3hOYy0pFD7T37DZw2dgm
	 YxpYk0jFsS6Xnqm6+Bnq4rI0iTutqja6qYBBi1BS2MLzqr0i/9Xodj4wqwezDN0Nd9GhN
	 wTCKVhfNCJN4KQLMlpn6CoGNrfE7SiFimFUpRzqmr/QGl5mg+qIVAQkBlcm8smi4EHgBo
	 e5KieFJfHbW0+lawH3gUGs03PJV6Gh3qoysigCWd8oS5MILgNCzBoKxpFhhdju4rgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230808;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kFBMqxND/OsLIq4lBNuOO8wIX9tS8fLCLZIP1bLgW/o=;
	b=EbKA62qdlN4jP3YCuyIt5QPahIEUe+rbQmyS9E2w/pewYfJqX028pnJyPAM3PHOgjXz1
	 GcXr4v+koTI79rJlKK5SGDo0t7QUPAeGzQIMFkjhrsSPF/tlhuu1kKDM0KaA2gKMJkn2u
	 FViWK+wb+wIIP3cEIRjCJEJaNXVL9rWs9YwzJjQRgJaUUmrGH4ljWTpEnEBEARxYbz1/J
	 YUuCR4bGMu9rvK2MWHxiWFjtuTX1wnooF3bkHVZjG3Hrr0uYbqrWAQ518GlJxv3acXjYz
	 KvzcCrIjO72UDtP+nyqXDObHdnqgmORPhSkdSxHHjG+QL/Irx3hkrLmpSVf7QX/GZRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaKzHedB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F16D606A323;
	Wed,  2 Dec 2026 17:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaKzHedB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39EC91F00919;
	Wed,  2 Dec 2026 17:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230807;
	bh=kFBMqxND/OsLIq4lBNuOO8wIX9tS8fLCLZIP1bLgW/o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XaKzHedBluyFGzGdWevav6BYy7qE//lwq/bX8CaV7BFoEmZEbe/ffKIQyhCciRbY+
	 i+nvssyQtw3qFoS1Jpl2RxXH/EJsKK4Bb1DblmpK0gmghrdl2KR9Kr5fuT7kkcCid5
	 u0pQlwlr2KeBbbi3Z1FnjT/KZMdIW39/lDwfCl6NG4s8SZ3mxgtXDGmpO/lyxJ5bFl
	 h4KHnRQcRHJ3zoy8S+V+YFy9LwIlGJW5+w3p2PX5j2OBp+V/6rFG8883d29KsatoSt
	 wiMXxtgq0wG7R4vAodvtQYM8gDXUcTPl9XQ2HLwTLyaTWBk+9tkT/sLwFHxWBNxUJ2
	 +AlPrYm2YzSTA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dhruvin Rajpura <drajpura@qti.qualcomm.com>, 
 Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>, 
 Burke Cates <burke.cates@gmail.com>, Christian Cortner <ccortner@gmail.com>
In-Reply-To: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
References: <20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v5 0/7] mfd: qcom-pm8008: Add support for
 PM8010 over I2C
Message-Id: <179623080244.97699.6096637841610640921.b4-ty@b4>
Date: Wed, 02 Dec 2026 17:00:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 16 Nov 2026 11:43:18 +0530, Jishnu Prakash wrote:
> PM8010 is the next generation PMIC following PM8008 and has similar
> functionality, providing 7 LDOs that power camera sensors and associated
> hardware, with some differences from PM8008 LDOs. The series also adds
> support for skipping interrupt configurations which is needed to support
> SoCs where the PMIC's interrupt pin is grounded, such as Glymur.
> 
> Patch 1 adds the new compatible string for PM8010 over I2C
> 
> [...]

Applied, thanks!

[1/7] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      (no commit info)
[4/7] mfd: qcom-pm8008: Drop GPIO support
      https://git.kernel.org/lee/mfd/c/71f3d52e40a4
[5/7] mfd: qcom-pm8008: Add PM8010 support
      (no commit info)
[6/7] dt-bindings: mfd: pm8008: Make interrupts optional
      (no commit info)
[7/7] mfd: qcom-pm8008: Tolerate missing interrupt
      (no commit info)

--
Lee Jones [李琼斯]

