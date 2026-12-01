Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085486;
	b=O3lBmZqzaDg8g6Edul5/bQLQ4ChhGGX6N17dIQXUwwmokH7wsSwnNKnohcUw62Lm7Hk3
	 d7mxTO0bevz3HJnF863W1E4ggTTWhrtAqCvRMRa8yaILvvszQwzs0UD7OeOhnpPmrF3bB
	 3s41rBJ0RAKYsRrLhgVeVc6chpaqC+5N+tj3TGDgr5BDjjeIS0aORHxlaOVDoSYTxEU53
	 z4zvj5C5euUHVWtGSwO1YkZ8bg6nDLrSu+aWLTfP556ZysxqCYcu9DjgcrY6kO54tN+zZ
	 d+tuVXWSIsu39fslS4yf/CNazAGdyYsmWFZUxUoZAqOMvUN4w3Wh3A9deShvK5G3N8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dDmEK094R+OVYMRC0UgwU+6znM/UPGoKPFqplFNdY/A=;
	b=Er2sH7rlLl7k8e5a1sMMwCHcSwLSoTTm8QC2FVmD6awmc2bk5mCKHUabz+tIvLRi+eRj
	 It+apNSuZ88dQSQIrhAIIljs/vSPaKLqb2eUmy1FW42voR3BF7DKYHaiol//pseIVM2aH
	 2XrZJfzU7GLT7/2RFvM6AXyZr6vQ19i7WLXdw+Tk1Hm7D3GFVPPsZjHkkdD/3yR7RiipD
	 AxYBZIbuGBVhWOcWCqhyiuAxpdwdmpWhGtIzvKjPAF+YDSa3idCyjlG527e4tcSoRwowY
	 C4XsDlhWCUyHq418PA8y2JXw369yKcTxOaPxoHSKM8dhEMKtpl2D7ScWlQFalBKm9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPfoiK6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6A4606A31A;
	Tue,  1 Dec 2026 00:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPfoiK6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C131A1F00897;
	Tue,  1 Dec 2026 00:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085486;
	bh=dDmEK094R+OVYMRC0UgwU+6znM/UPGoKPFqplFNdY/A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RPfoiK6TniEWkP2Z5HN+0T/fjLR0ZuZpkfUA9HIUVwrPPLZoxaK+jdBL48JhGdYua
	 4e0bWap6x6qB1TWtZVFVoOy0gH35HIzMtjW99igWLh/Fh2ublBF5kMdwDsi+j26uUr
	 LA+Mdm9elpYQlFME3/NIz+gYfhkCzHjYMA9GEbhewbf6fzibaDMNLu6OOm3D9pMk4m
	 k8CARtaGR3y6JFCmbBZf2989BtrhiHwMds1YDAFwpHHzFsFQTDiGe4c0emfMcucP+F
	 mSfkEeRWgdLWveD4fqA1MgqycKAPEwFsJ+JA6g44jW1Lx5yozEOb5bzLWrIqJkjn5L
	 JWLs3wr7JI/Vw==
Date: Tue, 1 Dec 2026 08:17:44 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Eric Dumazet <edumazet@google.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, Russell King <linux@armlinux.org.uk>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	"David S . Miller" <davem@davemloft.net>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <aw4SKM4LsnoGw_Of@xhacker>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-2-jszhang@kernel.org>
 <179606915917.2018397.10496358739035902308.robh@kernel.org>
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
In-Reply-To: <179606915917.2018397.10496358739035902308.robh@kernel.org>

On Mon, Nov 30, 2026 at 02:11:02PM -0600, Rob Herring (Arm) wrote:
> 
> On Tue, 01 Dec 2026 00:56:38 +0800, Jisheng Zhang wrote:
> > Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
> > interface mode and the routing of the shared MDC/MDIO signals are
> > controlled through system-controller registers.
> > 
> > Add the compatible to the common DWMAC schema and show a PHY connected
> > to MAC1's MDIO bus in the example.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---
> >  .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
> >  .../bindings/net/syna,sl2610-dwmac.yaml       | 128 ++++++++++++++++++
> >  2 files changed, 129 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > 
> 
> My bot found errors running 'make dt_binding_check' on your patch:
> 
> yamllint warnings/errors:
> 
> dtschema/dtc warnings/errors:
> Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dts:24:18: fatal error: dt-bindings/clock/syna,sl2610.h: No such file or directory
>    24 |         #include <dt-bindings/clock/syna,sl2610.h>
>       |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

this depends on the SL2610 initial support series. I could remove
this dependency in v3

> compilation terminated.
> make[2]: *** [scripts/Makefile.dtbs:140: Documentation/devicetree/bindings/net/syna,sl2610-dwmac.example.dtb] Error 1
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [/builds/robherring/linux-dt-review/Makefile:1726: dt_binding_check] Error 2
> make: *** [Makefile:248: __sub-make] Error 2
> 
> doc reference errors (make refcheckdocs):
> 
> See https://patchwork.kernel.org/project/devicetree/patch/20261130165639.12839-2-jszhang@kernel.org
> 
> The base for the series is generally the latest rc1. A different dependency
> should be noted in *this* patch.
> 
> If you already ran 'make dt_binding_check' and didn't see the above
> error(s), then make sure 'yamllint' is installed and dt-schema is up to
> date:
> 
> pip3 install dtschema --upgrade
> 
> Please check and re-submit after running the above command yourself. Note
> that DT_SCHEMA_FILES can be set to your schema file to speed up checking
> your schema. However, it must be unset to test all examples with your schema.
> 
