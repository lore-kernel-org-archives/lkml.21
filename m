Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623622;
	b=tk/UnXUjlo1VavsFLq6h12eXUs+rRRUEKepk+KodxqCIOlaze/tcd+S4rl15KLiG1dID
	 vuoV+oHOKscRt/1bjuOJH4UvkZqTP4+13gWxQJsIgpa2Pk3AgVW345G+otEsY321Yyyvi
	 AAspi6XXx0myypjjDEt+z7eUSB5vd+Lu8+iwYS0jIgFjUOgYJjzJxSEb/65KvvTfFo+kn
	 Cch9jmC/JUMknk0gVBQOB1UIytE/r8bE3KtfOvRNaGKoQLLIM/4YuwLGSdKUS8mdemxX1
	 ia2T2Be8/fBHQpAWSMTFaHp89H2f2seYprvVeToaj31vS5PKoV+gy2RKAJkpcRgpg7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623622;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=;
	b=c31NUz3LR1R+nW3Bzxg8jBe68pj3zwYU+67nYdnB+o+1FZB274jDYQRCEOPj0O9JNQtO
	 fk556B8yOJdC/okUJWXs7bgS1vkbsZgbMYbhCbrbx+hX+kW3ahXGwi2Nm9DICWPzrcGt/
	 ykAYRSkdLAYXe1DbnR2WIkUgfq1kZtwPO8M8NW8aUxceOK+/PnCj3gPbMvS52cEGYVZg+
	 TdykEY5RWuoEJ3fOmki4ySJmQcKVlYpnWWY6KUrIUGgvRiFJFZqRKbamwNuGStvfDZNxP
	 CSwvcH0tAUJeJ81OGlNumt2cl38s1htTSonM5uGS6tBFNiwlx6pZ8EEo6OVjQyB/4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="jOAY9qa/";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E77606A31D;
	Mon,  7 Dec 2026 06:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=jOAY9qa/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796623619;
	bh=zSmayX5TxgnVMiN79B2f2lKwXwOmsO1kVuvkZsfE6UM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jOAY9qa/1f8s9FiLNEkSTIWONkBUDB79EBYziOrlz9BETHlbnWL/WI4XrcTUcDQRv
	 ctRb9klXMIS/9ezZJ/W9yRXKIkhp657DFWmJnF4vrTKafXL9soTK4zUyqr0iqp0s/+
	 wsjJrmn3zLlPO4TEMBM5bF7nFGFFmCMTTYOvgUO7hcJ/YUoBNHb6GUFgoS5zO+ChEB
	 eqPnhEnzrk6ZWEEvexIheR2PvMsGE6LKwi9eukfzlGCqbPC/IzGJShiYgjW4MmqJa0
	 Vw5w4zzmrrXeCzybU2/HVwiZM+2jIJqxKdDdlDoBJKv14QL0y21XiVT7TIP22HcXHG
	 tYQ0LgTw3Y3cA==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id F4053611FA;
	Mon,  7 Dec 2026 14:06:58 +0800 (AWST)
Message-ID: <ae0372a6d840aa1a15bae492a6b1f771e16a2b8a.camel@codeconstruct.com.au>
Subject: Re: [PATCH] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Cooper Huang <cooper_huang@aspeedtech.com>
Cc: billy_tsai@aspeedtech.com, chin-ting_kuo@aspeedtech.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, joel@jms.id.au, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 robh@kernel.org, 	ryan_chen@aspeedtech.com, vince_chang@aspeedtech.com
Date: Mon, 07 Dec 2026 16:36:56 +1030
In-Reply-To: <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
References: 
	<bc6e605a8c5bee59ad9bcbce5f4fe775c9c3324e.camel@codeconstruct.com.au>
	 <20261116051541.3503805-1-cooper_huang@aspeedtech.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-16 at 13:15 +0800, Cooper Huang wrote:
> If this sounds reasonable, I'll send a v2 with the rationale and
> representative numbers in the commit message, and with the SDK
> history described correctly.

Yeah, okay, better to do it now than later.

At least the change affects a dtsi that should be only included in the
EVB devicetree (judging by its name), and isn't currently included
anywhere else. That said, I'm not sure the name is helpful - why use a
dtsi if its only intended to be included in the EVB dts? Anyway...

Andrew
