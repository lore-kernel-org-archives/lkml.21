Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098719;
	b=ZKyMiCsHJ/oyg6Ybcb4Hwltbv49S7clZy3uuTJZdOzS3wUVg3foU/TIWWXKo7pZBHBXo
	 RV2GO+tW/GACM0oCgiQjuZTegfDakOMQwPbaZrjz2QDMRqJizGUHWTtYa44nAB/+TB5Tw
	 ylLyRnuCGUwXIYdu9NhItHWwWBJIoaTyauNrxZ2TDP6v0BzCz1KijqSc2EgYCs6d1hDjz
	 hV23SjQcoB96iTYjxXR/heran2SJrjITllkAmKbIsRlXTUJmdcszj3MFotC75Uw+kZVsY
	 1fjc1Mo68AuSi9amUTYq0rhC8xiYFOM/aliR4iFR1iziyrkfqtqNuxOXVtKu1Z8NofQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098719;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Subject:In-Reply-To:References:Message-ID:
	 X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=TmGDgaQeiUT5j3mV4UgQEshUPkQCCBpKxoIrGMSUNp0=;
	b=LEiBS7XLPphyy1/QHhleOxgApI83XKS/eg92rKz0l9QEEleRKqYFi66F6Bh1an3na5fq
	 G0LhJPRGQd85w2oTCalRkUzoih9BIx91/ldRVq9GkmQu2/TxnvsGbu8GwC9EEzVbE2U/R
	 lZlluqJE+tTEUjfd6tYdNBeYILFfnFhCf3p1y/w4rGTVKTD/9bYFVdPH3qVusX6KB08b9
	 Cr22xNnBhDqiFVPrKoy/Zd+0zL21YSewyEhNq4+dbD+eQWQy+yIvocy3alQtH4iTXsRmY
	 xCY7reTOcYMYBDUw5RtIm8mxhQ427kILMoP1G4YPVF7FcobxU6k7Pq6FfSC8/KSJ9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b="jbdDNp/Z";
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36283606A31A;
	Sat, 12 Dec 2026 18:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36283606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=jbdDNp/Z
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id D6D2182EFC;
	Sat, 12 Dec 2026 19:05:09 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2bc0BrvwQ5Gw; Sat, 12 Dec 2026 19:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797098709; bh=EPQlcSCmHtqFpvskoagKPm9q3IVF3NbX4FPrmlsNkZI=;
	h=Date:From:To:Subject:In-Reply-To:References;
	b=jbdDNp/ZxPx5Z72FKd9+WYc1U7s/xBBJTRlWr4bSKJhsxAKB89hvCo/ABVmskk0I/
	 mRba/xOHDVpN9/Pns8wi/nOoswRvp8iSj79ZmAHb5ei0Xt34toA1jlb7DwSIbZjDQJ
	 UZCrVVWGe7XPCStIejssA37ySqNA7Tpo3LQmSQpgiyGuGL1YPCZ6iZcR9LDhDdP2oS
	 JBAG91Fdru6dmCfwUHd1aQsbZuBuAzbI9wI1iGU6JbOurpsfI43IpuldK4fqRtTh8o
	 8JSIW0A/UgbM2kV1b/tQKOEJ1qmnGTMXV1yJSxF620VEh9d+Uy17mwBt6rPUg352fl
	 vj6XsFgAZwpNQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 18:05:08 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca
 <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
 <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/6] net: dsa: realtek: add support for
 RTL9607C switch
In-Reply-To: <20261204182553.33952-1-adilov@disroot.org>
References: <20261204182553.33952-1-adilov@disroot.org>
Message-ID: <ad444f6e86fc6ef5bbbe70c0b900d9f9@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On 2026-12-04 18:25, Rustam Adilov wrote:
> This patch series adds support for the embedded switch in RTL9607C.

Hey, bumping this patch series just to at least get a review on 
realtek-mmio patch from realtek dsa folks to move it to v1. It has been
over a week and i apologize if people are just really busy right now.
Or maybe the "net: dsa: realtek: rtl8365mb: add support for RTL8367S-VB"
patch series just drowned this one as its being sent a lot.

Sashiko (the non netdev one) did mention the stuff that cause build
issues and they are acked by me.

Nonetheless i think i can send the RFC PATCH v2 tomorrow regardless of
any response just as a step forward. But maybe straight up move to v1 as
there is nothing that offensive that will turn things upside down...
