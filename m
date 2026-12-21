Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854945;
	b=hHX7pjATD5jY+JeK4qvt4iCjz7TWQP5Pwmcl/BsIQQxI1/UuSuQ/ZLESTWaJPHft/wVj
	 /0vFkXaodC+HonJ3c/F2I29QdIymYUKew0/HexuhlprKGnYHBgDgKmu53XWF6fIcNOxLz
	 KY1jyE3ZH9oEDTFAF0/IT6EnJcC9nnvMqn3rq9sxxMaJIyzAKCnuwRQupusOgjwq+PxLW
	 2Sgkovz4OAJxnRwl8B+tweZYiJSAgav6kWYRPrIgSO/raCbhFIcUQlbvuCk2cl6h55Rx8
	 B6nNBWl8Ou/115sdjsZ9pAG2SzkB+WTwjmAbykKgaTw833HZ5oWfOIYVsBVsBHzEo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
	b=a8bpm/pxHupsgVVE5IKdnp5EKRw4dj7ub06rRq1JMsiqkIgSTfruXwAr91UxJV08Hkdx
	 0AcbvkGhBGdMIRNnV5Ds4Kc87MXnAA0QUDYzASmtmUldjRnimUnZBWKnQIxGUgk9JJ3RI
	 cXY948jIXnjOHpk7zuQyw5NuXKO0M4ok8tDm2e+cdfoXtkEVHgknbZI7ELxlsZOSQVwQJ
	 lyA9fOnFvJpKTi9iemzbU851tH4YUCXZ4429ujVJZ9XFp5bcgNYzQl2Nop1ezYViac1Ez
	 5ZXGN9axW2DhY86d8/JUMI/EZp1w7pP3nEOL9Kk/aHLnMVqZVKqxPvsmWCLC/MEdpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEC3606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEC3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCqE4068182
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=; b=gUnfIa71tYpl5N5T
	9S6GPApFCbeyv7ZdkF+sZvp7qd7Q/Ba6ENyp7dInLfLrQv+wg9ZMvxgQJ88Y6ctZ
	saBDvzQ85YQ95/Rl8Kvlee8pe8JZcSMzDFFf9uKKS6SB74D2ATNcn2MQL0vZTpQ6
	rvqrF8PISNsVU/fA7wf3SvJY9Yp56CIDGT2lhuGPyuhWoXIXLFzwA4UQaHAKkTdp
	+8e4H5rux9jwzp4aitC7aUez0zHpXHVQnaybDKq5R2GGx79GTYXr8lbToUkX/Khz
	zuxh+nPdQTmAO/HSO3Am2DRK8FItgRIweVPFxU1KvLOobvLgY5xY030i4pQbcJij
	t/5uzw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6s86e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so160377137.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854943; x=1798459743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=c1pVrt4Sx3gH3b8PNEFNx8oLXGNGcaX00bToCClgtc0vLV57pB+S1ScS9Ql+tYqD7V
         PcX/X6k9rcUPSWHfRuNIelqkJC0UUKbRdSkMXntS53RVS2BFqAZLP6KFWGp+mH1C/ON5
         p8tVumNWNRa5pEC6p5V3hCbakQ5U5Ho7m4l5wyDLxadTn+Cidz4Ri/MSwFNiwiEr47tJ
         iUVv6jV3xOUC0GXS+lWr618XknrqhwqjxCIiUwEPpyqqNM5JWve72VvL/OC4fLJ8y6Tp
         ODbVVm11IkFU2TK3sAeHDsYiCwhEHkt1MDMe++B1hDc0mc4GAIsaJKj/xINZUZomKVug
         kJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854943; x=1798459743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=mAROwXVXUJvBehkF9wItaoGr2UqJ1I5t52zgcSDAsDwjUh1jSzvR2bEcVVgmz9nFOB
         7bSGhGrQE3SQ9UbM9xjrCvEhu1JXD8nFUaVO78scp0lxbzMEUbkSnyf13UgBEiH59nuD
         WyMgwzbRuuhYQv+lxo2rp/2rWxB0xA57GbgZQlvvskPDQbr+FosVMeHAKNqV9Z9Zllv0
         kbOlj+laqQP1hCnn9vOqRBg0D4+Vl3adxpr8doHj8R27TLVLE3FRY0Cdf2kmhaGvrcKw
         BQpiliAZHk+XV1tkhPY4w4op3/ZVh668JJosr0C1cobMA/pHWAfkhSfX07sse89Dql1Z
         K3bA==
X-Forwarded-Encrypted: i=1; AL+hErHDUGOIUOw2gaUHligj4OaG/pWmKEHjwrpdnbXLfzszwgDU1rgZB6ph+4qr3pZhywX3tbSFuEkGvBlpda8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM3/aMlgFPWJbQ3Pt0CA0cdAfkL+sZ4SGSG9iIbIjPAAo/YcS6
	XmKw+XAnqVISZwC6BKiWatf8mjdIIyJ6md3ZbkcZQT53hIoqAtdghnvP7eywN2HKErQA8GjM+rh
	842dHaVz6AHT/MTPWMGXYvJVBqwBkv9fpnNtcBlGbmXaQUS4tB+BkH+w7Zvax8k+t/y8=
X-Gm-Gg: AZFdTZd2ao28PvYYjNIA9Rp/KHsC3zpgylQfvmtM9JZYUpcaCk9kQoM2hXuC7c3omBt
	GEVRNlYzhd7wf9FdY4TMfqMU5VoJjBfn2XNnaQ+6IlWVoMRt+zyxB6Bk5JjVoiNDW9E/nh1IdaV
	q6bvQmfrVVwPbD+iM6WAEtZc3rAaG2NNK541hSjoiI66W6WqucNZStpTZwGtTxxHagTs02h5iRu
	xtvOThjbu99AcdmArQuU11+49dG08HqoIIanUICTlYedg5iW4SxNnsFQvVUcPJsjs1Y1ZAiMT1x
	zyMOD0Q/f4JTY75mNFEm5X85aSSzPkk80dcdXrvelzTh5P/7HbKpggHws/Ex5jqJIWWVio6mS4J
	EjKL9wcbzUYAFFl8BVOSI3xyeEfhX1x1oU9uv3llzU02Pt+eibI3JFaRol6DXmX8ljmtLFGlB61
	fNSHq1OA==
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791575137.3.1797854942932;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791561137.3.1797854942540;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1025495a12.5.2026.12.21.04.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:09:01 -0800 (PST)
Message-ID: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:08:59 +0100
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
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
        viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com,
        broonie@kernel.org, angelogioacchino.delregno@somainline.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@linaro.org>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXwwNRZ1CLaocQ
 AeFiEmeT2W85ENZh+saLo4Fhj7LfB5sjqzq4NXWUOR77QVLprkLpPOz3mTIkq7OSqIrLDaoWq25
 078VI2XjW4Pl52HF5L5/BUYIBapaJ2k=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b2916df cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=C5EPxrfxtHPOhalRblkA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: f0UVQtuBjv9xaGMOGCCsfs--Wkr6N4oz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX1Hp+kn5LX3Ev
 Qoft7ORiwbeBk7fjBa7hEXgHKtZUMeMKXljp30Yqxhp6t5HCfMoVy3xCOz70AdrsjyAsQw4f1te
 JiobOT8aH1Q/pTPNRX7D4nYTaUBmiwLjYsZWUtlC0Z2YQKogHI4bvAKZvpmEOPbWNd4Gv6mau6w
 opwz3yYvhw6b9hKsY2XQJl3IrF5tz0FBQk3XIvV+HboTdfcF3p4Hkcz1G1rAg/s2SyIDYN4BfKA
 oZFc7TVCyQflkZ5sRD4n/hW7hApy+fpdaA/6pbxJDpUD06/bjTETttRxEGr9u6ic3PuCsHa8gHj
 DyYxfjrRziFHNImMREtOBiCXjWQ4ry9Ow/DcPGJAF2nGvdHNwGCZ8SJlDLaJhFluG2CoDnjLtr/
 yjJ3FOOKIHZLQZAfjf32B12gTazAqycI9K3wpX7gfhM5v8G7LbPZXBUTzVkVV64sp1lOkz0jubw
 1sOmMU2u8nYKcKpoy4g==
X-Proofpoint-GUID: f0UVQtuBjv9xaGMOGCCsfs--Wkr6N4oz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

On 12/1/26 10:34 PM, Robert Marko wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Add a power domain driver for Qualcomm CPRv4 controllers. Read
> calibration fuses, map OPPs to voltage corners, and handle CPR
> interrupts to adjust the supply voltage. Expose the corners as power
> domain performance states for CPU frequency scaling.
> 
> Keep controller and SoC parameters in descriptors, including callbacks
> for SoC-specific OPP selection and array power mux control.
> 
> Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> Dybcio.
> 
> [Konrad: rebase, a whole lot of cleanup/fixes]
> [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> 
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---

Dmitry picked this up in parallel - can you rebase IPQ support atop
that?

https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/

Konrad
