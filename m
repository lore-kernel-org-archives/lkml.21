Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343154;
	b=YVRwFlHbIR62GGzoZkXXgRvYRHZ3rHa8rAln7AZHiezmGOR9/WnGKuMi0zmuWnpkTLR/
	 Rv7yT+J/DI2Iat6lhDGV+HS30ivuD4mSE8n4I4+F6NCfpgS+Gm0mz6UyGNsO9m9dggdqs
	 ZMlkk1rZ1gVheMSzC5iqiYfXOc/FjSfsSPwsaer2sRv8yECierrGFxD8ZHqAt1Zr57caC
	 9gXCC3e3FkdSjFsPJ84pxh3W3/OuIiPij3xPj9+r823OxmchRvhzkymRVU2s/M+ATs+1U
	 IIHUxIG+5wIA3Oq1z0xZiTLV+dw2EZWn7oFkJDTFpiY4A3v00HAFXGHLYpKZkArPM2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
	b=gucA9ry/fmYO8Yeu29UR27Mtp7E24CVcrvQzBYxy9W9qnFjgrYw5sOqxSPQ0Ct13v6aP
	 Z0oqpZYmrlDW7PjWHCKnKr6Fr5Gtr42EJrVjHBcX/YZ2PaCwFg9sT59x3uECUAZpSsO3Y
	 NpG0cy48MVOLL7mea1CXm6SyyIRbqsdz5HI+dUzPIezQPrGkKrXVwiEfPMgCL0zsNNF8I
	 pcUYLfq9Hwxsq2Le0xq6eqwvKkLZ3G5cQrPew3Ae7dr5nhG/e1sDiJUwvzXtlPoEGFk3c
	 M/8JCwNhQgn7HVfLDY5SdDCrVJEu3tTZgH3h+VRti9PckMMw6FbinjLilP/nwzESFew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC15606A337
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC15606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1cm94090859
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=; b=YLPDqwuyX0Cr/7Rx
	9kFkN6FdJcOr2ATkeSDVpdCQkzUf7+aHMLH2PghZQgrxGUXQkuWRqAcQsz0Ss8RL
	P+svkmjr8qPEEGoOZ6b8FfGrPsH0et5LOc8nrESOpPCRxp6UllKNdY3107D77P9X
	uPX4GcCJQIju7VXx+bTBhUYQ7+Myq3Zjfn/AxOdsEp34IGrt7Si2adCnB18+EHjN
	u7M6+2793G4ZlkcbL34mTzcxc5oyUMqrNnbU3q958+yIRdb6uuAZXcq1HFWsIdZ4
	BHoYM1jsVy1YtT1Bqi8n5u/CZwFh580DFK9Fy0KucXnsykDI4qbK4WlpZgXuVj1L
	OEhURQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbpbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso205124485a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343152; cv=none;
        d=google.com; s=arc-20260327;
        b=lrIROcgVwjFh5tHEdjDC4xq7e/dHMW7CmWDG7W64Ny10QMPpnbXH5gXjfpvwo1MUIn
         k9ZQvJhUcXGPJ1B6Tz9eqK6eaP8RbR+RjyIW1aYNGVNddG5VIpoivdgzvqvRULessLx7
         pIEUPKH4ojmJf57vTkDXk+H+M+2ZBaVydqO5Hw3gmPTg0bsrpe/RK8VbgGSwdjuRyezu
         p/b9zHGPXnkFgBlBcICRN61mejtuF7ZbAk8hOeTmAFtZlp+nOoeZIVSUcZecQN3r3GME
         TRNS/Cmv2txTbMGVFu6syCZa7CEcnGaTkVK8DfXUEt369iuTuCUgMO8I4QnzPO2SG5RK
         JzuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        fh=92mPGO1wvUowasM3+GXLbEiFLCpp9ZgdxIzwAFLDNTU=;
        b=LKv0LZrtJKRtAvD1cJVLrsfVihdwxp7cluwi5N8v4r9fxXMLuqaBv7iLDyOh7H49Dm
         t/omTBwwzChtyfhwby1xV3pK7CX4/wE/fAXlgrel1c5w3mbeDOJMvBVYkbBeeoDimdgd
         apeb/r1ZWVeWrEHxTDTo2JKK5rMO2qBj2NjfvXokr+CcALpS8GDsi71NDMWplVDAIE59
         +AoUWlMnpIGg1Bd3UPG8ERhYD2OAM/ZZvuSShVxQmFeXE49zRwjw9aIxs0VybJXGohFt
         44K44yQyiv2jMTlxZ33/Jd0Ki+Gnzq2OF2YZSU996ctAKBG5FWfC3+1yLEs+kdzMd9wi
         cbnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343152; x=1797947952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=UOHiKDgADqmqoIQ1A5jf68CHYBmevlqkfc0g44vjGHUPPHNjDDsnzBLYNX5IHtORGV
         wMtlE8QAGFHLjRwYHyUX6//gORKbv+f8bHDKqp/QiBVhH6DQAvG3ci+444oUZQ6zuNUn
         a44LlEIDUur7hDkPD59dI7YozCdRJAIUcN9te23qdix86V4Eu9x8LLtwNtLX5+ljdnZK
         LhkECiK6R8cT20rZ4chP2IC6Aso0bWq2P2MJhtZqT96xv/JEyru2cYQdH62GhywDztnH
         PI0X2hBkDISt4cr9iknFqHmWAgaahEWMYJLO3GT+rYHEZen4nJbrHPgI5qkhYP6DXAv6
         O7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343152; x=1797947952;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=ba1y4/cWPVmdNM3ZVbdd+4hXTvyj4VwfTz7qVNsYE66HVhPVrKyV8twCeXyRd8oaoX
         jW/Q/CD5d2YkrD/IPbQEqyffkZhoT3sPgicka8DidbbBVKa8hjgsmS+igX1Urty5/rFc
         QihcRl7xnYtAK85E5LZXsvXBVkjuufDTyLB60OmLFyoWjDLs9dr2y6DSPV5lPkPTVYQY
         RIFJ5cxcEEWHiQYuDRFZ3+YlcIknpF68v79vfAw1OL16o6+xwQYalwGEzH++uVYPmPcm
         qkDvSLmuY/z1rFRghyVI6DSW/lufHaTibQxNeGR+kM9ffrV+A7EIBqayW7UFhK3fJrfj
         Mngg==
X-Forwarded-Encrypted: i=1; AL+hErFol7OCI0h12/lVlATbLmDt5DxSRAasuGmZ92qWQrBMBzy3waBB+kI9PnS1sHw0Bn3aYyohKUqYzJRPOmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKofW74pSbDM+I208jVmLlC+88RreHV750Stt6FyIbKwXZSSAa
	JtbWLv/jmttD+8fIyaM8KzMOqJuiJtPmmlzjcnqMurTYCsLfGYdVOaJWipfzj/xpn80LSBgbWV1
	RuVnkiCQhioKaR0uWXENjejFmlCp5EQJRHEAS3oVybz9ti6Ykvo0yljFh5sezOqlLrPKxJdGL5m
	OP6UIaRgDp06gw/bGgRHQX4vw46AmmmoQRPqoO8ICL3K+CaC32PYEb
X-Gm-Gg: AZFdTZdL7yI+YL1YcUNK3Gt2vtq/Msnb/OKawHkjPzRbCj+LH3csOkVYpUFLkxHbWea
	rq1dDhMsxt6X1y3v60NUx67Xr9+R7hbR4fJVSY5EWMMID7yzxgeYAdKRBUTYsUB0wUoDV0PH0f7
	gyQ4JefVT7u9KqCvuPOdIzFJOnQKWivN9oMDXXoxOdY3vpiKfgF0CqQhGd7U2M9Eq2bCKB1MtUK
	PJhy3Pa+4PKMTTcnqNAK62Hjx3hTOP6wb1Rs2rv0UBie5bAqx4vkeqD+W1SkvA0LwBtUA4xPwPK
	pmKyUIgy1jMkbX1uMRrc2rnGXrkW4YX+1XRt/GI=
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id af79cd13be357-94cad3b7c56mr416689185a.40.1797343151752;
        Tue, 15 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id
 af79cd13be357-94cad3b7c56mr416685685a.40.1797343151347; Tue, 15 Dec 2026
 05:59:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:58:59 +0100
X-Gm-Features: Aa3M54qwPfJjjXBiRgAOpKYevNxiD-AWw8w97dgKF996VhiXbx9bqCtVwcA8FEQ
Message-ID: <CAFEp6-04-Lta3Z9KH=Z0mQ8F52Px_WWxg8Udgu2H+5RvcQxqSg@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+I+Xqua15nfw
 ehs3xp2f/wzt9+XN5LT9SzfzpDRdEJqUuQgLw7O71yLlogUELH4zJvYpCAnieHtAMPkcvV7Da5l
 Lb8kmoNGxOSqgNtXfjL+i7uqTmNBXgA=
X-Proofpoint-GUID: xY7QT-gohz75QvimWGJzYDA32MH6b13x
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2147b0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LEQQVRREmqwPgwDVj0YA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: xY7QT-gohz75QvimWGJzYDA32MH6b13x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2OtxYHQXeQyp
 H77kmD7huf6dPeDfvlmprsacVKR3DysqPDzLkN4Iq8k/hB7VGbSjkiWiYXzArwTZajS027j4PbD
 nWzmVILtQtD2A15w34qqfqK1zfj38ra5MW9S9J6CjdnQQJ9ltbpbyirtnNgrJn/N7XlJ47HwSuF
 8ohE50I4x6p+tdD+jr2YlEcVqMlzLx6/wIwmukIQM2vnA5QSQVMjmhmgZdWXahTfCLukpGhDEXV
 zpgWp428+Dp9p9VLAssp/8vsbzZg0infGLj6mlNk7xtxxG9s0Dq0NkDxLdDO7H/iYsAUY7hKbvz
 2jE/ULvNnQ+2xtOyV+HnOtiZp08hfCfljDhHzFQawZCU2IXOEAOHgY3yeu+M5miDsjHLNG9tmf5
 qmzLouJKBPq7/i7pbnzgEZVYkn4ZY9hHkTQ6O+LTcAbkHUFJ8Klb1eeFhilvimgkqAsL4ZD0Gfg
 vVf9E9ctPDhT1xayyBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
>
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
>
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration su=
pport")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

This is theoretically correct.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>                 ret =3D icc_set_bw(camss->icc_path[i],
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
> -               if (ret) {
> -                       cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> -                       return ret;
> -               }
> +               if (ret)
> +                       goto err_icc_set_bw;
>         }
>
>         return 0;
> +
> +err_icc_set_bw:
> +       while (i--)
> +               icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +       cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +       return ret;
>  }
>
>  static const struct dev_pm_ops camss_pm_ops =3D {
>
> --
> 2.56.1
>
>
