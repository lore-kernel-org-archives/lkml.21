Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246817;
	b=4Z0a1K8oPMp5etXOn0kFYqke3MivXq4rUB4XRXQU9SbjwAr9vXIWlt7DyNrGhhiaqDnZ
	 Cx0n67igQ4ANuChEKR1TxgpkOKL2qqh5Q71lK7PcrybRpFndknBgGsWTEK2DaoMVnOxO2
	 jzgWwbojkm7fwdWyXE/gpFNPtVEvjWvCJn7QhK5oyIX2Z6ZK4SYp65QwsC5xss/jqojlK
	 25C1sO0zn4ipCtrgxlZhaYjRJfiBbEZqJKLK/iHQDE3X/x5N5/CSYi+i0Yto+cMbhw4hy
	 jlpTMiKB5qJS8r9//YUbk4ofGfE3kqAaZY3V5sfBJijZWl0sFbPl9TKP9TL3t4jXzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=;
	b=SHTABKBQS21kDYKPkz2n8TJ8H9GywulK1+RL5Zb+Ue782kXegkPD7nNFTwz+EyTzlodo
	 CT/rpYZ8dqxh/WLfphiAW+A2tV7R2E+7ZHMcbZefsAznVoqL+MkTyav+pXCSOABZtaVyh
	 Ob31yWpSeYE1bI9pG+f5gAB480FscS9TRbX/YQNsBmr9GsIKkoOhaWauKsxCu/Abla7kJ
	 bxyz1al52E/FSpHcfeSPHGQq2jQQzvsN5mBCnkkpLVCDDCgV4ppiBpayxKUdm2l0MbTPg
	 d+sA2NGA2R31QfIt5QWS7abOBFpLO5f6vqGc4Mv1pAsgy1eHyt3gdlgI3ZqAoUTk7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fezcwQ0m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TSLM/CHX";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE635606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE635606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fezcwQ0m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSLM/CHX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGraf1574849
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 21:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=szcUx3lQABKCGRnaORYqWhd0
	krJDLRVfYhRx+As3wjw=; b=fezcwQ0mqnZgWvaco5DoEM0itxkEqsD8SeiaqGfd
	vqsuyXxxF9jYM+uHCJ47H9a6uvE8rZ/BLHpTEU/vQ8lIcMlQ+6OVRaNISZfdFG5G
	V+bUUAGgC2/ydfplFY3T8vH32P9RMx5eycCjxKUuntFv/yTeEi5gBekb+XkIcc6i
	KyxT8qFitolvI4z66Qrm+HhovbmKkWVcp/URLIRgTEeeNd9j6peNroeJ4SWmy1nj
	DjbIrmIS8YlSINo3hM5HhV7IPvKALGYTUQ0cKj4tef7AXgodJStiYnl9ehj+PEWv
	Ti6d0zx948t+nHUNZLHTlAGGlGSyMWfgwxrK/ovc4NDGag==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y26jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:26:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-934963b2bc0so2387722085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796246815; x=1796851615; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=;
        b=TSLM/CHXPnC3r9rKydP5aSmRFasGhDkAr1fA6F6AFzkom42ihJXIawKpEp3CbjCrA1
         +aErbMwwjp2HEj64gMYzJ36ig6Py66EtPI67kTzuPJDr82E95dqFwXHCOC5UmF+hUou5
         E56CSaP3X9VrAqFVlha7cDmGuoGVBKDwqWp8SRajsLzGkDGTQjsdpMfJn77XsLrjc9cD
         099+UPj+wjqs0KtLMqb336fA1oXMeHYE9qCQHeFw0K2ThE4oB3cQg0JbdfhNqLvMXGs+
         Rmm4/AG7ic1HpYM26NW6A36B4aCNNVRj9dWXUp+f/bSUokO1Z8DxhgXWbIN007dJbL25
         6Q0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246815; x=1796851615;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szcUx3lQABKCGRnaORYqWhd0krJDLRVfYhRx+As3wjw=;
        b=cL9zQBRy/B+a4FN1UntEhGY+pQhNJWTb46304qT3/ZSAgcajoFaYzJxxkZ382VNfGH
         eV0ry64+RaqZc1AE86zq4RrT+zZwKNSn7Vf/KCQCGoi46GhwczZbdHRWkQT0BpJU3CGK
         6Zb44AmCgw7oHZpwo7hu3D0yOrPHlKt39L0U+ORsK9/jDaVOinGZ7I+bxYqcPbzgAhWP
         yjHqeFfTOPThXEPCUrHzv8F5HhoscbbwLQf/eOYDDcprgYEwvgHdhBGI9aZN8DKCuMM2
         DB6eV+Mj+XP8WgLTKXEEKDutJ/ha1NScDKTdWsLVYtVx9UH3FzImgwJWTjvGgHslMndJ
         C+iQ==
X-Forwarded-Encrypted: i=1; AL+hErFiC4h1qHhcEdThkTA+JVSW+581eAvBbMCVxCttOGorTipoTFHvQw4GVxHxsC/MgZHl++6m26g5gGzJTp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pmdf+oCVgOZb6g7JjShpKhVZNuM3aYxz8RUABpiu1IMDjYGpl
	5TRI8AChSXlp06f9rXHbk0/QgWgRrHPq6GwGVYRv81Lf+y9j/3jiJoW/FDhUvpoMzyOcsZhzIRa
	hWbCp9aACEHXGs6pkioBhjBD42oHBrfhAiS94ax1VTEYD2wLOZuMDj4qg/2S0BT5VYoI=
X-Gm-Gg: AZFdTZe6HG0u2nBiqP2obEpViAi+nO7zzC6R61qR7abiNsdWplI8OVprHPkIauNJwQj
	8eE/w+F837nxIKXLW7d3TBbqIlCH84XcafdK9vMA3KI+MQ7gXKjjiRl2lpMr7NJJv99eGDO8YFv
	VK3CnCUcOsyOdL3yhONOsy+AF1QYqoAJvBAocvl6+AQd9p29gx3mMFNJ1Wf/l8gt7pFoppuMGBd
	m1j9XIVxDzDuSTEcqlqcolUL3jkyYK4M8+bbt3HteMAHQWF4g0XVukB7qp3j/L+zkMJb0wPU4Am
	MHhI4ZVhHfrYsd8nUlqZoTIHC2ZJZQuMywxh2aSKigZ2koSuaiiyaYjay5hIxeyhm9CUbJjh+Ox
	DUL5G0w1UIzQHk663oT3L1cGQdKpYoqhy4cQdv/IgkpDcPI7+u/vs3LFi2qYT9w==
X-Received: by 2002:a05:620a:454c:b0:940:7e5c:7424 with SMTP id af79cd13be357-949bab6789dmr7194992385a.66.1796246814809;
        Wed, 02 Dec 2026 13:26:54 -0800 (PST)
X-Received: by 2002:a05:620a:454c:b0:940:7e5c:7424 with SMTP id af79cd13be357-949bab6789dmr7194988485a.66.1796246814207;
        Wed, 02 Dec 2026 13:26:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005543esm19083485e9.5.2026.12.02.13.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:26:53 -0800 (PST)
Date: Wed, 2 Dec 2026 22:26:52 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, hongmei.xu@oss.qualcomm.com,
        abhishek.chauhan@oss.qualcomm.com, sarosh.hasan@oss.qualcomm.com
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
Message-ID: <axCNHKJBVnaQM8kI@lore-desk>
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Aw8fNkRhfVtD3w9r"
Content-Disposition: inline
In-Reply-To: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: HZ9zx1Uciw5sg8ad5D8iH2is3SPmqxSO
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b108d1f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=P9ILob_IFU2RldAgOg4A:9 a=CjuIK1q_8ugA:10
 a=BIDXvaA6S5sl_s4Yt7kA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX5cWbvfZEebii
 02Pmt9EJ3ULn2scvCUd+xKUpN7QVC2e2z8rFVyvTMF3PIbGwvpuR5IfZdAOOA3DZwn5IV72xiYn
 O1rutVlcl/Va4nrVXEoxIFp35vwiDxjJWvta8+NJhjMXVvkmMqRmNo4YypdCo/sHNmLz1bjzMox
 OWs0zzx38lBNYA5Ga9lZqSNcKW90lJaNNbya2Uq26uu1W6bp4norl82uZg+hk2Q82DCeQNlYd7A
 PZ9L18jMC2L5rkD6CAmDve/BekxDF6n5h3vmZkz+VNqFZamv01qWxdsVVGuiOJ7nIMhn3U8mC28
 DjyNprTLQOtQrV99KMDK501n/o7krA134KIBYMRsYK6fA5zJGRzOt6/HDL0SOubsIUtUVPtbPpK
 FbT3W9K34QYGEGBr/AAdZk/z0GDg/apprQSbsRtZfwnYi5FER/Cgbr5N29ji7en29AMKeQNR784
 ETfzZT8Ta0Ey7Wy/b8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX9M5cY7ZSusYY
 mfERraNysJwYj5VymSOB5v+XkzjdcH48p0bfXzMGyqUgWipScYk8ZfPZAYxjuiCRsjR+2WinAGI
 YunfQRkKYO1COEz4oVQPAhgoRFQejpI=
X-Proofpoint-GUID: HZ9zx1Uciw5sg8ad5D8iH2is3SPmqxSO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020085

--Aw8fNkRhfVtD3w9r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 25, Sagar Cheluvegowda wrote:
> dwxgmac2_get_rx_header_len() only reads the split header length (HL)
> from RDES2 when RDES3.L34T is non-zero. L34T, like all RDES3 status
> fields other than bits [31:28], is only valid on the last descriptor
> (LD set). HL, on the other hand, is only valid on the first descriptor
> (FD set), and the databook's "Header Length Availability in RDES2"
> table states that HL is available in RDES2[9:0] when FD=3D1 and LD=3D0,
> without any dependency on L34T.
>=20
> A frame spans multiple descriptors when it is larger than the RX buffer
> size. This can happen at any MTU, as XGMAC_CORE_INIT_RX sets GPSLCE and
> WD with GPSL =3D XGMAC_JUMBO_LEN (16368), so the MAC accepts frames up to
> 16368 bytes while dma_buf_sz is only 1536 at an MTU of 1500.
>=20
> For such a frame, the first descriptor has FD set and LD clear, and
> L34T is not valid there. When it reads as zero, hlen stays 0 and
> stmmac_rx_buf1_len() falls through to the rx_not_ls path, which counts
> buffer 1 as a full dma_buf_sz although it only holds the split header.
> The frame length accounting is then wrong and the skb is built with
> the wrong data.
>=20
> Read HL whenever the first descriptor is not also the last one, and
> keep the L34T check for single-descriptor frames. Also return early
> when FD is not set, as HL is not defined there. The caller already
> ignores the header length for non-first descriptors, so this part
> does not change the current behaviour.
>=20
> Fixes: 96147375d49f ("net: stmmac: xgmac: Only get SPH header len if avai=
lable")
> Co-developed-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
> Signed-off-by: Abhishek Chauhan <abhishek.chauhan@oss.qualcomm.com>
> Co-developed-by: Sarosh Hasan <sarosh.hasan@oss.qualcomm.com>
> Signed-off-by: Sarosh Hasan <sarosh.hasan@oss.qualcomm.com>
> Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>=20

> ---
> This fix was split out of the net-next L2 split header series after
> review of v5, where the multi-descriptor case was pointed out to be
> reachable with the current GPSL setting and to need a separate fix.
> The net-next patch will be reposted on top of this once it is in
> net-next.
>=20
> v5 of the net-next patch:
> https://lore.kernel.org/netdev/20261120005243.3724402-1-sagar.cheluvegowd=
a@oss.qualcomm.com/
> Review comment:
> https://lore.kernel.org/netdev/179548403438.3135.1804854034587814346@kern=
el.org/
>=20
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h       | 1 +
>  drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c | 9 ++++++++-
>  2 files changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net=
/ethernet/stmicro/stmmac/dwxgmac2.h
> index f8ab347f7b5b..0cdc0bc695c2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> @@ -437,6 +437,7 @@
>  #define XGMAC_RDES3_OWN			BIT(31)
>  #define XGMAC_RDES3_CTXT		BIT(30)
>  #define XGMAC_RDES3_IOC			BIT(30)
> +#define XGMAC_RDES3_FD			BIT(29)
>  #define XGMAC_RDES3_LD			BIT(28)
>  #define XGMAC_RDES3_CDA			BIT(27)
>  #define XGMAC_RDES3_RSV			BIT(26)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drive=
rs/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> index 6719ac6e395b..ed38aa358642 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> @@ -292,7 +292,14 @@ static int dwxgmac2_get_rx_hash(struct dma_desc *p, =
u32 *hash,
> =20
>  static void dwxgmac2_get_rx_header_len(struct dma_desc *p, unsigned int =
*len)
>  {
> -	if (le32_to_cpu(p->des3) & XGMAC_RDES3_L34T)
> +	u32 rdes3 =3D le32_to_cpu(p->des3);
> +
> +	/* HL is only defined on the first descriptor */
> +	if (!(rdes3 & XGMAC_RDES3_FD))
> +		return;
> +
> +	/* L34T is only valid on the last descriptor */
> +	if (!(rdes3 & XGMAC_RDES3_LD) || (rdes3 & XGMAC_RDES3_L34T))
>  		*len =3D le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>  }
> =20
> --=20
> 2.34.1
>=20

--Aw8fNkRhfVtD3w9r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxCNHAAKCRA6cBh0uS2t
rOoEAQCY2hxV2rXhBWRa92H8T8Mh49oI9ZBfBCZlYK1chk4X8QD+NxB31Q7Z3JF3
5UbNn4VG7VB12I8VO02reP0QKL2WYws=
=QkPF
-----END PGP SIGNATURE-----

--Aw8fNkRhfVtD3w9r--
