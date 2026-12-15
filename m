Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797334499;
	b=itXPRlQHhph7DjIqKHcRUrStKieo/B12KYItwPp8x3zPeuk7n1G5GfGVKlnpx8gxqo2w
	 vbk3ghiCdSFJXPgnJvULE0VjeZ5xQSeAYx1cBkolPnUHZVQZsjy2qyllGYHDUYtPbqWBN
	 8nRFtat2cMCPB4dl8ejMHiSS4UgrovX94nexemGjBGuvPAVcTOaVJmebhWIUclXcsJtIJ
	 KG1JiXN3QiudfYAJ57Of+5/VySxAovCDxXr2igG5XhsEyhc64Nl6vAGcQWa6+Vf6G10gR
	 GhtA3H03OaceIsBdwXo+2spjW53ribp0gqLD2NzNqLtGVenlniHHDemtYbXH0pFIbJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334499;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
	b=c3DxX7HnimaMIOYnlM9DL2aePg6IOhQ3J774z4i0mL4h8AH5byOtFGfAbZVkdcuqn17S
	 su6iskRhgy0CUlph3v73B0TMmyo2bb3N0RNjVLNLU7Fk/zxwpFdjAto4aYIPNH20ImLcS
	 3UwJZinh5MNrCRKLqeeA9J+4PBjm+L8gDCJEUXjfJ/j14fEVhqxPPSk3W8LQbdaGG2Hhw
	 UuHgqsbue0aTUmyTIGIUsrrDzPDB1N9QTDiZE2Zvud/uIpC7/dYj2mEfRU72uHGFDs0jn
	 tCQenNXuVZTe0vFZBG+WbNzC+xKnbzeLt4AviVk74L0eo6itDpxswhNZVcfGZYNOTwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oClaohA1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw0SUjgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB28A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB28A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oClaohA1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw0SUjgf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8tUD33215759
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:34:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=; b=oClaohA1+vM2jgxF
	keoPB2PdXyuF8YnMQVK0Dp5rall9m3Ir0NLqpfNs1ke6s8TW7ZYL0obmSHttBHKW
	sxu/Ss8QM4qlxOMwzgUcCkE9nJmWyHFjTa107AcFuBLOnho2kl1OSXqoUs56W1T4
	60i+Ilt/QVPBkeikf1PxvS8WYr/b8cwyIU+Ge/CL2j9+wYrLgS+OoXxjiEGibx4d
	N0xoYxMlZkECrX/CKTZXejcbjHaoVAW4gumLvd6E4iPggcplXP0ETpPXBelHrceD
	yPVOlCMXJ2Go5DraC0vifYoIJlb2yrksuIJv7DOf1BVvX7QnAfZ8cfMpsBMeHYCg
	JedLQg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu2pk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:34:58 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b2fb1f981fso9857377b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:34:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334497; cv=none;
        d=google.com; s=arc-20260327;
        b=qg4GzcPGyC4IUUeE4u6HycUtCHUyD76eR3AwPNKZPq59gsVT34kh8e6CWVGoxte+3k
         PTQOShMaut86rHR/xBpe5HLUUlf7n1NiwG4FqAGj4rS9m8qGz95mfJyoYfOFybVW+7op
         If0AtmnlT342CzYoddYiVb8z1+Gna4qd2BUj8xZyf/0+MOzyxbNCvq18H7ByuUcq23Ey
         Ro/pymj7JNCurGDqHog+ZupJzSmUfC2EMCnowABplSCKmlYnNwjzyAIRJB6kP4gyy+X5
         18yl5RC9AizmHV9LMNnHmdr8zyw99qyUu+1v6OLIQ3O+Mfn6+dRVlp0NNKOPq7CvY/rW
         L4EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        fh=SXPvIlrYK2E/SiWYEEuagjJwLC80ix0ucjwM/oBHC4g=;
        b=MPs0KKsFqERcvJ8p6Rgxd15EuBLNfK+C4BE3pBjz9MouL+ZlpNO8Qcfblxu73LzD0i
         xQcxTM3/bd0GYFauVhwUqIRYFLfn0EmsLDuJ8W+KZMRctE3CA+ggYnnCih5sL765Kl6B
         KQwhk1tpT91OUE0VMumg6TcIK5ggT/1C3EBdBQ/fDsAdh1EKlkANIHtrWS/u4ieKSFhs
         H06YnCkEEHvNb8f5+hDUBL/SRMcmXWqOVZyf5Yi7cdJvS7OtOq+QJ2TBhWQ2Psg6MhI9
         ChEDhARXReQvEDv8onPXRHwqTFT9JS8FuanhOuz/yo6jgr8dq+tb2XVqcGDQIXW1DHT5
         XCtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334497; x=1797939297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        b=Lw0SUjgfSCsPMTdQpxT4miNJs2Vf0jfwJU8uOEWefqN7mJJXneAG4snHPJaFVug0mH
         ZPCC0J+r/nNEPGFhsdT98XhjLpibvTuDeVS0NzH/PvJQ+rewoR1YE9sML+X6XypN6AP+
         anXvyvvi7Je85fGbNK8Ru3iwJY7bYY6znvHVvBi8oLm++R2Mu9atyIknqluuHmgyagUn
         Yq/vi41w56Ryj3SrYJLsRops+LSA/iUVi59oI2n/rM8yPll0LeLUXEwb3L8ynaAhpm9u
         lg6ahZnNASQ3OuZmVhnB6QfG8YCG2jfeqFl22w6bcmwo3NhAlpLpkpjAnuPp23gH2Fi/
         +e6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334497; x=1797939297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6TKyIGzFvMtKCGQj0/rntIJzEyG2kIQK1YotormH4A=;
        b=gRzPjDooGWkKZb+fUNBgPS9vk2W7CJbUOmoUper7Oznk2HUNcxx4ghGMMtIY9wFv19
         gh4afRMrnya4EMtqxN8B24f6qbVjsPBoShNITqEHNG4ol6hzdF/lzDqAaJdcMsDjVkd/
         u0sR8YV02rdXif8egFfn49H2FNKAhpTCI8K6cpAAKdAy46MmVVXEHHrdYrfl6MHJVrbt
         J1+7h0EpEYxnBW2LiompdpcN7tdRN/lDhprDesnXIZU+LkzqVKRT5+j/tlsiQOEq/LUn
         TstLiriz1Xssu3MDCRcQ96hWgqW7dNOqUM6FHcaeLF9yfsdkfpFA4PH7D/ddF4HLm6vp
         YhRQ==
X-Forwarded-Encrypted: i=1; AL+hErFg2Y1Cd6kcLDur+A8PEIKnSCMTsaq1Yl9LwOio2/n1wVE1nOxX2wezWfoV4S2UwgACdEHgPtp1BQfvKNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbWwAa/RU4vsn3dgQSHseUp7MyyREC4dyEApsxYnNxeHpZ+5nu
	xbqYy6IoJ4PoK84ROcGOSIu9AZZ+E7zQ8IsELKs+3UuMZO9sVWeJF8cny1Fm9i0AtIyrXVpk5h6
	KbHiBMLCC/OswsTUEiVwshhKy6Tqczol8EZA8LW+SVzHK1TH70YCvlKQ7NvEvW+TB2URcXkua9b
	cBwMz2lwuTkbsqVTnlkqTsrondGz22AdIqy1oHTXGwe4VDUu6BocvV
X-Gm-Gg: AZFdTZe9h4MnyitYfSBycfKceKl8AtXQM9qlnTZ/uXgzWXm/k4cuI7y9cMcehhqWfRX
	Mx5VXiv3Ov75ASZXCBCKsSrOATxvrWS5BLppCZPP8IN9pFdGOTamQRn3RyQ9mA2TPqUVCwb0Wof
	q4cvvVTH6qQUE/CuejwJQ1HgFC/5FBWjVyBEaJALOAWETU3cNOmaepUNio1ITwUEgExZn5
X-Received: by 2002:a05:690c:c512:b0:873:5c0f:27c with SMTP id 00721157ae682-8b777535ce8mr45326747b3.38.1797334497052;
        Tue, 15 Dec 2026 03:34:57 -0800 (PST)
X-Received: by 2002:a05:690c:c512:b0:873:5c0f:27c with SMTP id
 00721157ae682-8b777535ce8mr45326577b3.38.1797334496323; Tue, 15 Dec 2026
 03:34:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
 <20261214-safety_fix-v4-2-46e0555123c9@oss.qualcomm.com> <sashiko-outbox-270022@kernel.org>
In-Reply-To: <sashiko-outbox-270022@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:34:44 +0800
X-Gm-Features: Aa3M54r0VS5mU3E4uHZCXM0mG4HZGX7FWQbjlyiGWhGG0XRUUDzzcELi0xy1o2A
Message-ID: <CAPTcHHRKthcBpa3jUSiB4rzUNgu2T5fMjyMd=O6BYLJwndw7Rw@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX5C7EnA504LVm
 zQnZEiPBREK0orrUptjK/7Vq0N/jKuYcI+qzQ4y/zkQqMHW8WwXX2Z/caGPzCjATfGzU/8f/JOH
 dldm5s/RmN0v+G2FhblImd+ysQh1prI=
X-Proofpoint-ORIG-GUID: 9oEL9t2V2HGxt1hrzD_gCqnp4Xh8YibY
X-Proofpoint-GUID: 9oEL9t2V2HGxt1hrzD_gCqnp4Xh8YibY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfXxUYRXqOpvEzC
 lSQIWm6Y4dt402ALHSoW3AawfPDe2MmgkF6Twn3cwNclwNsDpZSlaITTn+kfv49muQgrCkYqygq
 68S+VUKX/Bx7hdCz/5x6iHi9lip7Lu7UKf9rcQ74tIFLR9kfF4X2YgxWNj1VPbDzwUc1bXIAMU+
 jsCltYeZI25UOh7UvebxC+DhywYYjX/lVg3gf50W8HfiUrrmz7II8YTGOlW/ik1B87jlec1AFy3
 OmJMC3PUCI9uiB3va9OXcKMNe2Vcocr5TA6FTKIcgLQ9HKCch5CVJp4Pu+77IL2wDD7Ze8rB1UG
 IQaHCL1eUf5/6iaJiJriDoYDNlrzTXbJHdUqE3cIUb2iP/Aykb2rdK5q9we6RHmIcCHw/2JB9ay
 127LqMgwgpfSx9iZZA3CiGXT3bR24CvRBx9l1mgQKOZ7n3LKgRKmEObVmV7raH11VaDTnxhiwjb
 uOdsBl0z5jbi8HILaxA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2125e2 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=umtsTKy_9RqrvnhtzXAA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045

sashiko-reviews@lists.linux.dev, linux-rt-devel@lists.linux.dev,
linux-kernel@vger.kernel.org

On Tue, Dec 15, 2026 at 1:42=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: XDP reopen leaves safety IRQs armed and races
>   with link-up
> - [Medium] net: stmmac: NULL safety_cfg skips drain and XGMAC gating is
>   inconsistent
> - [Medium] net: stmmac: safety_lock adds per-IRQ overhead and false
>   sharing with state
> - [Low] net: stmmac: missing RXF AMS/UES entries in
>   dwxgmac3_mtl_errors[]
> --
>
> commit 38e1b9f8e39567868082f15974896227c8e33315
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit disables and drains MAC safety interrupts during
> stmmac_hw_setup() before IRQ registration, toggles safety features on
> link up and link down, and adds safety_lock to serialize safety register
> accesses with the interrupt handler.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index d5bcbd6dfadf0..0c363fff4f0ab 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
>
> [ ... ]
>
> > @@ -713,7 +715,7 @@ static const struct dwxgmac3_error_desc dwxgmac3_mt=
l_errors[32]=3D {
> >       { true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
> >       { true, "RPUES", "MTL RX Parser Memory Error" },
> >       { false, "UNKNOWN", "Unknown Error" }, /* 15 */
> > -     { false, "UNKNOWN", "Unknown Error" }, /* 16 */
> > +     { true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 16 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 17 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 18 */
> >       { false, "UNKNOWN", "Unknown Error" }, /* 19 */
>
> [Severity: Low]
> Should bits 17 and 18 also be populated for MAC RXF address-mismatch
> and uncorrectable errors (RXFAMS and RXFUES)?  Every other MTL memory
> in dwxgmac3_mtl_errors[] defines the full 3-bit CES/AMS/UES triplet,
> and leaving bits 17 and 18 as invalid UNKNOWN entries causes
> dwxgmac3_handle_mtl_err() to log "UNKNOWN: Unknown Error" and omits
> them from ethtool -S.
>
Yes, agree, all of those RXF errors should be updated in
dwxgmac3_mtl_errors as RXFE (MAC RXF Memory ECC Checker Disable, bit
16 in MTL_ECC_CONTROL register) now is enabled.
But RXFCES is not bit16 in fact, and bits 17 and 18 also not MAC RXF
address-mismatch. The correct error-bit mapping is:
bit 16: SCES - MTL SGF GCL memory Correctable Error Status
bit17: SAMS-MTL SGF GCL memory Address Mismatch Status
bit18: SUES - MTL SGF GCL memory Uncorrectable Error Status
bit20: RXFCES - MAC RXF Memory Correctable Error Status
bit 21: RXFAMS - MAC RXF Memory Address Mismatch Status
bit22: RXFUES - MAC RXF Memory Uncorrectable Error Status

Need to update all of these errors to dwxgmac3_mtl_errors[].

> [ ... ]
>
> > @@ -841,26 +843,107 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg,
> >                           unsigned int csr_clk_mhz)
> >  {
>
> [ ... ]
>
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +             writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTRO=
L_MRXED |
> > +                    XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTR=
OL_MRXPED |
> > +                    XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTRO=
L_HDMAED |
> > +                    XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_EC=
C_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
>
> [ ... ]
>
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->mrxfee && !safety_cfg->tsoee &&
> > +                 !safety_cfg->mrxpee && !safety_cfg->mestee &&
> > +                 !safety_cfg->mrxee && !safety_cfg->mtxee &&
> > +                 !safety_cfg->prtyen && !safety_cfg->tmouten &&
> > +                 !safety_cfg->edpp && !safety_cfg->epsi)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
> >
> > -     /* 2. Enable MTL Safety Interrupts */
> > +     /* 3. Enable ECC control based on safety_cfg */
> > +     value =3D XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRX=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXP=
ED |
> > +             XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_RXFED=
;
>
> [ ... ]
>
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> >       value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [ ... ]
>
> > @@ -869,10 +952,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr,=
 unsigned int asp,
> >       if (asp =3D=3D 0x4)
> >               return 0;
> >
> > -     /* 4. Enable Parity and Timeout for FSM */
> > +     /* 6. Enable Parity and Timeout for FSM */
> >       value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > -     value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > -     value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> > +     if (safety_cfg->prtyen)
> > +             value |=3D XGMAC_PRTYEN; /* FSM Parity Feature */
> > +     if (safety_cfg->tmouten)
> > +             value |=3D XGMAC_TMOUTEN; /* FSM Timeout Feature */
> >       writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
>
> [Severity: Medium]
> Should the status-register drain also run when safety_cfg is NULL?
> All in-tree XGMAC platforms and DT-based DWMAC5 platforms leave
> priv->plat->safety_feat_cfg as NULL, so stmmac_mac_link_up() skips
> draining stale status registers before enabling safety interrupts in
> both dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config().
> Any fault latched during MAC or clock setup will then immediately fire
> a safety interrupt and trigger stmmac_global_err() on link up.
>
I think no, the drain happened in disable path already, no safety
interrupt can be accumulated in status register before enable.

> There are also a few gating inconsistencies in
> dwxgmac3_safety_feat_config() for non-NULL partial configs:
>
> - The enable path overwrites XGMAC_MTL_ECC_CONTROL without
>   XGMAC_MTL_ECC_CONTROL_HDMAED and unconditionally sets XGMAC_DCEIE in
>   XGMAC_DMA_ECC_INT_ENABLE, enabling HDMA and descriptor-cache ECC on
>   any non-zero safety_cfg.
XGMAC_MTL_ECC_CONTROL_HDMAED should be added to the guard, but
XGMAC_DCEIE unconditionally set is a pre-existing design, will keep it
unchanged in the patch.

> - XGMAC_MAC_FSM_ACT_TIMER is programmed whenever csr_clk_mhz is
>   non-zero without checking safety_cfg->tmouten, unlike
>   dwmac5_safety_feat_config().
Yes, this need to be fixed, this is a fix for a recent commit:
ed3135d0881a ("net: stmmac: program the FSM timeout timer")

> - The all-zero guard checks !safety_cfg->epsi even though epsi is
>   unused in this function, so a config with only epsi set bypasses the
>   disable-only return.
!safety_cfg->epsi should be removed directly.

> - Adding mrxfee to struct stmmac_safety_feature_cfg leaves it zero in
>   callers that only populate the existing fields, disabling MAC RXF ECC
>   via XGMAC_MTL_ECC_CONTROL_RXFED.
>
There are no XGMAC callers with non-NULL safety_feat_cfg currently.
Will add description for each parameters in struct
stmmac_safety_feature_cfg so in the future if any XGMAC callers pass a
non-NULL safety_feat_cfg, they should take care of all features.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..8ee35a3b0c7aa 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> > @@ -1200,6 +1232,8 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can XDP reconfiguration on a running interface leave safety interrupts
> armed across stmmac_request_irq() and race with stmmac_mac_link_up()?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> under rtnl_lock without stopping phylink or calling stmmac_hw_setup().
> stmmac_xdp_release() frees IRQs and halts DMA/MAC without calling
> stmmac_safety_feat_configuration(priv, false), and stmmac_xdp_open()
> calls stmmac_request_irq() without draining safety status first (and
> leaves safety hardware armed on error paths).
>
> Because phylink stays active and phylink_resolve() does not hold
> rtnl_lock, link-up can also re-enable safety hardware during the XDP
> reopen window:
>
> CPU0 (rtnl_lock)                  CPU1 (phylink_resolve)
> stmmac_xdp_set_prog()
>   stmmac_xdp_release()
>     stmmac_free_irq()
>     stmmac_stop_all_dma()
>     stmmac_mac_set(..., false)
>                                   stmmac_mac_link_up()
>                                     stmmac_safety_feat_configuration(
>                                       priv, true)
>   stmmac_xdp_open()
>     stmmac_request_irq()          <-- safety IRQ armed and undrained
>
> If a safety status bit latches during teardown or concurrent link-up,
> stmmac_request_irq() in stmmac_xdp_open() triggers the same safety IRQ
> storm (and RCU stall on PREEMPT_RT) fixed for __stmmac_open().
>
Yes, this is regression for xdp path, so should guard the safety
configuration in mac_link_down and mac_link_up for stmmac only,
stmmac_xdp should skip the setting.
As xdp never configures safety, so should keep the same behavior here.

> [ ... ]
>
> > @@ -3152,8 +3186,13 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Does taking safety_lock here add per-IRQ overhead and cacheline false
> sharing on the datapath in single-IRQ mode?
>
> When no dedicated sfty IRQ is configured (priv->sfty_irq <=3D 0),
> stmmac_interrupt() calls stmmac_safety_feat_interrupt() on every
> RX/TX/DMA interrupt, executing a spin_lock()/spin_unlock() cycle (or
> rt_mutex acquire/release on PREEMPT_RT) around the MMIO reads.  In
> struct stmmac_priv, safety_lock sits on the same cacheline as
> read-mostly sfty_irq and state, so dirtying safety_lock on every
> interrupt causes cross-CPU cacheline bouncing with stmmac_xdp_xmit()
> and stmmac_xsk_wakeup() reading priv->state.
>
> Serializing the cold stmmac_safety_feat_configuration() transitions
> with disable_irq()/synchronize_irq(), or moving safety_lock to its own
> cacheline, would avoid the datapath regression.
>
Yes, will move safety_lock to  its own cacheline by adding
____cacheline_aligned_in_smp define.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-safety_f=
ix-v4-0-46e0555123c9@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
