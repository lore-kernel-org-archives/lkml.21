Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801721;
	b=mYekfPK9zs3dLYUZFklnLUDnjwizvPfbZ0DJhYuwle3tUgdfDg47sDvHF76hnzToe/Uv
	 kuIaD6CeL2oD3/Lzz1x9bhYvogbvMgnt2dABfZ/Tz69zPsWhUsUv4Ms259s/tLbmLUqpJ
	 S3BA4c7IGwL9q74JnkFS+IiXxYtAP57s08GYHgjUBxjuGkwus3Io2LS6CMrJxXjFBECmF
	 gveG5D1rWdMc+f/9c0AapTZvucdQjCyJknRFkCHdBQZ7CCBNzm+vAbORcMjJ52Xl+Fx18
	 YJkLFosmwmmq0A2RWUDKlowHAVhJS1JLJG2pSQNDS4l3djDYiyqG4v90uykYUOF8nnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801721;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=gMDsVYyzdpxrFKQ2IQ/zawZXcwzb+JuaBL68Lwuwh5s=;
	b=CdJ3Q2myn8arvhU32pmhQqv2+6RWAx3vgzp7ovdjipKRjLvwdirmypLUyWe7lUqwVV/y
	 EK0HerJfeFn+hwiPqWscNdkoRiFbuZOX4b+IOIc4SfXIWrCSFkDSvW7WuQBWrCyzDLsnR
	 8KlglfalrzrlV7ifY/I/G2l9E2qYoAfTDUy0iyzJ0JeLMnB/kv2nb7HytzvE7dDnW4ti/
	 WtDJ+MFCJHwX7KmwR3VLUeBvVCqPQ7j//4GKBj2xIAWS7WcYtUtwMBbpPinllCYd0QCmA
	 HVbqR88wooAUbmbqu6RJfJ9WHPLE4iyzxtW7/QufodEaaDQ3u87A4/eiwW0bllCtONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=BtroQ6Y1;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02C606A330;
	Wed,  9 Dec 2026 07:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE02C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=BtroQ6Y1
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id D755D20728;
	Wed,  9 Dec 2026 08:35:18 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id bw5vN9V2b3NQ; Wed,  9 Dec 2026 08:35:18 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 117432053D;
	Wed,  9 Dec 2026 08:35:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 117432053D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796801718;
	bh=gMDsVYyzdpxrFKQ2IQ/zawZXcwzb+JuaBL68Lwuwh5s=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=BtroQ6Y18U9WxCkPJfUyuhjLmSdky8l6nnIlTY81rhdwEjqZIh4bbYwN77irBhRVN
	 U4EdvTh06Tksg98FRAkWS/v8CIVst4zOvtz+u9mtLz6BNWgA7wtjmDYS52Bna2XenR
	 kv+e3aYhH17f/nCD3BV+ogaC8fDtRX1UOv4sS8UuaMecGYcbHMGp+dbbJdri7vpq6J
	 zvJlh2d0terUM8H6G4WfyFB4robyFp5d66zu/jPePuChAb3ayGwHD5iXiFaw/x2oN+
	 g4ebI66oRG3XqXjfvT4CG67wsH4+vjtkKaxqLmFa5Gu3x9ay2tt9sYYpLTvkuNrAn7
	 JNlEoFhSltp+Q==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 08:35:16 +0100
Received: (nullmailer pid 2792186 invoked by uid 1000);
	Wed, 09 Dec 2026 07:35:16 -0000
Date: Wed, 9 Dec 2026 08:35:16 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Christian Hopps
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: iptfs: reserve room for the outer MAC header
 in new inner skbs
Message-ID: <axkEtM72cUrTcx3k@gauss4>
References: <a502a95c-de83-4f8d-986e-80f804ebe76c@mid.andrii.net>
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
In-Reply-To: <a502a95c-de83-4f8d-986e-80f804ebe76c@mid.andrii.net>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Nov 27, 2026 at 03:03:55AM -0800, Andrii Tereshchenko wrote:
> __input_process_payload() copies outer MAC headers into skbs with up
> to 80 bytes of headroom. Longer headers (NBMA GRE) wrap the 16-bit
> offset, and the copy lands far past skb->head; reserve room for mac_len.
> 
>   BUG: KASAN: slab-use-after-free in __input_process_payload.isra.0+0x51c/0x1c70
> 
> The patch was written with an AI coding assistant and reviewed by the
> submitter.
> 
> Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
> Link: https://lore.kernel.org/netdev/179524501671.3135.15869590714107061136@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

Applied, thanks a lot!
