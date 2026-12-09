Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798473;
	b=H27XD6rKg+RgUg8UvGI++bhUofvPCt7qoqpDu8/itXzVBx6ayrJ/nEDHttNVM37G/FVW
	 YKG7Vgyw82r4/VFDJugKo0tXJZ/maL0VOtmR2O8sa9aLVMRi6f1T7ddnVauHoBJN9EwVu
	 GScOSG5WpvLtHaB9EBz1U1O4s5eJiOkp9IKI/g0fXH42Y5UcyRlX4FC2dSUkVCVOLMYaD
	 Z+D+atpkrtGS+1fUc6juVatgsrLeCup8NA3saQL7IYlGm9TNf+0NKsXHyGyHgZPyWM29F
	 zxii7wziPL4osKAW8g++sTwlAEXyD3cfpMZwFOdg97nolzmKv6151Y16UhCjBeKBBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798473;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=0gXCf/8HLBftvDaDQJiP1+IskeeikKIZftvC4VeZrGQ=;
	b=jlqwMyQWSPaITJ3q4mR7l8e8PoJddm0HCm1PXWHp/BPJPhA/p9Rc1OJB57asO4MdPsU5
	 GmDGsSJ0d+3ErNlmgaLVcHi1eZZIyE6MYDL1sq7qM+lIwRL2dP52L3rkIGyChrpB5bFjr
	 l4IIMeFXyWTmIqmBnIOZukuHxOajcvdouUXpaWMDZgBXKI5UkUMn3aRpTLGhI9FlSyzvJ
	 RCB6yOv3jwfeil9RRz4tqY6JnmJ46jqg3eJrPzkZmyM1s6QV/vdBPVj1NfawVL+yroSsV
	 Ugk1EAPt8bGMKQqoYyGeaQFJtuTle2RjRz5ItAEaF9kbVUmyUh9WBEm4QGXh7NceEcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=IAujuQns;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75E4606A31D;
	Wed,  9 Dec 2026 06:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=IAujuQns
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796798470;
	bh=0gXCf/8HLBftvDaDQJiP1+IskeeikKIZftvC4VeZrGQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IAujuQnsvvXl4rflHOCb5Skw0VAtYaSFiCXJq6obt3haOqdItj9WvlRbKPUetbHLU
	 0D2QQyznWmaTu7L41FU+yoScXUPdsybp5vlTlJ2dUDHFSf/JfizN8HP/J7y/amBfHE
	 OnpBqYT2Pb8mw20kOxEhpKNNs3+Oi5KJieeqDI/0LdirXdjhAd4aMVV2A2kOqEHRcV
	 Au/fSZid4HKDkFvJnrzUyu4Li9m2A7gC0ClZtACTmLmifmGCXszacvD+AsKhFOFI2s
	 VMJBF1CvwrDNWyvUIe1CVYAcjO2Mx/LhlUvHryQIeI76TZrR0IEqeja1PuKVXe3pat
	 gS8NM/a980oVw==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 58CE56151A;
	Wed,  9 Dec 2026 14:41:08 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Zi-Yu Chen <zychennvt@gmail.com>
Cc: ychuang3@nuvoton.com, schung@nuvoton.com, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mkl@pengutronix.de
In-Reply-To: <20260916051827.919538-1-zychennvt@gmail.com>
References: <20260916051827.919538-1-zychennvt@gmail.com>
Subject: Re: [PATCH v4] arm64: dts: nuvoton: ma35d1: add CAN nodes
Message-Id: <179679846829.1001522.6630651700762212704.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:11:08 +1030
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Wed, 16 Sep 2026 13:18:27 +0800, Zi-Yu Chen wrote:
> Add controller nodes for the four Bosch M_CAN blocks found on the
> Nuvoton MA35D1 SoC.
> 
> Additionally, configure pinctrl and enable CAN1 and CAN3 on the
> MA35D1 SOM board. Also, update the APLL frequency to 160MHz to ensure
> the CAN controllers receive the required input clock for 80MHz operation.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

