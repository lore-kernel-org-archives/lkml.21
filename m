Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237022;
	b=30cmfhiFMLnXIZtoE7pEeuUeRIbbvyQyvOjYuthLx40HwBXw7WSt4gMTjjg0ScMm3z8K
	 ZAPuWPuJ7NYZg3mun8rAx0nzufaETyF+EXksDBsqwtY/TgbjD9rUNrK8GJACR8PGFQh1D
	 22eDJB1KsuL04W5KdQeHUpIniswONlP/C6SJRraWLbUUt1ObZXNFJWo8bfEctdt3o4B8l
	 CNYnFx2ChUQbHP7WXYUxv4ddHVc/mFPL28/5gIbz3RA8jROpsf4vzjy+YlPtjvArtGPO2
	 d4mwIfKomaDRmAsYdBkbeAyxk59tStJ2Ky7wVsMAp4XGPR3T6cfDLlPGIWkoQZZSUlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
	b=r3QeIRuFohGo9DFYIsKMStunahVrBidHUhyySh6/5TWtKWqZtkCLDNaicT+Un9/X8qSw
	 585LKSkkFlCQEQ6dYTIbxLrCJLYB/VGfV1qaW1mYHetirAeavu2mAp7F28/TqhRnBnRlj
	 u/EkTv028IdZ9WBB9+v3/whoWkH8Aaz+t2TLwNdXvbwB8FWknEoPZK+uK/7Dy0/gDzoGe
	 RVPK1Bvtkb/f8AxS3x5u6IQyfgBI7s0z0NKGY24HTdAFe5nXBraoQautjrX6Z57D5IEN+
	 v1AtnDeSQMNJvDJeM4CC+FqvBaWBsCVVdTbJj40bK24N06OzUtQzIl9Ma8Peeo65Avg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Q8qxNI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLufUhJC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADF2606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADF2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Q8qxNI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLufUhJC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6LXZ3098604
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 18:43:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=; b=i4
	Q8qxNIMcpWnqCf6bYGNILezV8WAj9w41Vspi0fOdnYJyFL9e33Ba3Ig6Fm0ypaVB
	F2OVnQCMAqo065pCPkJEkdSl2IloNlUI9AL8CrZ/2nVGKTfzmrBXrwTJdSaka3Ge
	+9nHGrCeVP9RuQ1srCxqqPsKTQ05W8J0nk/Qa9O7ZD5Q4aM1rmO4rl/J0a8zJbu6
	srOTRL6o0BCEAB3RhZEbruO+JyNHIHuvCw9Uo8WAY/WFVAP+NnKd9hGfI+xuWqv0
	AwcHdw6R7Y34nwSMrJZzCv83d/dgc3Ff6yOnGDVMkFejx7wu2JyMqEwqAGhVUgu+
	jWeWTeqgVwBWZ8p0dyog==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56ht3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:43:36 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-703a37d970eso14986815eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237016; cv=none;
        d=google.com; s=arc-20260327;
        b=qO8Ydm3SFxCJBg7BMHaUqHv1IGFQcCKWRmbT9/GUZZfO+A1AIOxFa23LPnkSJIg8nF
         dmCuPNUtOujIyl5bO27NR+aM8NemDv7fTeITNytVhVVufAEV/SNb2ts1CJ7PW5JIFdLQ
         aeffDIXw2y9ryInBpM/iWRP9kSZ/zpholkRKBoNdFLe/xryqx7aBaP7v0zCajrP2K4uE
         P3FedtrriGeMsxB7JTcOLNRuFxgMCCgos0saVoUMcYZ9iILhMxlwCPUFsxcTbJKn94Ut
         weWYmz4REguc6BNZUnszXaAjqQ9CxJ6USoTo8OhnJad5zWC53EnQKVXeTVnItGdVu6PJ
         A3kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        fh=auvSmK+VVlQ+08KzqVKAc0ERgesB7vW089CPAtvP9s0=;
        b=Sb1RmIutAeeuvWUcmXPs3EWjDcihl2IMV61B+3Dr/TYEbTz2KwT1kt4IwIiK2GGgmW
         aLk3v4ocS/iKiagpUv0qT5RZGupKBzgYQr2DX94INZiVGQ6HapWD9plPuZuv83BN95GC
         3vJO9xz0dItUGUXrqQJhQvJgOoe9DuUr2CpPzM+UcB7eDT375d0fwNF/9058el+gkvDn
         qDcZ5BO8WXPdtaTcfjSdNe0JU0AaC0JMKSM3U4yi6r3zwbyQHEkldQcftSHdgWlPtYAx
         IIF5BkalpbwIowqyw/x0KuA/xuWtH9NOaHcDbVQ+oiN4QMZBM6PHOhcwLnD7/TPJhUSy
         vR8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796237016; x=1796841816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        b=bLufUhJCIjl29QqoYTwk80RKGGCvu6F5AW0kgODDlzfgySzcP1SahmrDyP/JC3xO/u
         CGDQ1g6OCUX6A8nKbN2GxInQwyJTkW2sJUF4h7Vf974zCWDZ7mMXeCtk5dvJEIs8DWIU
         BKq6wHGqel4T6nGUmwNt46t/24Dunt3YNRA/GZ+aQWfnnpVOflxMDyliIbyOdbYz48Aq
         NELl9RUVQpPbot1c8oO67w5Ps2NJRwCIiI2pryND5CwtMk8ZKlsUuLpc4eSlrxZrk40V
         APFMZRE455OM3cJ1EADocc20uKyIQtXdCDcN0ot/qXN7c2vOwrcgURh4VKHteYNq8L8t
         6oCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237016; x=1796841816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        b=uA1mfl+1dUHN6hEUk6gr9sWT8dridYZxxhFsllDuJgwJAoC74a6zyrwjdW5qDKvyFv
         MiP1MDjgfMya6YPXAM2UazPFSYYSChTYgSGAMtiD12ytWukq7lCWCBwhrfABnUykYSCW
         23FeHEFOGCHj17hoqkpYjEvuiFz3KV7KeF9DQeexutplFhR8PBGfQ7SMUSrJiiP67qNI
         tubJSsvu1eOsDEYPCfYIacJl26a/sjL2vAExB1eguBj9Ld0JJPBYi5AqO5Y/uMJ9IAWd
         3umEoGOpxPWZZRDPk5ylwR7+mjZjTKALgBDVrim/BP3Yt4bc12lu2dA0ghJjDGrHoADL
         kdww==
X-Forwarded-Encrypted: i=1; AL+hErEEBSUm29Y0A2CP9yrs4awhbRv8hwOFZ890bQtPCxTssuijiPrOPn72dmBel8jHU58oQ4h9neoX5Jh8lPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4dqZDudStl2TZvYRj/H5cvZFEbJwWV8ycCRblJjN3R4vd7NF6
	M8K/69V8aNmuz0h2+gHYWrzqmAsLvF6tBBilbhWypoEsY43m+TNge7WGIV7BFnIg5/dv+KbA+4w
	DhchYBEPABtE4K3QnArosiyNKWsZ4Q59BEbg2zwU44EdWERJfRjpWaDkUN+BJibyVB74jQnQFE+
	VcTjUhxe95NV14aHzq1nGYJLDykWUWJ16TJctG3EQpXA==
X-Gm-Gg: AZFdTZc3hfSSZt93fT/q/FP+fZ/f2LiUhS5woxdx+z65NPgEz+2G/k7P6QvCaSpDPAy
	vnIibk0UpSnJmTXLvRobayJC4vswnyEtJHlHc6OcP36lepWROHkD+Vnq8bnDVbLdOE8U2a63Dr8
	2C8OKsgEN4D0ctrW92/JdTK6u25HIoSe6PDwZ0Y8M7j0M1XkiHnYnPmHldsyDexebogF9J5hlJ/
	oDfV7vK5cJjPGnjYpE8WA==
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71b85a5cd11mr15379246eaf.48.1796237016176;
        Wed, 02 Dec 2026 10:43:36 -0800 (PST)
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id
 006d021491bc7-71b85a5cd11mr15379232eaf.48.1796237015743; Wed, 02 Dec 2026
 10:43:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
In-Reply-To: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:43:24 -0800
X-Gm-Features: Aa3M54q_nRteHy1wIzgKF5_4GibyUXTGPdXt0VZghFM98J7EsOl__ODtPiTC6QY
Message-ID: <CACSVV01bP4BtXrUbirnVONzWs0C60shydg=_vVho0yJH54Jpjg@mail.gmail.com>
Subject: Re: [RFT PATCH] drm/msm: Fix separate_gpu_kms for multi-gpu
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXw5qLs5TNTUU2
 MliqcoF9VG+A2grw9pb3AA+TsywsfAFmo1y/tUd+GVIdsF+eB8H8SQTCcaL2Ahc2hBZ5wLHK4EC
 QpxtfBbt1rXYYTYhx/ZBWyYhCFeDeEFtp9Q0Cbdn0nzCrccqFrEGhGTvcQst5QWTTi/oeMYqgcM
 5V5VpQ4zZcv56/2M8VJuBpx+/as+x6QbhmQsjMLbmIay+ojGl4aywcesw+jV3CmQsAfxVnKVVQq
 Qh0g2zvo/W+PaNeGICYw7fAXuvHMDgoTM47I4mQ2+hE4nOfZMrTUMipATw4ObUVzPmJj62nbpmF
 aypMNWw3UuR82tyn3dnd71Fo/etLwgWuH2jy2sDTc1I94fL+vnWQsFYB/fmbOHAnB6h8jcHgJHZ
 glulgsGNEcHSi5Z2VwZBPc9mwHQsmJx55thkGfP1UqGZmweFW2s16gIfsuoStH5mtQijEfP1VIw
 29odM/wBCNEEpEa5Axw==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1066d8 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=ov3GcAYYnFSA1WnYjN4A:9
 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-GUID: gbfwiHBjSXbawk1cv51ECUSCE-YjFkkx
X-Proofpoint-ORIG-GUID: gbfwiHBjSXbawk1cv51ECUSCE-YjFkkx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfXxYv35zMuf0cF
 keX3+GTePdp2GiD3110f4S+Yy49VOjAOY+aJHyeOBQN2V/X7O6T8241vnWL49wg/pdy0rY16Uym
 bj7NNI1YkdkJOzkKQ+QMFHpPua/s8wA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

On Wed, Dec 2, 2026 at 10:34=E2=80=AFAM Rob Clark <robin.clark@oss.qualcomm=
.com> wrote:
>
> The default of auto-pick was not handling the case of multiple GPU
> devices.  Handle this by matching GPU and DPU devices, so if a SoC
> has an equal # of display and GPU devices, they get paired up one-
> by-one.
>
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
> I don't have such a device at hand.  But this at least works when
> there is a single GPU+DPU.  I'd appreciate if someone could test
> this on such a device.
>
>  drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c |  7 ++++--
>  drivers/gpu/drm/msm/msm_drv.c            | 28 ++++++++++++++++++------
>  drivers/gpu/drm/msm/msm_drv.h            |  8 +++----
>  drivers/gpu/drm/msm/msm_mdss.c           |  7 ++++--
>  4 files changed, 35 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/m=
sm/disp/mdp4/mdp4_kms.c
> index ad08a040982f..e3d27e0020a0 100644
> --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> @@ -16,14 +16,17 @@
>  #include "mdp4_kms.h"
>
>  static const struct of_device_id mdp4_dt_match[];
> -int msm_count_mdp4(void)
> +int msm_count_mdp4(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdp4_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.=
c
> index cd59daa02bf9..49bac1ec64db 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -98,14 +98,17 @@ static inline bool msm_gpu_node_present(struct device=
_node *np)
>         return np && of_device_is_available(np) && adreno_has_gpu(np);
>  }
>
> -static int msm_count_gpus(void)
> +static int msm_count_gpus(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, msm_gpu_match) {
> -               if (msm_gpu_node_present(np))
> +               if (msm_gpu_node_present(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> @@ -113,11 +116,10 @@ static int msm_count_gpus(void)
>
>  static bool msm_separate_gpu_kms_auto(void)
>  {
> -       int gpus =3D msm_count_gpus();
> -       int display_subsystems =3D msm_count_mdss() + msm_count_mdp4();
> +       int gpus =3D msm_count_gpus(NULL);
> +       int display_subsystems =3D msm_count_mdss(NULL) + msm_count_mdp4(=
NULL);
>
> -       /* Single card if there is exactly one GPU and one display subsys=
tem */
> -       if (gpus =3D=3D 1 && display_subsystems =3D=3D 1)
> +       if (gpus !=3D display_subsystems)

possibly if # of gpus !=3D # of dpus, we should match up the first
min(gpus, display_subsystems) and create singletons for whatever is
left over

BR,
-R

>                 return false;
>
>         return true;
> @@ -125,7 +127,7 @@ static bool msm_separate_gpu_kms_auto(void)
>
>  bool msm_separate_gpu_kms_components(void)
>  {
> -       if (msm_count_gpus() =3D=3D 0)
> +       if (msm_count_gpus(NULL) =3D=3D 0)
>                 return true;
>
>         switch (separate_gpu_kms) {
> @@ -1105,6 +1107,18 @@ static int add_gpu_components(struct device *dev,
>         if (!np || !msm_gpu_node_present(np))
>                 return 0;
>
> +       unsigned disp_idx =3D msm_count_mdss(dev->of_node) + msm_count_md=
p4(dev->of_node);
> +       unsigned gpu_idx =3D msm_count_gpus(gpu_np);
> +
> +       pr_err("disp_idx=3D%u, gpu_idx=3D%u\n", disp_idx, gpu_idx);
> +
> +       /*
> +        * If we have multiple GPUs, we should match the N'th GPU with th=
e
> +        * N'th DPU.
> +        */
> +       if (disp_idx && (disp_idx !=3D gpu_idx))
> +               return 0;
> +
>         drm_of_component_match_add(dev, matchptr, component_compare_of, n=
p);
>
>         struct device_node *gmu_np __free(device_node) =3D of_parse_phand=
le(np, "qcom,gmu", 0);
> diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.=
h
> index b65702ac0140..63d9ded69bb7 100644
> --- a/drivers/gpu/drm/msm/msm_drv.h
> +++ b/drivers/gpu/drm/msm/msm_drv.h
> @@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const =
struct msm_dp *dp_display)
>  #ifdef CONFIG_DRM_MSM_MDP4
>  void msm_mdp4_register(void);
>  void msm_mdp4_unregister(void);
> -int msm_count_mdp4(void);
> +int msm_count_mdp4(struct device_node *target_np);
>  #else
>  static inline void msm_mdp4_register(void) {}
>  static inline void msm_mdp4_unregister(void) {}
> -static inline int msm_count_mdp4(void) { return 0; }
> +static inline int msm_count_mdp4(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DRM_MSM_MDP5
> @@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
>  #ifdef CONFIG_DRM_MSM_MDSS
>  void msm_mdss_register(void);
>  void msm_mdss_unregister(void);
> -int msm_count_mdss(void);
> +int msm_count_mdss(struct device_node *target_np);
>  #else
>  static inline void msm_mdss_register(void) {}
>  static inline void msm_mdss_unregister(void) {}
> -static inline int msm_count_mdss(void) { return 0; }
> +static inline int msm_count_mdss(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DEBUG_FS
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index fb0261ae9c78..a320345a5736 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -77,14 +77,17 @@ static int msm_mdss_parse_data_bus_icc_path(struct de=
vice *dev,
>
>  static const struct of_device_id mdss_dt_match[];
>
> -int msm_count_mdss(void)
> +int msm_count_mdss(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdss_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> --
> 2.56.1
>
