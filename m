Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347819;
	b=UKBHmXupQ4z0pI6fbmN+yrBsD71sWBJs5gJz/uiZ+1PqV7ZVCAkhEJkIPLFsuso15XqY
	 7ip2bJTOwAnGTCKxM/O/DxVTr4Th37ulEjSMifzhtxh4JGvPzecQ6WPPxML1H9hiHFSdF
	 otv8/twtbVjWh6Yh90T5i9HnMAF/xIjyxLjWRScKiomZy/EiS11ZxcvMvVmLAX+fJyDuq
	 h81j8gNuSmkjgQ0spx03LKXXXuK9USK9ej430DV+5eKcrEAnTAI5ZLt1GqOF9HI0bjLx4
	 381RfiSTtBTJie3gwg8EmZbo1VIkASV5RJzGH4FEU+YUhTavUVDppG8Y3Dl5ith4Miw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
	b=dQIWAr1XpF+Xx9cT1fvFQuIRC7hC+0iJk28+UTVGJvmeitU8+y5EOnomf3HebZRBEifZ
	 jjctiWT1RYo1Zab4YzsYNToBXyPozlpMmM+Ra5+SgkTpG0Zrb7JWOhePDL2Z84A0gR1EY
	 CsG50prY2Xc8u6xGBLSR5lVgLFVMHVYDWbi2by054PJFtdMSflk2HznfyHMoqEGZYbf3b
	 QSnvh/gLvoxZQFTZ0SRhusNBWgkZ0knBY0Fx0dpXaFybBtvb8+WM/1av03HS2mbdzIB6h
	 ekSkU+RNwEKDGsHT6gJ8Nk+YmEsvebli5n6gStQFNxv4kWPd8RAcPLLC6jvas0QlYtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmGUENrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9995C606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9995C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNDKLEdk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmGUENrf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UhY065273
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=; b=YNDKLEdk84OYqXLu
	IeKWR6WvwLEnDd5RuuCVdd82co/NktLliCLVt8+X8jBVpZS/MXJBnVuCuty0MBbJ
	zKPr4Hbd5NRMKyXXPgb7tcZ65pT5vuAcdyGi/FHRAKCGlE4FnQNTaKdWsJJmU1bi
	Lcy7lCep2Ouy4bYXL/qewZSePJTt/fGAqt7zI5Aifyz7OJAhZKxiJzpGZQhi9PQM
	awtIBhHpXAzIY7ivAI8ywOgsyerjLNYZWnw2z2U3q73GtAPVjRH2BBdj2wbVqX2n
	AVWQgj8fAUhrQ9zHykYmljtzGJ0+X76KyOc68AOi2dqqj4csucRIVwgEBnvNRD1P
	NpbpuQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52y9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso1057036a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347816; cv=none;
        d=google.com; s=arc-20260327;
        b=eFlAZPuYlIz1OcbvUniVDaXUA6zEefjWpkCg4ZlqfMyD4SUHswRvzQbhIHN+toarj8
         sJjoJHujIMQRSST1vC4wLHo4O0gVYqH5mcS9RhW5YC00SgX2/Ndb/67aYb6ZlGct78lR
         oDfHSXhProFcvbcoa4aaEgS6LoNs6OFC2NoKipTCVBOzONagvGUJmi1O6ljRHi306XNI
         Kw5zKENUXgJRL0xG3jcv15RsMPpr7APm3VU/trwbISCkCSdzrzL9wnPOmu2ckSMrJELr
         taGaV4jew5EaPMxI9Tx/DP13uZ5UcNarkbLNiwq2FOCbMnVIL78mu6FoZRe9HSeSx3kp
         YFfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        fh=gMZSlkRHiTiD5dLgB+vWb9L1PL8TbaecihI10C5IScg=;
        b=HDEDl1HxURXKuo+dQk4kVTldk4vr4Ac9SX9pUQ1/ZmU+VGcP0B82tUwPAVfW0rdhlE
         I/G4eOIaMETsVb+oGhErsqbCRQ1qN8xET3m3yjXLMWaYxdTD+8+tcYBC00hQj68u5Sqo
         gs1lFDa2ty3UwSekC2Sr9XQ9jpijOxPeUMN4MonUI8ghqgcSXqv3wd5pUSKBnlvdDEFr
         vlC6FXnjCvpD0vcxNctg6i+Hic3KxklNczmwyuUzvgiJIilMk9wo1rgaaR/HdtE+8C6Y
         ncwZdQ8OiCaUmHsKxmFx8Xr3yLLaBYr8sy+K8chUv1s2F1JtSf082cyAhLgOOKHPEr9S
         9pqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347816; x=1797952616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=fmGUENrf1yTLD/VHDFeFw0rjF4YdzbU4Pw32+bvUW/amXYIzyhjLk2OlYy9c2diLjG
         30WqWvQC5ZEE4UBgK5Qxix4yqPsnLRD83IUIdXcFqqvY4og4kejGIifYo6yEExaa91zk
         t35mE0hIQ2d4lqmov7fvMgwAwaK5fgptn26eHSCXXVpd/ioyHoCRwpJZLcX3XsNSqAJT
         AVokNyXjvhfXRq0qK62QOk2wSMR/E4nlQd+7+DQn5kWFwbfgc/I+kTcZp+MIiCtpLGHU
         usDcFkz5wUEEKa6995VsjgYdCa5uaepy76YXJO/wK/NHNmBNSpmqb1H814LRk3acsckZ
         lBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347816; x=1797952616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZvZUqK0/92h9J+VJSKhkfMWJV1XV/d70UZ+ZLmM49k=;
        b=ZACt0wGKR5quQQR/F+sYCZazki/5KVGzZ4ZSAKo62ze1/lT/Wn0KBxw6oJJh7ZLLcQ
         KXNkOHGBD8xjJGu6awsx5XPl+Bmelw7+eprY6x7NqbC7Ul3/rejh3sHTtKs8+xAXq58i
         ZvGPEm1y9hgT3jJ+GS8lG+E5lAW9TfYII6/hPuPB6MXDJucBMS/70t3YZ//ohYMM9S5V
         boPCohvqrIkxphrOQPNmy5SIwerJXKhV7LE3mx4P0yJlY/Iyr7Ca8gR5oWVNeJTnDPTA
         vOsOL1QBhg4NIFDc2JrLXx8Qq3w4FNs95W9vae5MfdzunawWJxjC4DxsneIzxAN/ddxI
         iHmQ==
X-Forwarded-Encrypted: i=1; AL+hErEbZV+5y6YlokKPOQO1gUuEnTvOCTeFWzPc104OxD5qi5fe5YiDDNVcJx3XI5IT+L33hTuE4mOkC+XOufo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIpSu/sXcREcdWGaA8+4+2aibLhSbJa88034w1OhVEX5vRaOFC
	w6o4IEWUeauPZ8QrJpaElKgork4YpRCfn3wXjltpVE0qSIm/SQTy0G55yWjQNieZxxOv6/MeUkO
	ooabYk/Zy21yCZFx08x4EorlQuzlDw60zdFQTNFY1+zoP/KY+LBLt9LTMSkKtqHxjhj7p4eDReC
	a5tIqYTSCUY2pbcJ2vJ1Vy9RASEaTOn30NiJUCEY7Hiw==
X-Gm-Gg: AZFdTZe+DxJ22tVMSSYJl0KnVbFYNt7tCsdMWefMFFHCuNHjYgnmnzIlFfDQVeAq42H
	NZjKqgDDUo0wechFjabX1ICtBdMUBrVnsOQNaSoIgocIJvcW/AD/5i1752sbZedIApBu58SLrTx
	+FL8zusjdcZ6Qh82dOYwcQaCGCIaDxmRc74tFs5WOMsyl2Up0jx1z8ELNAFls6RGQxH4dZ
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id 98e67ed59e1d1-3b9319c7b52mr2003956a91.40.1797347816235;
        Tue, 15 Dec 2026 07:16:56 -0800 (PST)
X-Received: by 2002:a17:90b:1c8a:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b9319c7b52mr2003926a91.40.1797347815716; Tue, 15 Dec 2026
 07:16:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org> <20261214232106-GKB253862@kernel.org>
In-Reply-To: <20261214232106-GKB253862@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:43 +0100
X-Gm-Features: Aa3M54rCvfgq4LL1HA2TFyVcJ4jUAJvIppJoxv8q_Du77-mXiSUJH0UiaCbDMoA
Message-ID: <CAPx+jO-snUguH6bU9d539UrTeZcD8W_BY3QwM-YXFzni2UN_Qw@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
To: Yixun Lan <dlan@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Long Wan <long.wan@linux.spacemit.com>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
        Iker Pedrosa <ikerpedrosam@gmail.com>,
        Anand Moon <linux.amoon@gmail.com>,
        Trevor Gamblin <tgamblin@baylibre.com>,
        Vincent Legoll <legoll@online.fr>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2159e9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=VLD3hoUBdOMVDrc5KCoA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9Dm8TaK14dhn
 IXyQbdDYoV73mu4rgyYYx/THSgPq3c1cC6NadkcvRGaDWrowrgLoMvCU+EZlRCqd9E1DJFbtQJN
 RUjCbya1KHSz1uAqwzPLTsxT7sqS/ys/L6ll7L69VdE88no+E8+oJB694EoOZlt2jauqKsOfiLc
 3GvYw7HGpSJusSBSMgJWVe7z1zCu/Zj4AHRy08bPtLLvsiUtOR9EJcoLgWZJkyaQkFZ5YHQEkdx
 /Ckrg7FA+pK2hvgWjLx2MKM8VD5hhiQCPsI0Baa57Roy2Ml+Ec4MJYbXAagcefD00oFy6Nrr7wt
 brl9SJU0swVDsnoEXmrgDHk3iQgVI00oricqZj4TnwbHp0v7N03ZTQv8zlPgYXK/NzBYkQnjX9y
 9T0DInsbMo9dsqdQCb5sweLQ6MMbjOCxQzy93zMHCqirxHZHv5DQQWcv3dBODLcQDISSTVjv7lL
 vecy0de5mFKYLRu1vIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX9y/0SOHqnnJa
 uQoInX0neN9pMLn9Et9TBf+ZShKIDi07AW7ayeZ08G4qqfz3zqctoxCFB0Tr+xwF3VUPCw6FSMC
 wceyDG106hiS6MToQWNqPQEE8pfG/4A=
X-Proofpoint-ORIG-GUID: TW8-jX9FzRMJIRMOgAZz2czsaU4e3aCi
X-Proofpoint-GUID: TW8-jX9FzRMJIRMOgAZz2czsaU4e3aCi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Tue, Dec 15, 2026 at 12:21=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Hi Ulf Hansson,
>
> On 10:54 Tue 01 Dec     , Yixun Lan wrote:
> > This series includes some bug fixes and improvement to
> > SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> > clock, tuning logic. Most of them are quite independent,
> > but put them together here for people to easy review.
> >
>
> Could you also take patch 1, 2 for v7.5 cycle? They are quite
> independent and should be really safe to merge.

Patch 1->2 applied for next, thanks!

Kind regards
Uffe


>
> Due to I was unable to find enough time to iterate and test,
> so probably will respin other patches later..
>
> > Reason for the RESEND:
> >  Rebasing on top of "Introduce tx delay DT property" [1],
> > it would make sashiko bot fail to apply [8/8], so decouple
> > the dependency and resend base on tag v7.4-rc1.
> >
> >
> > Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba0=
25@kernel.org [1]
> > Signed-off-by: Yixun Lan <dlan@kernel.org>
> > ---
> > Changes in v2:
> > - Fix clock defer probe error
> > - Fix pinctrl state check
> > - Add macro for tx_tuning window limit
> > - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b1=
5c5d0f64fd@kernel.org
> >
> > ---
> > Long Wan (6):
> >       mmc: sdhci-of-k1: No pinctrl state switching
> >       mmc: sdhci-of-k1: Improve power control
> >       mmc: sdhci-of-k1: Configure PHY mode
> >       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
> >       mmc: sdhci-of-k1: Improve RX tuning window
> >       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
> >
> > Yixun Lan (2):
> >       mmc: sdhci-of-k1: Handle clock probe deferral
> >       mmc: sdhci-of-k1: Drop duplicated voltage settings
> >
> >  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++-=
--------
> >  1 file changed, 66 insertions(+), 18 deletions(-)
>
> --
> Yixun Lan (dlan)
