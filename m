Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711018;
	b=5mBw7iVtuoicE2unjYVUNY45ZGnbUAgr0pdXS6xi7l0ynDASpC+YEKz3IO4cZ8w5zcWj
	 R19B3+t/oYnKq9Uahio3E5uPnLCFzrCcIiX6w5sdqXwC4eBwP2kz2X43THHIInH2U8wv5
	 1AI/MbBDGflRdWdP4KBHhT5ww91k79JuwGmeBv+NFOkqoa4eMues6Gt+f9Q2tgbn9wVQh
	 +45dCd4UvySs+hZPyu6ubc+2UCckJRBZ6DWsGVrUJyPyHLlotEXsQWFJo8FVOH4Ahd4N1
	 Aoo7Hfp54QebvbWnJbDCdtmVlzMMv5RhCGfAvsres+zQWg2BVR5mdGA1HNw/Fpmbw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7uIwlBUaV597BITuNt6XdWmneof9WvV5JkMARtvhpfc=;
	b=hf5U+CCRpw/CpN0kH8wQiP0MsXLAFge4aOvCBxYjYwjZ99IdF4WwcR8VN+GjNC1BYfGD
	 nWGZKh8Iev2J2lYw8qqO8q/qEq1AZjTPD9aVQvu0JWRZnqVi73O98GPzZI00z6KCSAeCo
	 8ltiFXf8fqExSb/6pOH4dyWhbvapXv4LY9J4cGyycdGfMj3kvsluv4idHfVJycwBaUkDS
	 wn+CBu1LWsGS+uJ4m/SydMVITNMtumPk5ua1LWAEOIjdGqc1YhcBxYyxy0rE0Qg8G0sUX
	 xKwFxZjnj/Duw2MrIri6c2y7JQg1PauLl7oRq7gKds4k4UHMM2aSUPaAlgtFh0WFFHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z331jmSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE00606A32F;
	Sat, 19 Dec 2026 20:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z331jmSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA611F000D9;
	Sat, 19 Dec 2026 20:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711018;
	bh=7uIwlBUaV597BITuNt6XdWmneof9WvV5JkMARtvhpfc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Z331jmSp0oZ6LjImiKpPAcUt5j3fVmFjLyHREDKwoXKzvQ4OnNz/rEUvusiLlqrrS
	 3XwWC2IgyrgJRe7Aq14wIUoShzQXww9gsQAzAvCxAbna0oiSTtnzqOGU8uLffIxRpM
	 EW/WdqkF67hsQfDUxbiUggbXXDLOt13a2mFgUgpBAmf2zQE6UhuKpk2ZuOEM6j4Q5q
	 fIudvgE7fJeAarQIMa25maDTEuGJVdHWOOsq7uBWrcHaZfDbszVy19hS4q7i4WrZo+
	 2N/Pylc43/i1QCkZTqjN+YnH1RQmbbMIgLqtMZ3GQgtMgoXXbCwr+/fB7XFUUmjq/W
	 pa7oSsg9fatNA==
Date: Sat, 19 Dec 2026 12:10:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>
Cc: Conor Dooley <conor.dooley@microchip.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Russell
 King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, Kevin Hao
 <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Nicolai Buchwitz
 <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, Vladimir Kondratiev
 <vladimir.kondratiev@mobileye.com>, Gregory CLEMENT
 <gregory.clement@bootlin.com>, =?UTF-8?B?QmVub8OudA==?= Monin
 <benoit.monin@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vineeth Karumanchi
 <vineeth.karumanchi@amd.com>, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v10 0/7] net: macb: implement ethtool set
 channels count operation
Message-ID: <20261219121017.4acf3343@kernel.org>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 18:12:26 +0100 Th=C3=A9o Lebrun wrote:
> Add support for changing the active number of queues.
> Tested on Mobileye EyeQ5.

AFAICT some of the reports here are new, and potentially legit.
We can take patch 1 tho since it's unlikely to change.
