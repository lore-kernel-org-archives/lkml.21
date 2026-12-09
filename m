Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802734;
	b=YKY3Q1rlcXxUbklA3RWYtJs4jLTd7z2djIcmhqzWtMicSXq40ACcjy1qAOYPYaDN+RHF
	 KLKzWMh3bRwMEspTTQ6dWYv7OqUx+lWGvT3eD2PSkvh/cbP/4RIFSLBiq0ktuf2S9QoSH
	 8Jbs1z6Hz1PHrnb/NqTy6RK7sVZspmulxt6Y3wmqOF0J3iRZAwB4+ztu+PuYvB/ez1tlG
	 zr38fWnXqFLUce4YJ0LWNZQZHskQ1IG25FTTYKiGoEp8UbIBgw8P0B7ZM3U5BqQdR7rsl
	 6SGculyvQYB41wGwsFc/m7OmatYo1qgIkcgkNHbJapuDGk3oWWglDz8Mlm6xhwUPg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lKQpI66uXMP4stp2wO5/w54EMKQWISZvv5E6BjOKBQ8=;
	b=m4sbJjzybPYL3iL+ZO2WhafNygt1jPw6QqV/u70Rkur44VjJOghCxtXk6zWaRlK6SneS
	 aAr7sXemrrzGIxzjtKwdkXo0r1SWF7qVva8QyxGOG3XJa8b+px7gU4v4G5949LEd8ulzX
	 he0tpDC+WTBigVmJqY3h9plKI5B+wjBzgkV6II1eMswvbzD0qcpWIRbBAEYckYssgID+1
	 5Zton4GJptJn4x2KhZaK0U9rtsftfO4tXQUnUWSXwSF1qnjm5AvMWbPqF6HFPxS2BChsA
	 RNd1OBV+k4ZYC/tf+NTJa4Qa/ov8md6KYW0dGbnrOs1V1d1LkPhlBTYw1zpKBPR8Jmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUlnO1yK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8315606A336;
	Wed,  9 Dec 2026 07:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUlnO1yK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4B181F00A07;
	Wed,  9 Dec 2026 07:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802733;
	bh=lKQpI66uXMP4stp2wO5/w54EMKQWISZvv5E6BjOKBQ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kUlnO1yKTwtm3cn+j1vFXRTSE3SfeMxMOO8cV2iWN/4LUtZatx0da1jVL11ySLTcK
	 U8EPFR94BHFhWu4G3hYJz2pjsFWZH/TEF6ZN/NmTULsMzBKG2mtb5haLpFwagd/C+E
	 aCb6dJSnKgNmD2gyol3q9CZ1PXD3a7AsKaKoJb7bzkT8+TGitSiEJYuUBhISM6ltYU
	 JiIqcWvKW/AL9ESOoa4q9trw84HeYKnThkO20mNmhsNV2HEYCJf6GrV2OuwbcSsacy
	 9PKS7hD7kbaIp/JevX5Qiuo7ZExH2QjN7kfc/qCUcSAyWend3D2Q0j8QhRVx+EWkgX
	 lQ2z5IDG7533g==
Date: Wed, 9 Dec 2026 08:52:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alexander Dahl <ada@thorsis.com>
Cc: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Ryan Wanner <ryan.wanner@microchip.com>, Srinivas Kandagatla <srini@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, 
	"moderated list:MICROCHIP OTPC DRIVER" <linux-arm-kernel@lists.infradead.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add
 required clocks
Message-ID: <20261209-literate-majestic-oryx-f0ee0c@quoll>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-8-ada@thorsis.com>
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
In-Reply-To: <20261207091603.37152-8-ada@thorsis.com>

On Mon, Dec 07, 2026 at 10:15:33AM +0100, Alexander Dahl wrote:
> The OTPC requires both the peripheral clock through PMC and the main RC
> oscillator.  Seemed to work without explicitly enabling those clocks on
> sama7g5 before, but did not on sam9x60.
> 
> Older datasheets were not clear and explicit about this, but recent are,
> e.g. SAMA7G5 series datasheet (DS60001765B),
> section 30.4.1 Power Management:
> 
> > The OTPC is clocked through the Power Management Controller (PMC).
> > The user must power on the main RC oscillator and enable the
> > peripheral clock of the OTPC prior to reading or writing the OTP
> > memory.
> 
> Confirmed by Microchip based on vendor internal documentation (see link).
> 
> Since these properties become required for the already-documented
> microchip,sama7g5-otpc compatible, this is an ABI break for any
> devicetree using this binding without specifying them.
> 
> Link: https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a-b5d8-6e2fd5e08c28@microchip.com/T/#u
> Signed-off-by: Alexander Dahl <ada@thorsis.com>
> ---
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

