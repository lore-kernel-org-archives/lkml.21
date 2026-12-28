Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472088;
	b=ILyaKuyLRJjo1Uy5ZCk0w8Ltrv7C9Liv8cgTd8zq0RU4HE7a4LS8Pqdv1ijyrYATZIhZ
	 1sv3VPsIyMVTZ/7ENigDG/BVBtgWWyOeaqvTw8UR9mffc5MuXv5+ZuYDuJ7/WjAg8QMdn
	 ywlv4IEV27njzd1NYYKgwMLHREcmdpQ3vCK57D1PDluer3M2CwXmmnvDZpobe5T/TLApo
	 ieNG6vEfDbvSjQeYv3dB4gwDyZ0+0gaxNh82Iw1gn5nRjfCdetgdcrbs5vwWJ4tgFxIcl
	 143n8KsT7AU/VLG4e8fx8MM91nImBE5xr3CKuTIVTXYhQoCeKfNOCA9qFPdpczHr7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472088;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZqD1MP26TOjO2tcMOKx8+4j9glbTujKeranxGTRrJtE=;
	b=Byvhyzxv5ICvBWc8y1zOqGj3Ezf8pCA7FGj5BwQ2Z1R9aks43XvUgwjVX6NKClWRq0G9
	 0ZkFwCjn/7BmX7oXUX6MuWXLqGpWFMDn3rfMxqNZyKBYUdK+t5eGDDWeo9sZBYhbirEc+
	 BI6P355ccWLTlFrZ9vLDjgoMOfr9Wte1MRUthpvptqHRfJyrE1vfO2fy/qBcrYT1r+5NG
	 z8hyip4+U1flWS4TBVWdO+46yHRoGz4L+ccSif96SQb04byP5vENplXRrqIf1t5XG5Bwl
	 FEO8zsvUlZsnwDpE3HkSw+dnuGTs1fFoc6fRQv+FgeyV1F7KIyPuoozKy5d+Opmhoqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFvW5sns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094F9606A31F;
	Mon, 28 Dec 2026 15:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFvW5sns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 335A31F000DA;
	Mon, 28 Dec 2026 15:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472087;
	bh=ZqD1MP26TOjO2tcMOKx8+4j9glbTujKeranxGTRrJtE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TFvW5snsLGu8FeglJhUkTrcvPB17wUw0AD5WfEca3QNX1yxPi5Ym8q0+DJ+tSs+2s
	 rBDLPpsZKVSZaeKzDvw7R5zkt+oODIdzz4Q82MFGVJf952pbqRvXqtavxBHhsMCR/T
	 34Dw6bYJGogTxv9wQRMnoX4SvheA55Emy0LmgRpMhkikPvFaOYKp+jbJ0FNSxwHOLj
	 WMJ4sDT5kgH3p5U71l3Duxhoyx2tYzGTaL58iHRgUbY4Lyu9ax6/Andtlr19w29DNc
	 ikEwUH+WtQPXRUlTmTirw2qilf/vLX0xuRh2fAfPEFVQvWPIQi+FDGl652m3QSDruI
	 W/SrCnCk45G3w==
Date: Mon, 28 Dec 2026 09:34:45 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Vyacheslav Yurkov <uvv.mail@gmail.com>,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
Message-ID: <179847208336.400255.10548666142226151093.robh@kernel.org>
References: <20261226-feature-timeout-ip-v5-0-8bdfccb30891@bruker.com>
 <20261226-feature-timeout-ip-v5-1-8bdfccb30891@bruker.com>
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
In-Reply-To: <20261226-feature-timeout-ip-v5-1-8bdfccb30891@bruker.com>


On Sat, 26 Dec 2026 08:24:36 +0000, Vyacheslav Yurkov wrote:
> Add Devicetree bindings for the Altera AXI Timeout Bridge IP core,
> which monitors AXI transactions between a host and FPGA fabric
> peripherals, terminating timed-out requests and reporting the faulting
> address via interrupt and status registers.
> 
> While the IP was originally introduced in Quartus 14.1, its behavior
> changed in version 22.2. Because the hardware registers do not expose
> an IP version or revision ID, the compatible string is explicitly
> versioned for the 22.2 IP.
> 
> Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> ---
>  .../bindings/bus/altr,axi-timeout-bridge-22.2.yaml | 86 ++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

