Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955653;
	b=OT2KcRz2784VXb+oyecoXVUNdUuJX/DR5Hs1pqrDqID6HZVEDnb2OeDbhuUXB0q2x/Ih
	 ZtYw9TaMqrUeGcr3nwOjrNqtKNYdmR/HG4dyE/S6Xoo5anDLJctXxxJZOmk+IJgzTERhc
	 PWyh1sqcwM+a+3LfTj81uKqgd+sigG56hWP69pK9GHVoYBhz8m7wa+XaqkIY1UEygHaTn
	 nN1UbIJqc4ld+kh0wF0aOwn2SxDEkaLmG7raeQ+vT8TIDnEuIauGETFE9e3FSx81jAoYG
	 SdoN3O0fPGhsO49czMfxVJez8D8jZDlE2aoejEFzjm7HVPtzPMb6zZsiufLtOq7UZsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
	b=sp+JsX4wi4nMFzDEDf8cIj/zkcEniKGhKnSAkG6Ho1pmT9vRAgJ+pSEj3nHzFT9HD/Oo
	 j80o0ovv65u4n19Ula1ZwBYiAslGx4NnlFfUJNo5SdWt7b3Q8XzP4VwsP+D8IuLbUor12
	 5eS1zlA3w3D3H9l1Cm6L4JEpcCofVDNf0v6G7a7HYWrrn7NnA3pYl6L4cO8S9wtAoPtQb
	 2hsNaJkakW78ZlsRDeIXPugANSK/DJEO2J9jE/wf8+VSqj4IW55B6Q11sYXITD+Lep7pZ
	 AXM6fHQROPM6vtNG65sVE582EFe+/HxXwAPPgORmwqTAkjTFI0uWeuE5/DarH6k91Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MG07JDxv;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF83606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MG07JDxv
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e1950a0dso3223636d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796955652; x=1797560452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
        b=MG07JDxvujsGXmzv78i7fSzYoGtbekgsvH4/3Zx5+PYQEoBCBPtH/qmMCekonf9Hfj
         WMLlMFzoNKTj9qFfzWtV4IOj80mGX5uG9C1DoT07pSxy0PEihcap/p6wb8ffp1rx/Z4P
         WJzrI7fQuCMsL6hRWzD+fDYCMEvW8p7hZ/6mUW/YNVioYzhTKSLw0/Pdp0rcOmGh8c3Z
         l/Yw/i8jLlfXJ08c87Xuo3Pz7zIR/+yYdwC6FMJAijwgCGpXwF5qN2TorjXz2w6v/Kee
         rc4DSyLMab/636uC0eOqT9l4R9yCfzGZBE454w82rB0QiZpz5CaRYEfuakMCxMsEjm9g
         6VXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955652; x=1797560452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVksKjeNEpGDaLquzsu2wsQKqQ6H83VzPuojtUw51xw=;
        b=fWmGW6DQvQIjSTQ691n89JQ5KPmggz8BhOXwP1TCjpIWLNGuJ37ExNW1UFa710S7oc
         jbO2P89Oc3AtscLcAJgZZTv3EXTTWlXtkOKWWUoZ3s/6HoBuD0nJ9bNEO7/4l7PTqug+
         hnb4Ni7aYtNkNqOEG+1QyERUcpyy1uclqUTsNZYnBAoZX6zcnwNkGAj4GL1/ZS79l5eB
         N7FVmyrF0e1SFG3j6mYhidVw6XNmiZlUbPxocjj/e/ZbTA5SgpFwrotm+JqF1JotC7b+
         BITToQTqglMsZgKnGmTLu0pJKiP1ItBeo+LOV72sv59FxHxTQJCxaEehVpr1cgHXpQsS
         cy0A==
X-Forwarded-Encrypted: i=1; AL+hErE7EW0AtUtIPHjAqTUjrhr5rxq1bidHgd9czcNVjSni8uSolj+78BJJKWvf0cC1oyueRl4gczuf6VlVEpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBqYE9tWybDDC+JfQmXNjlySXtCYWIb0nQl74UAuMoSSIXin9L
	2YXIUQSjDt6oW7uZHuERyrw4gKmFqArFMTeihls0tSCd1TP+WdlOXP/4nc+CFVVaQRM8+WVc6qn
	Um2eX6HYcQA==
X-Received: from qvbow10.prod.google.com ([2002:a05:6214:3f8a:b0:921:f066:62e1])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:f02:b0:923:e239:911f
 with SMTP id 6a1803df08f44-923e5703b9amr17563296d6.35.1796955652192; Thu, 10
 Dec 2026 18:20:52 -0800 (PST)
Date: Thu, 10 Dec 2026 21:20:51 -0500
In-Reply-To: <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202-s2500-mac-phy-support-v13-7-a2908fad2693@onsemi.com>
 <179631999173.3146.3476539071105534145@kernel.org> <CH0PR02MB7867190646137BC9441D9B40834B2@CH0PR02MB7867.namprd02.prod.outlook.com>
Message-ID: <willemb.175d27d088f61@google.com>
Subject: RE: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
From: Willem de Bruijn <willemb@google.com>
To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
	"netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
Cc: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"parthiban.veerasooran@microchip.com" <parthiban.veerasooran@microchip.com>, "horms@kernel.org" <horms@kernel.org>, 
	"corbet@lwn.net" <corbet@lwn.net>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>, 
	"rdunlap@infradead.org" <rdunlap@infradead.org>, 
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "andrew@lunn.ch" <andrew@lunn.ch>, 
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, 
	"piergiorgio.beruto@gmail.com" <piergiorgio.beruto@gmail.com>, "willemb@google.com" <willemb@google.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, 
	"jerry.ray@microchip.com" <jerry.ray@microchip.com>, 
	"ciprian.regus@analog.com" <ciprian.regus@analog.com>
Content-Type: text/plain; charset="utf-8"

Selvamani Rajagopal wrote:
> 
> > -----Original Message-----
> > From: netdev-bot+sashiko@kernel.org <netdev-bot+sashiko@kernel.org>
> > Sent: Thursday, December 3, 2026 9:47 AM
> > To: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
> > Subject: Re: [PATCH net-next v13 07/15] net: ethernet: oa_tc6: Support for hardware
> > timestamp
> > 
> > 
> > 
> > > + tsc = tc6->ttsc_current_id;
> > > + if ((tc6->ttsc_pending | tc6->ttsc_held) &
> > > + BIT(tsc - OA_TC6_TTSCA_REG_ID)) {
> > > + tc6->tx_hwtstamp_err++;
> > > + return;
> > > + }
> > 
> > [Severity: Medium]
> > What frees a capture register if the MAC-PHY never reports the TTSCAx
> > event for it?
> > 
> > Only oa_tc6_events_handle() clears ttsc_held, and only when a PTP clock
> > is registered and STATUS0 has the matching bit set. On ifdown,
> > oa_tc6_netdev_event()->oa_tc6_cleanup_tx_tstamp_skbs(tc6, true) does:
> > 
> 
> 
> Held bits prevent a late capture event from being attributed to the wrong skb.
> We confirmed that this happened. That's why held bit mechanism was introduced.
> 
> Apart from SPI failures, which would have broader consequences, we have not seen 
> any driver issue that would cause a missing event. Technically hardware issue could 
> cause this, but we have no evidence of one. We would prefer to proceed with the current
> implementation.

Is that complete?

Missing TTSCAx events do not require an SPI failure or hardware
defect. This series targets a half-duplex 10BASE-T1S MAC-PHY (S2500
explicitly tracks FramesAbortedDueToXSColls and
FramesLostDueToIntMACXmitError): any TSC-tagged frame aborted by the MAC
after excessive collisions, TX underflow, or carrier/link loss never
departs onto the wire and never produces a TTSCAx capture. Likewise, in
netif_close_many(), ndo_stop runs before NETDEV_DOWN: s2500_stop() calls
phy_stop() and clears S2500_MAC_CTRL_TXEN while a TSC-tagged frame may
still sit in the MAC-PHY TX FIFO (the author's own observation of late
captures across close confirms frames remain buffered at stop time). If
clearing TXEN or stopping the PHY aborts that frame, no event ever arrives.

Second, a single missed capture causes three compounding failures with no
recovery short of unbinding the device:
1) While the interface stays up, the skb sits on tc6->ttsc_skb_list
   indefinitely with no timeout, pinning its socket's sk_wmem_alloc.
2) oa_tc6_req_tx_hwtstamp() returns without advancing tc6->ttsc_current_id
   when the current slot is busy, so one stuck register permanently blocks
   all subsequent TX timestamp requests even while the other two registers
   are free.
3) On ifdown, oa_tc6_cleanup_tx_tstamp_skbs(tc6, true) promotes
   ttsc_pending into ttsc_held, and only oa_tc6_events_handle() receiving
   the missing STATUS0 bit ever clears ttsc_held. Thus down/up cannot
   recover a stuck slot, and oa_tc6_hwtstamp_req_process() blocks
   HWTSTAMP_TX_OFF forever (-ETIMEDOUT from oa_tc6_hwtstamp_post()).

Consider a TX tstamp expiry timeout (tracking submission/hold jiffies
and reclaiming expired ttsc_skb_list entries as tx_hwtstamp_lost and
expired ttsc_held bits after a bounded window, as standard across netdev
PTP drivers), and let oa_tc6_req_tx_hwtstamp() search across all three
capture slots instead of head-of-line blocking on ttsc_current_id.

Optionally in a separate follow-up patch. This series is rather
complete otherwise. But this is important enough to at least review.
