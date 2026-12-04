Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342899;
	b=xvYC8v8I43oNG8CGSRzWCcQnCXovH7lkvB5jqexa1J8vU7NJgfIGBk+Qhv2/IMVpyYQb
	 Zf9r0t+noo3YNsw9AbkzcT3p6Uztq6PHYovMyoPZLtdDoqj3440NwFRWjZ4qf3DcfXihL
	 6fk5gIz52DHEPUVffSMoVCCtdOerLWcKBSgIr29TbkI0f8j5336c46k7BpanjVdKKy973
	 C0QxM8CFKLMlB2qCD4gITNzsB+Q4ivnd0HRtFrYk12kmL+hY/QSjuhWrgVdqYTO/Gehvm
	 YV0D7yHhk7lUxGvXRDxXuRZ2Dr2rEAKBlSVcjj4pmqG4Q9FRkFA8woP+4r1HMraR0UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H6Wm5NcxeN7mvCXtTrKheKb6iLhbENpcQgIBf+Hhllo=;
	b=v9cLAj0DLq6bWGg0knp6HF2MOgk5nw/H/xuCxK8ly102majY/Sx0+YcxFGWz3id4JeYn
	 xlE1FMWM5kQmFfr94Nw3PWZ+91tQ/PyLFHXstEGHmbbv/yNDfdVu1ip4aFJ/gs8kQ56/V
	 Ala19y1ATSQpmJCq0JUcxIqoBLjqGXa+iOz29aLtW6phI/ByclTN0a8QEc+dU9NFH3fBr
	 Qgx5XyTGcXwuF2+/qNB7l87nqKUqi9dDgB3H5aoWXGJ+WDaZ1RFvyLAwKjYOSSUKLUoHg
	 Nsn18lh8VJVZoT8YcfUKAWZU8OPaaHMdm4bVqsxDrZO3gYJqT4Fjs1ZGiiZygw804Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO146ad3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF20606A322;
	Fri,  4 Dec 2026 00:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO146ad3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1823A1F000CE;
	Fri,  4 Dec 2026 00:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342898;
	bh=H6Wm5NcxeN7mvCXtTrKheKb6iLhbENpcQgIBf+Hhllo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VO146ad3RCWsIPXXre2498zVFup+BoycgunSGCZEuorpg97tGqf5n4NEReCXRmVNH
	 D8z4EK1rHudZ6S0qemakCDBtrURsuuYWZGne6GJmg3B9vW5aAMu5fNE4UlEAmA5z3y
	 1zaOJ/dHDsPXI+WhEwR7J25TstYDCK3QNzMAqsSu8NaibClg15aK5gj/d2ufLVb44q
	 270M63uASeyWgBUXiIhZuuwAHkqumUI0MH3kIaGWHGJ+xG4p0ZGUgpR9FX9WHn56Ti
	 vvay42REOWzUXp5od3n7XB/OTB32SlDX715fdRnW4UDbTP35yReXkpnuBWU8QGFnmx
	 eOKIgwRQ2sPFA==
Date: Thu, 3 Dec 2026 18:08:11 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	Andrew Lunn <andrew@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH net-next v4 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Message-ID: <179634289051.1862767.7282578006708214503.robh@kernel.org>
References: <20261127-b4-cs7542-mdio-v4-0-0e37fc0c47d5@gmail.com>
 <20261127-b4-cs7542-mdio-v4-1-0e37fc0c47d5@gmail.com>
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
In-Reply-To: <20261127-b4-cs7542-mdio-v4-1-0e37fc0c47d5@gmail.com>


On Fri, 27 Nov 2026 13:14:22 +0300, Fil Dunsky wrote:
> Describe the Clause 22 controller, its MDC prescaler and the devices
> on its management bus.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-mdio.yaml          | 52 ++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

