Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152205;
	b=OAzYXzM+SlPdln0p1PG6c2nObfNXT9UJzkelCnxvF0r8BzOMQZ8PL+2IFxYNXH2fzHeN
	 t5TXa+44cFBrEKdy1E49qgN9FN+v2XnrFHao+zbFMGp2T/rcBeG+0MCNimGVSLFBt4j52
	 D3lOSpd5wjSSB+V+a3pcVIpy+109gBsO077RQnfOsrV6ET8KzuNVIodpLjWV/Ri0KdimD
	 GtOCBiybPsqs5NgwrFpvoc48Sw7CGTaGteSHXRLcNsaGwk/FSCYeErUbKkDTIp+5pSGJB
	 FDPKLX20In5+rswdMcfq8ukBJsYFv4cjHUGqOpqXEC1OKJ1Q8/ua24nlsVarp0/EnJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
	b=N0/xKcuoqR5gNWWLzutC6qJBGdNx5xrDu5aaJVP4nzRp+P2Yxd45gVgRTzix5CYrRNIp
	 +HsGaQRHqXKlTLxkmqVr4DkkPYPgyBZPwkSoU8IferTZP/eKqsadQQZEaNrw4bNIKwqGw
	 sRl6Ci2y/7xn89iTSL3UD03NGT3VZSbDI0aPA9erAGZK+pJspaj3DJM+TBaxSHmIY6OIY
	 GigBxZ5O2bg8RzxI2m6CGB99ANwboZD+5VL8JkP/juFucywNsIVJ1KsvSHHwudBXywfoF
	 7jDIvZvj+ku6M21JYZecr0zZhcR4k7sb60gjm8qJS3p+dxSxE5TxjhehqDIOBV+EOpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8GKnpok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36048606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36048606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8GKnpok
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3wTgd1284616
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=; b=RzFW1AqNkB6o+m9i
	E26zmiuiS2WpK5/J6Ty/C4Bt/XC7xrg+vlWmLo9EnlXbejqictPbY32f73OAEozc
	wTXi995UFMFaqxBjpEOagHa0HRKUB5ktNT5UW8FlpMsETACzRcP4lLsBr2FPkx4E
	GUHOB0Ey5zG24ljlckAKcdC3j1vbukqErcYMKibAWLGw7dGDdhWJuqliCniBEfE3
	XwdGGhLIv7bxw17FNVvdOjZ1iQo3HqG1wXpI7fzt0GwZ8nf1nEU2C/WqzbJn2pnc
	Z/11vmKyk7EfzYDNI6QkUNU/4r+aAFIZrUBgNcyizpIIcLOEQbpTpXXLrNxtOJiX
	F56Zag==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32b43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4fb73e868aaso2691404b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797152203; cv=none;
        d=google.com; s=arc-20260327;
        b=iQEnXvnJUJFow5PAVXW3uDEyByEvrjER5DfY8AWvq26WwrCBDxtBOT6Ebti+UU8wyG
         3rW/JcgyueEHbMi9OrBOiChpSkpvrWvy8AIoS3kEZNIYeMcxR6M+6gduOR0CIErip/3k
         xI03f5DqX6eZt+gqCw4EgQKb7tLYc0mUkp4p+sHru6Q+GOkTPz/Am659Wkf5KFvko0//
         hHYvBOeGERs/XZInQDUsOq6b2c1Cv7Xrnt2Qx8c6VeG/i6r53n3EsT34L0jZ68JN3qrt
         K7kWc4uWbU2aiPPuS9SypZffBImSiTSSDUpHQkmvY2La2a8QVVkJYav8mT1iRKI6UtBd
         XRNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        fh=A1hM6/IBOOhZeL3GzkbLyhQjiXQaipazBTPmy3zTOzg=;
        b=M/nj9egUXHkeCHqrz4q98OcxBWTJNAzQzKHknz7X9ngP9+xL/HNFPcV4gC3o+WYYXX
         Mrf/htzUjxC3qfTQjoD3UdE5ENjm0eWw4k0U/9a3BwNuVpPjsqKOwbuKF9r2J/Jgteh1
         anul8uSz85oKRz7K6hOva4MoexBr1VvvAgOdg1lTkwkBGFkwGVBP9Wn5F4hwlGSSw6Sa
         5VrxvOhknnxiB0vHP0IULjVswPiIvyf9B0qTj3O83YMIDKk8+CD71+RAs/FVvT4TSjsA
         zJFt6+GEQUnwiyy/VxZdpi2CrYklC1/jMmZ0pknh8d/Y74BsOAUjtt72K0gSNjBZI1cE
         6ykg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797152203; x=1797757003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=P8GKnpokoMss37iNqBSwsEDcSODuxH7CpGB54u1Xalh5Q5EfBpfMAbbq+BDHQ2KQtb
         lX1cM8lA23sLdeBKdctUqelGsYprL6+5MeZ7Cs8w5EDTOhj3B1KKQP0M8YFK1F+3/JH2
         jZomdyJ9xna99tx5auD/b6LDztqnvTKzbkh6o4gWH2Z3C3mpkpxnAqA/SnoAqxvRryVD
         0oeNhc53+LTPUcuGFYlb+GbXvPqNpb4whAE75hMiUv67idX1KgdliJg/v+C4qCOn+6Rt
         m7RDGPQinujjQClh6Se6P716yuf79RiAzeY585dtD31/WkmviWBnSD7HT97BPKbqvLI7
         FXMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152203; x=1797757003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=rgNY8FM6W6A/nzt37WbqppmdbTitnGCHYxDXaYW8RmuEDX5ZClNqrGbO2s9E6Aq6IO
         LFDCiM5huAgjRtwVmwD43r9pX3ZVjaRuos9zKffVzHTjV8pSZridaDeHGKJKP9epNcKt
         oyTU12us7ep9qdeF+5y1dJ0ulmCp4DwFpBEe8Yr+WdOncXJKV0ZFg0HfNOPvsXD9WpuD
         gSlRXgsQ+4tzhMF+eTgm2dEtynC60iJmDXoEZzqBbAPrUJxqtQd/vPNEZKvbX8AWq8DV
         tVkwnPJyS+r8nt+1cIiPQJQeYBlWVQJ9Qi8kUHB1/34PDXz/yvY4pmEaLFUYO3cRvk5i
         zkAg==
X-Forwarded-Encrypted: i=1; AL+hErHjUyTlWDimg3iu7BNLT/LkUs5oMzVCk1APWBhgTrNspLAEuKa8dhZwUL13qq2ZXe3+vVkWcjEOlJ3GM+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+JZoDxBWmVwcORGguZXG6KlwBg954XQMFtF1bfN739N7bie8H
	8mJx3EFYaKvsoVdNGnLubJIcnilnNwLiSGJx9nV6G1yyG5cWMkRzzFDCfMpCtPMyJb0CFhX83+3
	GYCDhz/Vrsiws8svDvTG1mbsoIdn+uaKQ7wFcDIOkZ19gpviO5GQdq1xnaQk8aGLm5mlUOi1bcC
	ZgH4GppcTEQNpGKawF/TIMsLP/a5YfbaUgbJI00+YRvQ==
X-Gm-Gg: AZFdTZcMIDw71NNGNNNQQ+soQxP4zNumJxOLbq2gPOMVZgz7nCROvCTDF5wnIr7qWAF
	X1paoXZwMngQPFLjuN9jfF1w8Ukm3n2nJ+WFhgvMeRxf2D54yaeqIrjU3zdO39+nP2y5bIgE9tD
	QLws4ZYFE7hipP/YMO/K9hqQVDj4SLg5YfmmC8rn5zELIdQU9jV8s6gZ/IEa0xbaqek9CifF1CX
	vPUXeIX5E6kSC+E05sB6ZMHjBfVf/2QATACerpkAOp9lpbQdnGb1mE2se6MeI/Hw6pvZEaVUksg
	RoMmpsGeAKCJjgOuLv0rntOcmXm0Cl+EZOWDlzM=
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id 5614622812f47-57fe97ce3e0mr4611670b6e.9.1797152202527;
        Sun, 13 Dec 2026 00:56:42 -0800 (PST)
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id
 5614622812f47-57fe97ce3e0mr4611656b6e.9.1797152202074; Sun, 13 Dec 2026
 00:56:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
In-Reply-To: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 09:56:30 +0100
X-Gm-Features: Aa3M54rjYGq-3080B0FeE5VMwVEbkIIvuvtXVpM_8rtNMMQJ5C_WJR-liUV6_6c
Message-ID: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: d6_qdWynvFaG5fhjl0oFrhKGtB_tkXYE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX0kzqHlz+Xli+
 0p1D3NrLSUT5WJdnxR5l2YsCMebWgNonl5r6/EgJGf0v8WNSNitQHLsxvvxCOQn29Rs9iOUe3b4
 cuHRBS9+V+Js6gis0ifPJYJWYzDFo5zNur1cC4FrhqTI8BF9iQjfUBGwZ695Le9aLY2DMdpHPjO
 G2NQEq+8n4q0yyrdiS7hMywM1897SeRj/QRaoSuPi1fg27PpPAD/jROjfId5QFiuZ9Z9bpBShEn
 fzdi5g/j8jsOdMeq0u17LTWA+ssxxpLFE6r4jFK+QQata5DpAUWk92hqUQnNpRc7yHwcWgbaCL1
 /H2fWTnyDsbVdTMQROuIDMPXUhCL34pdiR39kIz2BKG1YKe8b7g7Jf6oVYGaqWdUkBpYIXj5wqG
 Gzngdnb/rz/JTjsUzKfqo4G4YkoY8PWGzM1OAqkRRc7JQaa6DsnG8uBoxitqBmS4Ng48jDoXUE+
 H7iIVNaTF3j4P23MHQQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e5dcb cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=RElRddnkzZJVTFZSb74A:9 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX/IeeKoVJ0ZWW
 gdIyUMGGnn1a+9bXiABzQzmg7kT/nMnlLJnV8UDP767kbx5ZIRJn+PgZMxdOM45HWJMNAZYyvBB
 O8Qg9dwAzf/V3nA0y84GykZ0lUIc5es=
X-Proofpoint-ORIG-GUID: d6_qdWynvFaG5fhjl0oFrhKGtB_tkXYE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130035

HI Bryan,

Adding a few more people from the libcamera/framework teams, as I
think their input and guidance would be valuable.

On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
>
> The problem is contiguous buffers derived from vb2_dma_contig will also b=
e
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
>
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but fo=
r
> systems with an IOMMU which is literally every system since aarch64 we wa=
nt
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.

That's not quite accurate. vb2_dma_contig_memops does not imply
physically contiguous memory, it implies DMA-contiguous memory,
physically contiguous without an IOMMU, IOVA-contiguous with one.

vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
at all, it is up to the device to handle the individual segments.
Our hardware can't, which is also why this patch only programs
sg_dma_address(sgt->sgl) and hopes the rest follows.

For MMAP buffers iommu_dma_map_sg() happens to produce a
single IOVA range, but nothing enforces it, and for imported DMABUF
there is no contiguity check at all... So a write engine may write in
unassigned memory past the first segment, which I agree is not fatal
for the host in IOMMU case (still a bug from sw perspective).

So there is a subject here,  rather than switching allocators, we should
keep dma-contig as expected by our hardware, and allow caching.

My understanding is that we should set q->allow_cache_hints =3D 1.
This lets userspace request non-coherent (cached) memory at
buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
then let it handle the cache maintenance operations.

From a userspace perspective this makes sense, it's up to e.g.
libcamera to know when cache maintenance is needed. For instance,
if the CPU never touches the frame (passed straight to an offline
engine or to the display), there is no point invalidating or
cleaning the cache.

So I think the proper fix is not entirely Qualcomm specific, the driver
should enable allow_cache_hints, and userspace (libcamera) should
request non-coherent memory when it actually accesses frames with
the CPU, e.g for softisp. The same issue applies to any vb2-dma-contig
driver on a non-coherent platform.

That said, given we lived with the previous approach (incorrect
use of the SG list, but nicely cached buffers) for a long time, I
don't want to block this fix. It would be good though to mention
this limitation in the commit message, and to add an inline comment
saying we rely on the SG table being a single DMA segment, or/and
even enforce a single segment test from the code?

Regards,
Loic

>
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Cc: stable@vger.kernel.org
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ix=
it.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++--=
-
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 20 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
> +       select VIDEOBUF2_DMA_SG
>         select V4L2_FWNODE
>         select GENERIC_PHY_MIPI_DPHY
>         imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..8b0c20e4f8f82 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
>  #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
>                                                    vb);
>         const struct v4l2_pix_format_mplane *format =3D
>                                                 &video->active_fmt.fmt.pi=
x_mp;
> +       struct sg_table *sgt;
>         unsigned int i;
>
> -       for (i =3D 0; i < format->num_planes; i++)
> -               buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> +       for (i =3D 0; i < format->num_planes; i++) {
> +               if (video->camss->has_iommu) {
> +                       sgt =3D vb2_dma_sg_plane_desc(vb, i);
> +                       if (!sgt)
> +                               return -EFAULT;
> +
> +                       buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> +               } else {
> +                       buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr=
(vb, i);
> +               }
> +       }
>
>         if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>                         format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, st=
ruct v4l2_device *v4l2_dev,
>
>         q =3D &video->vb2_q;
>         q->drv_priv =3D video;
> -       q->mem_ops =3D &vb2_dma_contig_memops;
> +       if (video->camss->has_iommu)
> +               q->mem_ops =3D &vb2_dma_sg_memops;
> +       else
> +               q->mem_ops =3D &vb2_dma_contig_memops;
>         q->ops =3D &msm_video_vb2_q_ops;
>         q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>         q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev=
)
>
>         atomic_set(&camss->ref_count, 0);
>         camss->dev =3D dev;
> +       camss->has_iommu =3D of_property_present(dev->of_node, "iommus");
>         platform_set_drvdata(pdev, camss);
>
>         camss->csiphy =3D devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>         const struct camss_resources *res;
>         bool legacy_phy;
>         struct pm_qos_request cpu_latency;
> +       bool has_iommu;
>  };
>
>  struct camss_camera_interface {
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
>
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
>
