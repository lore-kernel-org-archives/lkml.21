Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367899;
	b=ce6rjZyOsjRi9mXFUKQrnGkuAn71PDV302IVmjRXsk0VPuWJFhzKf93eRIq6nmsrfqwe
	 ckJmbtk56nB3wHLvyWQpKNGnEjFdaka4r3S+rOLhBcQOpXrEUocKGbrjM9J5XdHPSKf3o
	 vz2LGtaaLIKfqObeXbmgqo/Jlxtumzh3cuqJg8DWYIkIYIFUNS7jxAX4rjDqdb9A/OGEf
	 2DfkRNQxMirDFAsj+enfz6ZshuqQsDbiGNZhefigaFSPULh2QdpDwpHqCKuDcSsM3HkCP
	 UUgFrMN0eewdixcDm9VRn1Zqa8gjeStpOSY8XymYiaYop8GjghachN73KXdxV6AYo3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k86IdardMtV05IZFIkIcA7JmkiUOGvjbRb7rDYTEUTY=;
	b=X+GePdQFWFE67ZEFir0pdyRDgu4mKpT3E11bXXWUQE5+FcSsmZfrSt2LK96TcLdYqqYE
	 O1BNLkEV0DuPitBEGZGb1l8nqoCxEjaqpGYhaU+XxNCYW8axa4BxVJYVFBIbGdE/kiJDN
	 pomK+CrL3oK29Lwz4iYCOwT/rQxXYwzaQuep0UMbXNXqNuGYT3grF+l+8CpQM4wv5pPLe
	 IWxMPNWLiid/hwAYLknaUQUrlQR6bvix/gmBwPm7SVdfOOIn9jTmlSCe7sp4RHUIPAlwq
	 blmniYGIvXFaIH6qVp+/gPYK0RySDMfdGHewfoRiZKr5se1p8hhznFoAF9TyO1P+2KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igodD2px;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36493606A31F;
	Tue, 15 Dec 2026 20:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igodD2px
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82DF1F01565;
	Tue, 15 Dec 2026 20:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367899;
	bh=k86IdardMtV05IZFIkIcA7JmkiUOGvjbRb7rDYTEUTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=igodD2pxxco3nlT0KVTXajzP3RVOIi4YaEySjkSjUONaS5N3aB/hRwH5JKtKojuaH
	 poc5oSIaqCEiSUa5u33OKDMQC7BdkhZK4iykJ3+77TP3jutDmqLXBSSnjCK4Koz2So
	 kKeX7MWRlLc+Rfw1iR6If0CuUoARre7Aj2aP5ffkJknsyXEOBrZkrJs0XynqXuPfGN
	 JS2i/PRbeMPUTN26WNGrcFKSzv1x9BEVW5HBUOJ/Vx/t0ksDBFyMrY63f0wble6tJP
	 RtmqcPvue4asgggtjMnvZxQ5Ml1/PducBu+AnaU8BJ/aQgyebNJBMYj48k5l0BAgBs
	 FB29yUZxAUzkA==
Date: Tue, 15 Dec 2026 14:51:37 -0600
From: Rob Herring <robh@kernel.org>
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stanimir Varbanov <svarbanov@suse.de>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Jonathan Bell <jonathan@raspberrypi.com>,
	Stefan Wahren <wahrenst@gmx.net>
Subject: Re: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
Message-ID: <20261215205137.GA3833161-robh@kernel.org>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
 <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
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
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>

On Fri, Dec 04, 2026 at 10:18:21PM +0100, Nicolai Buchwitz wrote:
> The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
> single msi-ranges entry cannot describe all of them. Define how several
> entries map to the outputs. Allow the legacy brcm,msi-offset only with
> a single entry, which is the only case the driver has handled.
> 
> Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
> ---
>  .../bindings/interrupt-controller/brcm,bcm2712-msix.yaml | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
