Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417793;
	b=PwlBimw3PqCTXhs6SRLQ3+NSeNBSFXKb39Vokw+Pq+dTCRgKnOQef6gyrZiYNolEYPnh
	 N0eI4B3Q39C2eTLd/f2rjEutlLIVpPLngDl0E7CNjQnH7CWBDoumnHyh9ZqzX2xoL7n2C
	 obTw2WjLzGniOdTWaQN9MkZ+HHc9giUpypBwK5xBnGAdwZ4JirOO1h2HrUGnwurdL40PY
	 Zy3w0VQwy/4WzryZt4BKDA+r/O88w6lLxXg/UYes5DmXVLUYl6AnxcbnUNiHYWUt5bmjm
	 Rb+Az/vqIUXXDE1qVhWCHleW+6zvPU7KMxwXD5nuqc2xWVNxYXDIRcWghS6I7oN8KRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
	b=Tp0/OPIVw4J3gMbSs2AecYBhP/non6OLKbJ5n5VbtP87Rb0qHRHeOLdYeQWZoGBykg8T
	 u7ds88JBdS6DDKYApU5Wu09xnd1SZmQMmkt1dFehMdA55ocjFYJeb7KXXKuJab8z4naD9
	 7iHU2RVz+pSJVFsZYLeb6bW1IvXphYpMuuPfNal14QArt5RRGNcgkEsG62na3OXQZt/4z
	 anZnWIfHhMAE3Gpm7HLW85TEEYSC/nbYi3QB0Fges+/qZoCmqsdFwweaZf1FQgw/JE6F/
	 m/FKnrO1uXHr6vRn+aF4V0RGaTgjix3ZM6L4gjgGLMIe32y6rE/A3f4Bww90EKapKKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0596606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0596606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYLTssuE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBUekLc8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9qEg5009131
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=; b=ZYLTssuErVi9eDqS
	1W96CYZhBLOZ1W9J7WWGYXvIgH6N8kSN5ku7vqzX65JE/MYr2NPQTMkqVPXxrOvv
	Orp7NR4nmzp8apAFxTPr3igVT55e5J4fG6I4XtyggH04sEwylcObi2WfP24KkAJg
	fhkZEyC96F4wpcw+lD+5mWb28x8xASnObLqH+wwxDQ+GoaFPsUAvFcuGP2J6uPA1
	lwUPm82Y1AINsYOOQ0zgDZPzcsIAo4GlgdBGNUB+MOYX6HYNqe9jMmOiw4YUs56S
	QyVV1IO9ACI77IwBFVloTlwV/kkb55xRGebKy4NhlDTV11oL3GA75kPucVFtfBsn
	EOHG/g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0g8wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2436721cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417791; x=1798022591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=TBUekLc8IHAjw/xwfEDrO8j7u3WNWealW+1SwJJ7XqkMjHXuQzVs3mMHyoMHXfr9Kx
         tjeCw9tQEdUvCPp8q0TU8vG/ajDEQbvsPv8dSiPTxqIV6lOJRaIe2v2bsiGDI7Fw0f7I
         3CivCqqkLS7T6ubNlfVd3zVZVMT9hflbcC1JsFhQ2lB6Kr12BdBrAoFda1NHhFT397lS
         P7ujD3cqa/liZhbGkk5dx+f6hQMhpwunUnN+U26Tu6ronQsYLxCYINNCvRwO+1vx7qoT
         AChx6gnri1UzEY8BRNTRuDbPOQ/vwePeEyxOrbiY8Czn/BuB0Jn+SloMHVmHPeJOoZbF
         bbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417791; x=1798022591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enKJ5gXW/SVNmIxdiV4DmacW7QNQ3xpOQ7cpIO0o5Zs=;
        b=aruCkA2nzmTZdzUW/8ki3UbaCCiJNF2Z2kPY4+LrcqbS+9m84zgauwZM1XGRXgh3uq
         I9VutVss6P4rBXRrzDZjDJ6gLQFPaxDlxJwMehwp3pYTo/smmyJ763lWA5sVrxXCygMO
         wUrozrWyU2XbUl5VyLAePXhQKw0yt0UmAL3O0slRZWjugeTZzZh5+TLV9bvtzEHL1r8W
         Nbfuxmkpjyx/pAedQNd/pKFOKkXKr2Frozgis4f9SxiDMFxY7K+6sdkhLlbBxd3taovm
         5/ldNrQq5L0X8VWBUnQI1w0a/qxIO1O0N6nNLbT3bMDZcI4J314Xz2WA4GzyHrdRbtqk
         C7xw==
X-Forwarded-Encrypted: i=1; AL+hErFt8P5KTeq6zvMDJGw8FYWfMsEWnP5d3iDgWBO0oYOXir3Yw1yKJuKyQUTZxRarcKsSazqpIF/1Rc7LqtE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRC5Uuz0ZU5k0yxgGxF93i+j5P8pE46VygFmdVTi42LAi8/se6
	ZJ5/h9YvytjS5McV2YOiyntHRG2LdevtlXfmC7IE2jqeRijjlKvxQIN8qzSplukGGorORWDTQJB
	GytlOLpOwLFSqKzIlxdl5Xc5cSu1XcFXT4It6NiNaJc65d+ahwaoMqC4cGyZIozek/JE=
X-Gm-Gg: AZFdTZfyhHOHJ7knDS2UM3N/hvUGGzZtL6AlrL/8ysNLiV83fsyIQb2I/KUa0OmctqZ
	j7cFedFiVZ6DU8etPHRq6Fo7wYtOIFqhqZcbjTg35BUr1x4QXm4nARHMhZ986wTfYZS0bbJzRYz
	w+0qP7tet2JQ/VOHXbtVc00fe95RsH79cgDnT3PWN2xEv7XtpePcM0gW93vjLVC2CZ4rg3Frein
	U5b458kQQO4/dCYBCS783MJo9/IPKHxwGOYMS2ObQ9s2ELdE2L7tF8jB8QP4WLQ8+8kva3sWTrB
	Lq8bF95KmxnDe39B1mY6Ez4t4sjy0BSG5onRiVeuVClQ4WQi199FkYnYZJxusaLMF1Wqzi3K9az
	Y2w04+HtD/zlLWgy+refphXzflTDLKuzMt+Sw1YvaIqZ4w/JOP2WJtl3gv0YRaEz/GntSW89LZt
	XbyKnb6Q==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52156241cf.5.1797417790996;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr52155641cf.5.1797417790427;
        Wed, 16 Dec 2026 02:43:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e93546sm66360166b.26.2026.12.16.02.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:43:09 -0800 (PST)
Message-ID: <a75eac9c-32f7-4b03-86a3-e508dd4c0042@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:43:05 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: sc8180x: Select the v4.0 DSI
 PHYs
To: Roman Linev <admin@mswin.me>, andersson@kernel.org, konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
        linux-phy@lists.infradead.org, jonathan@marek.ca, lumag@kernel.org,
        freedreno@lists.freedesktop.org, robin.clark@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
References: <20261216103243.345527-1-admin@mswin.me>
 <20261216103243.345527-4-admin@mswin.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216103243.345527-4-admin@mswin.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: umUBCHD2_umot4Hv0Bi2bcyATqsbtLaw
X-Proofpoint-GUID: umUBCHD2_umot4Hv0Bi2bcyATqsbtLaw
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b226b3f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=-U8I2oWEAAAA:20 a=EUspDBNiAAAA:8 a=C08z1z3bs4AeFZs7KPIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfXzXpuCG0BJ7ZM
 cKA4vWn5OrJlakxWjoBBxVhf+JaqvH4Ywcc8nqznf0t+14KrLxtWkBYRW6Lua1po79sp2rJ3SCU
 QZ6lbbsOI5g3Ruif/21nvsE9G2e55eA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MiBTYWx0ZWRfX9AkGSqb4pvp4
 /Pt2l1MlZN5n+EdtrR2gQcS7fbUqsPXX05mHycc4PJRlK0uaTU41Bw6z60A2gabsoKeVdqxsRb1
 nQe5wV/ZVViy1SiCFpOrRRHAXZJ7u55quoyDwFiO5+T79Swf8X+87FL4B9PGgaqdjEfzHZ2Afx+
 jJ6yWm1YXTBKc+5739KgknFPAwrgP+7GJCE1x5mRuVFWG/7HypdpF5qv6V9NQpuRPyIW8OA8X1D
 ZSJnFs5lTz0FF1K4Bojbq73x47eMDnFi2lv/wrSurbVOxz8iDgMPAPR7aBWFD/ZFcDx8gUFhXCm
 ATt8snsgs20UKJytD4qPIV7HV4unoD1HJLGI4puDDBkMfTj4OLe24VzglN/WXC46Vm7WhzSUG4f
 JoPM86t4mldMNL9FgtVNF6c1L3MQ/iPbUDSRHFXxb4Q1vTOg9ew+96hvLAdEMoHz/a422rM3YOV
 wWywY2vlv/b0B0nT+Cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160042

On 12/16/26 11:32 AM, Roman Linev wrote:
> Both SC8180X DSI PHYs are v4.0, as described in the downstream
> SDMshrike device tree. The generic qcom,dsi-phy-7nm compatible selects
> the v4.1 configuration in the MSM DSI PHY driver. On the Huawei
> MateBook E Go LTE this leaves the panel displaying noise even though
> both DSI hosts bind and the CRTC is active.
> 
> Use the SC8180X compatible with qcom,dsi-phy-7nm-8150 as the fallback
> for both PHYs. The SM8150 v4.0 settings restore readable output at
> 1600x2560 at 60 Hz.
> 
> Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
