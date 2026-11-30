Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031387;
	b=M1Nj2rrB0T2s+BZBX23vjOfVxDl/Sw3lzalG+jURWWx+1pCbg0lFnAFalXXmWQRQ9G7A
	 Z6mlQufCfblVTK8Ik1I1RKUY0Ticnh2wvnmC6tbQ+lTgk41SF7EiA9XKQi5PUkWd+NZ1T
	 cj5bMw+8WbWaIQ1+aeJUTuWmPBeIo+Jum1hGTvD92R4zm/dEvxbO1im3qYjWS1Mpmhm19
	 hhnKHrgv53I+m8pCPoDuX/NeO0Qo/w13hI5dUJ3MpF/I1SccAM7+y6mYmGF5Ftn423VC7
	 zJUWDE9orRWL2WfNpJPURGT0qdIDXvNaOjCjFwtGSVawKgEGHur1SYBiEvTfvY0JZ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031387;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cdOzs+tUgEWYjtEH+nvPeeizzFa6eszY0kqnk6yTKIU=;
	b=g0V/CWyWRaFQhvjKOPZOYaSbaA3dRgqD7VMOppppwHqIOpL7ve8bIEVjoyYI0l7W/eqq
	 wvuAdKklUVOmaNSfwJC7Pl3q9Hjmtcj8IJ3RgutxpSlsQomeNc/ZPehDU+UxxNw03Fza4
	 yja2RmDV8Ahn6AH1RZTeLmp1zzdrDkimG69q1pVLGz0GpPTxQZDKH18teXclg5/Pne5zh
	 /EG6uDgafIHZLuzWpJ5MvFawdbq9AXChw+/wT6HuNDWy96S86VIoR2b5TbV74y1XtZIl9
	 ynNqMcb6Z8Ao34DaNqYE3fa1uApT4Z0rOKorH5rSvyGdZqaCvYXwewZTEJNiGuO+08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rI0LlZ9m;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEB5606A33A;
	Mon, 30 Nov 2026 09:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AEB5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rI0LlZ9m
Received: from francesco-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch [83.173.201.248])
	by mail11.truemail.it (Postfix) with ESMTPA id 9C5601FB20;
	Mon, 30 Nov 2026 10:36:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796031381;
	bh=cdOzs+tUgEWYjtEH+nvPeeizzFa6eszY0kqnk6yTKIU=; h=From:To:Subject;
	b=rI0LlZ9mugfA86T0XnJv0VvDrJV1xrgpOpW2ZS54wE4GqNIj0d5P7Jap+3y14rWxr
	 bLHySeM34wFvV4/AG1zrhQRWuNX9o50p45OK5Ezda60loEY2hM/Lc62WLH7PgX9U+F
	 rlnQg0nf0eILWjELndHZQB6a7V78kKDP93Ilg8YiPh4l7DqIciZIe8cAfM/t2tIl9s
	 DFm7ppUcdRJt/GMPQL3eINmoR0fxMraZm4kFABxNGMgAwBCCOZfFHoypOwp94OMEem
	 1a1o5DjiasRxl2ZrAuCO14jevEmiPswE6QVodJVRqVvOuJ9OdoVndqsui/+/OG2p2m
	 B1dPJKYs6fwvw==
Date: Mon, 30 Nov 2026 10:36:18 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: ti: k3-am62-verdin: Add RPi Touch Display 2
 5-inch
Message-ID: <20261130093618.GA51218@francesco-nb>
References: <20261107202157.163218-1-francesco@dolcini.it>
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
In-Reply-To: <20261107202157.163218-1-francesco@dolcini.it>

Hello Vignesh,

On Sat, Nov 07, 2026 at 09:21:56PM +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Add a device tree overlay for the Raspberry Pi Touch Display 2 5" on
> the Verdin DSI_1 interface.
> 
> The display is identical to the 7" one apart from the panel compatible.
> To avoid duplicating the 7" overlay, rework it moving the common part to
> a shared dtsi file.
> 
> Link: https://www.raspberrypi.com/products/touch-display-2/
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

No rush, but I noticed later patches that were applied, but not this
one.

I just want to be sure it's not getting lost.

Francesco

