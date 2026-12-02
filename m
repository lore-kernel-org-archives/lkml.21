Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237061;
	b=wAvehWu7/vu2s8IU9krRbq+Dv+OSH0qSvER10FtjXOGaFaPBUJnRvIAtIZ8dA9qlEjCe
	 2g4m67uqfsHFqKaH1PqKZnjSlfbiKaCbCCj/28DA+9xcvqBklaRLfnbvuC1Yohhc6uqgw
	 7p3zvA+8FYprv/yMyJGOTlGAGdO9IQ2Okc5YTmoqYF+Ge/EsJnjJ5khLLDPt6El2rJ1Ma
	 KdMHwp7PW+sUJQ86nHizAi+5yU6JA37W4rQ5fuanUARksNi/s5CWkK6k4/UMmQwkc9EdI
	 79G2tjxxGltEDj4EEUxMuWL3E9mdpYr9z3jW8xXEHBnA4lSg4+fKRMUT57C/T16nAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VJA0Kc8gj8kmJrUxrqNqg3bUIXJzzUm+oiPAjPZRkIE=;
	b=myy54or+eHY3/4cuObIWr3Y1FMQ4pGAxz/+oziRnl9WypEbAmYpJJWHxoHb1WP3ls2lz
	 +UrUYiK60+pqIU4Bkepyqkxi0oov5mcqnlrd9AQ0XOkYU46S/YwcLxnqQ8PC6SUwQ/8AW
	 yoeeSIQQCf5p0TxjTA2kxE1CD75syhFYVppzI9FeKubDaWHXXWaokkPXicfUv+KPwEu3t
	 fhAHyac/R8+mtq0QgyHQeJFkv3XdVyrIYm/SWX2tz/D45Cw0Lj6ytKHI0nQURjVqMpz8m
	 IvvGyeb4aM3CZZU2pKxSexjxGlZV977c3clX24gjmfI2I4IhVF6CoKATTbqlFB3qJzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHsI1orI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102ED606A6BF;
	Wed,  2 Dec 2026 18:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHsI1orI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927E81F0089C;
	Wed,  2 Dec 2026 18:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237060;
	bh=VJA0Kc8gj8kmJrUxrqNqg3bUIXJzzUm+oiPAjPZRkIE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XHsI1orI178P4BWxciWlJBUDJMTGrN8i/b7+P3Q7eQCywyyUFeW+PlhoAuA+NJ/eD
	 785/Yozc5wJB0C9Vybmc4SBPPAovdk0smU8k3aJNmFYfN30RBHUnoylSVTGyveos+t
	 LXwO+2swpqIE/MREALcgHlpcWhUxkB7LrMX+1EZB0dUOxT6Z6K8QMN4NTpyjcNPFnZ
	 oTA1Sr5giDbsrYJMc5JqfFvU2GWYZQDZ5J0sEPlgJZGdayd5VO2r+8JyiHQS7bNDMD
	 /E6xgzxHzIPEpjFmPRHyNUc2EO4scq9wXgHS8DR7mslT0Y0KHxfoOAb0FcaRuYvw2C
	 b8536+OwZ4Xdg==
Date: Wed, 2 Dec 2026 12:44:18 -0600
From: Rob Herring <robh@kernel.org>
To: Vyacheslav Yurkov <uvv.mail@gmail.com>
Cc: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
Message-ID: <20261202184418.GA3576746-robh@kernel.org>
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
 <20261201204917.GA3857649-robh@kernel.org>
 <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>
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
In-Reply-To: <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>

On Wed, Dec 02, 2026 at 07:43:18AM +0100, Vyacheslav Yurkov wrote:
> On 01.12.2026 21:49, Rob Herring wrote:
> 
> > > +properties:
> > > +  compatible:
> > > +    const: altr,axi-timeout-bridge-1.0
> > 
> > Where does 1.0 come from?
> I tried to follow the naming from other Altera drivers. The IP itself does
> not provide any version information https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip

26.1 looks like a version to me. I imagine that's not the original 
version the IP was supported, so you'd want to use the 1st version 
(assuming no IP changes).

Don't make up versions.

Rob
