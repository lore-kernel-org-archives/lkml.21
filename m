Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114844;
	b=wSwziwWqe3k0dQGf/rKBM7EhT5N0K+1IsB9osThdEWljREM2MTeb3hJBdNmyuFLwrDb3
	 Ow4khBWKpjFk7widm2MSI06rZvA/ecSM7KBe7J4iqpfWMDj4e9op5aa+qCRmLmN+Pu8IS
	 BAvQwZ1x6TZsGOIuYcZntkkAOWRmDDauFitKcOr4IQUJ9hj+M5J3cR6yjDIOHm4A9Mg8O
	 k4p1Za7AXvPxDhYKwMoSPXV0iRPPNjtqjCx+Rf1M1ZgYmkYC4J1gLE3lCIdJcq/mcUc06
	 O60k39TxRSsO92i6Ipd8If38hARiLjkfVUvmB0Sv4prKz+2qQIty/QZvJwzGtD6z77A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
	b=4VGvd7TwbvB91P5CshxWF4N4HQA/Dwl7TRXyl6IsX+Zj+hEqDmlx7ymywFZsvRLAoVbl
	 jLLRFtMnlkpJoCWC8dJE5YL8NS41H5giagw1IgWfLGmAKgB/yRGMsrmlTZmXFhGrlnla+
	 gO40G0HgVgme57MPUHn1jh6m59ySpGT+WB7caUSDWcNj2ykTSIjOdhtCXlZZ88BgP7Jsc
	 CdZ+q4nSqWBN9xzGmmMBDJpLN1bVO22ZS32e1Pcub8T+fmBeonqfC76q98ABMsxfBJs2x
	 BfxP5Sarqn4xKRptQIYz6VJ8NTCUmAJoJ/OHdTfdQizC/eEOqQKDp9qJkkMWFRcB/LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VLWUHpb/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB8F606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB8F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLWUHpb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KU26ek4o
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17vEJL2694219
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=; b=VLWUHpb/+EboJH/K
	ymTOSmEoeOtCAQYIGzz4ZoyRHpjHTX0f0ShfN9QhZeq25cOFJyfFvEa8cn9SBey8
	QlxmKt/VLLqGywHLtnSfmhtXwqxjxt0r/1isEH6xwMua0/D4Caxa1jUCLRiLrhHp
	hvgUzJPituXiQUdgo1DaanJE29UMiQbblN+U5waGJnZjDSFTX/i2pOtSaiMYsVM3
	J7RbGaMcaqEPgttGfJZGih+6071l8zN6LsH/Edf0nNU6VVX/YH51EAIa8+gMdCYU
	B53NeV3aJXBbaP+/0Aqx1864mUUGnJgr3OOjMAIjwadmel8OBwzM1TZOFE83Hmg0
	up3HRg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1g6jr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:47:22 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10247268a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:47:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114841; cv=none;
        d=google.com; s=arc-20260327;
        b=Tr0mwznn0tG2A0fIgmYxsqeMxq/clPKhKkLMdDN1QK83X42E3KOOGiu1hAEOAL5diu
         ERioV7sF/Sv1WxGXqq0cFG8feZ/ZXGE+EG9/9LxSBV3bCOAsDp/vYkiD/Vjfn2N9vGRd
         n/VNJgYDqBR+SIm+MgG9VVmE5b7PIc5uNSbL7sgJCEXCHb3wJ+Q0usYxcjJSXKSd48KL
         Cc/U2DkxQpKCM4ohadQNbMl7ckPO1UdLE7AeR2U5qffy4ACHJ6uz4uwb+5Rm943M8mLR
         mDYc7C4hKyhqk6Bfso2oXJXhZKPITmXfoFPzBXqXoDW6mCzEFTUMk2+tUasuRCsX2euI
         U+yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        fh=cN5yJYHjnCpGJBZVL2fztYLbv3kU/P2aqeoc4nNdPD0=;
        b=jMDxa/IJC7MAcC1OwVECKUFs/s7T1FIieT+k/QEaBemDlPIuyrfC56cE7Rl3UOQ5I8
         H1fd+zCNjs43PLU2vB+n5EPO8tDc9RKwTuk9PiIM/DgPg56CEbHHCFSCrbK0dqyQbcPh
         guCjskKpThbWaK6qY69choFsM173a1++uRLWbEqMBrsmApMoTXtt7pE8JUcTLI8BnSnj
         CybqIMPkLxb8JDe4CWL9rhRuHHyZNa70HY2XP1goY3BabCVKaFartrkLf2kRQrlgjZUF
         VopjT/mw7lDIOukr7aJ4GTNd5ypsNRUXdmn/ogbcVLfj9qRqeh/qap+I2PyYVFXr+Wo9
         QK8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114841; x=1796719641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=KU26ek4oN7gom0Kvh0dyo8AjIpcjaL2tey4ueVs2sfpMiuwvnYRnNMbo3g3YClcYq4
         iA+EAnfzI3tfqlKfkCB6rgIVdtrTXl4n9mAKhV7CBQglZXAeRICVLBp+3Z/sa9pVd4Jn
         Spq7Y8ifhkbR2CGMxnADD8OiF0IUAiLyQYxDWbEfwRFS9dQL06Tla/KxhbdkjRAov8kp
         jX6MY7up+BItYR2sUSg+Fyob1Em5cG80UKEhcDSW7LGJSnn8ckmGQCBO9HxLLcwwsZYe
         IsARw/6C6H3bP/sZqqBHxJpT3ILabVRw9S2J7nUxy8xuOLj+Zlm74mBvNdfqF9EhreUV
         gpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114841; x=1796719641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZkqIGQGDpFj9bdZQfueU0tnhQNCXG/7nj8WorUArhI=;
        b=LYJ6fzGz0Vf9gjZABdJG0J27MGkm0ul3ynqEuWKQeirczEJBwWJ2tkX4nY2/Pfc/dQ
         wafXII+667vLgBw66SF88dg7QUW/mU7Th7fcOv6MmNFuj2bA36FpNlCs6UXJ+wSROeGF
         Z99DWt9b1zwIJqc/l5sDNLwdkInxJjDhNf15Uyo2yX+bk3VhlMJ/psjaAQYhi41j+NDr
         bupP3tAUgnW+XG/U39hwF0R9mXWbx8vOdR+4am9SgxOVb7uQns319E4ax1M+Iy3UI78k
         tOI1dh0Q1jbGPsZl3GlCUvaUJWV5VXJIGbuBVO+pkmeo2hx66DIRFbabpmmianbUOI81
         5lVQ==
X-Forwarded-Encrypted: i=1; AL+hErEb3EMIycH4XnucNaYPMyjNk7Xlpw2HHaAkAmgLCbIX3622DD5AH0CfGs093j7uSIzMCvISTRnv1pntaN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xu9lg+JII9M8vVCWSrQGCvK5+3CHLJpx+rlPe3sMMQsy3+dkH
	exWgwb1NmXGzNVyLV1qqdJt6u0lHLvEb41OwciSysEcKEglHAevTqHGPEsPuWhgeSOz0G1sU/Ob
	78lTp02mEEvuOXVBdYLX40rrXWTJmSADM5fjlHDO4Ebz4HrKwdQ9B54GooENi7+P7sMLbWPoVFh
	hyL5SpWCN+/HtOqq+UPN5QlnYSKnCxDkMM/+OvRYcnfihzgnB9AA==
X-Gm-Gg: AZFdTZflIkDoRU31keQAimwswRD7kWRQpKBdoCvEFeOv1q0cI4q/C24DOom4huRctG+
	QK/o7i2KCmaSeKP6aTmUhMY8x8wW0SnB/fhKD7jG/QJqf+XSAZHNYOnFA0aO5zijq1X74vZQumF
	3RqvpJI/x5oiwasovTwmwbXnP7of3UMIk5yBR5lrW8J2tfQZ/zo/wVh8Zq3A==
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b532db0508mr15972043a91.53.1796114841205;
        Tue, 01 Dec 2026 00:47:21 -0800 (PST)
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b532db0508mr15972027a91.53.1796114840752; Tue, 01 Dec 2026
 00:47:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201083948.2283803-1-arthur@aheymans.xyz> <20261201083948.2283803-10-arthur@aheymans.xyz>
In-Reply-To: <20261201083948.2283803-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:47:08 +0100
X-Gm-Features: Aa3M54rK2EPQRM_-WeImJGfxAs7tfiTDKZ996r4MwNv8_cexFJNF9d5-rrhsqmU
Message-ID: <CAPx+jO_-X2mnoRPt+P3K-D8R4FC4YA6gNYhPskeufyPx21uVbQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v2 09/12] wifi: cw1200: copy platform data
 into per-device storage
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: iVoKmvBVJjB-6CmKYZ_a-dvHBew6Hodx
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e899a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=SKfbRWuiv0t8nhlYpjQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX6wkM2Lk7ksb3
 GqypMndcn4XSYxJFmAQ6n4XjFllcn6aHGDeC+lm2RDzwpMRLoB67Gw5WixCae05xUvmuMKkj5zP
 ZrBx7k03QLfz4SMa08Yj+mOVE3vrrGI=
X-Proofpoint-GUID: iVoKmvBVJjB-6CmKYZ_a-dvHBew6Hodx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxhhlFOPA35KD
 55EbMKZC0dIEcOT23oDOOMQfZnAF5IsNRHb4BZpisTejordU6ooe37bDHiZtSAMGHKpDgbW4p7y
 QAdXKh+61YjTpANX8Vd4udhwcDBZKHdguzhPb+H4ufvtiYMtveTO5nEuqqK1zjhTrqOvi7kwTbL
 9q+D3slw4rfX9pz8DPR9VmKY+fFfaNOYkL/pMVXJRGDRr8pXkrVHiSFmvB+Ji75aBUPdRUPrM7T
 /9uHfXMneUGZ3QrhyGDrF3iVICYqFzBCXkSygGeLaDNmGxgR97nM1nHBVFvCC4FNnHTbj3sJ03L
 4AcwpRzkczJwf05QMyTxa1PUTDkfQWE0ExO4NzAZmWKnpEwQuNkfi6XRxQjfx3E0g8YgUVoXa1u
 B9K6quBLH0oUlt9Se24BnTGNNRUM8COuesq6ovW1yWitqUJXjyAG6BQveXWdl2mbIJUHvYSKgmz
 okg8Yey7fFfodMjv+Ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 9:40=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> Instead of pointing self->pdata directly at global_plat_data, copy it
> into per-device storage in struct hwbus_priv so probe can override
> device-specific parameters without mutating global state.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/net/wireless/st/cw1200/cw1200_sdio.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/w=
ireless/st/cw1200/cw1200_sdio.c
> index 4f4bd668ebd2..2f25cf0028eb 100644
> --- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> +++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
> @@ -50,6 +50,7 @@ struct hwbus_priv {
>         struct sdio_func        *func;
>         struct cw1200_common    *core;
>         const struct cw1200_platform_data_sdio *pdata;
> +       struct cw1200_platform_data_sdio pdata_storage;
>  };
>
>  static const struct sdio_device_id cw1200_sdio_ids[] =3D {
> @@ -324,7 +325,8 @@ static int cw1200_sdio_probe(struct sdio_func *func,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
>         self->func =3D func;
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> --
> 2.56.0
>
