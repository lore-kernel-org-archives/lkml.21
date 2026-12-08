Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747146;
	b=R2ZPOIQzxZ++Ggg9/Z632Tqv8pTLjMIpGtmHst5egB5WjuVasI0tTDT+OKbhp6YfYkgR
	 uppJHsPgNP53T+h2HOBuPlntgzqcDJw9NvWWchcWyWPNf1r7T2G0z5lLPfcmYl3X8DFbG
	 G0Qyi88oxzxRgts/0KSaTCubvIrsjC9QzZpS1Lu0jEcvGrFSrC2JN9QiK/K8aXgJhwouX
	 w1sFbCb7zZhfUJrR5RcCREj1XmQkFtKputfJ8WRJwpy4o7yNQqqV/okMjda+/9C/zUelK
	 /nNn90z9SJlrPyiIHn39uDMxrsuVVdLZ7bwvhEvOnoUeTd6TFVF9vlZgB5Nw9MdNqJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
	b=fQyl5GvyXKGlFaCzQb264MBH366Vr1jXeOb/WNBPRJDtiudF0c+HdGdpXk9Z67vSOG2Z
	 krQiljBpxal6xEMY0xKG0VDE9Kvg6igvq4lyc5Kxv8jsXFWquaIra4oAj42g1Zc5pIB8j
	 3jisKz+QUXVbC9bk0C7PXJWUYgaelIsHueNYkMdgUvIPW6rpcMBpoOAcBF0+xcIJhiQxC
	 60lf/FyxSzBA2Hs3NiJausoW+wHaCNuTq4PeVaT2KkHtGXeyPoY44Gf5VDoV52lDuOdfC
	 7XxdpPfHq1S5T73y+pMyt8TXLJqEVWyn6l64yJRpSB8G78Q9hO4Ks0yKfb+35FeaWCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8UUARw+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYQtpdLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170A2606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J8UUARw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYQtpdLb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8GErxC3590797
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 16:25:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=; b=J8
	UUARw+YOVuzeffPakAikeZ6dhDZjYUrqAgrIHD5xGZUtIAa12HkvyxQH2yNuen1l
	42u7jK5ZkohQHMLqNqg9Tc/WIDHzhgcWljzj5oUvdZqOHnOYdvIkYZo7imW3gOne
	WWHs0XYVnf9EAd/wSnznps0NWFKtoueMYBhbL5MCFccTmiS2Yhbn++WAVXhI1FRD
	NrZsUSGAEh0T5vAAxzQsatfJNTlut29MtZ2vitPS/uLKrfBqTLxjgDVCtR6j7hrw
	3WMnIkS3PRnj0yTg0CKhOaQ1uw5EBIc3PW/sXVi3X9gdCONjGW1tIZ1iH4EvPMGZ
	4YS943FJglGa0YDgZr+A==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv69w34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:25:45 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-847e2926d94so100958a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747144; cv=none;
        d=google.com; s=arc-20260327;
        b=hgVoWLAcX73NZ9WWpvn3VS78VoWsMuR/Knkl5gIlyj2g4fL/Y6DqECgNBbnJ7UWlYV
         EqDIUTZiTNbnpZt12r76D1EXBpVpaNIbRPNZjt+RACjU8UX7qZ7zJ5d2PBEK+2cboLRQ
         dsh/TtDRUarK1S1BtKNmzfYPaSkyPIEBt3WUOv3TltCvZUFkerLt8Yb0f0r2TL7pOfMO
         Sg6E/YqnOdw4YyxIbhpD07h8LTibkL4GcFihoAvQ/n89pat1p9TMVVXlskb7Av2jca/s
         oszZBNxg67jo5hVR1FCOMayplOrGrMNj3WF/op/HQYE99g+CbAYsNmEzeoyrFG0ZkNxH
         b3PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        fh=NStDrlVtb1gvb7u+kAoIaJUXSrrQtXhbe4xenwTkpwA=;
        b=T8NQaxGxhrcn5plffi3SJ3YxCKBDkTuODSFW44P2OVSpFkK5OnNgkBs3sfesWN1WW3
         CDIpAZSXkLc8GfpQho4O0KxEaY7fdF0o3rmSakgsPAPMZHzU9pwViJ7h00VxxMoIoGgB
         5C1iDSpiUHd5a0WkHtyRgvAGzAKPcqZ2GUetZqQ4gGlwwtysK0x+fmr8Y/qH2G+cLwTd
         4zO3zC9GT4LITLCMz45Eza6yn9/HfGLu75UUCU1MhvTc6Z6Yy8YyYqQjdIeYjusCUZW2
         z2aSXwv6eoQ/d0m820Yi4qILGWnSYj2HNEEkgi/6yyzZ4AjvH6TTy1gdzZJBzmAkE+dp
         21GQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796747144; x=1797351944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        b=YYQtpdLbvu4kithYgkvshfljcOPp6u0w13FsHn+MOW3DsykmJ94u0PpZMXVYbh8Nvn
         VyZT9e03G/NZb47bxYd7yz9sZ3dr6gLqgKFZy5j6t8UttaUOCQaOD511yZGckbFsKGqn
         Bd6NLeG1CVw5ldbuqyWt8Xr2xkWVufgJTg+y6X0t6Y85Wa6i2uknERPYp6MRMS0iI1II
         a+7z9rbBK/fByfc18c2rb8w+Rh7jvo8ujCgnPpoB0tQSEdqLNjHA+exRWWwPuQv54Uje
         5cV4s8ggg5wWlJ5toYsXZXMZhOGKDfDtCTy4s8YPU/dVqpdv2uc3fgJkGx0mM6RgnD/2
         NBtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747144; x=1797351944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xiROdNEx1oaXZ4Ae/3J3XpoEbCTNnXjILldevfOXG3k=;
        b=1W0aRyrq1Ag7QR+KWtllIc0GhpqgXuf4Gkk7VSXC4nKfSrB4lwTkKyyqN/MT3emIh+
         aL8zMkFRcOtZTPRe6MHkir8ow2Jc3NTL/uvB/A4I5iAdFZ1h9DtbA+Gubl8yY2KL90Un
         naVwOLyb8YJaaFGIFiymGpfstBJTc0lFftQHQAQ/oKGxiCy0oK0BYBwn6cGwspghNN5E
         Y80Cm3QlvVks7XYJELNB6i+yOQ1OnSsxic+SBBNNww4Oml7nc1jWDreXsgIHAdw34TZB
         5csOBuCPl+LAjBUd7Ts/BDkKGaXwh8Its+m5/UzPlP1D+4avysD6hUYL6xbr1pkqLnoh
         MuHg==
X-Forwarded-Encrypted: i=1; AL+hErEYtt+UY2iuidYsWEIHZGe1W5V3Bvf8DGPjm3GTUFY6sSLhLJIvKjioS8IphU+YB8hrPidmpv5PYlURLrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z81UUSOwJclinQLKTdBHAYmh5Ir+5dCVFdc87IXkw4BDAobzQSf
	61bEPCOQESHx9a6qAzeG/CGt7N5Dwl8kbupwcX6UFWF9XX2nPpMo8WgyYq1BtuGoYNg1R3mK8J+
	3kwxRN4x9gEvR7CpBGU+kcHYf8kM7sznWnM0IiGSw0BZdlualH9dVgzg5I2eKy2qqzAmoK5/5YW
	I3gq6cqKkh826eF8FMbdjBbIIYp8Bl6LLrFeytT8OnXg==
X-Gm-Gg: AZFdTZdAOMeqLte9d4sR2quzeENpgmb6GfNd/zsjdybxUQpASEPlxl52PQ00m15jkek
	u7B4ZuEld1QbjoTGvvxFbmeTm+Cb7d4J5toAsWvYeh3/1OLSE7hCUTmyq+6WEohQxGQVLZu/9OE
	SbhMotRqK/0QfjQ0GJPNx/cLojmMfGyfoUBc4WigzdTn33mcoOGOcJ8bGr/+oUueG5pfCBrm8qP
	0YA37gNejbCxT5OeaJXRA==
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id 46e09a7af769-863f89a4761mr15064530a34.11.1796747144330;
        Tue, 08 Dec 2026 08:25:44 -0800 (PST)
X-Received: by 2002:a05:6830:4107:b0:823:38f9:ea5d with SMTP id
 46e09a7af769-863f89a4761mr15064507a34.11.1796747143914; Tue, 08 Dec 2026
 08:25:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
In-Reply-To: <20261208-msm-gpu-defer-v1-1-682b8e922b1a@proton.me>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 08:25:31 -0800
X-Gm-Features: Aa3M54otMxGgMbtzFrmseVAm8DWSW8BKaPYTALJ0RNtqRWWnSJJyD5pJ-IzPWmg
Message-ID: <CACSVV02ys240rvG1qTHd_++sHxAj=evoOKB+PrXb6e3fSvcmBg@mail.gmail.com>
Subject: Re: [PATCH] drm/msm: propagate deferred probe from GPU regulator lookups
To: devopenm@proton.me
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: qksG7EDpp_QB0ASKX9T4eLS2Tr_sGN6l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfX5v9ZBG0XK1/6
 yR6l4E6ZeizlW4pOfwYb8pO5g7AKd/UnS5IUb3ggA7k6DwSOdJ7Y7SEwiGRUyLJQjX2yycs0kBe
 anlIg7LF948PSK+YBAIaV1QSFNzDGfY=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b182f89 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=fiv7Q-nWmPEJtBAxR38A:9
 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OCBTYWx0ZWRfXwCMBjgoIWZfX
 sZPQbMIsCxKeGpyE0LuMS/QLqqYiLRPJ8E7fXxoQUTCZ6xBu4jWV108bSABjeFMOgO2n8ZSwn0e
 2ISQCkI7tyVPuiFDZmkouY3qokOJfE8TRU1RcqukojW47cNP4fFA5iEBAfP/SdXh1JotlD0fazv
 JqOjSZ0UGGjNZHNrr6pO+zeMRHPpC9cDx4B4Qh+jtwypVi71tRE10But0qlYaryavh2jEa8t3wl
 IJ7Bi6wVA0SvCi4IsIO6/3pN8zEhpmiVjDY15qiEPcM9N2vPRMzfJF1ceS1WG9L9C/W9M9ZNG1g
 Xu/qztJPAd34wLciuYbjWLFyK9DpnkHZtwYuM5Tf+WITvhrWBKhXBpHuGzdPzdASdOzPpAPrYrL
 bStXYM/56n9KhSypr/mYbyeycdzOiRnih4w2gyC+IKcLWYTVJ1nCrlDLPioCPZBow5fYk/VEyGi
 6S3Ldb5Kl9C7f+QMuOA==
X-Proofpoint-GUID: qksG7EDpp_QB0ASKX9T4eLS2Tr_sGN6l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080058

On Tue, Dec 8, 2026 at 7:31=E2=80=AFAM Devon Openheim via B4 Relay
<devnull+devopenm.proton.me@kernel.org> wrote:
>
> From: Devon Openheim <devopenm@proton.me>
>
> msm_gpu_init() treats every regulator lookup failure as "supply not
> described" and clears the pointer. This also hides -EPROBE_DEFER, so a
> GPU whose regulator provider has not probed yet never retries and runs
> without its supplies.
>
> Look the regulators up with devm_regulator_get_optional(), which returns
> -ENODEV when the supply is genuinely absent, and only clear the pointer
> for that case; propagate any other error. Both supplies are optional in
> the binding. This also avoids the dummy regulator that
> devm_regulator_get() installs for a missing supply.
>
> On motorola-montana (MSM8937, Adreno 505) neither vdd nor vddcx is
> described in the GPU node: the GPU now probes without dummy regulator
> warnings, and devfreq still scales between 192 MHz and 450 MHz.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  drivers/gpu/drm/msm/msm_gpu.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.=
c
> index 831911904..a8b80c6e7 100644
> --- a/drivers/gpu/drm/msm/msm_gpu.c
> +++ b/drivers/gpu/drm/msm/msm_gpu.c
> @@ -956,15 +956,23 @@ int msm_gpu_init(struct drm_device *drm, struct pla=
tform_device *pdev,
>                 gpu->ebi1_clk =3D NULL;
>
>         /* Acquire regulators: */
> -       gpu->gpu_reg =3D devm_regulator_get(&pdev->dev, "vdd");
> +       gpu->gpu_reg =3D devm_regulator_get_optional(&pdev->dev, "vdd");
>         DBG("gpu_reg: %p", gpu->gpu_reg);
> -       if (IS_ERR(gpu->gpu_reg))
> +       if (IS_ERR(gpu->gpu_reg)) {
> +               ret =3D PTR_ERR(gpu->gpu_reg);
>                 gpu->gpu_reg =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }
>
> -       gpu->gpu_cx =3D devm_regulator_get(&pdev->dev, "vddcx");
> +       gpu->gpu_cx =3D devm_regulator_get_optional(&pdev->dev, "vddcx");
>         DBG("gpu_cx: %p", gpu->gpu_cx);
> -       if (IS_ERR(gpu->gpu_cx))
> +       if (IS_ERR(gpu->gpu_cx)) {
> +               ret =3D PTR_ERR(gpu->gpu_cx);
>                 gpu->gpu_cx =3D NULL;
> +               if (ret !=3D -ENODEV)
> +                       goto fail;
> +       }

tbh, I think we could just rip out the regulator stuff.  It pre-dates
genpd, to when power supplies were modeled as regulators.  Which I
don't think was ever upstream?

BR,
-R

>
>         platform_set_drvdata(pdev, &gpu->adreno_smmu);
>
>
> ---
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> change-id: 20261208-msm-gpu-defer-926885fd3407
>
> Best regards,
> --
> Devon Openheim <devopenm@proton.me>
>
>
