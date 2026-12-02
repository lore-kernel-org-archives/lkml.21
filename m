Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252287;
	b=qMjFi6Rr4FDdX7CIc865Z9sOT6bxW6gAen/DZUGtcDwqH/eSQgGBE0ctHOUeSnqp5f68
	 qPhD07zj0S1W0Wadz5RGncaikSfM5Fmwp2GtxCyp58AwDkN1pxZ5Gce7CajaJh3Kw59cP
	 LHk+yHtvUG2UOxZ3/QtDWAPS4O27znQ0VBqzlKPlxhRnVs8IGejeN+AYtxTKUS+LUTO2C
	 /Hm0FdLUxRQLpKWlyglhjTAHcXCA5MvaHnwiB9JLw5YS62qFCaP+VsOQI11B1/mriz/bD
	 0EO/Ro+eh+qemMIRU+6d5AYRdVYKNUWgxUCSsrmqtEOeO9CYLzE+jzg2JqkZe6/htUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0iYbGfkpSE8SBgfmC93rKFtv4zZrUzyKpAJNpQRmQLA=;
	b=KMsRdh7O9fMe+DpxKTni7O0zNvlVgTc7bYflhMrgLerS8i1JMkPA0CeCbWdq0bILnhua
	 42mpt9zfRl5OME/shVw97EByOz7HJnNBEKNANaNu6kq0yf40DiWBfXj2Om83Ci++ub7tE
	 eQ20EXWMqBnNLskgQo6PNu/cFbRXEYkPfmLVwExcA0yw/f+GEWdFq1zWEATodSATbGEzG
	 1ovgWbLoj58ADE9hP39S57DPDY03tHvJ0qSpkRgIM7tRBYbrL+xz884Z7tjhJE7KAEj5b
	 SsAonRI9lA6I1RVgGmhEwDrboj/Bs4wHvsNMavxqYqbbkckK47ff1h03d4lwJa0F2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICsVFt39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FEA606A322;
	Wed,  2 Dec 2026 22:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICsVFt39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B491F000C1;
	Wed,  2 Dec 2026 22:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796252286;
	bh=0iYbGfkpSE8SBgfmC93rKFtv4zZrUzyKpAJNpQRmQLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ICsVFt39gZQ0nKGu9xpZd1fAJpSybt4zLdghrkNy53zgkMuRYmgzDUj9dcsQCUBOc
	 RMkyVn42sRJSYs0f+X21V0gwttBpbT0A25aCtVcRx8DkNGtJ2I34xOFqT9V1jgSboE
	 YUQnSSolFfT0ZIZdGzsKMD8b5FQTbQnoaYfjxSKUbjlOG83RdaLzRAzA4UqI5l0XUz
	 xdUXOmNdovQtd3a1yudxjTU5jo7PLW5N0Tfx3qbw7LiiG6PiIxqw8pr1ubKu/NK3Ga
	 RiJQLovjfOUNcMTKAuSaIXR3VsiSDVBxydmmDbvSOYyz5zx/vFfrPSO15feRq90hoA
	 Go90+6LjJq5GA==
Date: Wed, 2 Dec 2026 16:58:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: wei.zhang@gl-inet.com, netdev@vger.kernel.org, conor+dt@kernel.org,
	linux-kernel@vger.kernel.org, mmyangfl@gmail.com,
	xiaolin.xu@motor-comm.com, sijia.huang@gl-inet.com, andrew@lunn.ch,
	krzk+dt@kernel.org, pabeni@redhat.com, david.laight.linux@gmail.com,
	devicetree@vger.kernel.org, jianmin.wang@motor-comm.com,
	horms@kernel.org, linux@armlinux.org.uk, olteanv@gmail.com,
	kuba@kernel.org, davem@davemloft.net, ming.xu@motor-comm.com,
	edumazet@google.com
Subject: Re: [PATCH net-next v18 4/6] dt-bindings: net: dsa: add Motorcomm
 YT9224
Message-ID: <179625228343.2039212.2457834864651316327.robh@kernel.org>
References: <20261202084022.3716891-1-kyle.switch@motor-comm.com>
 <20261202084022.3716891-5-kyle.switch@motor-comm.com>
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
In-Reply-To: <20261202084022.3716891-5-kyle.switch@motor-comm.com>


On Wed, 02 Dec 2026 16:40:20 +0800, Kyle Switch wrote:
> Add a device tree binding for the Motorcomm YT9224, a member of the
> YT922x Ethernet switch family. It has 4 internal GbE PHYs on ports 4-7
> and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
> port.
> 
> The YT9224 port layout differs from the YT921x family described by
> motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
> give it its own binding instead of extending the existing one. This
> also avoids the dt_binding_check failure caused by yt921x.yaml
> declaring compatible as a const for motorcomm,yt9215.
> 
> Also add the new binding file to the Motorcomm YT921x switch driver
> MAINTAINERS entry so that it is covered by get_maintainer.pl.
> 
> Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
> ---
>  .../bindings/net/dsa/motorcomm,yt9224.yaml    | 142 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 143 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

