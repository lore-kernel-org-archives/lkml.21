Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935384;
	b=yOx8Ot9Pd7y6Vd+GZaZ1DAWBNDsENBOJ1jsIx3Wyd0u37KwxyEdZ9leje+fPO5SIDtTD
	 mfp27kKqcwGkZivDhSM4ULdBUtup/Fv/WYsNYNbyjNPZh6yf+hxD/CcZChPmA7F9M9T3g
	 gEL4lVYMiv/yHG09yvUBs/E8cK9B36oEv6aHlm+28e1MhGAzULDmt84m66loLW+YEnjDP
	 qtUBPPq5YW8ouLICXCke17gH5uyFc3GS3kXAtNQHRIQirxwsQKDqYQsO0z21k/1HB86Cg
	 fgM9W/kUIjfOjgfR42NqI4C/tCNAuPCm2XkBDk7Uj248Ai84DKck+0Uhs1QS+zX/qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LMgbEQLuI1+L2xSS7SO++s0mzUDKWq9oza4Jg1tLrQs=;
	b=xdAV+KCz+OUJsb1pKua0rLFYGOHzoPAbm4v4/uBArzgQzPI3ao5IJkF59ML0clmA/X5m
	 0gARzWedBi7R246F/A2MpDaGfC/i411DJ16wzXdWYjdQrN8+pwfUQ7xLMuQ1gl7s/dVxt
	 Ai0mdxRqOs2Mmzn/Sri8NmxQoxNa/KIsnygBQqIVlx4nC+O7YiffBzWdlzanvRRUlqjWE
	 kbhaPzskLB/hzdGZ7QkJTW1rS3ph4WC/OJru1buQZPeeK6ZSIXqzjQPybqNzRgjQ7W1CS
	 +uxpuxcL2+FVK8zfhcceRPIex1vn4oBf/NWGpewJKmAfC8GUlqgXxy9sRBtF+9FLAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTWwnTrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7407606A31D;
	Thu, 10 Dec 2026 20:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTWwnTrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57D321F00936;
	Thu, 10 Dec 2026 20:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935384;
	bh=LMgbEQLuI1+L2xSS7SO++s0mzUDKWq9oza4Jg1tLrQs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTWwnTrBdF6kTzYsrN5zKiQnvrMVPnQL60Jr4CuyRpbYpDuxim4PdHhXV3xTCjB3T
	 4r6W/SW4oOJ5Hq6vKkmNbvsvzbipk2lJluQUp7tkkVJW6XLSomz8VDmGxvpvN4yXVj
	 FPRH27S1h4X/WTA7mQMbMX0Jbet0WE4g5bBl7LWBpA60atVaQl9j0gVPbf1upWY76K
	 xJOK7AvOCH9idBR9ksZI3MpahY7Ki+rUYt1z/sBuxyMKtJczU8/s9J6XVou8B5roo+
	 RzyWcazcDLtm3/C1ZPmsZ4EJH9wXnJj2jyJSc8a8vHDW8xZSInTq8FOq75pz2CFOYq
	 rmvNUNPt7Ctfg==
Date: Thu, 10 Dec 2026 14:43:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: netdev@vger.kernel.org, Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org, Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	devicetree@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>
Subject: Re: [PATCH net-next v8 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Message-ID: <179693538232.1880676.12249002567303336839.robh@kernel.org>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-1-d94db449281a@gmail.com>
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
In-Reply-To: <20261209-b4-cs7542-mdio-v8-1-d94db449281a@gmail.com>


On Wed, 09 Dec 2026 21:56:40 +0300, Fil Dunsky wrote:
> Describe the CS7542 MDIO controller and the APB input to its
> 16-bit MDC divider. Accept the common clock-frequency property. The
> controller has no preamble suppression setting.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-mdio.yaml          | 56 ++++++++++++++++++++++
>  1 file changed, 56 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

