Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258656;
	b=m+NJEv0DlTRiPnKsXmewqQouPgpWDEeCQ/wdj/lfXar6kPJq+0lgCQ3DOKkHBeVLP2ZO
	 i4u2uRaNcdYP47/6SlrOG0S0nU8aTjZWSmWGSL/tUcxpQBShDuhAk+rv3emEk6O4jLs/p
	 L4SqFRM97dNVcDFucFsLMB8ed1BgG/86lrEz2/9uOBpipRwueyeqpHQSV4KCkX6RkdeO+
	 x2XTpBy988eqMH/lCTIIW1M6uHEblg/Spzbbwr/CEL7ahj48jfU+wmO36j+adARW+ktq2
	 nTRniB5csKvhpPshSV+L+bgOfN/9dYnhkrVU1oX7JiCc/wZOpq16gcXYZoB46UGlbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iVkRzve9neMX9z5Ix2GhLb54AxP4Zuz37Gn+Okt0ypA=;
	b=rDCDUxRkYZ/HTaNHmO8Cf/kw+QredQLcWEITEt+zOgwBH4I1dzVWSNyR48CJqr43MPtL
	 7xKh+7/zC46f2rgAELr/7UHJYVvuQl0pHtogdjOokCYXE3aITo4E2DVT3jPSqfoAplmfg
	 VnzirusaEukLGlOE8FOByyWY/gw5ZcneRAx/nGYmUd0mAl+cm2CSpdiwkmaGPLCKsq9RS
	 bi/1nkth9nRX/N9hc6FuP3c7btu0HWuhgd8OiZZEiWBTceTB3S81lg9QNoKmwA2TFDgcC
	 oK8Fh9371T/YVNvLOMThZgJpAmyAVxXK91Dy0AtgXS4n0h1GzHcr1lVI5t7thbyfocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1lZcCX4F;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F41606A31D;
	Mon, 14 Dec 2026 14:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=1lZcCX4F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797258655; x=1828794655;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s/mRwham3rltPah/6p72DHURqEeoOMc638BJfrt8wuA=;
  b=1lZcCX4FO/NTB4jVx/mJ9nRiTOlAXnK2FRZmbOpP4zqqADXtISU8YNpC
   XGHy3ix08PT0ahroXMMcaT+dS/rIPLeFgyjnCLCITMGe3GGZq9qeNZPW7
   zir0KYDXEAqTStbcNHJYLMN1XH39TOUOXVSFweGhXRutaz96fKGhXgoQz
   bizqZlYKWubYT6Bb9HBcmbKp6sXqFhfNnFwdn4HFaDKhHgLrP/dpPRdA3
   aDdyWQOSztKQS8+f9FAYEPTj2yTkNn8JHcrTFy9x7BEmnuoSL1PONAanW
   cZYzBnY1E5LJusMTaCHFwn2LwAlKwAGez3uWjM4F329337X/XZgBQfjk0
   Q==;
X-CSE-ConnectionGUID: 7vm9hkwkSDe7/PAQ35fYQw==
X-CSE-MsgGUID: Q+rYN3x5Q6a+6uS0C1psBQ==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="299296896"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 07:30:54 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 07:30:53 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 07:30:51 -0700
Date: Mon, 14 Dec 2026 15:30:50 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Alex Guo <alexguo1023@gmail.com>
CC: "Chester A. Unal" <chester.a.unal@arinc9.com>, Daniel Golle
	<daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Message-ID: <20261214143050.fwl6wsrf3ervxxdk@DEN-DL-M70577.microsemi.net>
References: <179665763555.1182088.8020433850367911296@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>

> mt7530_port_fdb_dump() walks the whole ARL table and reports every
> entry whose port map contains the port. Since MDB support was added,
> mt7530_port_mdb_add() installs multicast groups as static entries in
> the same ARL table, so these groups are also reported through the
> unicast FDB dump.
> 
> This happens whenever a multicast group is offloaded to a port, e.g.
> with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
> snooping: the group address then shows up in "bridge fdb show" as a
> static FDB entry of that port.
> 
> Skip multicast addresses in the dump, as done for b53 in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> 
> Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

LGTM.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
