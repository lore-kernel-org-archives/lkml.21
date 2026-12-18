Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598894;
	b=305j7p3HQAF0/3YQOU30CKg5HeDVktCsbaaZov06Gk89V41RfOEwar3morQZ3gqvNwB2
	 UYnUnaUvdwcJh28I6isNC1Vni1qDNbZqkgMsjKP2CrS+imAdEd734bJiMmGJdM6V5YOZt
	 W6cyocZeffuKk1MIqey9AD4EhkGG+qWjY5JS5RXv0ZG5Bys/jTEgmlJo+0PwChDVGBmxC
	 5gJ3MqtIK0/1rRXIcpdOzTB+f0BqQCDJcaieN7iGfFc3sGomhZPcJOTNQJ2ruO49aGzcM
	 ejh9FAV1OFhql32MUmw4Wyat0EGcNLBkDnOWwQvbYoceyHylcQ1edaIQ9ROu69XOLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598894;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mkNrA4kX8UfSassEp/jB/qGBupsWTY5InoHsvjXgl3k=;
	b=Gp7a0nHo4RnSZzDfjWV+ARkWYwpHyxdl3VNNawqbqE6gc7mgUB2JQeEHVx9bExOKfPF9
	 VGbR4mDIh6jtzhvkinSINDRQn7tLBpcc5EF9N2sfQVqya9n5gLUhj1VE3ndbhYU/jAU7B
	 FYi2YZFamPaJ8L1ECfun9DF7ax8Avqh5Uj6VNZQHd40n4XFtgcBy7taqyh0lg6IMAaP0d
	 HSqkOSG2JSXthBPLMUvG2AA0UXFYj0vm8KxRh6s9czjVDoPos/jvZiMNv/2/vHM9j5oWl
	 PkAlEkcjPtBfreSlqnoEOzvWzB7ThRD2MmRUYHK9Ijq4kfwTpUPFxAPXqBOq1n2Wpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ykVW9W4V;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6A060A2602;
	Fri, 18 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6A060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ykVW9W4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mkNrA4kX8UfSassEp/jB/qGBupsWTY5InoHsvjXgl3k=; b=ykVW9W4V+Iwd2G9Kxo9G1BpvtL
	K4v3LbvEXEgZ7YNo2R84dlUGOP2l1Tgh/z52hwffmMUbJh/gRpJ5QM4KHAZSUHU4mqOS4S3P8+Mdq
	92MVdQh5jcptWLWMzdnHbmBh0xmQ4rTSFJ2cJE+N8sSZ6GKTyj8ApP5XaoKIC8t5+D/M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeXZz-005tQD-Rt; Fri, 18 Dec 2026 14:00:59 +0100
Date: Fri, 18 Dec 2026 14:00:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
Message-ID: <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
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
In-Reply-To: <20261218085656.3904602-11-william@wkennington.com>

On Fri, Dec 18, 2026 at 08:56:53AM +0000, William A. Kennington III wrote:
> Commit 1baf2e50e48f ("drivers/net/ftgmac100: fix DHCP potential failure
> with systemd") changed ftgmac100_adjust_link() to unlock caller-owned
> netdev->phydev->lock and call ftgmac100_reset() synchronously. Because
> ftgmac100_reset() acquires rtnl_lock(), this causes AB-BA deadlocks
> between ftgmac100_stop()/phy_stop() and ftgmac100_adjust_link() as well
> as recursive rtnl_lock() self-deadlocks, while unlocking phydev->lock
> violates phylib locking invariants. In addition, ftgmac100_set_rx_mode()
> runs under netif_addr_lock_bh() without rtnl_lock() and could write
> MAHT0/MAHT1 and call ftgmac100_start_hw() during reset or teardown,
> while ftgmac100_set_features() performed an unsynchronized MACCR RMW
> reading stale pre-commit netdev->features and racing with RX NAPI.

I don't know this driver too well.

Why are we in this mess in the first place? Is the driver structured
wrongly? Rather than adding more locks, would it be better to fix the
structure of the driver?

	  Andrew
