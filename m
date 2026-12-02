Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225352;
	b=2/1KRnL7ZxLz0AWRrY+Qk/ZwNlGYyqDEMg+84F37X2NOKqR7b3K6DpppzMexR08Ks1GJ
	 4jtAn52fbpVnH8t5iUIEqjQxJyyB/+W3xnGtVFaSSEP3FSAkujkxguEXY7GYJOp+4WZzu
	 Qv66plTJ42qeqXbB+YLKyfXu6CkogroxK6CSp0iXZH1eFAWeBSKa9SP4PmSYbHC+7PlJa
	 naJMPAf9u36Sebp0JIMcp+mHuJYhOeeX79L/mA458bc5yL6ytIcYZEI3MVN2HWXj69TFj
	 oaHsgPgA47v5ChdmLZjgLQJ8UjAcphUHKpPkBRfc+lYvkRHNHRlQ4M0hzCQDz29aQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fuSyskK1+rJ7p3VQcv0Li57DvB0Y/ao1ipOQlUwvsy4=;
	b=Xbu8DU0SBrZHzYWHKi7J4kNH9BXN4CYBUj1CgOSFr3V/Dah8m5L5GzjaXzbHcs5qrC1N
	 RXrGb2mR33bJUFVtBuSatImlzPHxTuA9IFABLIBtnYcEhxM7G1+akt5sqqU1gY1FtelkJ
	 UUN2rQmdvxyEGCHJr4bm2fYG0Y8LebJGx3JfEq2oTvlwsRXuYuGF6FXvvl00KR6/Paqbd
	 R2j+CKgShQlsSXjOVI/UPnQrfwgA52AwYQWJ7T6cSTeQbmwBRRMszS7j2g+GVljqOnR0K
	 DZHBffmQhPdPqNx/7YLrrU8cUesJHiiJ7NgVmcPEjjvKsBORij1ztmG7bHLREUlzd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg2yKBLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8478606A31A;
	Wed,  2 Dec 2026 15:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg2yKBLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05B231F0089B;
	Wed,  2 Dec 2026 15:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225352;
	bh=fuSyskK1+rJ7p3VQcv0Li57DvB0Y/ao1ipOQlUwvsy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gg2yKBLbPzJBUSPQ2p5yTcu5zvd5k5T4JCxxjh5vR15oRC35g/q5bw2xDUt103oZd
	 whb72Ujm6v+NyaQP64gb29baaoOJWMIrNS856AzpUA1pfLKCmuzDW0zbblUs64h45P
	 PngMmcMxn9nrOVTEg7UymDecjfzdF41dUzPMeP7wF+XV/ykNE/wrFUq2mGJ4DbpWxj
	 IqPmeK8j+JfQxx7ZmnoKNrdNheyZxnIf4kihlup927vvcLZBG3XK6AatWaDF0sn++Z
	 GRvI1/tYrUkpFuwfPjGLFOYNvVPAhrzsc/ZC2WwL+CCjZ3tXPGf0+sL2sm4qbYXzny
	 9iPsLDLL28l2A==
Date: Wed, 2 Dec 2026 09:29:06 -0600
From: Rob Herring <robh@kernel.org>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, michal.simek@amd.com,
	arnd@arndb.de, gregkh@linuxfoundation.org, Aravind.Thokala@amd.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH 2/2] dt-bindings: xilinx: Remove description for hwicap IP
Message-ID: <20261202152906.GA2712594-robh@kernel.org>
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
 <20261201101002.336643-3-radhey.shyam.pandey@amd.com>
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
In-Reply-To: <20261201101002.336643-3-radhey.shyam.pandey@amd.com>

On Tue, Dec 01, 2026 at 03:40:02PM +0530, Radhey Shyam Pandey wrote:
> The Xilinx hwicap IP relies on Xilinx Platform Studio and the ISE Design
> Suite, both of which were discontinued years ago.
> 
> Driver support for the controller is removed by the preceding patch. Keep
> the bindings in sync by removing the corresponding Xilinx hwicap
> description.
> 
> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> ---
>  Documentation/devicetree/bindings/xilinx.txt | 18 ------------------
>  1 file changed, 18 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/xilinx.txt

The problem here is you have been removing one device at a time from 
this file. So now we have those spread out in different trees and this 
won't apply for any maintainer. It can be fixed up, but then we'll have 
conflicts. The driver can be removed, but send this again when it 
applies to Linus's tree.

Rob
