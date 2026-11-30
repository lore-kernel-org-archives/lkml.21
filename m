Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043571;
	b=Gy95qFz1GJDMez7U3qIDNeiVHRvXxlESlORw2AOqnniSDQv48pfiYwSsTnXq2Sn0S/ah
	 OldTtLGDe5kcKNaoJyoS3DZzl5YN57axAn5T9mp+MtjxvSfEzjB70XSBwbcmb4DYcmXy2
	 Sxxvv6RyGat9EGAHzJIQPYikPuSPt+4Z088Xah5YeMUfVhfWvOMaXT/HQCkT1hsK9hUAE
	 CBbI/nUM7zcd9manCP7i1LnATYrZDPtRWPm1+BKSYnjFJez6Uz+aeVwH6oebCJX99GkCM
	 +CtBpWWv6f72uBVx8Yjs6wN6KF6nW5Mn5IELFPx8kABAk62GeoTYlbmV3QJNfJIV4hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
	b=dPam2uOjDMHwEe+cA0SlYfstJJTCpgvy8YQ8gz8V8WhNNsu07Vs2gqJS3dci4UXMWhq+
	 xajDdq+J6rK6Tcs9QhsRardVvBx1m9QXIXRbyusLA0GQmgtSH0NI0MlZ59/Uwh/Cyd+GX
	 cM5DsrFwihMBtpP6ZcIQBxb1RCZ/uNfNmBFaZUckWPWEP6s80T1TwAtwmoSHNZqjQ1hF0
	 ty0FyZrj84Tg9i9wK42TQDT2GBcGXc7DvPTUNH183378fWcxUOqLx/nA1S3+aq6dQ6jCs
	 d8aI209sPPL/ugbjEx/o9HfpYtsFfPDKwYZFA8jWeKUewQOhAUvVR9HKFPXbl5EsnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2380606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2380606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrC21969778
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=; b=JIgyH698NOHuFUk2
	Zgu8+bYMq6xvI9kxhR4UFwAti0HgZfKT7gg20WXMNlpEGJO9as+IMyQ/2uPiwXhk
	GXwTDCLz0vNRSDlfmRrMm/+is9ew9FKegDelCSOc8wUgmdeYmocW/HbRI/QCo7Gf
	3jrx/o7GvcnaPlxVQ1XLcE3UNSdIaTU5j10yq5Y4VQpSpLjkrsjRtd3j94M55hNe
	hBnQx/L1w4RLXRlizEG3BaYg/Y4fO5Qfo0p/LqeS1eXHumWDP18areWQajVJ1EOT
	kzrW82diLeobbB4DNPGybR5kcnIq2ainU3eNiPP021nwUwNssmL8pETZ6yy3Pbui
	o/RfzQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gm12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:59:29 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0f1c06332so149354037b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043569; x=1796648369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=R3oZpqbMg05SU+I7pH/CxgelG0Ok9hWDMlgEthoJgcoLHBkHzal1h66O6DPWLEDw1e
         t0PFQtRV37uJlT4ItYK/9DQiQdAZncKDeyfdCyJviZUgxApg3a9SIy8HOuCME5jQWAUV
         v6PydoBubCg/BPybKwzFbswgj3C/zDFK899Cn1jqDR9bsvkJ2COsg1Wfl0C0CJP7NHqy
         MnMqT/D4+iThAR0doeV5yoQQdMHfsXtQTAzoBM5ouTHD10vTkaP7r7uGeI/XaVx6fGyB
         uUdPfn63llFj2TyOCCc6NwZsJJaOS+VU2ePjy+ZbLsPKgci7CZi09sCMBTdh+un06xgu
         ByGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043569; x=1796648369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=qmHVb8Ni9nXpp6E9EHEluKoBEjBHv784u6dX9KOAdNTnhBd6lQMbvHNuGF0sjR9Ckl
         UqUbBgpDfIngI9HxvEjciulgk4s2UsTVhmSXlEe2fgECdfrpVAaf+Eq/lP/mxDRngjqs
         x10IVvu2pJdGrHp/fWeGT0seYDVp9hmAjxGOsRmXZWXeOZEJX1FSqd5mNBHmJaLE/m+K
         aJSjTuaCQN2eyuemCBrMjSYumtj0p3Gwdnt5/vO6+LCmI4U6Cd6vCOckBd94sBwAbOiJ
         uAnoYD89BiETTjdHRM4UCTKEDrOMZnjLirLs+n6RcuRUyko/vPgdZgvDENapNH0gpDUt
         dYsA==
X-Forwarded-Encrypted: i=1; AL+hErEmjrIS1pps3/BLpL9fqMUCXPMMLZyty6Q3WTTLwHCCuWTw2FfjUID1siZanG5le5mUipJLLWvz293dlZo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/bR71pbo3XXKvrAWyK7y8vEX6smQy2mQ1pbETi05IoLYkyLgD
	XB/4ARY+GUHu+Y8oXJe3BQHWwlziiNTjJ3ZPdLzi4pgnitazmQ9zp5YCY5+l8t7TKEeHYKHgMxq
	qptbWk5o46Gdi3T9mtgEf6IVoQH45afw7aW+MJH5U4DyZNUf5rMbhffd5zUV5fzHZp/8=
X-Gm-Gg: AZFdTZduqLldaJSyzdbRSiLB3i5EhZioR11MDb+yfz6cqPVUZl1IYSPUMHtAd1Gu0Zs
	nmaNK7nT548E7++JHu7c1CH97sp/2hvCMKQ8IigCr44laBo6JC72/7NidZu8XEffvkqsvl25uVQ
	bpJY2FUss5iJHlvtnY17/Nf04AbmVY5K24MvaGfy2yLViaPNj7w4zJAYrtYDmUP07K2s5sT46bZ
	ycv4WhHcBWS4F/lfKhwwDeqYee+U1/Y0y6ePtChqxl23HQiwz9nBur4fEDPs+q2DeJq1WTKRwDW
	ZVX8f02Uf+qVrJE0PGIoPhI0Rums4Gi/+TJOQOtJ9zJ3/cxx66voQU6xWao3+kbwMyUm2tC1gTf
	Yyk8Yn6UJtbCbgudVgxkyZL80wf85rD4mab2lAdaY8FiHOF7IGr6/KSq908eZl6h3HRxTP4d9xl
	quO251
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783577b3.4.1796043569156;
        Mon, 30 Nov 2026 04:59:29 -0800 (PST)
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783397b3.4.1796043568695;
        Mon, 30 Nov 2026 04:59:28 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm62914365f8f.38.2026.11.30.04.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:59:27 -0800 (PST)
Message-ID: <890e6033-dc54-4025-8d08-b0eca8fd75c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:59:25 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX3JD+CCwVhUbe
 deLpKUpiN44s15EQbBy+qmhX1/BadQaWi/9oeC8yMdaa3OI+znDHMzOinIyD1AVWgT2XVci2CIg
 oK7fv0kdeoZ7I0pyaE4PYEvb3XkLfgc=
X-Proofpoint-ORIG-GUID: PAgCzU_9qhHwpJHLgRIwBA3BrBLc-k6m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX5KjXU/De7Q4/
 ZztFP9w/whAabSgk0qPomUh5nrk3KUYegkgmFQPocGXsWVQbx3Z5CZeaat/aADNpBfs1/jr8VNt
 8JRcohFaHE52A+fgacqfjT6Dp0UJL6Vjy3/tvz5BepV1Ln7+WVzdr8zXIXh61k2Y3+EYg7Ftp69
 u6ZcAdRgUkSmDZHV4BNplefrcqGGavRvTK7Qwz97mu30UqhyqKxcVY0nAZ2wZmXXj0GQKATTMmV
 3MuD4al8H6qyvlm/PTdXs5bKpZn1c9bwQ4kVwP+FhqBJ0NFxdsLoIOel0rcXhAMNQ0mv0KN/684
 ndOaeiWDAu5X9IK4Lf48r+qKOTS8r1tiCl+psOHX2HUo4ba+zcV0rls5Frxs5NRw7vlIWQktNv3
 5t498te5GZBY6YBts2F8UeTzc0aNv7ff/j1czEIflVhP1YOrl0Vx+Pz999aSrIvPP1dH1h0MZv1
 eNYJE69ab58W3YC6Kyw==
X-Proofpoint-GUID: PAgCzU_9qhHwpJHLgRIwBA3BrBLc-k6m
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d7331 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.
> 
> ---
> bod

I would say that mixing these things is probably not a good idea, at 
least in my opinion. I created it based on the existing code, and I 
think it's a good starting point. Of course, I'm open to hearing 
different opinions and suggestions.

Regards,
Atanas
