Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795945929;
	b=wb+C7aVvvh/2deYBltfQ+HOVoKi76MkSDlX/yhv+MFYK3oTUjgNZJrrwL7PEFoayy8jY
	 9AWM3h/U3fzi4q0bsmWU7INNF6zOq9LFcsKn4kSSzxfFKPOqGtRiL5XvXEciIYrXzRbVx
	 wRhYiXNXKHLvCAvRp7XhZ12ndXzxpv5gvEFluaSUqE97GW42j7yQh+D0zr4jq2OS7WHZa
	 zwTTOuI55n7xgguYc/xOq8zaOy5UBpfFgW/630MCplCAhg6TPEcZV0DyKZzBb0DMojFrN
	 jIux4P/Lfrmy24RWGfxLwRNTENp5gKvpnGyNCQgIUV7weELQr1Y9p/fEW5OMZEnwv0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
	b=Vf3d7e28uFwLJw8eBA4CHro5lNPUGUHE50dRu+RWxLDrqeUexJqVg82G6L4y5vRstLFT
	 YmJwLsla0/RIV+TY3N7qVTn0+RsnVJG+eYj0lyr99wlltTF9Y1PbzWHal81drHnztz7u8
	 26z80PbHZmYdw5sOPLsJnwLEte58s3j2reiBKGlRLyQFKFYvbJ8vG5OLca9rFvf6o1F7p
	 gxgza4JECqTIdRosCqvjeBpmwurM0fU7FRo9qR1k/rufCaD4aloUsnoB3qH++7cKSy5Yz
	 rAoN0e4pTFFx0T4ciLJySCncdein6x/zNU0DSf6inB91mCAkM14zSHQylykdndPSQhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6mfXrP5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dU2gPPWi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B0D606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B0D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6mfXrP5;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dU2gPPWi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4IbIO945572
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:52:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=; b=d6mfXrP5E28Iw8mm
	fE3VUWtQCHWUIy4300BQZ9eB2ItlEFWFteOsL3yy9BBqubYZXyb4Sl7g7F4goumU
	22U8h9Xa1uS0ba8jTfnHgI3l0sxjNwvG2dGd7AXMjKrMZRqwU49v0YJJASJmp2+V
	w22U939MBpNcc9gC8DjrWkCLAlsMD7GFMiLe9bkcQfLmy8YY/8ArCEbZQ8UwQjcQ
	WDjndtZ/yxxgaaxXAcILF29Xgn378nHyFMd86F4AhGxRmjYNeeA3crcj0YKVslUs
	98bPzMFcrF0Qx+LAubWVH5sUcZEA8K1yKaMK7xkJciiDHKk1CPMsvKz2h6QpyYiH
	G2o1aQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7manu17b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:52:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so177855551cf.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795945927; cv=none;
        d=google.com; s=arc-20260327;
        b=TnIbbDiQ7UxHK32dou/HyAl2IZVkfkmCXi7Ox9e243GsBbtr+MXO3kKjh9r0mxNhLm
         3IOKtMbtlUXlxARRww6bag1JdoKHeAoZjviK5dytFYaRV/Ukovg27K3DqtEvCuizVEAs
         Agh9zOKAMRm5NPg1dIum8krXyXGP5GdmJQLUM3kUV7sM4MaJRQnLcbn12wRa0rfOQnUn
         k50VKpqlax58OckJz5SAg1RloXKDDHPYQeV/mc3EWZQ+w5kPKyJaGRZoTrdHyHvqtzXa
         UTuCF2JylopOCpkVyua1oCplfhYkBT7PFojZJH+wf6ByFjd660sap5oLmdpuxUssdUov
         hrEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        fh=HraAmmX+4bmXoq6IOMSWcF//aaUzUvhXdcYw+5zWFHU=;
        b=RsLUFdJKKijIY8+mEAsBYPShpBR5rIJmJftDVphUMsP3vq53r6YH5Fycf5VWQsAezz
         OGQ+kxk7U3hNDaa2ITb3rhtHITTSmcWHv7U3kxl+hPfbLUE77rAVfoQEfeFjYjmn+8YH
         1FAD/b5TVyeFy/bfgWRPVbmNgRMIVncpeBLYkf7+owo6eeB/LSRf40n3a+6WfpXfaih1
         Ryx0TYM1er30vEi4wc5zhQJV7Cehveu7QBNXVAx/d5QBtXgL19QihvCvMhXC/Mh47fGU
         5+PQDFzHNt4PRPaSq6oGd3o1JbCwxcngiJTQfEWtyn6e44tWm9VDZ+W2xICCnIPG3cWJ
         O0tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795945927; x=1796550727; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=dU2gPPWixWV7CubzjgBAnZXHi3vyW8p6A4b6Yt4VZFGazTZZmq6UM03ZhRT4XDDpEy
         clK4bMXRjmb+Nqigs4pTx1NnkG47d4hGXZIiOYQ2fYrCMfH+whD4/p4mrdb2VytbdqwK
         LItz828e3uclz870sjMX+ScM6Iak7lzDdG36JC+2Iy7StqV7nzkcxBmNBmnFjUW8FrF/
         9GYS58X8Avk169tJGI+1NCr4q9pHxpZCoPfJZoX9yON2jZX24cySL7zyUgCTzAV8oulL
         yyyy9OF1bKPhsWLnk/YWfUMXMm4cFYUDIinkxpyKYqzRuPoxPLck1mhbVumPqfc6lM7+
         erHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945927; x=1796550727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXa2oQADSCfzfiiQy7z6/lQn1OdDMJ2dsgOcag+JboM=;
        b=c+lpBazIFOba6if9IOITtXp3192+MtWxuPLkEH8qt9ABUqHg5VL7G+IxtpSXVLxRzS
         O5dDJOvOsVE3mAn66nEAhmaO+cK2E83qqTelq4wdljXcuVskOz+S1eN3uYgdB9gZt4Kn
         95yva8QrO81sWPBr9qUfXvO0pyBMf19eQemofjXDOUc1SRjaiODam0kDSh7GUtrCVpzR
         0DyJANlwVGCS/oX8cXRCi02rxRYkxWPGpnPf9hxVOGlB93LzBpHiexzpHPIU4fdfsBl8
         +Lj8PdgJWKEUjJs73COjAXFJMjJRPZ3PBPa4u5iPgXrTWxxskY18sf8eFzfqJOKr+aWu
         sB7g==
X-Forwarded-Encrypted: i=1; AL+hErFTMvrar1xKznANtdhasFb1YLqegbaNShOhF1NLlDCycmiMpUvFy8bfQoVRLMcdrMUIlZr3yWjz9QH1dsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qNYIKcJ0LU82qUBRe2S5BBEOhOkwd/5dGSdXPJQj18335h1LY
	Y4nLMksMRctQUXwNicKVCxAVLMKrdLYezTPb5X2IcwMV0lss8qkfVWXX/xwrRNan7sLub7e+MrF
	vv2S73l2TySqZT1H0CF7QILwgmlCzldyQGwRjbQSqhNQ7eoilDM5LUGPqwCq7638ScJl1D+tkCC
	5w5Bk/mxgWRIhD/aejceeEkaDLPjS2qL04ah/EYc9XtQ==
X-Gm-Gg: AZFdTZfWdqh+j3PFPHOXyvIud50UgB1Pkij2MgQyAwmq212Nvz/vCpcK+eZODgKbcGQ
	uWSavmfaFbPMWdZyrupZ6VrJz213J60/QBfD23yjEb30YzhYi0kTS8m9QUN/naJ82ONpXOaYyMX
	Gk1rzqy98WWF5dlGKC/umww+aCbI3EJrRN9TgvPutKEDXxlOdXvx2dyv/Gpan3l4g93M7QwRVyx
	T19h77KhGvXwiBCwA==
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id d75a77b69052e-55d76993d68mr594096641cf.9.1795945927336;
        Sun, 29 Nov 2026 01:52:07 -0800 (PST)
X-Received: by 2002:a05:622a:181a:b0:55d:3219:352f with SMTP id
 d75a77b69052e-55d76993d68mr594096371cf.9.1795945926841; Sun, 29 Nov 2026
 01:52:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-2-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:21:56 +0530
X-Gm-Features: Aa3M54pTWff1q6c5mYTXoCISwJ5AeGtr2xSvfH5BYaX9zxknhErO1tdM5KP0C_g
Message-ID: <CAFR3w35Keh=KQUQafZQxHs_nmcVzoL5oZu7F5tuJsKx=_CjYCQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] RISC-V: Move common MPXY helper routines to arch/riscv
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: fPQ0mWkkwMeC2VBO38HQ8r5PEXZ6VVD3
X-Proofpoint-GUID: fPQ0mWkkwMeC2VBO38HQ8r5PEXZ6VVD3
X-Authority-Analysis: v=2.4 cv=Qc/zLcbv c=1 sm=1 tr=0 ts=6b0bf5c7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=x-BgSH5_jc_cY81l3U8A:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX6vMTE5a8X5tS
 UHoNBSm7Cns40FyEwTR/SEZpnv2jR5e3qARnNQih8vDHLEpkjihHCtW1WLsPEdZmTNfl2SNiXWI
 /z9DvhPUaHE1feyNkwSPk3o62VPzRsWIX2kLn2c94FekqcVCEdWDNUZXJBoPChhgf49PJR4sfB4
 q8wIUAL+wVkiwUbU/0TsKdyFY5QGsbqrgzdHi/SNCz8XJOyPGC5NTlE/7IxshmAZWE9tr8zvpA5
 8PNO1L1A9XMNEat8Y8I5mgdeFWJMizMns6Fq3En0qRUKKJpqnM2JG7Lmku12kUisYyBszjsPG3n
 llHARKtp0AQzJBva5b3R54QKHiLsqEtALod1oV4ZVRCpljUTp1QcxVDRbexMPJ/CoiE7txE37+d
 oyyckyEeCo/i140cmnizn1y8DTGqViHnuJjJxWxzgdLrwIHMUr5d1QtkXKM/E+vMaNEgwGQV0b7
 80QuE9IRXqeQ2Y/AbjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX3gbknPoZTMCO
 PMYNo5D3WJPLodc5hBOVGnvHzAqFGvWVPdNjAY9OEufMhUmuQMbDSxbh2PRX+LB/lLUHw8IFffk
 MZyBfBECQ1/3ARO3aZdxvL/mvPa/S/M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290039

On Mon, Nov 16, 2026 at 10:57=E2=80=AFAM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
>
> There are upcoming kernel changes (such as RISC-V EINJ FFH support)
> where the MPXY channel_id is known but the Linux mailbox channel
> instance is not available. For such cases, the kernel will directly
> do SBI MPXY calls bypassing the Linux mailbox framework and share
> the MPXY shared memory with the Linux SBI MPXY mailbox driver.
>
> To support the above, move the common MPXY helper routines and
> MPXY shared memory management from Linux SBI MPXY mailbox driver
> to arch/riscv.
>
> Co-developed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>  arch/riscv/include/asm/sbi.h          |  86 +++++-
>  arch/riscv/kernel/Makefile            |   2 +-
>  arch/riscv/kernel/sbi_mpxy.c          | 340 +++++++++++++++++++++++
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c | 386 +++-----------------------
>  4 files changed, 460 insertions(+), 354 deletions(-)
>  create mode 100644 arch/riscv/kernel/sbi_mpxy.c
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
