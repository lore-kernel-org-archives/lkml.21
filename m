Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588114;
	b=onZdeljDAPqvCcflcdqbAxPUS1NSBtxy9RiRY7JbVxzEiHlI/JxPHhDongUZ4yf0Js+V
	 pl678ej270A8oyfxlYndeGACBrcEoXQCpMQd82ewJK5ijNRsErdpGE+x+wBWf9EJFcVsQ
	 R5ifHBJ3oxYBZ9X8QFirRhvsyV8YHKo0sMq3hPVQsIC/wROfAmVe3fkgLt2PsufF0nrNO
	 GS4O9znCJhCrQDgD69qHnRDEmb7thKgdAh7nFCLkn0DYE5nx5yeJcTCDz0nvRanVcaJgK
	 eYGJjhqZxrjNKNAppvGTbWTfBp1CzHA8xuwl25lEyFVlt/6VT88Dw3bGRlgHc4N4EWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588114;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=e59x5SXYN+n/fNu8YkRaFwRmd91yg++/gYTggeZ3pb4=;
	b=Xf+9OulbNsyyudGnYMLbTdQ+Di9eROgQMyY4BnDZKX0G6WE5SgfQzGzBDWqJvKVjEyX5
	 M+ckY3zygOH/xq1WEmdbZnwnQqRjO225B5gkwL23A0/0M+LLGbZNmkZZEmUD0UwLLl4NP
	 6hjlCEErc1sIFRyYu5Qbv9341eTSDv/6ZN0bCLHg4H08f3qrBI96Oc7njuB1khFtcnHnh
	 NtZ1NRdgqPV9NCgXtP0mLTYqLhAbNufCFFTb8klZxB/gfB8UYRJWgypzDQNsPtpKK9FdZ
	 dW2nQ3U+/JPHRlioj04mx9GodBPaFuia5klHVzwVNDlTeXxs3BC6aWf9THci/gY3OMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=s7k1yBtE;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488C4606A331;
	Fri, 18 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 488C4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=s7k1yBtE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=e59x5SXYN+n/fNu8YkRaFwRmd91yg++/gYTggeZ3pb4=; b=s7k1yBtE2BStpSW4UTI7mZoDLr
	Y0Wr7TtTI1tA4hI/sFHIFMnf9uQTWCSSK55KXJo0XdWHX9o2XaiP7nzcO5QUDuZPDn4ssnq08puAr
	SOSsIr1WmHYNogwpbnYjrDg8dUL6YO7KoD39pHO95POjQSGKfcabHMTmKEzk7qOE1kAs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeUmS-005rkV-M4; Fri, 18 Dec 2026 11:01:40 +0100
Date: Fri, 18 Dec 2026 11:01:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <81851d45-b24d-4931-9d3f-b8a64665235b@lunn.ch>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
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
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>

> +    ethernet@c0005000 {
> +        compatible = "hpe,gxp-umac";
> +        reg = <0xc0005000 0x100>;
> +        interrupts = <11>;
> +        resets = <&gxp_rst 7>;
> +        nvmem-cells = <&mac1>;
> +        nvmem-cell-names = "mac-address";
> +        use-ncsi;

Shouldn't there be a fixed-link node here?

	Andrew	
