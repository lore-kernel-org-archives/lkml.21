Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998515;
	b=Koq5+GPbIKx8R7qsq3LRnH9PTL8QU3Q0HM6Gkd2YgXErA6MK94/2gLNAx4lB5qVf4hTB
	 5tfUbhUFHHSS1h0C/fT1jlmoYlQ8AJKkiSrMWPsHuFQDDDAZEIuupBAFUbuqPkf4Q2z/Y
	 EaBPbcX2yXscSyC8SzHQNIyyWPL0CcVux0c02vhrgB08r/0f/1/Z9oF6Xr6cwTM2TZbrW
	 nBGbrmwOdkJYdwwsFtVRxhz6HGh3ckqCXvt91zAAo2++vXS/U8n3aZDBG90KU06Qr12oD
	 uDFyYZ5mpS+5tD4Os5YDbk/vPR9jaNwfqAsQ4nyDN6ie3Ul86SHmCNIwewIxbP2t0YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998515;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	b=15BAPjb9Hb2if30Ut/8oRirc+R7IF8qBCPlTzhZDdpjzFdGgW/rlG3Co6MgqHDgVswVD
	 iGcnofmuEcfdaK0uSFF0r25+ezdzR5NvOL0FAhfUREZo+e8HtNr2WXHtSXSHTkwNkAaci
	 q8WMg9z/cl8S+kEDVMnQJaI1ztVAiIs1/G3+J7oW9tmZR2Z30/niUgOz6lcVVDM/H06Ot
	 MV/WT2MAsdbpu/YrgFrtlz24YRdnbVbaLqd3O1xnQt62BEeU2xS3SLB05AVT6TUB8r1N6
	 7hvCiA5IiS7Zh+DG+mPceHdqBp+pRaQlXMGbtwBaEsQ3S1Ew0AVQeOstKJCSjBUDexg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C69606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1481F00A04
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998515;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oJrdm7xDo0GCOrW7zLHyXWfaV8pXbRdhiNhOSMvEbSH9JtZZy700nNeepnMiZmKfr
	 nN/tG29IFQle5xq+rZTj4Q7LMpZj2WS6b6Z9HbEPWzwqnaz08E9TyzzaxOMUD/D8bG
	 0Mx8K9yrfEO5t5vbum0JXEYHSLiCloxFv6Z+kD4oHeBUWnxdxUqC9iPGbkKcKRXNKm
	 HCAzUeywhFwPvW78hcpmbEvUIkRbFRQ4MiR3/AtAI3OqeUQQDC2l9++EkJSEluNsMI
	 0pg0u9Rzwonytt7GLljjtF/8c0+VoKYUWkzz25jbfraGfnzJw+zWVvdcnaoKhFzsk/
	 JgdpilAoZz89w==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso829733e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:15:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTNFKREDuumRTIZ8zXEymPIhHTHQLqhbVkdRlzmtQgZgFnz2gXFDbzOdD1rSWvE0ypcR69cbobt3JothQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiHL2kThIwSp4uFct4Ui5xjf+iwzIAFdUGmbPdO1U8B6kyl01b
	G15BYV8oXuqBZrgtbL1s4ZECFQxtdhCp6Qkmjdch91thE1KcsGKswrJeVRcU5/cVUnR7AJd6ar5
	3C2Q93uKq4iHUjFgJ3bSJPMIkDS9nNps=
X-Received: by 2002:a05:6512:6ca:b0:5bf:c239:71ad with SMTP id
 2adb3069b0e04-5c50552aecfmr682880e87.38.1796998514453; Fri, 11 Dec 2026
 06:15:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:15:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oNBgXLAe1nWBeR_fRAlwtdsorpZCv1N5PY8YcK_U3tS_UsMSi008Vao_M
Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:43=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> Without arm,primecell-periphid, AMBA tries to read the peripheral ID
> from the controller register window. STM32MP1 and STM32MP2 need the ID
> to be supplied explicitly. Require it for their SDMMC compatibles.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

DEJA VU!

I feel I have added my review tag on this patch two times already!
Are you missing my mails?

Pick up review/ACK tags in new iterations please.

Yours,
Linus Walleij
