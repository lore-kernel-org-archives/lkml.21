Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738804;
	b=ugyU+cTwwlcLtgjsMiGsa7xGozEzv1HLYyo3xxYuta2SqQphiCKtD6ZQqZrn16lftenw
	 dMtdesCLF7hRBFfLYOcpMy8Gh4cxHJmXNQMPn5rtgpzc+POL1I44lt1tlJjAE09IKouL4
	 gvkMfO/Cw3lJLFYuMYxlG6b6w/v4RqOfgNl8yP2Zkl/7ZqrhvLNygE6R0ZEKb61nsE+xi
	 PWUipGE0+WZam6k3nsbECfTik0n4pz09ZHz65EEJ9HtTrU/kvQsd1s1wgCdPpmyu9QfgF
	 SKEmh71NyegwiBw2RRBgqq+BRIT1bEunrcuLaMawkUJUijWBvvAVcRSixF9AbDP10vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EWwPKBirER2QZmfjqQ+Kg+ptxNS+LARlE9DcJXnhzq0=;
	b=zU81Aw7e/lQKBYOKv9XpG7myZrDoWIrBbcRt7HjtG/2iQMNkO5Ix5VJJjKqp3HubdrJP
	 xo0povcxNyaLqjFnP62V06jQptnA7UpdPxlffONRLLLFFaXO8kJLOynbl+txJGLvoyw11
	 bvhmlAcLDCrIzqMrZRUWiTMJ35INQIgwbxPvKPR05Z2+qz2+RVmiJJSDAoQE+qhqnWlfU
	 U3yKrGuMfPw70q6MG6n+2c5kZXFO4GOM4MFlU9iZPVbzPI5h0YrCd41qJkZVYPIPcqeEf
	 49DBWa5PJCTHM+Rdd8m6ytranqJ14esrzu0DMwhsu45J8oeyqQnSorCGUICxHzVDZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I5v/0RCc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D17606A31F;
	Thu, 31 Dec 2026 17:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5v/0RCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA131F000C4;
	Thu, 31 Dec 2026 17:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738803;
	bh=EWwPKBirER2QZmfjqQ+Kg+ptxNS+LARlE9DcJXnhzq0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I5v/0RCc47WVWFyhqlFMkjiOG75XRL+K8rBEmS1GoH6UKBG6+5DK6aEim9mQEmxwf
	 vi0a1SNT001BmE/ZlBCXyO4gNzGYb7gPoQGyMRrELrqr7SgCuZnIIq5bq5WJPRLfhW
	 84gpKlykLdwJfIll2euD9QFS0v9PoojdhN+1gF7hxrVnPzWx74NaOUMRxf8O8R80LI
	 A3Sfg79Tasm6l7pwZjQ+Xnh855A6k5ENT6HA8h4fypLEY6EotlMqK+/2PD1ZPQUbxC
	 NT7Ln6EQ96SXB7ubwLH3iZj0fJDmHbocW67VhUhGz5bsMG9AFLxFwjzFvPCuKYGGcS
	 IUnV/C/F+nGjw==
Date: Thu, 31 Dec 2026 11:39:59 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	devicetree@vger.kernel.org, Stephen Boyd <sboyd@kernel.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 2/4] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Message-ID: <179873879834.531793.5775823222588410691.robh@kernel.org>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
 <20261231120937.36072-3-luka.gejak@linux.dev>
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
In-Reply-To: <20261231120937.36072-3-luka.gejak@linux.dev>


On Thu, 31 Dec 2026 13:09:29 +0100, Luka Gejak wrote:
> From: Trijal Saha <trijalsaha2012@gmail.com>
> 
> On some Google Pixel phones, the host talks to the clock buffer of the
> cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
> for such a bus.
> 
> The host cannot detect other masters, so the bus must not be shared
> during a transfer.
> 
> Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> ---
> Changes in v2:
> - Reference spmi.yaml for the bus cells and child nodes.
> - Use unevaluatedProperties so the common binding can describe them.
> 
>  .../devicetree/bindings/spmi/spmi-gpio.yaml   | 61 +++++++++++++++++++
>  1 file changed, 61 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

