Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347937;
	b=hbFkIJYRHDkPCymljRQ0tWBYNF9Uyrfq94DAYgDrABGewjOuX5Hw0vQqrt3TpSyiOl7z
	 hqdCi7HZepq2zT6k8FtltVZAA3XwBzkAsNBN6LjV3smKfFgdcooqX9ynFj17XXSaJtSjM
	 gc5Aap0HIqYKtPJWU8WpV2D4En68gB12xewFakZ/3A1PxDndEMXLAGp3TFPpXF6I02c29
	 juDptimyndIDO2OmSU9dQyHBJX5PKQUXe4Qk5Lbpb0g9r8RVFWzPZGi2QKSgAewm9bDE9
	 QV/XaGcPywuZMHBIUx55LDWfLqcEvwAupYV7Y9eZm6tY9GkNNMbdb9NkBOhf+oqtIpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
	b=NOAQzvtL4kTl9zjOzw8I6UIE1V1hBegY+99xnqBbZNIYBp3BfZI2r74xt5YKbkO07Hk3
	 LVKOJJs+EBqcbQrf2TKGFPIineu0i0pl4HIdw//+kdmSpL2xBfwL+w7faFWRzCx2LQMNe
	 +dqO7PG5aI9ikLLLbRO4HxMQRHKd8r+Au9HudB2lq8ugh1GqMvPKYjOgxsVv0o2X38SST
	 EjlS6/0Dyfmmg9/LyVBZv0PpZ7D0dDkblNxeaH1dpD4HkEzmFaCNlBZAqux/c765qbK9u
	 ONJRZqxtmvYg1gGo1yPplNs1+MDH2+ES0q9/Koj/O7qKPczdAKo9bZw3NUjCIJQ6QLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY5AdwLx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C71606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C71606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY5AdwLx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1VdF351413
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=; b=hKgfaLoo5IVdyRLq
	TxmQie1b/kSWLj+SNgvLFVUNl90QnxEyRG5dGBSh8dMhbbXhBIsERWrS07lgXpRc
	jBNl8Mc6lzLuvLLl429RjI13zSZHxl2tRLrKkGqWUt3tROWp4fENGMRhAMU3GIaw
	2uCs1Op4Ksepf6G0Mnm2bSycqHe3ksWF/vE99EZdLS3qMlNgUVcUdZkM8NQ7VHvI
	MzbD1EQYvIJsdOaUEkif06ZvtB35L15Z1gZoPwlcT2nfCqb5P2rXpP/zOevldYaK
	f8vdvEz4s6vH7s87e6+u9ALijomewlP5ouT7RgpdcSpWOtwhoZvmDxIdtkGEJFi2
	dRqb0g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv2t8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so11173565ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347936; cv=none;
        d=google.com; s=arc-20260327;
        b=EWCDC18u8ZWx6huozzbQK+xzJyVYlg5MDbuX7glAtrFkxBF6B+z3Tjx/EchkLPbm8U
         ZzzLBas7OVUcVxuJdBPCKqBVw5tEfg0NmHEtouMwGaJucgiX1Te8pIKZpkceWyZfPEg7
         AsAKdrn9DdGaf+Pb7jj23CjgqMwNO4yeeZryGdCdcj4C5RJsN4IEZQIrS6mEtfaz5Rzz
         n1f6CFJn2Nbgt6f5ulcmE40DzkedsyQ2Uo6+b2hMLufDaw5Flc0X2Qo+ig/9Rm1+FjAI
         XOXEHMIB71NqiFTr8HOJvzvBTA4Xe3Y+I2p1W2CouEv9rm9hyfdSRgVCp9T46ijLculG
         nLMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        fh=owySuUcjMcoXgK4Q0/erz/QkvS7/GgxDzQxy03JpU3A=;
        b=H+l5gecri+MHM2dJAo4e2lgIIewoDF9GK1c32P6zizhA8tHybj2k6+KQ07f0ITUEvC
         tw3FMuvuKr/lXI9jUPQqLkxovAWEhMqb+fJewoDI6Pa/WK2rcjxmVlLY5hbH2CSG/IDK
         y88n46jZ6Y+HtXZg4Q9WgRyai/v56nvFfakfdcKjgmIGRCdYiA1Xgb7QVBiWzp59Vp4I
         u3siAoy9p3KzYKxiPwP6gt3pseBs8ta/0MEbgXUWNfk7yKdyf5sddmnQhuqCc6hlW+sN
         imY6OqjLOeyjfEqJUymJ4Hf+9RaAUTd8ifpbPXO+Nr20DUnrseZFzJlRoLsJU5dcozzf
         MvAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347936; x=1797952736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=fY5AdwLxf1DgBPjSbwV9PgIx41qVf2exu/aVQhIWGot8TFkSlBd4HkCnAeikTYkHn3
         bUo93yl4+sls7czEt6ojzP2Yzs7uDxmEzWda8pxFP93Km5I0vijoJ4hs4lhdX1S8vOWX
         5ycZ97IfMJ6v5L7X3ieYP8dmDZat/TGXSjiKgCmzVHf8klJILTuchzif+Si8og4/RhJD
         8HC9GGrdjyehP9BPUGoUuZSA3hqHyOphC+Y2ZzGvfULUjhA8FGZLnEM9M0ydcrTKoAug
         6zli3eCmV6B+M9TaefWm1yurCrPcNK3KtMm47h4gOR0CGh27eZSUrhOOjXn9zBO12Eun
         iHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347936; x=1797952736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=fMCOILkzxKpCiQMI+4wNEtsgYjfffbsTJFp+ZzU/Uvq6HJXoUxkT52e1PS2k/7oBfP
         TL7BGSNGao71OmLaxRcx0ebbKBGFma/TLnFDq0kbzYNxm1JRBDzOx1ygPBxB93XOgYNy
         kLAsxYyejsFdoVRsbzgH/0G8/yKLfu55kFBIb3C9BHsvsJSTBVTO28N9SPnWNDrr6cqQ
         c3ZOiJ/fIxoNQXg2pVro2vu+47pjYyNg/kyO3aywBeqO1DUXsvht+hhHIpCCc5ZkGqps
         6HmpHU/WGRgx9zVVh8MUjQRNbh8zyB+2bgeqwW1SF1lxsUIl+Ysh9sB0AZAjFKR6ruYT
         MboA==
X-Forwarded-Encrypted: i=1; AL+hErEkYKWkkIR+/uGkCRIWidV8QcnVi7566K2MZrYCk/xAhuvfaCfE7kwon3nyPpctV0FOucUWji4AFKwI9g0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEup6E5K/4C1V9xwZcP3jQsBJSlwh7akP3NEZ/WQ8SRtL4jszaG
	V+7V+PoiqbPB7btYX65zsQEEOiET+9TCKd7xXOeycjjYXy95tdyjRPGASIBwuT6Ffv2S3Dt0D4G
	/JnMtXQX6M30o6PyAd8SEMIjMoZuIJ2SzY5dLE0D5eUjPY9Hvl3bcGD0DkLG1fXtrygx99VJ9bZ
	+/HTkfOGgQFBuMbed2foGoBDE/cnRHLHh8R/JrZfgowA==
X-Gm-Gg: AZFdTZfNKZ9HPnfN6H91JfJXpKh1adErGF1PJLwyc6QOpU2Ad85NfHNS0pjVckEhXjU
	mhzTySIWOPHuuXRv1Pw3N8pmTt/4vHrdduu+qg2cgyyNDR5+Yz1hIg0zcvhPA95j9+xsZFjIfsl
	cRvatHIQZevJw65T/ixgajGOFoM8gkBTbK3ea80R9hVQEqYXB9YG+cZgTKTuQUEswI0deo
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f504185612mr18568215ad.39.1797347935998;
        Tue, 15 Dec 2026 07:18:55 -0800 (PST)
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id
 d9443c01a7336-2f504185612mr18567805ad.39.1797347935477; Tue, 15 Dec 2026
 07:18:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org> <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
In-Reply-To: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:44 +0100
X-Gm-Features: Aa3M54rpLlEwjuD0ejdHQZevmy2g12ZnSRqdr2uIbw83f9tq67K8lr2garSFHLs
Message-ID: <CAPx+jO_7smv3KDsSR4GmpgJYC6cOsWdekasTc7WyCfphWTaDyw@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Ulf Hansson <ulf.hansson@linaro.org>, Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Peng Fan <peng.fan@oss.nxp.com>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzon6hHHkVknu
 DF1LK7gzRCUHgFjXrkqrbg8KHBp0kaQqBAlxirAbV8yQtrk6DtcYDYHaVR3kBKGk3zaAJfe0vxB
 o7TykXIVyi8zjYnOiq3sy02zV7yTHJY=
X-Proofpoint-ORIG-GUID: U0OeFKarnFEUSGK1V7xqsIZhvMgGh0GG
X-Proofpoint-GUID: U0OeFKarnFEUSGK1V7xqsIZhvMgGh0GG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7FujUtgfRrQG
 aFM6RaiHjIbuVk/l8A/flbG+Cr6KZ5yaAVM4BUSGa2XP+wlv2NX6j3tW45L0YCDrpi74UwhebhK
 hB2gNEM1jSQOMlXZzFefIsILvv7wcrDuQOsMRx0fvAbFRl3LKAYmCB8rw0flFUkGU0PkRdjWFg9
 fCB4iMLifYKRHmPYzBwCC6BurpedTwLC47eEpAi4bvha+ecs3smz7OowW0J5R/Rr7oWPykEBzyy
 WSmu3HRRpVOyLIbTaYy3yw+RFNTOBRCIH3pys1YxpyKWH01QghHE+xP04J+KpBahI+zpgcwpO7S
 dZDhqLxZjN7Wu6LNXF5rQAPQ088NxWVzs6S4h2WsuDx0yJMx1xLOxTYVZQ99NsBQXG9lv6hHbSZ
 dEuMRL7PDuyNT2H02tElYiY5eKRkmANwRpDz/6p5QF83plyQfF0qn89kgrYDHGHYix25ObrDcx1
 r0j9Woa4+pQsfbp+j6w==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215a60 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tBb2bbeoAAAA:8
 a=KKAkSRfTAAAA:8 a=Snfm8Cy19WiAfHaAaqgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=Oj-tNtZlA1e06AYgeCfH:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Ulf,
>
> On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> > Changes in v3:
> >         - Dropped tested-by tags from Geert, due to changes in patch2.
>
> FTR, I had this series in my local tree for the last half year, so
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Unforunuately I have to drop it, as it conflicts with
> "[PATCH 1/2] driver core: Fix race between sync_list flush and driver cle=
anup"
> https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.=
com

Np, I am planning to submit a new version when we get 7.5-rc1. I will
keep you posted!

[...]

Kind regards
Uffe
