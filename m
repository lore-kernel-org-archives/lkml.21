Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270263;
	b=ZbvztfTb1yFpsP34eQZkX2L4jYzq1weazh/V1lJzUBOqbgHtvTAd49Fa/j41XOClnlRQ
	 DJv+eiFzeIU43sJqxbRAgkPEy7GdAl6tpvG4VRqo2Z0PGlf9Tea4/bqDXEvBtz1i0aHrj
	 mJaF7obAKX2TFRH70PZ39eR4QzU5zP5x7GBCG7d16bnD6G3UEP1h30Oq6kD6I/aIyrUsa
	 Vf4qUNS834nHY1QUUs8vGrwIljmV55FiPNYlGUOAKKe6ZHcQH35QUS0iwIdN/PDUY2LpR
	 OHFsa23bbX9RFH/KA3MUo+w3KA5C0O9pqCyCoVDlGfefC6wQ0k2nwFbY9YJsONnj5pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=RAG2JMslIvPFwIuqz0pArgaD3gULbgTd0NiEW2CNLII=;
	b=HJ8xY1amXllbj6NGgvI+sdCTPfqyuQhBeR2v3GpRFlNoNA4YwPZcCnu2d0twMi11QXCf
	 E8f0IrGKy3nvhtJoGILhI/lt8oCjKfXI94O2eBR3VuGCIlLmlU6MxEGPkbm+hAw3fRbJV
	 7c2AJz6kG0CI85StENuJrBhLk44gRponwdlJXIbPLTifSsZ/aOvPSqV6AaB4RSPuud39I
	 HVmsQYRXOjBGEatOk5TENuGFitoYEinIH7B9ZYxOqo8sX0uWwsjlupwpo4GrGWzG8AAzA
	 qlcpNNich6tlfhYzgyp9usN+b8NL6nqWiUHxAC8zD3jVTPKD1W99kcQEfeE4t+Feu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vgXwkyID;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E51606A327;
	Mon, 14 Dec 2026 17:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E51606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=vgXwkyID
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797270262; x=1828806262;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=kiRPH2OFAsS6NN8dAn2AW8YyjFZFKsW85BdDSLNwvN0=;
  b=vgXwkyIDHXjBa8uo9S4loystbiCg5IlJVIq702zHU9Qj9Nw3WVJ09859
   KvYpLXrVgE3sVoeLZi/cBWqrROGiMwbqOovY7x+zl9baFgil5irb3fxgL
   vVrDZkvgldxpWCOqD0ypss5dGHJtsfLMiFbaHgSFQR1aU6rJRCKVpo1hQ
   rr/m35wBXmsfdTh1uHA1GGCSafAPHxkFKoKDXDraP3vq8lgy4iWijftm6
   GoYPIDuLYNImJnCZIPdw9sTXiLmrQznr+apzSta3139hepCTMDICW6cmB
   5a7AnhWDPWZd+4TQ8bLMg5UIxQ4OA38Q+gfppKvsEkdn+Q5gVIHTIiTuO
   g==;
X-CSE-ConnectionGUID: y0f7WpTrSR6qKWmRbOS65Q==
X-CSE-MsgGUID: tcJFP4X9RqmKDXLo3axJ/g==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="67891258"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 10:44:21 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 10:44:20 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 10:44:18 -0700
Date: Mon, 14 Dec 2026 12:44:15 -0500
From: Charles Perry <charles.perry@microchip.com>
To: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>
CC: Conor Dooley <conor.dooley@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Russell King <linux@armlinux.org.uk>, Simon Horman
	<horms@kernel.org>, Kevin Hao <haokexin@gmail.com>, Richard Cochran
	<richardcochran@gmail.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Nicolai Buchwitz <nb@tipi-net.de>, "Paolo
 Valerio" <pvalerio@redhat.com>, Vladimir Kondratiev
	<vladimir.kondratiev@mobileye.com>, Gregory CLEMENT
	<gregory.clement@bootlin.com>, =?iso-8859-1?Q?Beno=EEt?= Monin
	<benoit.monin@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Vineeth Karumanchi
	<vineeth.karumanchi@amd.com>, <charles.perry@microchip.com>
Subject: Re: [PATCH net-next v10 3/7] net: macb: shuffle empty Tx rings
Message-ID: <ayAq709xedWjIGBB@MON-LT-C78453.mchp-main.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
 <20261211-macb-set-channels-v10-3-c64d63c6c722@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-macb-set-channels-v10-3-c64d63c6c722@bootlin.com>

Hello Théo,

On Fri, Dec 11, 2026 at 06:12:29PM +0100, Théo Lebrun wrote:
> The shuffle algorithm has a shortcut if the ring is 'empty'. It means
> all Tx frames were transmitted and reclaimed properly.
> 
> There is one risk with this shortcut: if slot 0 is a tail buffer from a
> multi-buffer frame, its TX_USED is clear (known HW quirk) but its
> address points to a buffer that was already unmapped.
> 

We do hit this issue in practice.

We carry this patch [1] on 6.18 for PIC64-HPSC but yours looks better.

[1]: https://github.com/pic64-hpsc-hx/linux/commit/2066fd016c7bba1909c383ce29b7ac7709e6059b

-- 
Thanks,
Charles
