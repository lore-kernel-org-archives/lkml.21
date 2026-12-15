Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363256;
	b=QLWF+wj6nqsOEn5aBo75WxyO2AAoeQt+oBK/d5Rpt3i1Ve0ePl5FUcDR0OQynE5GvFBR
	 W6Nu/hAd1u3wH4hH2tbm6iWrvyk5pymk89AQfCyd9tRDceWEEG3sed1CnuYlha7qEWhYx
	 1VNVY1/WZIyPFEPKAKa4XooolI2UpTgpDCzR5AxUmWfoFK2dSNmR1Ab7sQooJavFN0XzQ
	 oSURITn/buJXC/jbHu61sWpo5zOGrS84Jzx2qazznR2mNFjcfUQMtVs20yEaBSK5Lq919
	 7Ayde3zLBQPJlffGPozfKwhIwzVoHstjWKAwcZEUeIju/4eeqc6PPlCDzaoWzXM1/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363256;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0X/F5j2SAPW2HpYdfNikqxcwSZY+k1IPZ/Sf0nebeSg=;
	b=n/A99uoVWSgvDpiQGiAkrsk4iSjQNemplKllv+lJKZv2YTWLq4R0dQz0lhcbCI2yM0rT
	 LO9i0VGI+IumI2dxuimY9JVt1pyn48uEqgZjFBALHBEJaIwrPIkMDCgbwlJcuyppLNgs2
	 62yjexVRyxZ9StPLoK4nPt3kHxiWUZ+I4FcHKtS9GysFporO9Si3DO4P5BXE4pfabSuPi
	 CShHOuZEr3LTD/905vaXclB3DJYiioFx0A8nUma6W5qaRUAXthzAJG3SZRKoJXVvwzU7Z
	 Xi0nYzwQ4msfiLppkGeiGEwMk/aQzTSpXcqi7HOpIwNO0oRnCda+YuRRqvomS8KLMGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbqr0m2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3BC606A31D;
	Tue, 15 Dec 2026 19:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbqr0m2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F671F00936;
	Tue, 15 Dec 2026 19:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363256;
	bh=0X/F5j2SAPW2HpYdfNikqxcwSZY+k1IPZ/Sf0nebeSg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kbqr0m2Juh1w0QERwUyMs5xPsavOsywsDEzQLJytNQ0tihg+CUSNyT2cAR5MV1Ky1
	 VFsYOxN2oBJ7uanTMW4CnuH2YWfASQ2ccZFIC6UyvDVAB6BEDcGHg0EytGYbakmvx5
	 ok8S6W/x2kQjLjq7N+kc6mFGZNBMdwxDQb+j3U88VpgjbCqq3pBIW5Jytark2s9hBc
	 U1QR+5R5PzhX0Ce2ny6w7KIuedbNkWKP+Mb0jTwPxauWm+PcGScH0RGK56rrdjz0aD
	 vt+okn9Te//kCrOZ3xup2BQvdpo/xazuYc2T1IZQkMVi1lXgBofyS39ouPjwixLid9
	 GGASmFKwZ83sA==
Date: Tue, 15 Dec 2026 13:34:14 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Mason Huo <mason.huo@starfivetech.com>
Cc: devicetree@vger.kernel.org, openipmi-developer@lists.sourceforge.net,
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
	Corey Minyard <corey@minyard.net>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: mfd: Add StarFive JHB100 SuperIO
Message-ID: <179736325335.2143666.4804626612906456743.robh@kernel.org>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
 <20261204060623.2994008-2-mason.huo@starfivetech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204060623.2994008-2-mason.huo@starfivetech.com>


On Fri, 04 Dec 2026 14:06:21 +0800, Mason Huo wrote:
> The StarFive JHB100 BMC SoC has one SuperIO (SIO) block per eSPI
> controller, which the host accesses over the eSPI bus. Each block
> provides two IPMI Block Transfer (BT) channels, four IPMI Keyboard
> Controller Style (KCS) channels, a mailbox, a Post Code Capture (PCC)
> unit and a watchdog interface in a single register window. Every
> function has its own interrupt, and one more interrupt signals the
> de-assertion of the eSPI bus reset.
> 
> The layout of the block is fixed, so describe it as a single node. Its
> driver instantiates the functions.
> 
> Signed-off-by: Mason Huo <mason.huo@starfivetech.com>
> ---
>  .../bindings/mfd/starfive,jhb100-sio.yaml     | 75 +++++++++++++++++++
>  1 file changed, 75 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/starfive,jhb100-sio.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

