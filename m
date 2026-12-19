Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712709;
	b=5FPOfeYRw4vpPCeuhU3ejUmNdY2slK5hziSXAFRyI5/cwyC9Xhkz/RlpTPJQgfuRUWMV
	 ixpTFh1I4saduUVmSCMArqZsGrJp2A+nyHjJBYRtuTDOa0z9OXPuOowKl3ziDPUaezDcw
	 E48aIMWdhPRa7fQPHlgOcwNBuro+nHKGqcFPgywUj9uk92pCBWKWya8YbAFZsGbU0sABC
	 aQSWfNQ3ZdBF8Ipb+ttkBs3v6Tq7LHTNY+x/ncGAYofOs02XSsqQlRP7iYrKF+tm06yuv
	 dcWlaISM6HV81s5A7Ew7dCmjs72HskLojXFH5/PdD0vhjRH3xRyMBZOjIhxnGQ2SHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712709;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+fk+DYYUqX+pKZmvbTDTdpn0twA4I6nnKM9Bd/WuW+E=;
	b=3r06q8CrqH7lEmMtpzu8XJL8klvgTNYE/YBotcG81oaw6/P52/2AsJbR32gz4TYI/2ZS
	 fiaTXcxhhk2FajKc4QA83udcDHaw/dGNo27O8/X90MfxSNtofwTccKK7HMGSsHkI1O47H
	 J74Z+HOERAUmHuP/XYgFk0a7f9NE7uMdyTtsKspiho2G/T6HrpPYg9Yyh8kNY05GWzYNb
	 TOlejej6sz717EpAtHgQdg9qR4NIIMWd0iQLwrAAQ/lrlbzNaJ2tRoRc01OpDWIusv6oI
	 Xc8KLJop1pOnxKq2tJPfKp6Kza3+3HMCPX9DfhsNBO6S58Lca9u8eUiq7U37q5R/5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuA+UCLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613E5606A32F;
	Sat, 19 Dec 2026 20:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuA+UCLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A68B1F000DA;
	Sat, 19 Dec 2026 20:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712708;
	bh=+fk+DYYUqX+pKZmvbTDTdpn0twA4I6nnKM9Bd/WuW+E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BuA+UCLoSJjKZDKh4JvnMJ1PPnisV7cfLr2vDcDmodbop3y9eTVi2RMXmerfJ48Cb
	 vplY0lny66Z8XB/8lGNhED0gspPeiajp7B2cuYLvl0W4s7fUxhLWwDz6OS2Dh1T3XQ
	 MqJiJRmcyrgFNQiubmoz9IjqDKM0GlZYekUdXcAyzqAcySEkysyAHJ93yzcZlwoPC5
	 XtMM95nas3PhHazwRUzSHoGgcd1vzAHBKM7zd+A5vrtdrOzcIP4wxVgJODxGTd688o
	 JcZmX6nV0l6kyA2a56KnTaJ54OBrk8ijzHIJ08nbNLQiiQu7dhf8APb0ygzxaYswRw
	 mpqYEcA7BIwcg==
Date: Sat, 19 Dec 2026 12:38:27 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Linus
 Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, Hans
 Ulli Kroll <ulli.kroll@googlemail.com>, Russell King
 <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn
 <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
Message-ID: <20261219123827.0bca951a@kernel.org>
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 20:51:59 +0300 Fil Dunsky via B4 Relay wrote:
> This series adds support for the three GMACs in the Cortina CS7542
> network engine. It depends on the reset IDs and provider in CS7542
> global-controls v7.

Same story as the MDIO series, plus not sure if the sashiko review
was already answered in previous iterations?
-- 
pw-bot: defer
