Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962035;
	b=vqFVLgxErVmyMZaVl1MITL6RxYfX6bw8gMS3hap8qacMO9DWICyfBYEQQoXIaCVazPEB
	 soK09PG+GW6kg13y2nYTcTiAWYXQOM5lab0jP2QbwmBFny8IHr6v4cX+ZsqLOQ3gwfV0S
	 zq3U44TVN/99HViNnRzNWOORaGIbkZgsmqiVBsaHtQ5Y9Ex682aH9FV7wx/PujwXlMz/g
	 D4RNhqvY4DyrPoYcQfQxAp/Lyga9YH0TKyDVa9ol79sss4l2LkBZDe0iIw0oNiBisM6vO
	 mTdFNk9Vr22Tf9r0m2dGqepyQvVIQsybXmDBh67iiSiUGSN7MBuNNBJItRN2eIa79jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=ngcs7EZGzpnoeR3oDXv9qLp5GRxtJ7yPmdW2eOC8LQU=;
	b=tk6iySoyWwUKiDmBr0Iw+SGNeGMmOE/LQj6hAnNlEW8wUACCyv0hK5J27U5z4tx2MfeC
	 19bYeMSvjCOvwDzPALo3Qx996Ycpf/To6qf2tOQVn43eepPYLGmxXduG7iRfmuaeTYhRq
	 eupY46BwVUNSexIA8L6EdLTwdi0gwCUadY/ll8kwOIhQy0cw6IoHPo3hNF3+/peZmFbyj
	 Ix4v9ut+QK/CD9BUuJoGCJBVCNjhimUGRcREjaH9fYLwZnZIgrRKlfoyt7hpUsCnI8yJN
	 fQMVpnA8cyUdEAmaBDaJD0/lLnrAe+V/SDTIJSQ4JehIuZiTBnrYlTuDiDx5bcwBTzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=FkybRttj;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0219F606A31A;
	Fri, 11 Dec 2026 04:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0219F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=FkybRttj
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2xdk6682327;
	Thu, 10 Dec 2026 20:06:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=ngcs7EZGzpnoeR3oDXv9qLp5G
	RxtJ7yPmdW2eOC8LQU=; b=FkybRttjH8Gsa4aIBJXjAJXf7l0S9iKd2egWSI3wN
	GUucDCx16/vTPuXuHeK77lZP7YU/L5yP2NxP29kVxrKfz4GnrKJeSM6BphjuBnKB
	ErnNcCo27aCLSfEYYaIzbek5VBZONUNfwLiIsPeLnEQmkRUgctnfElm/qJ54y7KZ
	xjRB0Vt/YXIuTuUexL0v8iMiDwmDhzpl338Wppc9Q+bTRN81Gdq5yxJ2rLxHDEVy
	ijsarmPP7JL6vCBhBuyTXnzPz2W3cnpFYsVBUNQJgNSoVdIGmxeGozaQgzKEKiqi
	sOe7CoVUVQ0z8x/b877OMHvWpuRT1V4+or9Qi3udMSBjA==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jfrsc5a5s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 20:06:59 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 20:06:58 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 20:06:58 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 476CB3F708F;
	Thu, 10 Dec 2026 20:06:54 -0800 (PST)
Date: Fri, 11 Dec 2026 09:36:53 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
CC: <sgoutham@marvell.com>, <gakula@marvell.com>, <sbhatta@marvell.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <jerinj@marvell.com>,
        <george.cherian@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] net: octeontx2-af: Fix potential NULL access during
 reporter cleanup
Message-ID: <axt23f8ER1RxtNa0@rkannoth-OptiPlex-7090>
References: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261210151734.429482-1-liguangshuo@mail.sdu.edu.cn>
X-Proofpoint-ORIG-GUID: GR-yCo-EEXsfVQIm1TQdC3s7yqNYe8lN
X-Authority-Analysis: v=2.4 cv=LK7z05W9 c=1 sm=1 tr=0 ts=6b1b76e3 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8
 a=VYVOWbzEQ0IPR_AQIEIA:9 a=CjuIK1q_8ugA:10 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: GR-yCo-EEXsfVQIm1TQdC3s7yqNYe8lN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNSBTYWx0ZWRfX9UHQvljbh57a
 EDlx632kEE9i6lSTdmAaE9iuFoSDZfaAQKBt1FWkyaqVs+QFEc7UT3GrK9fhJEimXhv+Yxs6xKv
 wGr4m/+z3lO25rzpLePY4hvW3WRYQmW1Vg9ZibKc7zlghJelxKd6Giv0n5M5iA3Y0g6G0h8QqvR
 BSmlHBISEZgaQmFHfv+7FNnqkUR3IlH2o5iatbqIziQNqE2rMC9C6oWOGgYxdhZwvUXbTS75kXq
 7SPsLPPPa//Zdb3vYW7oKvLtyykLdEXcpbHCo5gIzk9On6Jlv4gf/jQbfiFBWgQ6zmeULoDevF9
 0oTVgxqO+dm886fcMgJhXV4sBMZPGLSchUv+pvZjrrvdasiAYnWAUx0gaXoumLuLj+q5xIejzsC
 6dnRC4QmiY6sJsiZcLLWGBgHVVa+9kQoeSOvPKsjhW8BZm76cUvNVOy30QG4m7A1hfLAT0RkUzH
 C+SXCM1L4KkNdzxTy4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNSBTYWx0ZWRfX5gnnL7Tc+xtr
 THcqX7Q0tqKNIlkUNhPv8RgVenM40wtSGW+6rAKIeqru35X1KWExjAAHIYXxVa3RmkFS/LlQA0d
 W4ntlkqO60d00Kq72bikJXJgNTc60pc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01

On 2026-12-10 at 20:47:34, Guangshuo Li (liguangshuo@mail.sdu.edu.cn) wrote:
> Reporter setup can fail before allocating either reporter container.
> The shared error path still destroys both containers and dereferences
> their RAS reporter pointers.
>
> Check each container before accessing its reporter fields.
>
> Fixes: f1168d1e207c ("octeontx2-af: Add devlink health reporters for NPA")
> Fixes: 5ed66306eab6 ("octeontx2-af: Add devlink health reporters for NIX")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> index c7c7230dc588..246d0d544e01 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_devlink.c
> @@ -581,7 +581,7 @@ static void rvu_nix_health_reporters_destroy(struct rvu_devlink *rvu_dl)
>
>  	nix_reporters = rvu_dl->rvu_nix_health_reporter;
>
> -	if (!nix_reporters->rvu_hw_nix_ras_reporter)
> +	if (!nix_reporters || !nix_reporters->rvu_hw_nix_ras_reporter)
>  		return;
>
>  	rvu_nix_unregister_interrupts(rvu);
> @@ -1142,7 +1142,7 @@ static void rvu_npa_health_reporters_destroy(struct rvu_devlink *rvu_dl)
>
>  	npa_reporters = rvu_dl->rvu_npa_health_reporter;
>
> -	if (!npa_reporters->rvu_hw_npa_ras_reporter)
> +	if (!npa_reporters || !npa_reporters->rvu_hw_npa_ras_reporter)
>  		return;

Reviewed-by: Ratheesh Kannoth <rkannoth@marvell.com>

>
>  	rvu_npa_unregister_interrupts(rvu);
>
> base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
> --
> 2.43.0
>
