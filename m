Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038092;
	b=mlMVHG5jKnaGA+Ae38aER9vMil0CWOWzEMU/XVI0jExMSThJqHptjxv9RtsKEsnDcsSp
	 bXTMviMA/CniTnxMkc+dV5K6reSQtcCa9kC7A3dHn4WFjl1WhMP4f/aSAKYg6/uIJEFzC
	 64hA7sR1qyPnkDF2Ps6/ou6DyxXF5+aoZyNVUXKYtZAehv/s7xLgOdmJICu1TUWjKRabG
	 wt4h+6FzHTQqkUbJnHv+mCRo8n9YOem357cpJUdHLY2X8BAh5Owb9gjoblFwJIDuzQdt9
	 PBZO2biOWqOLgM4tB3qIZNBhd4cB7TjrcmR1XcHXaiaWkJtNOrQaTTb9Zvy5T2kZxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZunpGNOnDapif7OjNwjQBsVejK3qORGIgTHDO2oGSug=;
	b=XRJUmJLoE/DMbjzGT9/ukH5brqtrVrRmmmaQvJz2YzevrKXgbBHaiDKXabWVaYVAoOn+
	 J3xQzRt5arcTMFBf7hF0btxFXvyYf92JYKC5gjCFyo9YJWKqsam19Lt7ZK0FzZY1mR1Fu
	 teVUxC90DT+1nRIv355FJmoHsuj0UDIIYDQns4YTsChN76JSHXQvdKBg3UlqMrN0CmT5l
	 3hzFaUVA86+UfUKY484Xu1VaJ1ejqQt8iOrSuv3ZYiGOR7yWJ13gZd6bjrv+eZmgrN0We
	 YigqUhHUPhxnRsYMLklfjc9faHrhXe3JWe4ChECaTyIIXfL8HE7l6v5CD/zv+x5y6og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="Kp/fWFjW";
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38361606A32A;
	Mon, 30 Nov 2026 11:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38361606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Kp/fWFjW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796038091; x=1827574091;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pAaNp/U77BVAQerIBuXuGNaG8oTUoiHP78OGcO6zJfA=;
  b=Kp/fWFjW3/odhUBYrk+0ngXgkA008dlEkm55UWkgFluxgeMUiZ1Pkrhe
   eqFZA2jVdev34q7l1HGR2XmPDV7ZPovwUXa7NFqj9uCcJxAHIygC0aYCY
   J1nHCjcWaEe96xqJlVXij/xw9cMOBiHHodIrEjjnGT8m2z7t/1Yd3NdPE
   /PURpyj7srs1b3z1rPhLGUQJkXbZjuh8jQwQz/Pti14kc3R9wWHfmTuWf
   4NKnTFLkBeD6e771Uxd1uUowdCBoleA8bof105UgLauqXnbRdhl1ssrAL
   k2MUjmZ5XM+kzhWr0wiKkamPX5DpjwJk+QSWtvfhd23Ro41zWjGn0YjUW
   g==;
X-CSE-ConnectionGUID: vTw33avbSs25/tJeqmcTwQ==
X-CSE-MsgGUID: M0XrJX4DQH69BKVyRJ0tAQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="66233869"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 04:28:11 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 30 Nov 2026 04:28:10 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 30 Nov 2026 04:28:09 -0700
Date: Mon, 30 Nov 2026 12:28:08 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Hangbin Liu <hangbin.liu@linux.dev>
CC: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next] bonding: roll back fail_over_mac if enslave
 fails
Message-ID: <20261130112808.bjqcnlma3opf7ckq@DEN-DL-M70577.microsemi.net>
References: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>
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
In-Reply-To: <20261124-bond_fail_over_mac-v1-1-9caee319331f@kylinos.cn>

> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_enslave() can change bond->params.fail_over_mac as a side
> effect: when the first slave cannot set its own MAC address and the
> bond is in active-backup mode, fail_over_mac is forced to "active" so
> bonding never writes the slave MAC. If enslave fails later, the
> forced value stays behind, silently changing a user-configured
> option after a failed operation and affecting subsequent failover
> behaviour.
> 
> Snapshot fail_over_mac on entry and restore it on the error path.
> 
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
