Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865761;
	b=QIL831+iI063EUHh2QZ+9FCHGBalYSgy+/KGOpE9lL4cQjJpVWe5qzyWVR6DXZ0CbF1f
	 svzIbDr/G4gLCYT6u7iFIFOTrMW2pl496wa2nLQjn3g8v8o2FfCNAyMsVMbePz6vMe90I
	 ePtBU0aLEA80aZwU5Dp8gmxRlnzvZawsNabrJdFy7Pn7tp9tFMXLnhctXUhz8oWxY4MdQ
	 OiQxW5TPUDnSSJ/KEJbYhbQcMDtxJiFF2E3cjsU6YT7aUyYGbRf+vnfDkWW1i4XmXw7SK
	 oETa0DbyxMP5xkkT5+zfLtpKRirjw6BVfNNYGWhChdZCKmw2/vr8xlJ4tnXzP2q/fEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865761;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1p8DNya1JNCR5f9neJuisduGQkQclAkPmYVjE6eB8G0=;
	b=cs+e8yxeMK/adGW6lIIdd0p3+7CYjlfBwZ1mQGfHYGmg8OR7TUrFJDWk5uUuFSll5W0R
	 1JnpivaOnTci3uhjk1crT53pmZrDriXfcvgP7k4Ocu2MjTbfe8DKhN7e57gkDqnp+u/Yz
	 sftz7Qz8dAXKF8oU3fNDDI2TMH2ZrH/A/ECSCMqpibVZq1yUkmkUY+Hz96nhrF3DcexkZ
	 ebxvOZVoN9k0NGSOogD2of7uZjM8ljDABQNJ7bpoqgZaObPjqXo2h5aVq0hAmELwbNvBJ
	 HUDdZdHfGAviL02kNAuc43JgIuBrQHMRHaLzsp4BDuFdny11QHN6rHbKFsTIuaqCiag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5333E606A31F;
	Sat,  2 Jan 2027 04:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5333E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1404:fef9:a56e:6fcc:4538:1ea1]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xjr9P-004avc-2X;
	Sat, 02 Jan 2027 05:55:31 +0100
Message-ID: <d20573ca-7c2d-429b-9e42-ac411526832b@phrozen.org>
Date: Sat, 2 Jan 2027 05:55:31 +0100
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
Subject: Re: [RFC net-next 00/12] net: add the PON subsystem
To: John Morkel <john@morkel.me>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 "donald.hunter@gmail.com" <donald.hunter@gmail.com>,
 Simon Horman <horms@kernel.org>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 Christian Marangi <ansuelsmth@gmail.com>, "corbet@lwn.net" <corbet@lwn.net>,
 "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
 "rdunlap@infradead.org" <rdunlap@infradead.org>,
 Gaoyang Wei <yhyxwgy@gmail.com>, "xuziyougm@gmail.com"
 <xuziyougm@gmail.com>, Andre Ziviani <andrepziviani@gmail.com>,
 "benjamin.larsson@genexis.eu" <benjamin.larsson@genexis.eu>,
 Lorenzo Bianconi <lorenzo@kernel.org>,
 Stephan Pruecklmayer <spruecklmayer@maxlinear.com>,
 "tlanger@maxlinear.com" <tlanger@maxlinear.com>,
 "zdoychev@maxlinear.com" <zdoychev@maxlinear.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
References: <20261008143249.3439762-1-john@phrozen.org>
 <20261231210803.56456-1-john@morkel.me>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <20261231210803.56456-1-john@morkel.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi

> I got G-PON running on a Quantum Fiber Q1000K (AN7581) with OpenWrt
> on 6.18.y, my own out-of-tree PON MAC driver and a userspace OMCI
> daemon. It connects to my ISP's Calix E7 OLT and passes traffic.
> 
> I had some G-PON patches ready on top of v1, but I see you've
> already covered most of them in your OpenWrt tree [1].
>

very cool I am about to push an update to that tree and then start getting patches
ready for when net-next opens up again.

> You mentioned that the AN7581 driver depends on the PCS series.
> Are you planning to support G-PON on the AN7581 as well? Is there
> a branch I could test on my Q1000K?

so far I only tested GPON on AN7581. I received a combo optics module for my OLT
so I am finally able to test plain GPON in addition to XGSPON

will end you a direct email regarding the other pieces ad the are currently OpenWrt
integration parts

	John

> I have a working implementation of the G.984.3 activation state
> machine, PLOAM handling, ranging and GEM port and T-CONT management
> for the AN7581. I can adapt that code to net/pon if you haven't
> already covered the G-PON side of the driver.
> 
> I have a capture of my ISP's OLT provisioning the Q1000K with my
> existing OMCI daemon. When replayed on my laptop with olt-sim in
> G-PON mode, all 32 Get, Set and Create requests were accepted by
> omcid [2]. The OLT may send different requests when it sees omcid's
> MIB. I haven't run omcid or net/pon on the board yet.
> 
> Two things came up:
> 
> 1/ Spanning tree
> 
> My ISP's OLT enables spanning tree in the MAC bridge service
> profile but sets the port spanning tree ind to 0 on both ports.
> omcid's model enables spanning tree on the bridge.
> 
> I see the reasoning in cb87900ad359. G.988 clause 9.3.4 describes
> the port spanning tree ind in terms of topology change detection.
> However, the note on (R)Stp_off in clause 9.3.5 says that setting
> it to false disables spanning tree on that port.
> 
> Would it make sense to leave spanning tree off when the ind is 0
> on every port? I'm concerned about sending BPDUs towards the OLT,
> although I haven't checked whether they'd reach it.
> 
> 2/ Flow offload
> 
> My ISP's OLT provisions a bridge with an 802.1p mapper on one port
> and the Ethernet UNI on the other. omcid marks the GEM port
> no_offload even with the VLAN filter removed. Are you planning to
> support flow offload for this case?
> 
> John M
> 
> [1] https://github.com/blogic/econet-openwrt
> [2] https://github.com/blogic/omcid, at a1b2229c9397

