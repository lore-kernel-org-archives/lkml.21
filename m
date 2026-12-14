Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265652;
	b=uuiWwqduf4IEGUtzJ/V6cnKqALpMDK/VRaXD0YiVEEmrImtv542Iv8fmPgjsUqtDay1r
	 Jnoroc0vZ7NQKY06NRIbtLwbnHJTOA96knLUne+dDeDJx0jCglkQ+fbV/ua+DGWHCcKGt
	 OWMqKJCT7YRHE4CxrmESYfKp6yRsmClSYus+xp82grhU9I3r9bXkf1H1EBWSBkwW3w3VP
	 CYfp0RHJ01WP/GveAen+mJZL2W7nwbSEnA/iqQgX/RcfOCH7AW00auaakEtyaFivbC1cE
	 4KDOE/bN+ReRJ/NILPkhAxDBQBVazu8prJGJSTDCdf65dJoRupbF1mnFs9fdqZTG0tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265652;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VzkiXYbGjAkevvoVTab51Ii2fJRty652UarQ3mJsdEU=;
	b=UK7fS/QorfJVxzCAORYXVRCDWqtC9ipXU5bBgKW3GHbrutVLZrSO2b16xww4cz6+IBLx
	 Dizu4VFlNi8/QVrDKMKRe8SH6/JU36yI41ec5PPhYTjP6jpZLxAE2YA6kQDY0kxvYsrZh
	 bC7CyzMDDx0xX3g8sbtq+odRabQL5BzJfnJlTJl9CX+retBbnkKnWFjt/hL+Dr4HeWcnu
	 vbbs9DhnXlFfaqPAMUgXDQT3pr2cnLf1O4TJOHjyeiibhBqCumHVp7JVLrovP1inXsW7w
	 UzigZAAOFu3vSSsmenIK004rZR00zYIow2bzNsIcjsOKBEfX947EU16Tkz0GD1xk5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SlWTW0H3;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C5F606A329;
	Mon, 14 Dec 2026 16:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C5F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=SlWTW0H3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797265652; x=1828801652;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=toLSNBFz94QY+9t1LNhxxSxHMGtUHk2u+jrMqYfqV9E=;
  b=SlWTW0H3ibX3YFVZHhJJwNVXvQojdBA2m8svQh13mJpiDv4F7HzDjUyj
   DqQd/gr3scH72AY/h3HnjOUYkDBB1Nh8kaAoGl0QSqvmSX/N5seUqbBol
   0WIuh/GQBQVuSOrwc0BhOQ4x4zVzp//UT6oWBQkXP0YNGiaqegsbvzHZq
   BkyDmqZ7XE2lYjw+ZIBVXhzni+Mh79uId0vCxhGde84/jWnDKVQfbdalt
   EmLeS4ZQ0xsaM6cBh2GrvDZtzPyFadCFeWjzInlB0WU7GdQNZgp+2A+Em
   KzDcTkY+RH6YONTpCiCvWWGX/OrLX3+u0YTa0O02ORZO8Xrh4VZvvqFD3
   w==;
X-CSE-ConnectionGUID: 5Cs1+XeqSD+HD0S1utgwtQ==
X-CSE-MsgGUID: qSxduBwaQRaRXp0QA3onqg==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="78884545"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:27:31 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 09:27:30 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 09:27:28 -0700
Date: Mon, 14 Dec 2026 11:27:26 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
CC: <theo.lebrun@bootlin.com>, <conor.dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <charles.perry@microchip.com>
Subject: Re: [PATCH net-next v3 3/3] net: macb: Add TSN CBS TC offload support
Message-ID: <ayAY7sLewCaxk38I@MON-LT-C78453.mchp-main.com>
References: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
 <20261208093646.2652922-4-vineeth.karumanchi@amd.com>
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
In-Reply-To: <20261208093646.2652922-4-vineeth.karumanchi@amd.com>

Hello Vineeth,

On Tue, Dec 08, 2026 at 03:06:34PM +0530, Vineeth Karumanchi wrote:
> +
> +/* Convert an idleslope in kbps to the units the hardware register expects
> + * at the current link speed:
> + * - High-speed GEM: fraction of port bandwidth, scaled to the full 32-bit
> + *   register range
> + * - Standard MACB: the register counts bytes/sec in 1G (8-bit GMII) mode and
> + *   nibbles/sec in 10/100 (4-bit MII) mode, so scale kbps by 1000/8 (125) or
> + *   1000/4 (250) respectively
> + */
> +static u32 macb_cbs_idleslope_to_hw(struct macb *bp, u32 idleslope)
> +{
> +	u32 speed = bp->speed_mbps;
> +
> +	if (bp->caps & MACB_CAPS_HIGH_SPEED)
> +		return DIV_ROUND_UP_ULL((u64)idleslope * U32_MAX, speed * 1000);
> +
> +	return idleslope * (speed >= SPEED_1000 ? MACB_CBS_PORT_RATE_1G :
> +			    MACB_CBS_PORT_RATE_10_100M);
> +}

Have you found any new information on what enables the "full 32-bit scale"
method?

PIC64-HPSC uses the "Standard MACB" scaling but has the 10G PCS
(MACB_CAPS_HIGH_SPEED).

-- 
Thanks,
Charles
