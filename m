Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987166;
	b=P1m9WITJPmdPcYXV2A3vaB6g9oQ+lRXPn3zDCKXF6eiFAoTJwoNgcNK9hcQOdL0i+/bD
	 tUa2e85hc8dSuSq0h3f01DZK0++MOj1+RoADcI817/4oDPgJltL2l/04PJPs7/spjMJpl
	 Zfu/MPheVi4gtQ5sL/54b/obEYFeacmy9tsFVZZuYxbXbDjLqBAMUuiPVULEeYo15SyHh
	 1uCtppm/9o+r7X+8Gm3srIyzgg46DvvE18XiQbiDzgWdwwTR8jqK8YRX6/opXj4FjxTvS
	 YOmRZiJDiTkFbNlHO7TDeK969C5ttGSZupFg7P6SEbfaox1vBVoHvzuLZ7ayVTawKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987166;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
	b=DjzOj4ursWlwAFwFIzWXTwZL3/1TkE+nqSWwNyWZpEwLAMiFh66J0A1maUty1YX1w8FI
	 Ba7Ps3QLtwXxLLyND8lyD/SMZ+dLfSuQPv0KRJo+90I8t+hy+GWbMSwOLSTUBJ5iGErjd
	 Z6IMOs13zWWJWGIZbU1b2WEMuERJoigImCsWJB1keEu0RWBk7L4zxkjILHMnyPIpKcEK4
	 kS1nnK6qkWbNZA50qGAXmKZWxFNJZJx6DhSSmmoH+t76FjaSX61uWdwwZik8aX/WdEZF2
	 FxWm5d2LN3B2XdGZFF21oy4zHLjIRhJMeQEX6h4IFFghhN9go8AnGETt7woJ9rSJHQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AaHva3RE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7375606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7375606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CZPVUaq4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AaHva3RE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p3bB130684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=; b=CZPVUaq4Z8ll13yW
	A9hSEx3NZ27194AokziP4viNM2ACZGPfBpXXnZ0peY8oRu1PhJmRjdXmWFALCy5s
	w69TEJn2sS4OZkctpEkXLMXv8FN5jEenvaRviiP3iGqhoT7HOFVp07fPx0C8ykZc
	wCw6Yszs+r8Zgkt79i624IfBA6fNHDnRjhyYK+PgHd6KORuUmYndhzS8SoCRX0uW
	WnAWkb9KGgYJejt14HHBv3mp3DKjbLDH509E7T7NzggsB+vQWa9Ne6WTruZhboo9
	Iw4M112Kdp8TzrGkDpNwPpTKxHMGkmtqhHZH4Ui/zstTZdc/RVqw3NB8WyFSNBHd
	rpBRsA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h0q5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:06:05 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9906ce36960so10664241.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987164; x=1797591964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=AaHva3REyfAG9NkxCdh2Zz70a0zzUufcEByJetTfzhgmFpKSL/j6wNYRmkKC93hCbM
         1ZC2h7TZM3rChGSGxfwlBfYw7BGEXIPHM9AuOrAokx4rpRS/GeVe+T6Y/XArNi3hiDdJ
         eVYqW1Yik4i2wYegqT/5M2BppZz3WQQqmXqB4HPlwwdSq8XMl60uCMHjLHSsvRDqMDTg
         QrxRcQf+pSf5Lch0J70wN567PNYlOo3elUIZ9HCsDF3UBCBywoRBEtmcp12Fi3pZs+Wm
         w4qwg73d0H4JD3tJ0bugcfViCIOBV+QeJJTU6FeTVCfbUI3KGXVHLypnoHXgeWhTOjR+
         9kig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987164; x=1797591964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS2gq5dxSh+Tk1I655G1h3na4sqHgujpEXqWe8/87rc=;
        b=aQ6aFDhs2Np94tsZVORWhZc8S2indgcwaXpO3cWgu7DUeinWgLlcdXIFu4eePKPkfA
         c3SjZn0RTghe20qVA6DK7A309t0I5QcfFvIGJ4WQWXkW4eLPyrfL5ElbruE2rhBStJ+n
         xJl8NwFdaSqmDNLeC8YQbM5/Volo5S713FLZSPNGRy246dFhefv6IM6XnsFVcUI5MJRA
         rUk9HDFsW4l/r5tHDbm0mGcov3kFsmXoHR1xz1pTcPmJAiswg6kTxf83WpzQPrSPA01U
         8yZzxx25FaRVpjSECBlKm7kmD1X8cbDR3eivNKPa5vu62dft//8oNLnPo7jHqe37Vitw
         AP+A==
X-Forwarded-Encrypted: i=1; AL+hErHLGAsVl/cLtQgS3y7bFQu6gnfL9e7sKTeMnRuR/xHgRNahomzL4rbZLaqoIj76NO2exgNNFAeXlKJ8qrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7aW0fKShUK26YimwE+2NqUZpnNWMDvCFWsCccb3lvFqk3HheI
	NmNDXAqLXLp+RvD4zDuE2lD7G2wdtzg+W3epGc0R4jvgyLCnXoy3iTu+zxtgzUtDHf57XcKO1SX
	cidNdfBzvbqN4s/sHh2JO3joi4zKi3dsmDoD1/5BrMG3tQV+g2i2hMOh9YZAQcb9Lf6Q=
X-Gm-Gg: AZFdTZfXI+5v0agyjR5twlT9SzT2PhqsXmiLWmHg3viNd9IoVQ5IHOy6TXrBdP+9gGs
	81P2lc9iVcqBUEPqlVkzWgKVRpEMUQpWgDJMK596mWSxJi3Smn7iykBBQU01skKW68Cw9QbZJSg
	Sm6tn8P+t5jv1owO8zhRUVR6RQQ/zxLa59wQJHqenFeMrZKWhhQCS5KbaOdQaq3++fhAPlGTwZy
	ihndaR5dHgWhhAl6nIXodpWsTuNcWZXMJ5iBSMvEr0zFILP46oEj9+ULEew5bPd/raKNJ+CFmuJ
	qoDhKYFdmtqNFeUTJ9LtLAMf/d/3g+lvve0QeD1WeB+H2lSZ0msJI7ItH3Ew/6mrz6/n+SyP2JZ
	EP9UlTMQZJwrATTVPBIBLHZtXaH9PJ2UkTarbFP/vPHP382AntD41JI1PGxN9mOgLLHvcfZg=
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586349e0c.5.1796987163941;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
X-Received: by 2002:a05:6123:5c5:20b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0676cf77bmr1586310e0c.5.1796987163429;
        Fri, 11 Dec 2026 03:06:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm68878066b.72.2026.12.11.03.05.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:06:02 -0800 (PST)
Message-ID: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:05:58 +0100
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
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1exd1mGHg08c
 WzNbxvQHOnnD7t1THhVuXzdyKSSZlk/jGbYt8gTPcCWZT3P4kMW0p25mViv6QI1HVW5zs4ekYGo
 gXyBDDX84tAwtJfwTGDfmYIGBX/F8XwAKHslIDe/UU1pIdqByXlLIj5v8BGnGpsR4AotgDWm2kS
 lL4RHl3sTRCdiNT+EOKgW+o90FhPItpoZ2bmnuO+q4L0TkovEDV/1eRlgx4OnyRrD6EoJOgRoGh
 HavBvwsJSPjrwE/MK49ds3HvXZkFNANDsJRVCufLtp+rrF7hN9X4YGHveoVJ97GEBFECh9/W3M8
 rfWxZxKSchOsvSK+npqh3u0mgWgAj9sXQJd2g2ZB+njO+40K0RZ8g+c12y19/xqjij1Ff3iBQsB
 aacg0/jDzS/WCpUQeNYnlBFhb7dQ3OxX4KBXULhTtejZenRsN1U0lSpvSsQ9xWWnDtSQ61fq8F3
 1mkDZrIeSsfY/6HgeCA==
X-Proofpoint-ORIG-GUID: I3grq0MCWsRtnpaFwYj4efEDBP1SDGOJ
X-Proofpoint-GUID: I3grq0MCWsRtnpaFwYj4efEDBP1SDGOJ
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd91d cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ReDZFTIDzEE4zWO0opkA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX9JSbZn5phn8G
 KdrpvSVkyZgYpxqaSJm0n2Xk3suXSSpwKNBtMHGrD6PYCl3F7QVlBucM8E19tKr+GwUX1GtMSvX
 2hi72+An5u5x9QnJ8HLm5jRRal+Z9YM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110044

On 12/11/26 11:53 AM, Nabige Aala wrote:
> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
> MDSS revisions used by Nord.
> 
> This adds:
> - INTF_9 and INTF_10 to enum dpu_intf
> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
> 
> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
> which matches how MDP_INTFn_INTR(intf) derives the index.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> index 5b7cd5241f45..c9c297ca080c 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {

But DPU7.0/SM8350 only goes up to INTF5..

DPU8-12 go up to INTF8

Only MDSS13 gets INTF9/10

Konrad
