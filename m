Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120367;
	b=lRK/B1B8FhbcB4xHs8uOqxI61zQMiRhdX72ClbIaLIubqcCtvrZcwWxO0nrK8n/33rdJ
	 c1Qy2YBKAev8Nz6zJmhcFde6aj3DKOM+Gcg8Lv1cdQOX2UE/8S89wFpvOhat5vMN5k5/Z
	 3PUOW0wJDSBrVmNnUpLOU7xAEw6g5xNqklfUGNkyRHqPJU7shk53MZeZVCVOBFUDSeZqp
	 XAok7B1kWixGFZ2e/MbozsKVZXaWIN5Sf2hpLsGyH5BVWdv8msDnwnALSqRV4XHoJY68+
	 IVnv+hHTfz1LIpLGnwb5mM2gFmwGcDgooHaFEuTQZZTjnEQe3Vgeo2Bt2OmzUYWV/bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
	b=cZ4jsryv/dYi1tvKT9gR9XOLCqffy0+ZTvkfk9HQSzL1gf65FPgMQAmVxY/El9xarSDh
	 rLhWNH6oW2P0JoTUyJyvppZB5e1jZEpOaF5pOevzpmHZpRVgO3jU1BRuyUbVxR6Xq37Ng
	 2gjX45VCID9at2QCLXKvRP3oWDzYZ2tq9JYPTNbyGITcInq5ZjAErGTiWuAJ/wey3/uUg
	 9LCF8X1MMCY+za47+Tt6TNMwnbz5gXUtm2p5kexJxRLdQ2YUDIArQ9xqTBtM/AnwIA5kf
	 e+wRCjG5taC4MCPuMcd28FFHzztgH40owWD0j5smlSMFMVrKF4JIeGZLuBNT8a8sNeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2dVxHk1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBqQTL5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB0D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S2dVxHk1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VBqQTL5R
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mhW1469114
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=; b=S2dVxHk1LDTYBp0G
	y/QKvor0Bkdyk+BNRIu7Z9xZ34pOEzjN7L1xReq7EtqB7oMqq78L18821NElvTcU
	yDeGCUI27Zwnz49f0Eu2Gf0kp3GaYQuPxmQNPkDocaq1OQd0mZufmm2ApQ6FWlMx
	veiscdXYNflFE+Uh9LftQiorxpqJ2t+ZXDKw/BNOgyEFPK+gjYRiYl1FM1hDenOV
	dCk+EO+MdoIgFiaz83WGFUv0NFXwdCBP5vgRjoOwKv6WH7ofCcrXjyyClffuutCE
	M4BWX/PnDiNT06jwV/G4GaxP/cCFWHs8RrMamRRHmK870mYxBwH6mxYbzvn1iMvv
	XdqnDw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20vgc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:19:26 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde9044a96aso7772496a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:19:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796120365; cv=none;
        d=google.com; s=arc-20260327;
        b=XTn4GbXFcOotT3I+qMpK65CO+PKFq4/mgmdgNTz/afPptOj9E7hgwMKx/PST0RGVo2
         R6EtPGmKCujQ79fKlceeJ8fLjQrFlgqT89zTM48xrsyouHNxNTcPQdgi5g9KZPKRkdhz
         DjbOluspPtEtFnUvBGDz7oLYaSoTy2cXNskIJDKcOdRpgzMzNHPtrIZbK33yEIrpAgmn
         4/4DZxI9OgtpAo1mPj8fGc1h9gFc4huWMDIg1O+NWEU/3GzyD2/OlY2efDyO7zTFNr5W
         CU2IoDgeHJxjVRrBK94pamIEMV3UBs4pzPtqdXFLdS2LhpvBrEpD5GRzHatfGMMWaMD0
         CciA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        fh=fKn6hpYAs+wIUC2qMyC6TEJEcd1DvfzFlS1auM96bZM=;
        b=ESSx82Ka+TAvPk1j4SwruBMOnidepfgbvylxTtHO8SXAoyHy5o5BD1Qq8DcIfdUygO
         itVWK+aWD5zn210tpIUUbzkDqe9ww69uviM+K0lFF7ZBXIooQ338CQFc6eDipzPpua2q
         SjoBmBIB6AdvV+uTnC/EnivaVvVAMCgnNUnN91eQ2o5ubgq9CAIPi8EzQeGZ7ZadMlu1
         TTzhLdjmT//GkNigIc271yi+0Epx0h5rHPMPqwvkJAtPgMK1PiINI1qai/Nw6GXWtCdJ
         jKUMPmbG0wjQSMyceEsriMUh+2Ojhr4AZzHdoZTmbW3tgVW8s/lMKg4b2c+kjkr8IPVf
         7J9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120365; x=1796725165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        b=VBqQTL5Rz/0FscH0p+laOuUDJa86SIa3DDCExA28y1Zfw5BfY+5R9kRteMYW0/nQmr
         IrxR8WF8RazlblpuSznNHlMFh8RAJTwrkUhhuEVUF83EmAfJMlwYqU5Y541d6q6d4awh
         c1gTEXMV3zYqjxGvYl6D7qPEq5vMNPiWzhsu7I9QF+aVE2SXA85Sxm5pDCngnI994tEA
         r9+9SWeZJhExdK2XqqAaoSvaCOyC9jDfiZ5Tba1KzsWCBsQGumrkvIBU4SUhACpKYqRR
         mN0RZgWKrhnPnLfPn0zKhgFRigMPfOBa0d1kbrqk7pSu604CreMJ3f/8E0c3Lghsfng9
         Xk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120365; x=1796725165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=je8rqCJuEZkYVJBKcLZfstN6li1e3fb8nRnUHMYp+ww=;
        b=jO9C6YgLJ68GxAj57rRQuf3XDUf0qRfreW8wiJZb4UO5YctGMEc3Gk1YjfiDKkuMGj
         +axk3mck+QwpHbitOKHaiyPRNmd4gBAuzzNJ7oVKgFp3VE2Vou01zuHlV7xFMfcYN6wD
         dEfNF5HPc021UL2FIUNfMJipZjFvatPxHMRYuz/YmSduhWtbZLxk8YQzCANvUL6GSF8K
         XmSduE0E6aYX+MECRsRPUDl6GNoOS2I/b+zOsHa80yzV0VZ4E9NLqRxQydUQTHCG3yJU
         SSFWEIxTW/fibvfpBF1lZvC5BJOpa3Nv1H4+vWPbVbtlXjQSWomfryU3BVeLcOkXOUUP
         s1wA==
X-Forwarded-Encrypted: i=1; AL+hErF9Tx0a7KD8CbLOYDqMka0O6QMfYJ82DAftuyscgiwrJRetZrzFoEobh4TAAIDXHIuuWPfXJDKCY+2/H48=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kV0Y1es/jiSSPOcDXxdm/0gKoKWrWRCeGwfUziFxCam/r0R51
	wQ0VCHkeV8GG8rKIMd+TFCXt37PPFAoCqkOPW/4e6NlRGkgJCmwUY/bXGO0hsrp+mly53xgLRpz
	5svSHtWI4WNZboj7IYENj9bK8EQq9ci05d7Hw/CnSxV323QxcBPyc3CRnAQ4yISpXlc/sfe+z/b
	pUsIHOq1HRm4lDid2JJObKxQVKwg6UjzMNdS/etsfJ3Q==
X-Gm-Gg: AZFdTZduDUCSOYSPthyAmELtn0jKOaXxJB87i+c8fN1QfMY4OLqbuh0UKanaf59cY/4
	h2/DY9QYF0wVkO8b5TNf23okR7QWFbeJJ5qCIUM8X4TVOwe+jpGTCRt8g+ZdKR1V6tWroDDMQ4Z
	nqhe/+aApoe+OhBZw8nH4oUqsx0ScAUNquZL/kza8JGPW7pfpgmBlbediuRw==
X-Received: by 2002:a05:6a20:6a05:b0:3f9:6c37:4b47 with SMTP id adf61e73a8af0-4014db57b07mr42166616637.60.1796120365214;
        Tue, 01 Dec 2026 02:19:25 -0800 (PST)
X-Received: by 2002:a05:6a20:6a05:b0:3f9:6c37:4b47 with SMTP id
 adf61e73a8af0-4014db57b07mr42166598637.60.1796120364763; Tue, 01 Dec 2026
 02:19:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <awg6ABOt_8dO_WHU@sirena.org.uk> <f1e66350-b2dd-4b6e-9133-5f397086a56c@sirena.org.uk>
In-Reply-To: <f1e66350-b2dd-4b6e-9133-5f397086a56c@sirena.org.uk>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:19:13 +0100
X-Gm-Features: Aa3M54q7cqZXC048Vm9PZ8Sd23JVZG6UF038Zm6_g53ZbumyLiCbHKdzvJOSpBU
Message-ID: <CAPx+jO92Z3dyyPjAEZUg2Je+shOb2He+xg_THfnt_KmVW5+6og@mail.gmail.com>
Subject: Re: Missing signoff in the pmdomain tree
To: Mark Brown <broonie@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org,
        linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e9f2e cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=5zC2H1VBSPvWF8QtQdIA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: _gLPDAQdV1nx0cWwosNOdO2QAzfueEJ-
X-Proofpoint-ORIG-GUID: _gLPDAQdV1nx0cWwosNOdO2QAzfueEJ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX+MjXR9Mz7THt
 JyRWDaE+QySL2CUpmEfL3RqGXKC7ZP4MAYY0FlOAc/wMDBl+8BITzEo+vSUReB6S268D5Zof89D
 U3TZiUOSs2G9JodCNXmpcE2of4kb53A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7TeeHc/yfDT8
 xi4arSBt9Om4mNvRcnFnYsf8H+UmpPtwUUywBrrMHbb4Szkubhl8ZBs/PZi3ZilH3+MVtHh7Bef
 QiEz7KiTBPNmGqhewCq/6ABbu7zIdrmxGvLLwrEbwU0MGc/AdzbzxBrn5E0BOav9Pl9twmJqlv+
 zIg0aPdcTe5SZVzw6eMbpKw4oXfVo04fNA4WZpehH+jczoO7XekhSTpvfLVmQ13FUb9uXSnAgGI
 ZR9BpemvN7Q7eAllQ2qmPTAaOAdhVBhHEryanOoICQvCDBPJYHiT0EmhCl4f4erPbC6J9CwBt95
 wAQwp2VFAn8JvSr2WDeHX1zcyOAU48BRh9FafVWPqO3DPI8S6JgPo7tgx3fIYEgVkREbszXgC8A
 7rQ8Pxs0mqCJA5EmC8kHJC+6b1G2eFcDR15KrzHiJu88Hk/uuNqYIZIE46pF4WIFixgS+7VWHpZ
 7uNLOtO49nsBctisbuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On Mon, Nov 30, 2026 at 8:44=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> On Thu, Nov 26, 2026 at 01:54:08PM +0000, Mark Brown wrote:
> > Commits
> >
> >   070c5d79917e5 ("pmdomain: core: Remove unused generic_pm_domain_data.=
data")
> >   050f9c1b2717f ("pmdomain: ti: omap_prm: Remove dummy generic_pm_domai=
n_data handling")
> >   38bf1aeea3bbb ("pmdomain: ti: omap_prm: Use pm_clk_no_clocks()")
> >
> > are missing a Signed-off-by from their committers
>
> This issue is still present today.

Thanks for the ping!

I will rebase my branch on Monday on top of v7.4-rc6 to fix it.

Kind regards
Uffe
