Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169260;
	b=2jtMMoCruyboldr/58IHSs9qA1ra+PBd7arMomNf/FZMcPBHgrr1c7X58U7XqOgq466d
	 VbPt+Tx+wgVRSBPzYYutUhdfKEYyNt3vYgCMk85cXrzjdpd/xVkCh29CJgtmsuIhYXxVC
	 IpwvDvHGB2G95zv1vTSyCHsPqtDF66h2k+mdDSRUNspIdGgjDic6rfApHsUg7kLFvL61Z
	 YiKeVPQI/2pW9G0gesAE04p/cDYihMPo2iB6jRhE5tzy9E7mMJJMX3vQr2w57+dK1/yO0
	 ZI03edY6VlfedDOHvUOunXtcSGRTEhmJSDZtnSMHPkT9qxC9UAo1L3m8ZhYyiU+CjIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
	b=mLXQG07ABNOIxrykoaxm8X2hZdJPfQAvEjC0+CGJMHptwR4jqziGKiv7YYdZqc2wGJl4
	 D2COBlTMHiDrYoVLO/NjJYISRLPF/cGjcVmL1vOE6SOnM2kvQB6B0VIV+JiUz/QuMY5ot
	 QhZfE/cRBh85/G5fuAU1uXmEPT+nFxyM+/Uacgmqu3YpVByYlSsiyLr9Ow0EJMfMTj8bL
	 5bgPLo5nl9b5lqJUKsbn61ZOMhSiwbYr+t2lWF5cTENPJRXnu3/UWN0yMvsjPDe6z6eaT
	 1CPlhClEB+nm9UXRukGbu5Y/u2cBd2K53j9QRMbF5KOxPYMprsSxNtoqVdYMUK9HFcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FsyEfXC/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39943606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39943606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FsyEfXC/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaHYC3693188
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=; b=Y9yaiZo3hGcp76NI
	yHpXvzqxI0BsFd6WXPnHF+b9IG7NkQTVh08NuaoMDPh5pYAiI2JCLCk/ErUy7tPF
	8BkQAJaRzCAve75ifDj+woOb0jnHqpkiNSLYI6UWdzKvZQMQSIy+BzC3lwU3l/fV
	ZDF6DuSc3PbP84h1IR5tiBhYK1RTsk8+M52pEAHJ8c/P+f9X3VZ7yp6eEVS3w4kq
	2Sg+kDMyXywd1yw/lnn/Kw8iwzpdgLXJl02CReK9wcOzhb7XSNzRLCCJvIZRb9o9
	jL1oKh5l6M7R/W695Ov5TqyXH0yLQocAMm9n4MXqnyNx95L2yxExahOVSWYh8tSB
	5ZjKFQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtatab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so61231076d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169253; cv=none;
        d=google.com; s=arc-20260327;
        b=bTQDz3h7u9F4D4NhJBjDMtsTSOrwht1dIXZzVT2LlgcxzPB9dqXP96eweUMlbrmmM7
         6/G1LEijpEYPEEbCHVaVe0UtZbv87wE3s8Xrb+oyQ//d+UTDk3cT2c1MKqt95hl7UsOa
         5JVPZzDhf9/rlNqWeY1CwfkVBKdDaOitUjHDOZBDUoUqyUb/trmq8f63RpHdQL4WlcZo
         o5IDgNG0z5NvN2GIDiAG4s6iNzeyAQZOcaYcbZhw6XcZcgnEhQ3tHMbUW+WEkGvf/Ugo
         z90mTDt/FeN0106EkRERgrPx9rAITtmwPxk8qoby05JMfdiUsqk2fSC8k1dNv2nuR7f5
         sSAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        fh=KRRyj/FVr0jiAuMf7lBIp3JSeZOYHhz9jNr05avMiyc=;
        b=NF/zyfJeUxGgG3+vTWI9BFAK119etjpAxBJFPC8+aeje+vSaS8xNmoKYG78vNreM3r
         tKONcfP7bo1oZOvQEykd0Craer/FnpOpquVrQUGx54OanAAoFzGV7RC2Nfyj2Xyo8GOF
         BZ00KBzVop+HIxvuLwOR/lwOj4RlpLapXJm3nDoo3qQEwEDliO8z7edvFsmg+NGc/+44
         vZfpDJZlsGZWkg+9vll3aHgEOImWYkZFHIyoGOjGiUSLrCipEGvGMIV5Zm2cpk29/mMh
         7GC50hlAZHBEnTx0SiEbXrinUJ0KfXtaolEq/u2Y4KS1Q5lT8XEnwevIEZRGSMFk1YhC
         JwLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169253; x=1797774053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=FsyEfXC/p2mt2Ltl2MCGCTdDy6hdIFO9AUC7VeqOKD8rlzX4vC1DvRT7HNEIgV2djS
         yMEVIU4AcFU0mTltoQ3D5TD+2bFU+hDTtaDgLs+fhAISItwn5DPnZCj4Z7XS7Ftj3oY+
         SZD4sAkh83OmnbyRkRdW+cMAAPZNf2tnJVJJDGVjE2tSpmwvDR5yHHcnqnocQFRbJxPe
         k1XK7i4kbj+VMgyDEtqBmp22sqb8taaILVsiQEcwS3QZFoT+aWiB4mHxWynVpPnEreEP
         sOkRDZkne8cunfpfR0EjHFCeVFaYMu22HAgO7vThAQJ6cOu0Q587RlH4PJl/nZ3C6D4n
         aYJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169253; x=1797774053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=utRjaBm01EaYMYGzlWBj343KuhElL+cRnurs+tBPBGo8d636Q8x6i6BQaLAokoddPd
         Y7bueGGkscl7KrmnVFfy2R/0mlu3Jy23k5FrdAsjrwOzJI70Uv0Dnd3h6Kt4v3D60WYZ
         J4U0nLhGTlYvko3dS6I9Qt+ZEDyixaXkevKrqAntX2iEk0rD/x+i/6wKQfzNWizyDb7h
         Hy/ng3lu/WSZfLy+f9iE3IY7pi9xVNF9hNCT5ggrn7QScO0kCj4Pbl01lOZ3+ToK6xK0
         xYLoYqIBMJgZv7Xe8vjyT3KOWcW8kbUs/a/4+59VllPP6HVl7NLmpp7JfSPU7C88oNfi
         U1XA==
X-Forwarded-Encrypted: i=1; AL+hErFI2tNJl8ET9McfSnjuRq7y0lzrWkQ8/Cit4hqkJHvL8rp078B7LljpalRef65xuZ4ouCsUDvlsCvs4Qcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfKctwSkQqFL50GEO/GpuO1qo3xPa4QVhLkEQEzJwBgo6DD5Lm
	8gx8nqoxpfFyhl+G+EUAsATNnhmDV4L5yRcSAAlgqgUP7iguktPSfR0sHmvnGYtkX9HHOJ6tf3v
	GV3+ScU4QYI+QaiRdTSQqgOCnvsgFs6IhFSY822isU0UFXsMn51WldmW1WR5sozLbAGcNrPL9kw
	UeNfVLPTF7Hk651nSGZerc5BZ87pzpIWKMZaGwtHai2w==
X-Gm-Gg: AZFdTZcdfbSs/07Ht6GMjufBtIsnYTIoVRRujCrnHtKppuGcXgvThFdVIbVN5qVD2ov
	aX5wFnaJi1QUyPsbp9ovVQsbzi1LX253L6oBuqJKYeuTpm/T4pfKTfoqS3k6h9cFU9LV9r0hXhc
	5RDwqMDtyJwJs8pAu4L8LqRD/khgUgdZEmslUhcySw8aklr4qvQjckQSaiPwVwdBUV4npTLERa+
	K/dXEtt7RuSBwlUMavF8OI5v6Afs1/XE4VFN/3JIERw5lraB2Hm07zHCMWhXMIavmW3foM+1TqC
	H8KFS2p1A2A0+jUhSjQsVAY0uuj/ZGTVsGfo+Eo=
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id 6a1803df08f44-923fc1aae41mr67128016d6.54.1797169252542;
        Sun, 13 Dec 2026 05:40:52 -0800 (PST)
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id
 6a1803df08f44-923fc1aae41mr67127156d6.54.1797169251771; Sun, 13 Dec 2026
 05:40:51 -0800 (PST)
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
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com> <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
In-Reply-To: <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 14:40:40 +0100
X-Gm-Features: Aa3M54p_bXOeaHZbriaU8U8mrcBqw65cumCGS-5rtijXBjh--XW3En6z2uV1b0g
Message-ID: <CAFEp6-0q-gQkvNQDJdG1qmDxRnVCbEwfX5GmCMv4_YoHT0LvTQ@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1ea065 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=0crbry5v5hbIC2MYcQsA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfXyy8TtZyVGd5g
 V2U6SaUFGmhTg0brubNY74Et3ScjthzjJfkiY4JoGVKxxXStQ1S3FWZId8eecIPk9UJ4jMWORCO
 v9V16WucUBuQYzL6PypL8V6rtsXGGsKiTpWAn1p9P2aT/jXpBb9ZoPqE6wW609WmCK9Xkn9gmeN
 EeoSA1heJPx9RAcrbymsWkBDEVALayLUeS1WhlUs1ZwCpuTbtYow3H9qPyvh8C7NUtnKLRSywhB
 CHcMt73epBJhxJf8dRMlip4+cxsGskYXiLWVrUk0R+MRY0NlXJMmIFtw/bVj6xekOUQ0o924yeu
 DPmR7290FXY3FdnU/gaY5Q/xpO8WUlWkhVpotE9qQACJsWqU6w58v1y8J720So0yVeelklyXEX0
 ZKpbgUZ3k314Yz5SHF8AH8utPfe0ACSsLlbNuaXBzqwJYq8rZAO79mGEV9eRAmvJz4DcVvjTuDj
 3HLpaovI48VPQIa2kcQ==
X-Proofpoint-ORIG-GUID: -71lWP1MHhw8uFuQVc-4_Eh0pGe9nS8v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX27bUP/SuEpra
 YX/5uhoT2/LRGXGqBTWYd7NQEZjyb9LpVmzT7D3xHAAg22juby3B1TKqEJLEK9gMjbOmJCEt7kN
 6t6C9iDU0XKGiNsHuEEE7pdX7GQKu3M=
X-Proofpoint-GUID: -71lWP1MHhw8uFuQVc-4_Eh0pGe9nS8v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On Sun, Dec 13, 2026 at 12:03=E2=80=AFPM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 13/12/2026 08:56, Loic Poulain wrote:
> > HI Bryan,
> >
> > Adding a few more people from the libcamera/framework teams, as I
> > think their input and guidance would be valuable.
> >
> > On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
> >>
> >> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >>
> >> A previous commit moved all of CAMSS buffers to use contiguous buffers=
.
> >> This was done because on systems without IOMMU we need to guarantee th=
at
> >> addresses supplied to the upstream writing bus-master are physically
> >> contiguous.
> >>
> >> The problem is contiguous buffers derived from vb2_dma_contig will als=
o be
> >> uncached. This causes a massive performance collapse on some older
> >> platforms which wasn't immediately apparent on newer systems.
> >>
> >> Revert to the previous method where IOMMU is available. We want to ret=
ain
> >> the fix for non-IOMMU systems as the over-run is definitely a bug, but=
 for
> >> systems with an IOMMU which is literally every system since aarch64 we=
 want
> >> to keep the existing cached buffers since the IOMMU handles physically
> >> discontiguous buffers.
> >
> > That's not quite accurate. vb2_dma_contig_memops does not imply
> > physically contiguous memory, it implies DMA-contiguous memory,
> > physically contiguous without an IOMMU, IOVA-contiguous with one.
>
> For a system with no IOMMU it is obviously physically contiguous, anyway.
>
> >
> > vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> > at all, it is up to the device to handle the individual segments.
> > Our hardware can't, which is also why this patch only programs
> > sg_dma_address(sgt->sgl) and hopes the rest follows.
>
> But we are disjuncting on has_iommu i.e. going back to the previous
> behaviour.
>
> IOMMUless systems are the corner case before 2015. When we have an IOMMU
> none of this churn is required.

I don't think the issue is really IOMMU vs. IOMMU-less. The VFE
write engine can only take a single base address, so whatever
memops we use, the buffer must be DMA-contiguous.

vb2-dma-contig guarantees that (and checks imported DMABUFs).
vb2-dma-sg makes no such promise, we only program the first
segment address and rely on the rest following.

Other vb2-dma-sg users with single-address hardware handle this
explicitly, ipu7 maps all segments into one contiguous range of its
own MMU (ipu7_dma_map_sg).

Scatter-gather mainly matters on IOMMU-less platforms with
SG-capable DMA engines, where the device does what an IOMMU would
otherwise do. That isn't our case.

>
> >
> > For MMAP buffers iommu_dma_map_sg() happens to produce a
> > single IOVA range, but nothing enforces it, and for imported DMABUF
> > there is no contiguity check at all... So a write engine may write in
> > unassigned memory past the first segment, which I agree is not fatal
> > for the host in IOMMU case (still a bug from sw perspective).
> >
> > So there is a subject here,  rather than switching allocators, we shoul=
d
> > keep dma-contig as expected by our hardware, and allow caching.
> >
> > My understanding is that we should set q->allow_cache_hints =3D 1.
> > This lets userspace request non-coherent (cached) memory at
> > buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> > then let it handle the cache maintenance operations.
>
> The LLM suggested this to me as it likely did to you but the answer
> "churn userspace to deal with a bug we introduced in upstream" is wrong.
>
> OK reading on a bit I see you don't suggest blocking on that.

The performance we had was a side effect of relying on an
unchecked assumption (dma-sg buffers being contiguous), and fixing
it exposed the cost of coherent buffers. The proper fix is for CAMSS
to enable allow_cache_hints and for libcamera to request
non-coherent buffers when the CPU touches the frames.

But I agree that from the user's perspective this is a real regression,

>
> >  From a userspace perspective this makes sense, it's up to e.g.
> > libcamera to know when cache maintenance is needed. For instance,
> > if the CPU never touches the frame (passed straight to an offline
> > engine or to the display), there is no point invalidating or
> > cleaning the cache.
>
> Right but landing the change in -next as is requires churning libcamera
> to unbreak things that work for users right now today.
>
> > So I think the proper fix is not entirely Qualcomm specific, the driver
> > should enable allow_cache_hints
>
> allow_cache_hints is a separate new activity not for -next. I'll post
> that patch, I simply didn't do that _now_ because we are close to
> release and the priority is to unbreak userspace.

Yes, my point was mainly that the issue is more subtle than it looks,
and that we need a proper solution, that could be enabling cache hints
in CAMSS and having libcamera request non-coherent buffers when
needed. That would also help other non-coherent platforms.

Regards,
Loic
