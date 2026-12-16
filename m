Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425292;
	b=qGZR0DLia7ynBtXZ9OWyEIuFdsiaU2b/VOlTyVzv1XTHnTI5nWlDyuzxev1Xf/e7EZOr
	 +cKCaurksxgwBx/5w2RoB8/WjA3AZytmZtPwKWlSmYNLqO9cqoD35lrTBzWCbQCPlYkg4
	 wXN0BLBK8dvXyizlGY8hLdTa13H/c8nYTilodaAaVVNfvQqRJQ4XJxC8Kqbn2UlZFE4BI
	 v0sJlN2he3JySbCV+CycfCQ/Q7sjczdBf+b66XJHXfxIkRCWwpO1yMnwMnbEouq7vRvEh
	 ruCZNbRx6CllnAaUZe7jFiLkP/YkiOknWb9KdSMgPosPbuf1P0tcfTz1wP8Jv0n5xwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
	b=ZLwnqDN/k2cneZ4n41ubU8GAGMrTixnZKvPkZ0kM+SFP+h2g3dPRT8bsuuWYjSeP2JbM
	 Lx/JUh504H1qxMisSqm/u7/TIP8D/X8wc5sB76njkSWWFfYsXGQuzX7wY30poixj9Q7ZC
	 J28sZ2i/gL/tJ/Us/OeSO0xCl5QLHbJMgokMbgmdtzItSQZSmvGaJxi004XgK1wJhp2iN
	 FInRjcIbHKi3UQOE9e/1UVesXVzdP0ZiKk0//Q853UO8rJGbgRlrTxwdAD3SP3Zxs43R5
	 wWpIf3VPtho/96g7jEq0lFsFTUnlQRzKYsn+9YuxO3/aemJk/a+3mYiJ0N8FUM+OEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DFC606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DFC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MsmQPaoj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c+9KmfTK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMgu2030862
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=; b=MsmQPaojtfFd5Nvg
	2rTMVFCmzzPX8n3p6kRKu8yDa9wphjYlxQvcv/M4pJKzB5D8q8/Rznt8/Ca1T6+O
	RfDTWiMDTXyYkVytxemwXIUuYlP2AqGeIgtRbYuO+zAatZwPRaOMfo0ekUIs9Bnl
	LAEtVMtxVXJRrJbB7uDZTsttvtlw4FQCaB++TL2wdKwhqxOCRgdb18/kbdvOwbLh
	Y/Lv7+07Omfpeu/Q8W0RkEjE0oLafEaH7O4Ln8NPqnRtr04GiRDZMqAf4DkmYXC1
	CZ/RjLvyAicj5J/P7pyZqO0lAMHdePcMaNlgB7ctMLrqCnwkN/prnLNty8fo+D1v
	SAeucw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjgwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso2739581cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425290; x=1798030090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=c+9KmfTKf9hevGTEd0+DiuKPgJ6dkSEfMS+Sc5DnUt8oJJLOl93c2JL0KG3wIy2VfD
         /UIRKkjREd3PyRK+QWmbjT/MjiBikKsMVHlq1b97jFD4kvnGJZdyLPuY9nSfvVOC/XuO
         PR1542pffWjQ8pBU0dLrY0BaGoaKCscOO5pLCYWeMgJvktm6mHXVKUSQvOrjv8po0+E9
         imIqy/sE4+/74LfrfiOhGgFGZip0M0XbO9FKHWs4f2de8paONZIWYRs4awbHxifY2L5J
         vDYPwRcqdpCCSlFmWOxy6BaeORYtxXxnv3zJLmkqQ5wsX3SSyuS+815KFUfoJuKp+eRc
         K4Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425290; x=1798030090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8E/os+PJyvAY8jpzEk7zhZIJmDtCTMpVy6ataujavro=;
        b=trEm77FO8MxbIi+j58qiEKut4v3ch6PtEwvigdLamKtOBKbFR6oQq+TiG3CMuJkm0p
         LGmJlb73D567Y2ozTth+d8bW+w/iQIaBi8Niz/WiiasRDDnKh18gyP6TqWNgzQ2FLDsh
         5flAc7kQdkFt+byMlp5A4HhRd2Xh28cX2BkHt7tzuYnZvd0DdFl+BSNVxMct913z2EQS
         3OOpHa70Qg5GXMCLKDwUTd41BYxMy03l0LhtfVaiU7lF4bTuizPZkcgS7w9tNoqeL6EK
         Lh5ZKi9LYT9cEK88t/LygSsBEkAKEt3Z2VEOqu3sA6wlXWUSjz01AGbTox8IYH3Z2BEO
         Of4A==
X-Forwarded-Encrypted: i=1; AL+hErFuE1PqxnrVGohV+CgnBURtcbq/YTAgvKzjzUpjxwRmfrC+liFKwuTG6zaVMCTDjZKkEwLNiu8x/jNzbk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoJip88OTR6xKSpREUOybEr6mdig9zxUfeVdrQZZfNEXfDJCmQ
	bn4QGou1CEQGsRNNUNFgmdK6Foijy+Xn9hozpHx5LC0GA93Upug9ublwSjengAW/OGrU5Bti/2x
	e32RNiG0p+Ybv8h8TAUw1j9W+Nvg5z2xKRfgRuvdVuSoQcxwFaL9Oizywm/ISuUFUdzUDIXe/Xv
	0=
X-Gm-Gg: AZFdTZeHGXfttEuC95EMdaRwlN8Ox2kK72nV3/C75e3hKq1SKW41flKzLDxlHdbyiDE
	IF7zC5rD3zR489vYQsyy/FHdC8XKA3gDVq86VuXvVtRSs6z5AdtWkWDzD52sgxrdO+chXFnLicP
	ADcWjkyTZoLPEadVzGfQ6nUqbS0pf9N/AMbcJCsFQzI9BL+9ic9/Hj05xRh8QJNiKNEB1oPJblO
	yWzr561xTPkrVshkfZlo4jljr2KjZuCdVVl4cG7bztYWILEKkGvrztqhtj76VcMIX50HZysin78
	JzOeYz0zwbaIkRMmD51faYPvR2tGB+Xes4rxHh/yIw38sTNe0kozQ64S3V/VIeWhDAJoRDR+kS9
	6IDVVFLiIZwsFx1xiJAfmkpkTvJ+V5kvHAhAml+A1hy5kPVE2qB7Y1JptdEsmtV02WjE67RHVyW
	yMfZeNiA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028631cf.0.1797425290361;
        Wed, 16 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr48028301cf.0.1797425289931;
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb2c0bsm76149066b.45.2026.12.16.04.48.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:48:09 -0800 (PST)
Message-ID: <3ea44c05-0536-4072-b9ba-23bfeaa3cc1e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:48:07 +0100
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
Subject: Re: [PATCH v8 05/11] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106-08-dts-v8-0-d91401955039@oss.qualcomm.com>
 <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-08-dts-v8-5-d91401955039@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -NFBjqQ0_Cw5lvuAwnk7Ql_JZCz_Hnu9
X-Proofpoint-ORIG-GUID: -NFBjqQ0_Cw5lvuAwnk7Ql_JZCz_Hnu9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX2QltiCfsZwMG
 O7wsyxbnOE1+F/7RXZpytYeqmWnIPLWKcCzHWef4p+/mQ+ofidmXdYsr6KvlJMk5fF2RmkdfsdL
 0lnvZcrmb0ME4mXccanf4OVMK7btsnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX1ud6Hivnh4Uc
 DNpUmSkQegFDh2q3mtEaLP4PHqv+QuKR3YxG2Nslvq6EzuIw3Nnyi4PN/FDE/hprrDwZOrUumSx
 9AK59HIuGjxh7WExYkvDWOrmKmjJ9BbrE9n0UiVdhdqDsbovF5NAJbgPqFgvEmsx1IwW2Shx8AE
 CbOZALvvOGlqqfA2QfoNtsks1F9LQEWwAMLjH/CxrwKr8h5gKjz8d68ZCIsyxW6v20E2Jnsu/Fs
 2D1aC97VRdfFu0QBZ6NjnEpsG5SrbdV8Eef/NJKYS9Zk6t3J7gU4TUgplULaY1Y6Q+yegvLWVDs
 QQYzKCXC0l6SyL3f1nMjnyYyfTE4yJQ4Zc3CMc2FaObGaJHZWJRf5dpsK2CUw1mkCBHy/MARkp2
 e1CYIvspiVSJoSs95kTfpqbm1vANN+4oRlGzD0muhwf1n3gMpwZUmaSczUHgNGM5vNL4MkHMsHw
 OVEBkDIswmNWjY8ygsA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22888b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nrBEOW1yvF5CWuHdwYQA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 11/6/26 10:20 AM, Varadarajan Narayanan wrote:
> Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
> all CPU nodes.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
