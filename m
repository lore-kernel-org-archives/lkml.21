Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055344;
	b=2mdtnWh0xpDQA97eDR5NFdTjLq+XnoiBMByXnK2dIvvNU//HMTRNr+NXttqifODjMfeo
	 ipRtsvQq2+j8qDuwDmPhv8XOcwsHy/uISd6AXqHCLcDcM2g5xaGhHpUeSO0UM+cuxhl6W
	 btCGCLKFcsTsUe3n4g/hNe9SI6sXaAD+rdMR+ecc88yVVyxOQDdFYzC0bvE+QKa8AHq7d
	 e5A6dqWr0nTMO98uG28PwCadEm7BY/SPkE8IynKOhJ/8ffrdeG/BUC2Szr6NjhRnZ7Pbm
	 qOMJnUlwHpN8yheMahJ3ndyRVdzdQdINIq//BLZV13NArknsgOpq64tpGnpWACpJgAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
	b=j44eIfywbEN9mKj/sohvj2qk8xdTKmY/fsPuCBodtgjmFUJnL2lzqL0uazMe0iDVpxnP
	 Tvo1+Gw5jsdMd1PYHzGDtP+nYuxLJpdMSxlFlUiyiBkzEcUYHh18/eiGMsfwbL8HBlMUM
	 clt4luj7IHBdmraQHzsconOrzmy879HJD0mDFYcNmfX5p/t4ucQqIZAOp8KwZ9HuPmVvy
	 Y+JokbbpaZcx7GhMT8Wr7mgd43p76ViiZzkMwOc+o7Nxn22q9RTWMlbP0QXz9vApHDO40
	 mM1J9y+nARKstxp56+HEYxQRdBR32ojefi7hF2vnI+n+i7p/3x8ZItQ0mYNkQsVsmCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L2ZRy+Cq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IygHbbPg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9C0606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9C0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L2ZRy+Cq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IygHbbPg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk8962837083
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=; b=L2ZRy+CqTVVtS6eK
	AYnvbif0hull2Z92v2jVwGJUPgrASwJjyu5jiKxB8dRABGLTxfEAz8Pk1gjkIVaT
	S/YGan/atjuA2rbQySIXILX5BM11304G7Ic1paM64vnHTHNey2HSzdPlKwMAZ9Ih
	JcDUAXDv8iNCiEzCvCqYliOWBCiJ5fe/UZS0hSLUEQcz0/ejc6JaazMxUXDXGZWI
	HnSZDOmoC/lPhE+YLidOYTcRso9aXyZ7nl13k/I2mJJ0We/o1b/DYcSHLPp79Yz3
	3HoFsuY9OdhaBZJ9aHrgWH/yQ3tlfzPzg3+RGcpMi4uBjptdte4tLWnuq2xgCm59
	jDb6Ng==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j974-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f053f95aadso94053595ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055342; cv=none;
        d=google.com; s=arc-20260327;
        b=AP/qvNcR0XHPLfwgdVkQfpmuuvwpq4kwUbjzfF3LGAlk7tiJkkovuvfzXeEzafasUh
         jr6DvRFLZkQ+1i7yKGO2NP7vvB93VEVALhm60Sii//F8dCOcEeQsvR0eFTAmQVYPirj0
         RUw5OoZDtHa6qyFoTRdXsQiBkmN+RqHpdhHnY0URLNXPTInEzB0WSad0oHcU88k+ZmxY
         1yhUHsIR05wOFOiW1WJqmBwd4sudXJLpAa9SMYdPldOvu2XoUHWmu9BG5v7xhMskj0sh
         7kk67+MbwtYDLKk02lEOSWbsvvHkT0JBMm/xqmMF0rSj5CR9C4GEABNlyv/bt1FcG2+3
         OrzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        fh=iWbylmDL1aCi6Y+BNCHYQtOn6v1AfVU88GZ77jP5HA0=;
        b=j7QSCkFyDgvSOp8nUmVIJcTkPS0OW2bY+mhFzSu1texA5zGrckAo14Xe1TznmPjgjD
         jiFA9Qubdn7jKAjstsJkjLBDZqY+aRnijr1CL0FsurStN9zzoM5h7MRjVZQrJf8F+QtH
         ILup3B68DnfMZEneE/7vgyiFbGRFK18P+CBQ4sHQQdouxmB5ZGGWCgF3qszB/dLXSTZN
         S1AqeuMpwaq7utIBBLOnbvOjfPK2xulhzZ54yrhJ4MDn/KKV49SWF/vcI8RIMtECSVPS
         GcA914s+vve4gemNE8XlImsabC352Hhp8dJIeVdXp/yTCCzoz8lugHS4CgGATTsmzD+U
         Zxbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055342; x=1796660142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        b=IygHbbPgREeNf5lkyMTbpG7ytOJseCwG2A9CKL92dCfz8+FXHspfBXAl5taJExhppO
         7F5ZaCl6olEOWtgu0cJRUb2iK3V9QAbR4dqcyxctSqGEVES6waEoDGVdlAn+kYeutbtX
         8CiM24kabe8Skj9novGWD5PIu8zb1ycDeSRdTQj2VvGYrO276ZefJIMm2/Pv6q/7Mnoq
         oeKSxmgmPQ5eKVVLcpGpZS4fEOlx+ievft++4uESsNYQhyLlqh1+ajQZRGI0ENmoh7qv
         SGLhY40YpKBbn7A8LQ3cNj/GVpr1U2SLPoJebJRtCNbItuEVi8vDko8g7QX060+W9HZo
         PbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055342; x=1796660142;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcgU1K5h8FMINZzqP1iKvgXMQQEoPQCQlEBTJJ0wJB0=;
        b=edA9yAJugsrdXlXBBE068rkCsvTFNiP5NLXvzpiTV2LdqJQeGt4pXeLj7w/ucMQv9b
         k0Rg1bLvIZ1JS0B/eCdd80E64BbK0Y/uDlYx0zvdPQ9WJZDhGVHH97RDFqFquaNaHn+7
         wyyvcgAh33lrF3tjRMX0ouzE3FH3xNuWDCaJSp9JrQS6pupqf8X3d0d0OFGB4MZ1pZkz
         cMFh4URgltpCeN0pMJziDDaSgj3rlFERxQVIw1u50J1C1Yp7PNnb1XYXwNqG/0xxWlOC
         5YW0Du1v8JE837drRZ57xU3tPAddXf07gNxwi3TOqLDScaNU6y9oNWq/uLMabN0SBDOq
         q3+w==
X-Forwarded-Encrypted: i=1; AL+hErErQv/WaqvBgRV1F8A/ZFcwOldSQccUO2gBVMDk477sKLF5nHQtXQ2Sbjn3XTBhTX4qhYjgnBG3/5ZA7dY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JKT/KVebflR+FkceNSKhH/JepRRXo2OnYb4jinYDBR9DwrM+y
	/1PLSioRx2ygkgwfoLThx6R0eXJjWVULbSitH0g1LQq3D63wNj8HqfCkLY3zHSpA+I1rtJgLmt6
	408VCtRYPCodNE3PTizK7RkYTgHSefLJLs9OQ+apeXaEri+Qizqfmeroij6Rox52aM9gMa1kBqL
	jLj4WG1/ZWoLmlwgwApYPoq8ZwkaiuXvnVxYOsWl9ohw==
X-Gm-Gg: AZFdTZdR4S/98La/59a/GmRpgEJlLcJBWAwCs966wnH9M2S1tyLLktSHZw08XK1JV4s
	0bXva38JPxUPoAZS+OR6+++CPMBeFRRHazecI0N6Yfc9AE+soPV9a2eMkQV6JF8+g7ijlnmvkJe
	rOHrHAiQAY5xUYS8Z2ODZ7oEZu6ppOuvkKJrMd4VNfSkWo9ZPe429Cdab72g==
X-Received: by 2002:a17:902:cf0b:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f03ef594cdmr319381975ad.9.1796055341880;
        Mon, 30 Nov 2026 08:15:41 -0800 (PST)
X-Received: by 2002:a17:902:cf0b:b0:2df:3b0c:a6a5 with SMTP id
 d9443c01a7336-2f03ef594cdmr319381675ad.9.1796055341411; Mon, 30 Nov 2026
 08:15:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020730.20204-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020730.20204-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:29 +0100
X-Gm-Features: Aa3M54om8LjE4Ff_mc-mFZ0mh8Czpv7B1Q5UFHMOqwPU4LcEI0PzZK75KB7-XCs
Message-ID: <CAPx+jO8ugQcJYEpnhj7_zFEXrDFsLfgAPHr-hgxZy1tiEm_-sg@mail.gmail.com>
Subject: Re: [PATCH] mmc: mvsdio: handle clk_prepare_enable() failure in probe
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Nicolas Pitre <nico@fluxnic.net>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: NdOT-NGrLCq27kvI3L5pcyPEsAapCLf3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX/qI1m90on4Ut
 9zkqkDPisEdeK7d5Zog9Bgc+Wy/frPyZAWV5UByscepwAaGtWNC8Q3WF80S3HXhHxo05Wr8jZ50
 lbgOjy/sGOywSjeL6Gj/0rg+n1BkSlk=
X-Proofpoint-GUID: NdOT-NGrLCq27kvI3L5pcyPEsAapCLf3
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da12e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=R5C9hjxsAAAA:8 a=jh1R9ahnlbGFM0dZ9tMA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9/c3Uvun8Umm
 5jJXC7UnIEgUuehLGWt6i+KM4FealNORAGRv+ohmSYOmwhhS11Rod1xiZJDFDdTA+GHsgTklU11
 wGa0lfluH2MCU5Pls2odJ+InKi2kt1MGvGy3nXvcBz6KZPUw8FDhM+o4MNRNrWyqBhLbI3EBU7t
 Y5+cpShzUl5pEn3k/F/dXEJz9W7Fcyp3O2GD84tvC7Tb17pOeQ7q+HNcpAedzOxbF1eZF/XySPo
 eVFa6cV+vthuZw52ad+w1i18fQ+mVrjdYSWDOuaaL4gSJ0QOQedwLVtJwm/scVATMw2vFQw9L+8
 8PfJMSpzamBGkAeiiwo9uXb4k7mf3u+mrRaWMAbMQuo2u44MntWWtpYRkccEx6nufEu1JE8t4UE
 KRdX5Mi7EgeEm7zLsj3dFcLrtcdgBFohKjTHnFaO56jo6oUBgk/m0H2Mh3Cff4VsDIw+RElOAdv
 9UzR+T4wf3eXCMi41kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:07=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> mvsdio_probe() ignores the return value of clk_prepare_enable() and keeps
> programming the controller, including reading the clock rate and touching
> the registers, with the clock possibly off.
>
> Return the error.  The cleanup label and the remove callback already
> disable the clock, so no extra unwinding is needed before this point.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mvsdio.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/mvsdio.c b/drivers/mmc/host/mvsdio.c
> index 7d86426c60..6870b7708d 100644
> --- a/drivers/mmc/host/mvsdio.c
> +++ b/drivers/mmc/host/mvsdio.c
> @@ -725,7 +725,9 @@ static int mvsd_probe(struct platform_device *pdev)
>         if (IS_ERR(host->clk))
>                 return dev_err_probe(&pdev->dev, -EINVAL, "no clock assoc=
iated\n");
>
> -       clk_prepare_enable(host->clk);
> +       ret =3D clk_prepare_enable(host->clk);
> +       if (ret)
> +               return ret;
>
>         mmc->ops =3D &mvsd_ops;
>
> --
> 2.24.4
>
>
>
