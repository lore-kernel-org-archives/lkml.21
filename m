Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346230;
	b=JFdPSYLsiqyxHViL9ilObmUJwZU1zs98wyCb6cOVO3mDfL40y47vsGiKs0upcpUA3tu4
	 9aLBD6P9MX+k051pQsNvJHZWbS8qvuSZXdsde8nHvnO0FcZv16b4vrgv4zWRKLmGNP8ef
	 DZJmSku0epKGEOvYoNiRbdepVZzp9bVDvVki25tkFqyHRQmaeqz1xovzUwymHV7aAQfmF
	 ZLckre/2jSvUB9CYHe9A44/bctW1CbvlbQneD9984Lkr1ORZy7JksmIL4dHW13KOpnB6a
	 LoVVL4AfmbVfWK2dYiWdDzGIGSz7uayhaBB7LdTuVTba/DwogBXrTftzEOeNc8X9OiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346230;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ywVm0pVEDAGhq3a7vEuAlooNDty86Cqtf/IKz+5OVrM=;
	b=U4Lp3j4t/g7Go/cCA5Yzv0VOeJ4trG/PQ3fkH4SxdN5OCITu72/GahExw17bLuHguraS
	 KlF6nukjU/f9oegtpw/JV+ZBs/WIBNGp4tSOzVljM5Iihb7DEVH2GTW0WBmYmOAzUUgVc
	 mNl5vfjMnRKqgtKQalJb10S/o0C7jVPUyXEPk9K/mT1Y3H8f7290/WpsQWCpmZZVojcEJ
	 9pwKi2Dg/OUzvlvvMXDHjhWDUB/K99x2CEbuO/sDB8eau9bsbrcUl2cbRhZw5Mookfv/d
	 Bmz5EGSfDXl2i6t00LZZyFjQQqGcrlEhOWw0Csrux18pOfyPucGAg36zbgryrnZ4O3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="y/kF2OCg";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A643606A31D;
	Tue, 15 Dec 2026 14:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A643606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=y/kF2OCg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ywVm0pVEDAGhq3a7vEuAlooNDty86Cqtf/IKz+5OVrM=; b=y/kF2OCgUR7mm/WFhpa8RRL133
	WMN5CEbDKmpCon22VuXX9efc0TA8ndK68lykBmLhiYxsjGmTsLor+g3VVrMh3C3Qg1WZk3rInGRHV
	N/syXTyXODk/NISJCFoKj/KloYRmAAiSWy/f8wkcSnl1C++UIBPJeaFG+PTvBmbfZyak=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdTrA-005Ixj-FR; Tue, 15 Dec 2026 15:50:20 +0100
Date: Tue, 15 Dec 2026 15:50:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
Cc: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, git@amd.com,
	vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
Message-ID: <a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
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
In-Reply-To: <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>

On Tue, Dec 15, 2026 at 04:01:15PM +0530, Tarun Maddipatla wrote:
> The driver does not support automatic transmission
> of IEEE 802.3 pause frames for GEM. Some GEM platforms provide
> an rx_water_mark register that triggers automatic generation of
> IEEE 802.3 pause frames when the RX DPRAM fill level crosses
> the thresholds programmed in rx_water_mark register.

In patch #1 you unconditionally enable symmetric pause, yet here you
say not all devices have the ability to generate pause frames?

What about acting on received pause frames?

	Andrew
