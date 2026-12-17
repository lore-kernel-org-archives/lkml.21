Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507445;
	b=3SRmruTUe8VaQkufPFSCymwBh3mNiDsyflmK1r1EiS62NclWn+GZ6AMHhodop9GZQb3l
	 DK9XRjz1VyNsaqn8yx92DHz18LXcPlsc4j6FgulupPnLxbOBPjrKhwm1RiqPE2/UUXhgW
	 zM8fnSFywMHBNgesggYen1XYZngT3W3iRTMhwUNeqSr3cp/vOPo0k0vOb44LpspMWiCrJ
	 Rax43xRQLCjnXl4Z1xegegiGefk/AHc50r0zoAPQtKnBWDNvnbc47yg8WTWIzCY7KC38o
	 j2pfCY9H2Vu6F021Ej/zUqJI4SYKUkCheowlLyxWQ9j2gcpnjlx4Iq46dwFv8AQ3ARw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
	b=TPXA/bJT03LkH78ChltkHLzzL2wlBdq54Z3C2mvriteFin6tMrSs6qrGEu0AExoD6PaG
	 ZzDwOVt4XOKR0jpRDR8JPUN2H6YWkRoO0Mk963Ot5EetoiY/ncdup9fzDtd636Z1j5Cto
	 v4237lj2RpdEKGr4SH77TUur1eJ3GvZ2Lrk78pd7DKxxzxmAwaMejR4ueiZUGasdaRnA5
	 Pq7O8NAc9Nwd4jnLQOYnYGD7mztFWppiFqHtTtihr4okEb/upWdFLI1wsLwpcj5vQEcyF
	 Dz8JZ0Up4r4/bJQRFbMFaQEkWAYUaaGIeKeL4X2IKJD13oKQqX4YxaCq6S8H0+N3azQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1EB606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1EB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQcoC453721
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=; b=ARnu1cjD2NGMpHMb
	Bq51UykTTTR+OFeNU/BAYTcaQ96Iuy0VGGA5pLCq6/CnHA6FNnVOb9z5RTngSXdC
	I87yVKNZ3Xhy4TkWZfhKp6wvWTzoWrpTLmZUtG9ZBhncmSVGsLxT4oZgP9IcPObP
	vU9nS0Rj5pXfgt39p2BwVzY6JaqJimc9k9Umm5sqn1Jv82WeJ1C+m9Rc+Zi6wBBp
	ocYtx4d7tPt46+aVro5nzjPTjyJHKkG6fYzwoKIXZqV1d3+kyb+f/9C8BASQqT9A
	k0FCHYnw1hQk7qo1Q4ZIWE/0WRgwTYi1pX6/eVQVglpNV2Nv3+Smlf+X0ZCBjGJ9
	ZCYxIg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rxn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so526121a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507443; cv=none;
        d=google.com; s=arc-20260327;
        b=YD4pyJimF+UUhyOI06zzY0cCzTVYI7pq3Lz0CLkYPJMsaQY/7jI+HiI1+hbIWCPPZs
         4mzhezMPksQf5LpIg8zXOxdvAsH5Flhk6zSleSgdHw/G7qq3e3Bq9pZP+7MLCMdU8lLe
         xjQt1JaIBv1l2+5I5d67Rc3bJTI+wrx0ughHLIMq8aIStyQzNL3XBTj/dBpkMj3t+Yrs
         3iQBWQGB03fdBUL2wNfkv1TCdmtXQMQ5q9uL4gLApqqe1dmWMWw3Vw2w5uBfG8+JvxvY
         F2GFvH/VKOM0jNuDY29/U4C6EkzUqh22fixplS6jjuRyb+7lYfR6z96eC2t2dIAYSugv
         lNtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        fh=MTeFVzZ6ALJV9iniQxUVaqTso24pbmWSs/zcP5UgxL8=;
        b=QjFwN42QKH17eS+GRi8y3naoA39cXsVshMMrYyEZtKf/kg5GUAdLwFHMkEQg5xg/k+
         mBgf9brxwXq5qDRrVW6b7BbzJVeLJ4jH39NU/7LnETzdeyM/s7hbhb6oOwE/gQzebyZT
         4Tx+Qs9lfbmopiOiNJMj61I/l8b0xMfDIvPIZ9FRjHYGLxX1kjwu6NEsEAEp4w2pZI1S
         MOH2DYjtpL8HebmZN7pWFNpGoZVL4qZ9/xvdLLk59PswJP8yOVZXdgWiEsdiNrL1K9eR
         botOmNQVcentkm7kXX9/9XN2t5Sf5hI+JyUY7AEHHp6UJ/ikIttcDYFV9hgBAN/U1Xsv
         an4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507443; x=1798112243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=QWU9ZtDirr4EzbD/tZDXc6KylujSJ+YRi/fLU1qbHVGEVNlFaTbtT/zs0oa8D3NQ6B
         ERXijo2S5ZZvgwMQwpB6u8gkfdDRG4Ge8cFqtBKRc8z0rMV/e6N4y4SE4/4f1b8oDU3w
         QrJLM8s9YmJSw0+Ov4KceNNPdBsLCN0ETE+SlumwcowjwTqgKQCpT3QCCPrVBaxV8x2s
         EK7mGtSTOECulAMtomiooN91A3yJfKF/w00tCc+GpeCvK7wScypzOZHYvc34UVI78ITg
         Lrr7aL+8b07gGVATE3veDNyyeXh2Y1rzXx6HIiaBkPTQQ/oDa0a6BNtYUcmLh7LJsjMH
         Vhkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507443; x=1798112243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=NxiI8LrOk1e1+z4O0tnL5GkZVHNX+OV7A/+L9k7TTsSsqVnA96bEiEkgnOBBECvQQV
         5+eQKpdp1mOrv83R8SxH7L0jyaQxm4GMoNtu1eygAeQPesqt5mCgg9Sl2jgNpbYcyLwc
         ltGtWab3jZinI4Q+hZBXq3X84pa7S7eP/bi9Yo3k2jdZP0r78ww0ZFmfdmwx0DUKAb5K
         xWIixHUmtFPCcRPET1hDOJW71E5GRQRK86xC5oH/nu45ltlbpWWdq1P1jOm9VvJBQT/a
         EI7ivy494GaAzVn9IXNEUqugo+yOk1wL6vnayuUeXeMxR+9uTZbBnn+uML/7S3qSZ6q/
         PUaw==
X-Forwarded-Encrypted: i=1; AL+hErHX4lzRI4WXYGhdy89qHQr8pbl+qPDyswwHkRD53gzxY5/XcNVSWZOMHVnvfAVPJS8xOyZWztC4hFLN1Uk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVH+f7zN6a6sxHnPZKbW7p67Xr0nTidb+1FZHlCezkwaV5fR5M
	5CEMmlgaTDd9KtJxFpBbi1r4xMjH49pBbFz91Jfty1FvzDEfPGaw0O/Bo04Nf9QmrCQSpaXQGE1
	8SW8QmG1UR1PbSblZXiajoQfqE7lA3L+3O5VFnuKcqNdo5Vc+A2wz1y5JQSpva/iixqEoeSj61w
	zrQML8GJ7T6ladGGmaoWxa83tLkBK1KAVonMZWdJMM6g==
X-Gm-Gg: AZFdTZcJv705vpZoKVhqQ5sMBI8iVb6+GuF0/LQLt3vAx/cNwKb97boxItMFpaecIol
	ywiJdpfVAUZ8VockjLWH3vrg3N3cVGc+muVkFShSXd9NswdV8dl4EsLUmN5kD5Au5+rCQoseT6J
	fUUS9Nz2awlKCOgjg+vtKO0bAddXYYL3T4kmahg1JMw++xjGY3gP3jpElDKqRG4o+ToP9N
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id adf61e73a8af0-429e8d9b208mr1883268637.20.1797507443378;
        Thu, 17 Dec 2026 03:37:23 -0800 (PST)
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id
 adf61e73a8af0-429e8d9b208mr1883247637.20.1797507442910; Thu, 17 Dec 2026
 03:37:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:10 +0100
X-Gm-Features: Aa3M54ow1wE72I5Zt0p4lrsi20a7DphG7LXFq4Hk92LlVHGrh15GBTr3MQnxJ0g
Message-ID: <CAPx+jO-q58M6GcfwHgCmu1pE+TZpBtBUm8p_7cM7-BkrM99snQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 5S2NGpoQuwu6JsZEzhwU2cAbs55_vl86
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX95Cok4h4tGQd
 pdTPOZs9ycNQgBr4+4IOT7wrb0Pgnpj7kzWTixJZzHtRNZ/x7flWT+lBQwTB3s59ge/6zVA5zve
 h5+jbYlzLTOpH2mqphDNrqSTI8J9m6g=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23c974 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=dZbOZ2KzAAAA:8 a=VwQbUJbxAAAA:8
 a=YXFUVzDM3ZxDuwo9ByUA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX4r9v1YqigBuE
 vD3T3UJoGM+9eoUdw8k2e2kwNGMU1jm/Wa9ALbIzHjXb4lt4LOkJwGUgFbb9/bV/sZ5+x9r05QP
 htqAHSfkNMFn5M7zsF6MuvOxkPcc3KGrnJpvdeZi8NxVP7aatiVptlSpKlOnswtvHxMjyGAaBSQ
 GK1bh7doZ4wgK0j3IbTo5CYkgtXznVDFPy4YMBv1MB3+ZCzJoU64MIq8vrjde/BIUIbEkQUPEVt
 tT/ZBvC91YEKxrFChmhv/prJqUSi9BtF2datex/ijqWq5M/NXsP8n1YP4brevFM/IYpAyCmWDM7
 EdkMA99EmCFUbLKcQHbZkagEpN3lHvCuXpoMJOrsy+FtRzuSv59Mvz1I1H4tDi5iG/IIy0gc4VE
 jjrtlkHNQmDxBTgpmiJ5sLucVcUrWRMsTKaFRgH7/uCcZgyd26UVvbuUSNjCtq9m3iOf8JVTkzv
 V/PzOoFOmWcOwiG4o+Q==
X-Proofpoint-GUID: 5S2NGpoQuwu6JsZEzhwU2cAbs55_vl86
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Mon, Dec 14, 2026 at 11:15=E2=80=AFAM Jingyi Sun <1045704958@qq.com> wro=
te:
>
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
>
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff =3D 100 MHz,
> uV_high - uV_low =3D 100,000 uV, and max_volt_scale =3D 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
>
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
>
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reducti=
on)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/cpr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b..a8aa3d889979 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1005,14 +1005,14 @@ static int cpr_interpolate(const struct corner *c=
orner, int step_volt,
>         if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corne=
r->freq)
>                 return corner->uV;
>
> -       temp =3D f_diff * (uV_high - uV_low);
> +       temp =3D (u64)f_diff * (uV_high - uV_low);
>         temp =3D div64_ul(temp, f_high - f_low);
>
>         /*
>          * max_volt_scale has units of uV/MHz while freq values
>          * have units of Hz.  Divide by 1000000 to convert to.
>          */
> -       temp_limit =3D f_diff * fdata->max_volt_scale;
> +       temp_limit =3D (u64)f_diff * fdata->max_volt_scale;
>         do_div(temp_limit, 1000000);
>
>         uV =3D uV_high - min(temp, temp_limit);
> --
> 2.43.0
>
