Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440079;
	b=3hxq+Rf3S1zAXZERyJwXhQ/p4dMIqMIdbei4sA2pObyn+z7h/PtTcGHdU7gPmIkQtR3v
	 Boa3xibkxM4pnHNyVhCpy7Hb+473VAofEw8NNW8yKVCKU7x4uN+klu8OMA3C5fV2slkSg
	 lvjLtyJ4827gFZfW+y9qCFG7jtu2ARn0KejKoy5x0SjhEgJFJ1dJP9/7zypG+4qWVzRu3
	 /ca0RNtztySqPlBMA5W6PUpFnRcgJuUXeWJCwiKSzTNlpoisXm7FAbi7in2A1bTMQf17+
	 XIYJzaZW1sO3JP/97Qlwu/A/AUQazfWuQPAGvCkXtHnErmvqf7GNw9XiE135OW/JMtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440079;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
	b=mXG8Sxx7ShOAgeBJshztBj5XgVnR7w/OE/d6C103W04mS2lh58CPAFXw5oK1kkLwP3Nf
	 Nw4Od8h6iYsJrSob2HjHE2n87jysvNDJXStpdoZyiu8W1KV7mqesSFtXn9nlLhmWT1xaw
	 PntwK54ZHSWX9vlk8foCY5lYb29cYpBM6NVgkcMGVykQXvUfmT4DlAGl6BDctS9DihkSb
	 3jdnBef4O+NXJobmh2erQLiezexSN+KTo667ZPFYMb/sxGzChp3MTYmEbUXoIm/3hnRSz
	 knS8X6O6ikTbxUAn9MM0X1agpqoJCjrlVGbgdfoVdqJDRQ4SbO4cZ1fXPWjhH2oDyXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MhGo+Opx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A2F606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A2F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MhGo+Opx
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnhdl938990
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:54:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=777noIlstyW
	rLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=; b=MhGo+Opx29sA//UIcrfbNczXOi4
	XGA5ks+i25xd148HJKrBxbyDvHlfn0+boJHpPVZ9aaMV9SEJohqOIayH6o3oCK5H
	6daVHMT8b/RaFLkA+jeQ1RpCebVpsQOOJDhIGFkxn2keydWt8JQuwazbK/Hmhz9c
	ARdMDclBO37jyVC9Rs8ZV9kAKUheaIK42cNVtrxrSvwv4XZO7Z65/tDvExHbTAi6
	MxKLs6+p/X9ErpccvpBmLhYC3debTvFxiMt2p1bNRoffatTDU1tnggmGtxazLfg8
	VKZdZubbJzD7yUehtm0NEc7FT5SWJTuteqmgnZJkh+kFEkF4TgVfVCji/xQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jkpxctx8x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:54:38 -0800 (PST)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57f046962e9so1238347b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:54:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440077; cv=none;
        d=google.com; s=arc-20260327;
        b=cyLA+ssnQrh87y6u3JpHoJB22FFK6dN4KWz3H+SrRsrSiSStcSr210U1hcwyrI9pkv
         o6cn/iAGiaY2L2FHZiwJcC6EE9LPdl+CZApRIbGgy6MFioDJ/5mJfrjOZsHt38iCo3Yj
         daVz71ILb54rmQ4LKIWjUW/0MhWXtSYanOX+Ou04H+edgVkAryCwii1rPFVIO68cY6UU
         eKmxyqZ6TxpYogFUNNc/F7vCqfKOzQi5nN7BHKCet09B/rLnqsl81FeJc/6aX5vvfFc5
         4Y63XePYdgjM3FIbTSu9KhXSEfvYV04esJE7C1Q5tah0YPBVNRZJzihzMDy3gX8Tgylt
         Gpzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
        fh=ZNI1gFp4oDa1pMUbpFnlug8j8CHhZQYfhZf96m6GMHo=;
        b=VVLEoHp2p9uRKfDXbGkrGjwtgPfXzF9y51ECf0JTg9wWP5Og3E3DnJoJr1tC5IDhSy
         oZfIlSZifcnakS+yo/VyFRyKBSkibOjPiTq1FSfsIbMDlSczLwoAuHRz5tQeYzi6Rr47
         G2CyYBo4Y2Y9YwxSzXL5c0NOzyPeZrTponHVJnqsfRjqjspN8JrSZP5eifHs8BNJH1Pu
         pQLoDCfCFNVHLKdcOE9aGHeC4W+Tq6GA5YAyD+3/5q5MRg+6nD8KYguJ9WFdGX7iyaOL
         fTZrQ06Z8B/HmlNX+qAzX/NrTj+JU1inBHDOzk4dNbK9UOEAmqKLcQBjZS2OY7eHD13j
         wOcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440077; x=1798044877;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=777noIlstyWrLj/+fb/UhjeTs2cTtJLL8LKD+cOVyeY=;
        b=d3l13BMhblK1j1vYvJSpe+TC9uTsDxSHyxzYxZqwhRrzKrSq05umA7zml1RQhjXw1M
         BD0FNq3+boPzbjOMByWrPKxRUydURnFj9lCIWCfkLPBK+ibPYzq6q/zpEHkZwK2vd0S4
         3jK9UE54YC6U/Vj+n2iLTk8zLGo3a8CG/mTwbwyi9dYTleK+qreSDgQzuv/OoD8m75sw
         sAB4Hli8GD5hIISmxo8+YIMsv/EeLTtWwfFT8v1tkkVFrcete8U/I8YtXBm5cinnGB8p
         +g6OU4Ne9VBzIWrgvUixXKLv3230UbOBysv3TlNBPNQ9ABFxY832Q+QkO2/crDjFbjtP
         ZtFA==
X-Forwarded-Encrypted: i=1; AL+hErHBXNTiEzIKV6O3qDVxCCu/A8fGR8sXdnIoi6wxcBxGv4HzVa43wLEpgddjEMb+V/5UpSOHxy7OSnLuj1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8j7UWS5/1i7Sb8tZM62j5J5NRZSphpTbl1I8QCuiNyWiML0Lb
	v+zSB5mO7i3uTw7lCW0HfNtUeJSDBLebochDuKgYesG1f7+Tojy4iwt4DAsKS252GPyDCxLzbDG
	99HOT7iN2sssybpvI2ofaF8XID0K8C5X0gV0nqwfv55Kf2WX8qeef/S/AbxLCaK4h0eMIcBBGMI
	XfeOXBK+MJ0DEFFhaIy6uZP4vHVl5MJ2Q4bqbtPI0=
X-Gm-Gg: AZFdTZcVWpYp0aSpCwD19387fWMOzI3zSF7MVpBS74K5teH9b1iMXsE7noPAADRY49i
	Z3Fvck/9ydiBhitPV/StnX0VEJ4cZihWB015ZelR5WkH69WDG+r23BFzkqkwzZYp4DPwOBttUkj
	//doNnOGeOlU7hdENhFml+pbCUWxDsQ8QFarV0SSdnnJjcO6xzPlGpqcck9Bxtu9RY
X-Received: by 2002:a05:6820:81cb:b0:71e:105:c5d1 with SMTP id 006d021491bc7-71f65c654f3mr2473373eaf.20.1797440077204;
        Wed, 16 Dec 2026 08:54:37 -0800 (PST)
X-Received: by 2002:a05:6820:81cb:b0:71e:105:c5d1 with SMTP id
 006d021491bc7-71f65c654f3mr2473344eaf.20.1797440076613; Wed, 16 Dec 2026
 08:54:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com> <20261216105015.599270-6-maxime.chevallier@bootlin.com>
In-Reply-To: <20261216105015.599270-6-maxime.chevallier@bootlin.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Wed, 16 Dec 2026 08:54:23 -0800
X-Gm-Features: Aa3M54qUYEtxz1dyzkGlqY1uXX1yZ9lXmuRqFzgtN38F4cSSorwfGVQdV7-979s
Message-ID: <CAOqJK24cptA5B499F1mdR23Fzn=XDoJty0ZKj_Y3+HD0pDF54w@mail.gmail.com>
Subject: Re: [PATCH net-next 5/5] eth: fbnic: Let phylink manage the carrier state
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>,
        Conor Dooley <conor.dooley@microchip.com>, davem@davemloft.net,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Madalin Bucur <madalin.bucur@nxp.com>,
        Marcin Wojtas <marcin.s.wojtas@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Vladimir Oltean <olteanv@gmail.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, kernel-team@meta.com,
        Stanislav Fomichev <sdf.kernel@gmail.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org,
        Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
        Daniel Zahka <daniel.zahka@gmail.com>, thomas.petazzoni@bootlin.com,
        alexis.lothore@bootlin.com, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX+eEyt+wL4hfh
 TpfwC7zQyIUcNGYyUBZBXFEqZoi/GVVHXjcObXnbfXJDbXNW6OmCQHHSFZsQXuAPncDER7h/lQ5
 tyEkR3QUZozsOGAuTJsTiP5rP1ojdR+gBmVrf8NzZjYL2tiloIeLOVW/3hAwoNgdB5oiWo43Pz+
 WNvEcE/VC/J6Aa0xHqWBJaBF3hIF9GxKDQ+elqx95N9nyShzlyv71nRP+TbvOOC/uaWLWBQ4OHb
 o+MANpXLStT3n/SzyIqy4VnIzXeoNeMBN2WvblRLd07HPFCxBm8P3MTSoeABUwQvab6IxXN/Zon
 ztozb03bpnIcQJWFphlIS0FPXS//pvENLJpgK5wxHfnYTHS71XRJJP+x6twNCJ7TtKs6FyvKLpo
 EjXfouzINss6Ne26xXUg7HpoEEF8O4SL3UD790l1sjF1eunVo+2R8FAJ54nnmd6z5wqOEKzxQoB
 zFuXD8uKXzD16kmrNog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX5vaFGJ1W4vxV
 qgcOzPvYUpKM6mLOn3qcZXc2K+YHhJz6MTC4+pLtiMI/4F8euEkRCeB+nfCjEGfVghroyOaLxxA
 94kckiFRYr+DMfE2XvzCz02NRoZO5Eg=
X-Authority-Analysis: v=2.4 cv=a9+lZkSF c=1 sm=1 tr=0 ts=6b22c24e cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=FOH2dFAWAAAA:8 a=XEPc4lkE2VkMmlgcgYAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: znDOufiHEQ0y7ihJdqQ8lVDkA2napJ1N
X-Proofpoint-ORIG-GUID: znDOufiHEQ0y7ihJdqQ8lVDkA2napJ1N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01

On Wed, 16 Dec 2026 11:50:14 +0100, Maxime Chevallier wrote:
> Fbnic sets the carrier off manually right before calling
> phylink_create(), which also does it. Let phylink handle it, this
> shouldn't have a visible effect.

[...]

> - netif_carrier_off(netdev);
> -
>   netif_tx_stop_all_queues(netdev);
>
>   if (fbnic_phylink_create(netdev)) {

LGTM.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
