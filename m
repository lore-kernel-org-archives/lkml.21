Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589389;
	b=QcsMD/0Un26qLPJlKF1hAls3ePE+mnF6SjOUiem0pgGpVvr05cHenhR2kmgcXghCNm2C
	 GL4HVwRq9fugOYr6tAPfJf4nrBxl/6vg+gHchs5/fNITM2RETE9mZwEZJEpxEkLVmRVnz
	 92g4ugOy2FgIEMrBvqXn22BLdbWLlsUCoKH0lblRp/7LyEmsA849VmH1JSJEj1/LgBKb7
	 X+VMPpoA6N1OkgVIkQRUA0Du7nixoSOfplOkzx8xfVtJ/kOPp/mwCJai1ke41Z3OGfUqI
	 sF6aB8oDqHYhm0EWJQPs/8FMzlL6uzx4Jly1RRPIzjg+7KJ2Pn91DD3pYPLy0XDpgmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
	b=NLzAgCT9zYjYaSnlqSaeAA9JTjUjXTFMc7kwhBB0g9pTWfmfnVdVOfjoFGo2bJIjgX7z
	 LGgGpf8rLc59EVpbx1Fz0lUqDhL+uMGCm1fIYUvDsgoirn3/KgKWRH4zC0fUfZZzTlV7Q
	 FHE6ZENBdbCRxfVw3tWLeU24povclHMIgVlxzrbq9yrjuAU2M4GH6eZnBdazgJp7sqv6p
	 GvVcL9aWiJ75a4wpPwHXr2CEBAQKsG/ymsI5oBlI6mn0rRXsJ+tjTzrV/aBiNae4iEzyV
	 3XX3ThMNLQBUuxt6JrFVp8MawieJsc/4WhCnZGbUUJDomIUrEfgsPYziqFY0jDrdctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ys4Ip79a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNKe8ERE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAE8606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAE8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ys4Ip79a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YNKe8ERE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0Us923013
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=e5d3UYAYQRmFEZlywJ1VswrC
	t9Cy4Ru/VwvO7NTcpFg=; b=Ys4Ip79a3RY1uIhHlni9X7cbkXFQMfOK98AD5Cdu
	hvTFwIRKCg+15G7/eHdAiGEIwffpSPWgYdOKzZU1YEulDUgoyR/9hl5bPni0Grnj
	kveyAE6XVJHYaIUS+nYU+PvcnYTZRD6x1GHrlakdJtnmWyv0WtKuQ84dlK2xrQmY
	N5JUUPZJpcL/reuFKNaTrwKTCaqlWLfq/Yn3JXPvtiX4w7CLD8f46gCCnLAvDpB0
	p4kC2IPjWaU7X1/w/ixbu0ax3/zgaT6sOHOyuI8nfh12y3RgBOwDigzyDpbEP/5S
	HTHJuOyAypBU4o4eASWA9bppa4L/ScfvndX0LKh9fhaGKg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu4fd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:23:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960131b4eso384191585a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589387; x=1798194187; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
        b=YNKe8EREq6xPXOhBA6MgPux8ZmSPgh6+1xAF62CwK4Su7kSjBradXWulO7fOnmgj6S
         QJdBoKEXwQQy+Kk2Uwhe1TxUYtZlQ/Ju4h+d6UsYtpDp41iqNbByrBs0SZebiiIOkRR2
         HWtMp0aYXJ+J+ECAcx7xKzMTMoZrUJqII0eyoJ4SDYQmCUmDj4np/ZcUeZVNZTp/UyZO
         OgC2WH69vhgf+bAoxJWswXzBJmXu8EfL5u9TK4cbv+N62YuBTjw6WvkNH9JF6mZGKhWE
         z7ylvnEcAVLcWrZhUsBrQT5y+WOjrgjEsHyqMD42gREfZOczGTIVL5MKP7akKKAGEhKZ
         +Trw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589387; x=1798194187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5d3UYAYQRmFEZlywJ1VswrCt9Cy4Ru/VwvO7NTcpFg=;
        b=PAdtRLsqqvfCphuh1ykomRk7NaYWBOCWMOjxcP/ms1TE/hdJEKY0o0P3ZeqKk5Dlc0
         Q+Q738dzVHdBTOb4vBVmzI9z5lrhjl2rRW1iH/2lpf5HpJ2Uk3UQbR8GEVtPjyPx/cvH
         zmpcTI1pidg2pK7rP7yQg+S741G0hPKjudRzcF4kxoeWUN+QcdTChCsQBpKBzvOoxqRo
         OsQZnlOZp1FgWq9XqtySy+EgMOpttWqRcK2kexqeSEVxWre2diNWDEUicvUteCksKzT1
         GyZjAxqYiKwbsdulUrEhGrvIb/5hv7IC8p963/X90qFUVHVNMPGWgW1bDLJaW8PRWGab
         Pkjw==
X-Forwarded-Encrypted: i=1; AL+hErEVVHKAhVJ08Mn3U7426GgP4MI/ALkd9SVVklMj2Qj9s886M4Nkjqk6Zh2cIuIzCGSnHUtWau5kZHgFeZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuW55CAezcX6uLBnIHpgb660L/3Yn1oUHCfDZx1mhDstP0HwCo
	ssaf48zXKy1mmSt+ArJ27aKOkvRoqPexWGpjMddQXYxWLnugqRQtxm/UZrjmY9oLbDiPiGrD+Bp
	yrRo4yKHacYGX1202gvnMqp8Rq0TD8Q8YbF78WntduFQQSkbcnal7kveEWidtoCnLZtjC+ml0dl
	4=
X-Gm-Gg: AZFdTZdFhOdb1M3haH9xcv083WRMo6owqO72EIGgBOaaCqnzSQZBS83DWSak2RkJ0nt
	5/G7jAYSUXpQg1t4pQ2C9NAhkaNPoVcJ09Fdzg7Cry7uMrRL6+98tQjWF1EOqvBSajLYR6vuv5s
	sh0G0154LEGbkV83CXa1FlC7Dn1ishE8MhU7+oD85B8MbzgtZCjQH9AtgWYlF5nDvZ25qq+dNL4
	Q59wXM1ZGmrywnh0wOk1KR3gvo5ACgUHlQKIZR2TCVf2hNcvMRJL9zLs20sa6KeN9m1Iwuo38Cv
	ephR8YkgEDU8Hht2Q0JufoQB7VK+LJPclwUWeVvdOxp3gRMJ61+cYJO1lGtTkIeGG7vH3tdQKsD
	PlM/OYDVTZrxX9nZTzRSFqEKScMf4JO1wCCX8JIbPPuVWdmvUsSbUvJ2sG4m12MDrRsc0otX0Iy
	sQsLcAWC4djixdycCcBQ+MmLrMiI/5kuFrdFTeyT1+6PgUaECzN5VzEjpTCnjRpnyO8F5LrRRb
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id af79cd13be357-94f11b00712mr880055985a.25.1797589387012;
        Fri, 18 Dec 2026 02:23:07 -0800 (PST)
X-Received: by 2002:a05:620a:4447:b0:949:569a:a3fa with SMTP id af79cd13be357-94f11b00712mr880053185a.25.1797589386618;
        Fri, 18 Dec 2026 02:23:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027240dsm2378034e87.9.2026.12.18.02.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:05 -0800 (PST)
Date: Fri, 18 Dec 2026 12:23:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH v2 2/2] drm/panel: ili7807s: Add WLED supply
Message-ID: <sugcn6bus5zy2jpmxzq6ozdj2fjkorwqnwbhcutrdrg6d3orwl@guzdrnbi7s54>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-wled-supply-series-v2-2-8bec8c11c578@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b25098b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=1UDKoyG02TZBCFM8hMMA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: BdK1BErzwHh_Zw2pA79iUWS2uy3GMx76
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX+XAOKI2mPR+D
 0i/YF+jwvwog5bU4UYPCvjrVt+f9UwI2f4yDYSI+pEqDZ8EuoqfjNFHQf5ERe+xEvygwuLu0Acj
 JT4RGyL/HTfIm2cP0CmaF25ZwXrJMmO5zVOY2rqcd4z4MURK82FKT+7WAJnvG9MvB9228ypwRQb
 dh+LYA0pHQPCb1yz5lFVp7XNwUvB6Cq8/x+EwmQzfJBnCjdlnIOpE8IQC6VIjPvgoXfshOF1ty/
 yxMsXc2y9IwwxkgWvxWQDCqR9NIWVKbKd8WAC1UsZd93X44dZ9eAlCGboNOk/2WclW/yvU47ssX
 Usta/OBFcDmbVm4siH/uTMk9hWFfIMx7fpkduWdS89cfIKxVehHZWKR1tKp06TwdT1ENxly+KGv
 pp7horIdSBJgXzRSHT7p5MpB93My1msiQrIBkAd5IiprJeSznG0NPPD2V9+bcGP5gwfJshl/uWB
 +8QYvKccxtQ5dYZkFuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX8GW1hkivD/QI
 fXZLu/5rHQChBB4IiwGdS26o/whLPRvax8A8Qj1HrY++6nW0aSFEkux/nQ21j7NGofDjry3k4L4
 hPy6N7xWU2V/aiqTHr+v+hI6xIpqL2Y=
X-Proofpoint-GUID: BdK1BErzwHh_Zw2pA79iUWS2uy3GMx76
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

On Mon, Dec 07, 2026 at 12:59:30PM +0530, Arpit Saini wrote:
> On some boards the panel's backlight LEDs are driven by a separate
> WLED driver IC whose enable input has to be asserted before the
> backlight turns on.
> 
> Add the WLED supply to the panel's bulk regulator list so it is
> enabled and disabled along with the other panel supplies. Brightness
> stays under MIPI DCS control.

As Sashiko commented, should WLED be on all the time or should it be on
only when the backlight is on?

> 
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/panel/panel-ilitek-ili7807s.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> index 12b491b0bca4..eba74f2677ed 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili7807s.c
> @@ -38,6 +38,7 @@ static const struct regulator_bulk_data ili7807s_supplies[] = {
>  	{ .supply = "vddi" },
>  	{ .supply = "avdd" },
>  	{ .supply = "avee" },
> +	{ .supply = "wled" },
>  };
>  
>  static inline struct ili7807s *to_ili7807s(struct drm_panel *panel)
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
