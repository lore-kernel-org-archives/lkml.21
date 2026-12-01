Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149688;
	b=XcXHD2uMyDekuEkNyZZyStSVIYd1TCRtY4lgZq03GfjsE5uOzlX29TYNIDG7+efBW/UE
	 gqNNTL6gC1EJN9VxdwmzGbHxkbtelujmmoVTn4p1ZprNo37sTXpgoUfz1cHulve2LWj1x
	 ifOQ400p4N9984EIUhn0WKqZQB8oPfG9N9VtYNMxfRD/dA/YSIIRl7E/COiH02+bwf6HS
	 Tiw3f47MNzjaUbQksGWHefWPBYPLUV3oUd+FWsVCoLY1PDd9chkrg6FwQOgShdn0UOnpI
	 gbk1Fj5eNp6OrTpBejwpplYESxbEl989J6tnvaPyQ8wBf8VqHPjt/TdnHFe0iU2mkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149688;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=iyiaxc/SP6W3ppivpXao8+RlVX7p7uhB2G2LZS31A2E=;
	b=cPfh58lKrqg7vzil4pWL8QmqQ9mjks1PwGMpx/II4R5EWXlQitTJB1h6+h1H1T9KeIUK
	 2PdhpPasWvQXMfJNw4AVSH7VB0U6QElIYM0gyxlPslBlWG6KElDYwTS56rciB+U2b77mJ
	 gWyJfgIwjfCL2UpkYTuW5HKrURN16e2TC/H5gTnUAJG00Z+Po8ZBx1BcxrWybAuogP10d
	 qoPjkkVKC75pKNw3xohw42/5qvlLEbyxp6lcgcm6+PPXbMkErAdnh70N3kcOhcMTsuNFM
	 MrwAvXy/QrxHFji2xfKEoxS2ftOejdCXZYteqgSlpjSDNlWg80l6MQ/tohD8U30X0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=29FDmOKV;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C768606A31A;
	Tue,  1 Dec 2026 18:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C768606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=29FDmOKV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=iyiaxc/SP6W3ppivpXao8+RlVX7p7uhB2G2LZS31A2E=; b=29FDmOKV0IZiK/gDf5esjgnXsl
	LLGHc0MF0DaONGqoavnLaJ3eWLUDR3uJHnhePX74efxj40o2hOzvGtrg6AfvkUOx7lNskZxYjIVGK
	fkGohG6Yuyx1HPLcctUD0tsnsWAeExeFViiy0slWbTqSSk1i338//dbsF6fQsuq05qR4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYSa9-002fNE-T3; Tue, 01 Dec 2026 19:28:01 +0100
Date: Tue, 1 Dec 2026 19:28:01 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: Re: [RFC net-next 2/2] net: ethernet: add build support for MEN Z87
 driver
Message-ID: <0359efdd-8602-4ad0-869d-52aa4f26601e@lunn.ch>
References: <20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com>
 <20261201154009.83819-3-dev-josejavier.rodriguez@duagon.com>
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
In-Reply-To: <20261201154009.83819-3-dev-josejavier.rodriguez@duagon.com>

On Tue, Dec 01, 2026 at 04:40:09PM +0100, Jose Javier Rodriguez Barbarin wrote:
> Add the MEN Ethernet Kconfig and Makefile entries and hook them into
> the top-level ethernet build system.
> 
> Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
> Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>

Squash this into the previous patch.

       Andrew
