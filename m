Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757236;
	b=f14HyWoK95Q0NakW/0z6gR8PN3RvLu7B91FocqSNsWVnsVgkPnPeVzkdNOmJZwHW9+S+
	 nqPcBuSknn6u40s0aulh1XRbb3NKbZ+2SxTO9osAGA7yi3YZ5//Hp+MXdrHKb4MiHRUnG
	 HECXzpVWU767mpILWN7ItWPPwNVTQaj7+0GvNnK1iGkaDx0hV69/FaFCcLkwCB8w6qd24
	 Z7u0dFNn9GdF4+Bw5Wp1IXntaYvZk2hqbCxDnyEjWIPriu2nGcq1Y9bsI/JHtcuMjRQcg
	 bEK48gzWeNk5xAXbXu1v/kXfslVugmwkrr8qv76oeJa/CMTKrsghYH+6N/dSflF2TJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
	b=WIeY4RVjmx4tcxARHrNW0BWs3bvGKVIRo4+azgi/LfcBWd/fpr+1bIwee/Er7hakGSbg
	 PcQwwLWjI78wfOcpYckR8lhwcVjtE1i49DckvmARRQx5jeD72H0sdX2q9y7OaJ4gYnjM4
	 50QDzhig+AG7SWeSdx0ro60vxZtayKo2S/dcflBcjNfDkCJZApG9SaPL30DREnRLcQ1mU
	 suBps+5tgG0yqsY0Hu60uUoCUeT5d6uBIa/Vn+/3604zg5fBaGtc0zQQlAeCbppC9qrq5
	 Da/kInS2WLAvG68ZRmgpfjJ2WNndhDJslSwjMHsX/5v2PJvaToVB646QcNp/8yPNTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihK7DCGr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXTIUfUl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3F3606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3F3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ihK7DCGr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXTIUfUl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqRgK239985
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 19:13:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=; b=ihK7DCGrsp2BXMhB
	hVWvhFPoxrW/k3VxpDTININSwdvz1gZ0r4mJ7N43cKFO+VS0uY4NpEGF8moXjZ+J
	yb8zva8L2f+5e88T3ZoQt1pd4rAtEwQnDRHvrpIc/tdM8bxWtqOLJqA5fVRoYay4
	1bBkBVcsEef8X6THNeE88B7cIzpwwzKewbC+ZIXtWukXrAFbkKdIY0U9/1g71J1X
	tMambjChVXC2L5d+hrJ8MX3MI7YUbGZhVxzl5MF4VVRrrRchGF+PWSpzN50Vq30j
	BP6PYdOa1jXdOPknNMmzu0EHn6q+tZ/cPuWYP0BF7Fy9xtrWq0E+HxO8m8BNbPYs
	eQfBHA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j1pkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:13:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso129071a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796757234; x=1797362034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
        b=DXTIUfUljeadE/SWRySjljnu+lHqSQPCNb4jp0iD4oneOvTOqNBQ2bIxA6qZbu3cNO
         8IR10M+HXfxPlimc/pc0H/6GpTf46QHtjXq3l8LA68mwmEsnvdpIjH2sV0DwWXbXJ1nK
         QEaL/hF6Yr9gPSt7RGboKwYoWq5HcJ/LNdvsTlmF/9WN+fBratvawjXHi1LaaggNmxdi
         QfOVudf46zvGfqiBKnxwKC+2qtnmd46FfIw2TF/sJcIHVaynKXltxDjLC6/leFxOfa0+
         SYhnbYM1KUtx+FRaYCacJE/IB98npy0SdNGswzjQYfZJ3XFo7kZFRjNR5u8QyjONr6rR
         mKYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757234; x=1797362034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eb+uAvOtr65a63RcgQ8NRvCxR0a5fFQchlDrwYgNh48=;
        b=N11HRwHRy79cBtWTv/B3YT09IB0FV8DLCxRVBQPDweW6fgNMThcDJTtIYjZYpRezSJ
         1GFNWReR0G3CB/W4lyp1bknNGS5CWNXi5qJCi0hyYYoSiPpvHsY468to/oULWBFvuFS9
         +hJQTb12b2PkpXe9bC8S4TKEdbta5t1I3VmSDhK5pYIuYNC7n6ds+1/8GSIH89Da/mQ9
         535qCoYpE2ll2HEgcjiMuLYBhpM2KoBErv3zDotjT+r/s6HIwKCHl/ndvPh5TFQNZcXz
         OjzPBXaRDSj/mDNXtqnnqZ/m350rnC/1hkLS7JhSOQhVOCqT8qOfx8aSbSH2eECVnefC
         zdIg==
X-Forwarded-Encrypted: i=1; AL+hErEdl5otE2HbMq2tmlUK4nFI07T6CosJwIfbfJUW4s1OM3jpf7SfRYL04P7kQqGOyvILXZPPDWw6seypkR0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJPpHAYtD58ieTG5lkKb7PjRdhibJicDhjNmAsIw4rIaXevgEt
	aAu3dPYJ2x2wtp2XzDy8NALMEU9p7zrM1QCUi2Do+0O+CDwvu91TDpeyHgJaZDcJrx5m/w+BOqU
	th3qiEgK+F4B1VQHTiloX9DJlIi+j4b8Mz8PQkJfZsTU7cYa+iiZ2KvQ5iLA0b6mKGWA=
X-Gm-Gg: AZFdTZdTuAlpFsz9EgL0l9jy0gcSEZ7Ihhgr74iM4tVhqq0KCXbSGKU4QuXR1X19vcF
	j/l2ruzVJoELorPBeNAGgg1j8gYaEw3nd5ogIgvhQ4qT1fQcRtfr1HAT9whM1qa7fqSrMYosuGu
	pQLU4NFRDOE369PaXsqdpTS+jYmeNnQZzc/P06LfO3MrF+s61w2OQ2Wfoc0uj3vc11U033PszXZ
	UEJrAZja+dOO7gv5Cisuj8kKw/FroDwFcsrheNtX+7jw5+1AygrCAg8TZD1J9ARSG3uDhVVu6iu
	XBGN8yfdTu3qY2ryj5k5QcWeHAjHMUpWyM3hortdfKcCyTlzhB+E3aoqMOwRnW7zl8yi/kstSE9
	thKO7cb1+C/9ixgTyibL1I3BuiVjRh0FG4eJSLScKHhdE8ulx+ibgjxQQqGOq1GCNgol2Hro=
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr514872a91.14.1796757233513;
        Tue, 08 Dec 2026 11:13:53 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b86f370fd4mr514855a91.14.1796757233061;
        Tue, 08 Dec 2026 11:13:53 -0800 (PST)
Received: from [192.168.1.12] ([106.222.235.97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87163adf3sm158937a91.0.2026.12.08.11.13.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:13:52 -0800 (PST)
Message-ID: <09b40fb8-7f2a-4cdc-a4f4-c14beb4cfd4d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 00:43:49 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
To: Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        open list <linux-kernel@vger.kernel.org>
References: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0OpZJjFMjGjU9K3GanzJ4yxhohESjkAX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX44Wh9yckpO7v
 ZSagBJirYjTg4Lt2R6sMAYOC2YNzxohW9uetAhoeZ5R0Ir8SxEoRHR+yxG6wtLV43cm59r/AaKW
 8h3gl3WHojQD6lzfgmoXv/0imGjozG4SoBv4cAP+aqgMdMgveVO1gSBZFmPxyf6jwUKXYaX9z9C
 7gj4FS+L9SVwDvOvKuq1KRYzZM3SVqubSVIcAr0V8R55zIgL2nYBjf8pur32xqX0qRLD+81OoWR
 rRyU8gYTz6s90Qln3ey3iYiuFBDjiH+QTUQc9bKp9XBI7d5lwwXBNyMfcVZc4gNiAesxcNYLtAu
 Ap2TXDrXyK+QiLvyCjcwqqfb3SAK90XEO60IV8Ppx2QRu86bSVvaPw1MCapcv6Sy/0D6ec2v+Kn
 oPIaCtgpwQjMXCLNiWXhNxYNOYkp6WLMX6bKWttb041itFelJQFAOFXKZbaT9pEC1FwsYj/XkK8
 7QyZ22J1uMnT00r0gDA==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b1856f2 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=5eIa6mayYxW3xQ4ZecIg8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=yTl08c2p5CTR7um7yOQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 0OpZJjFMjGjU9K3GanzJ4yxhohESjkAX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2OSBTYWx0ZWRfX5ksGXAjprh6V
 1s1ehhYGUsAF8RiTLup5iP5iTqysk1elw5w1WOYkKDdI7L+GUN/MwOBJ1bydOAcfDXST/Jpj7qj
 XAZGYcQvM+dcPjaTDB5+AFcGsCosBFM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080069



On 12/5/2026 12:43 AM, Rob Clark wrote:
> In particular, include msm_gem*, msm_fence*, and a couple others that
> are GPU related.
> 
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

Reviewed-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

-Akhil

> ---
>  MAINTAINERS | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 3091a3e37f47..ef2bdda8f44e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
>  F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
>  F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
>  F:	drivers/gpu/drm/msm/adreno/
> -F:	drivers/gpu/drm/msm/msm_gpu.*
> -F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
> +F:	drivers/gpu/drm/msm/msm_fence.*
> +F:	drivers/gpu/drm/msm/msm_gem*
> +F:	drivers/gpu/drm/msm/msm_gpu*
> +F:	drivers/gpu/drm/msm/msm_perfcntr.*
>  F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_ringbuffer.*
> +F:	drivers/gpu/drm/msm/msm_submitqueue.*
> +F:	drivers/gpu/drm/msm/msm_syncobj.*
>  F:	drivers/gpu/drm/msm/registers/adreno/
>  F:	include/uapi/drm/msm_drm.h
>  

