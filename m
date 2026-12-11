Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980072;
	b=ZsKq7wiTYMFqj2+VMJ9AnrXqe3jzPOTkWLsDf+D084JOddRiGzAlr3CAuqb2YlBVdTDQ
	 0tC/pvBwvYbg+VeQaaUm3u9Xqt41vo22NAwH1KUwkV/6+WbKjJgXYSpah5toiaq76ibPb
	 sindgIM/r8xN5LbRGoJMfrkbLajrugWzVsozxg4M6oOzfJ1GSE6pi/nbIxusmnZ7ElHhJ
	 vDnsEMsLun1Y6ANapVMKkldFEpbFySOiHofOQaMJhtiKJ5RdGhhZm4dYenz0QeCXVdH1J
	 KqSEClHKNfY5uruC8oO0Rhu/9pRgr1X0HrxfSc3yXz6z5SHuDS7jm1LFcS+0HzINVmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
	b=FF8tyATA98pN1cgbuHV/HwffclalhSNOsvA2GUWuf5l0ghmB0Sj7+GzZZrCqF07NA8OR
	 k7+zvTcRWkNzIZWJpMXIHzrxxI70QkcNDdw+mAbVuWh0zgQI61eMUBf8uJ3lKsSBj2SJ1
	 NBzmayYAZa9aG8M+ulyFN1Ytp/quTdUk09JaEZ3Kw5fwJq6UM48Zkf7DKhHGZbhl1/LLV
	 6/AVytK8n7SdcMEBa1CoQQek8YYRQtOMG39BeqG0xxRXpv2E3v1mIAI5hD99I43uSAgS6
	 eVIDH+5EoS42eAK+ZXlEmY+QWBY64a1TBZkg6XVdlNq5WRBbmgL1wMXJwENJtdWcBgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fifXFMpY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E70606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fifXFMpY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDwX3115233
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=; b=PBXcG7j93uB6bN+l
	rjGAmcFjnath1LHLKZIrxV0HkADdNhd4y4H8JTW6s3Ec6nZMS9npdXs52Q+frx12
	dVad/v0sihkpAgy8rLZzMJoLaLfjOKjUZ24nUCWnydwLHJyPjLNfgSWlwkJK75pt
	ztL0TEy80jBiQ+r8NEDJQK19xq2acIDTXqawNCNP0azISglFn2Zi0DSBSM3J3fRF
	/nlqNBQ6SHAA+JEpHsZ4av1Vgk6cgRDwpwaZRiACTdy3w/YkWcscIJ3Uv6a/2rTW
	V6EHp3vJ/bfeWTtNAYBUKwUtAG5meJ8aFskQTYxqiSxZUjVVN4ftdTGI+sIMtGDx
	OMXlGA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htja51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:07:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210ad74fdeso12354016d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980069; cv=none;
        d=google.com; s=arc-20260327;
        b=UZoQOmUQ7FbnXfC1bpt99k4ITOb9ecTWrQNgffVcXdxwWxTzJ+CCYeQZQDQUFGi8YV
         tYgT8B+iREY4bO30MYoaKkciXgAu3q3pATXn96Yg2TQlDNkgFJnKRYAb18A7a6uJGRit
         LV/bE4+NEpio7q3ZV3I6vUIvDotRBF9gEZKlFK+sPjx4C+I3Y7p6ld6l8vLlBWE8KiIb
         bcgdnsh+791dvQQbMc2m/LUzl3hdMmjgj8uYmZfDVNohPgMgzYAowrh7UIKgZsvkatax
         +dXqW+dLKy8O3sxq/T8Ec+8bRrvvTngUuJovEc7ZjCGiRIzl/Fj1+kP7x8s7RrQIP0tf
         YSiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        fh=H7LtV1bdj/j9L2fPe8msquYMXxJDi2WZgvgZCYlk/gg=;
        b=KJMThW5GyLM3O291ak0Oip2uOGkQ0zm90vvw56FoTQrTZGIWekwN1lIsVzd+TTOpoq
         g6S1F+S4xX/CX/TIEB9v7XXuTWqR1/lWWkcnsuE1qiO9ILxcXy1FgzbuvTX1yDDDYhGQ
         yR4KghPcS8j3RYDxeh31rfSliXazMFiaWocELTkCVSWcMrasC43EvASK+si2rTFAErJ3
         j2I8sK2jrbIagTqI9J2Uo397bVvi6twoKN1vGDzgFuYK0CDLYUGgSd0JdSnQ4uqTnVsi
         LCR0P+oQHRprhbTIE7BXFMnhhwc9Y7nxz6rOaQtzQ/DILW2yvgJ+Ofp/zuhup0UmYdL7
         64sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980069; x=1797584869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=fifXFMpYdZi4Yw7ESn85UnFuElFrSB7v/N4CH3Hp5WYccvlVh3Xus7AnIcpBrv8m8K
         M+ZeZ2DuinYKsrOhwhCYuDAHwXpRHB5PfVL0+0s76/Z5XE3dbE90k1qvIiqzbY05UAwP
         iBzhsAAsOT1vaO0s/xo+A7Wz9O+TjCJkpEX93VJ4ng+PVPQZ8XOi80J6OxCnwjTuIHIx
         i38Pow7yo3RlDodwvafXuWrr/kFUYilECLFHSFH5l1DmLInXHMp5B6i4e2pjGg+GvfeK
         czwbGkYzMyw4VZxQOGk3skzvPygkrzsngTmrtMh0eAsBPontxrKghneqYMb1DsFh6nCn
         fsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980069; x=1797584869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
        b=j2RTj4A+EzKPpRfAo+izEqhZrfTb+X4BFGshIv0LcaVWqImMrl/kVsEO1NL01Uw3AX
         0Ng8uLk1EkTNmg11QvOaAASve/9+Vpal5T6e2JatCe05VClSjXDI0t2avCLUzVI1BF/w
         Hk/VBUBGr9pEgiH3G5q6obJcF0pJfw0Rwraslqc16jKycABzeyxdQanW8SFUSxKL0hx/
         CnmnonJ1zE+bjWZmZw6G6+23JxA+/mWX7veSryDpf9uN0lQHUsEWwCncvMwblCYvMNB2
         C57IHSfFfjhaR5d8yo9KMyVt7ZduAMcsttQqxZ5qV2rv2EmhQce0qAtfq+1g7YBSEfpH
         C4sA==
X-Forwarded-Encrypted: i=1; AL+hErEJRfw+5WENzcfJSSvTIWj33Gv3ncw1MA1/QkJUbwpz7AyGqKCFALDT+LY2ffeTY6/mhuoLf24cKrnbBQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyc67dNJ3sjgPkiXVjgblH1JGJHBvTVnAN4iXup0BcXg9DIfsI
	GzYhYKw4hXPiSFhWiE8r3khCKHI7O1CZOdrGR9+2wt0TjE9lHRKeJq02azYV5Yrf9QSIAYiK16z
	e8UMECwVREAQk9IpZlRXTRH1JGm3zEx4ht5cgwKusjbszXmXkh52PmU60HvXxZhyocp09i5CdLa
	FQwIhnSgsD822BiqzAWZ/DH5hE8IzwTUShc37CZ6pXUA==
X-Gm-Gg: AZFdTZdVAZsrGLDSgbWO6e8lKmLxm0yBbeq24G/TDmslUG4qY0sZwfjodZYnVRpTgi6
	j+I3gSjc3xcIBEnkwrxaIAlce1JnVv7hrxL+c5sd5vJf0PBvp6Mi5Eqd9FKepf0yctWlbbexGte
	pv9wWeNAegqIjIsOAMpvvK7Yu5I3xhCHzcEvSflDEuOOF3hb0aQWCgEvbj7xCOp9ATTMRK7/CXO
	aDy7BqUGawbmxyvEq2RomxE1HSSrBWMtkpoLVQAaEUCUB2AwKke2kmQIWr6xPmU75sTNGr2e+ll
	0v67NPSG4w==
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id 6a1803df08f44-923e5280815mr25998706d6.10.1796980069504;
        Fri, 11 Dec 2026 01:07:49 -0800 (PST)
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998386d6.10.1796980068935; Fri, 11 Dec 2026
 01:07:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc> <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:37 +0100
X-Gm-Features: Aa3M54oOuMK3St7EqUU4XGiVD7C7fGV_S3bUUiVjpgu6m_s1wVgOPbbV5tV4LrI
Message-ID: <CAFEp6-2rKM5q4Ntmu0M24igO=dDdnPH3RWK0vvfqE1f-T_NQ3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Alexey Klimov <alexey.klimov@linaro.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX56fNNhDAN3FT
 8IsRk6xXF3mSQx2DlLkcuiBwHetMNh3JT8Q44v5wktSu9otuYWtMGVpLGHYivlc3SDKUVTuz6i7
 QCu19qTnc3Xs574L3467rpp2Skg3okZuH+kL5NvANIrgBoWN1lkuu+inZ0pjqaKOvoMJVumhDV3
 Y889kW8l91Q41+Jp8y4KEvXlQAYb78tnEOKArRFoGZKC84SYH6efQwKCw0GK1s9QAsRcBZ43Nxi
 GaupwYTeAJr5/eCQxj20j6Y+lcuFyrVvPtGVKur5v/qqnQ9pa4iYQQbJUSn90rzchGvzbK3+bBy
 wD4gAKnkgDBGSbzOiSDEoMGrrPOJ517G8GSw0Bv9G3Fro4KqrW2LdwL49XWLLfzFV0TaOlc9PuH
 m0h8NimtzxxLjguIHXNXIOclIVqjlBsnAxQgF2eS3kynJsD2cljZLF4fVFKCLHcHi6j1fxNKE5g
 6zP8Sp5LwAHCPhUC4pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX71coAWhhjNpK
 yg/AObUIBjtrEQTjCiyuePPjKNQh4Q6CVcg1Bqg3zR5Kw4Riz2ak1+JBSwnQ/1UImSbhW1rBVLT
 60CVFgtubFhxv4m5tYF0e6I/Zk23qkw=
X-Proofpoint-ORIG-GUID: dYfrcI95rsOcNV5x1rPO4OcmpOT4VI8S
X-Proofpoint-GUID: dYfrcI95rsOcNV5x1rPO4OcmpOT4VI8S
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bbd66 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=0TDyzdgtnJGO0et78JkA:9
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On Thu, Dec 10, 2026 at 5:15=E2=80=AFPM Riccardo Mereu
<r.mereu.kernel@arduino.cc> wrote:
>
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b..cc76000c0888 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *d=
ev, void *data,
>                 wl =3D AUDIO_W_LEN_20_20MAX;
>                 break;
>         case 24:
> +       case 32:
>                 wl =3D AUDIO_W_LEN_24_24MAX;
>                 break;
>         default:
> --
> 2.56.1
>
