Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115878;
	b=x3Blf2uNITBMCD8hSr/XgYQGTjfWWGD34ER93ljUbtOb6bEK/9wO+ZE1Fyl4p31ntBpl
	 7jDV7wpbyUGjtY8bBs588SIWAW3oZmchC3m7Y3ViF4/hNZrRFBvlx4aJwW90xDiIXKk1r
	 dnvYLN9pytXYK1p8+S2lxCs9fATTY+s59oK70zVrJxZXxx4badk+7eiX5TnXhL/tP/W+S
	 EHoJ99kdnEI8LWECpcdb/hT5ZVkBeF9l6NiioOzkorHGaNBwuwhj4z0lXj0lx6ETT1RK9
	 tSlG+B6UzkJSCZBgHE72j8jjDxKXljpFSOi5cVg5Q5zA7HUj8SawnZXp74/eBY3kxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115878;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	b=lmaJqIn/CdSiyZrfo8oEMMqkidFa8m5l9o5VnlOW8i1bC2tZKCh/gcfRgSHF9FefWUIj
	 mvvS+Z148cVYqVR8FZ5avGfebPDfjLWM1bP7oFpwDK/RY/Pe/4B0DPY/UtY60RL8z9vq6
	 Z7gk6jyy+6i1N9G4DfsZAO4S0Q6z/gyVR1XvjFlCvho3LwGA4IlZn+uW8a7u2TPJZNH0q
	 LoLTayI8lWmtZBdpshJli8dRdIixDp/YMRNdpNJ9HNwrQvhswcmEyOMOrP3K3OhjHd3Az
	 GA4HfOsZby4VXaMdT1z1B3ACKjCxRS2me0cGIwJKaNkhWx7Pt80VRERgpzDVItey8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1135606A325;
	Tue,  1 Dec 2026 09:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1135606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NMpqazg7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 570F0C2AC7D;
	Tue,  1 Dec 2026 09:04:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D8313603CB;
	Tue,  1 Dec 2026 09:04:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 37B9811EA09C2;
	Tue, 01 Dec 2026 10:04:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796115874; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=ySG6FOkvP37EcWVOPD3RuBWheJLv4Ve4WYxhYp+UH9Q=;
	b=NMpqazg7A9Hv39d39ESG4yvnrFrOs3LzrHiKVOpCuXxB9YG/CabmE6LNz2WYeJ0XUBSQsF
	/opuVCv4q0c7YP7yqDJdWMRMVq/AKBGu3M/SZAU3lA+71sGniX4gnPgwSgPOasLMNQfEng
	NGecarQrkZA+/s+P6KKTdgudGLaQIbfeO3Nw+dX+qjk09OlcACsMuNpPzilK3dtXKEet+t
	6YKdy1yEpTXkxr0n/PSZfooarXpzeNBhqjsNeLuzQALBl0KBkseDCmp+PTzQaPEAxyKc7/
	5SB+tpAJ+qfTv33jHriKpXnkoENQ6Un5TeP8qAwTRsGOOeytWrXtjvAjUKXvqA==
Message-ID: <692d8ade-7578-4c76-98f0-8329d4226500@bootlin.com>
Date: Tue, 1 Dec 2026 10:04:28 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
To: Joseph Telaak <joseph@telaak.dev>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261201-e1000-phylink-v1-4-21e6f1c816a0@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/1/26 08:21, Joseph Telaak wrote:
> The MAC has no LPI support. phylink only disables EEE in a PHY when the
> MAC implements the LPI operations, so the PHY keeps its default EEE
> advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
> once a second while the link idles, and a link LED offloaded to the PHY
> no longer shows the link state.
> 
> Implement the LPI operations with no LPI capabilities, so that phylink
> disables EEE in the PHY.

I haven't looked too much into that part yet, but this seems like a shortcoming
in phylink itself. Can you look into why phylink behaves this way, and
if there's no justification, maybe address this in phylink ?

Maxime


