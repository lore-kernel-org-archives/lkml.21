Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027619;
	b=YVbWXIvwhkxgnEBHWJ+Dlma77qZ5ME4u4BUkX82mC5X8LNITXdKvX+i0/fT9KL1U3Q8h
	 HiUcTc5aj9F4Lr0iYYKTCAmahSjiEUmaPg4LN+EVGAMfa1Q91U7hqOEF/juHcQCJEwTrI
	 6amUyJwWb1ialli++VMj5qgZxQRVzMNxyDIwmTfjuxhZTXWiuo0PxdShaQYBiNGhwbuhW
	 PUBpIe/G/o8dUNyiyivmO2MtWFp/OVR7WROfPDoNwz25To7hNXkpp6nGw7dcCN2rIlpcT
	 KGxtLbm3ABBkfq3ZQra2KG5pOHeClJByKXjxNUoQOynH/MfI2KpL4X777Wyh7XOf53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
	b=bvsbBWmwxkFyvuS9BDErqQ8DG5p3gmHJBT7v0LEo2pYnu94BM6/fD+KvcrR7yMXKJMkC
	 e81KVNbEwC5IjYU0XnPr9YeJg0u0wnoziuddtQx81UVCjjvbycLJMX7omgtFK6IhxT5E9
	 AdNGd4V2R7/m7Of9Rzn2Ui8bR5gHdqM6ucqcs43WFfGbMoNnB0QsPAotJgpf4TQ2cnYrf
	 +gsRlJKs6iM/1N4kDr8kDve0vsrUKMxRFbHyBo6i8PD+clfBauUgi/EL+zxuNftPHtnIF
	 SekzT0ikKamcDRfCxDUs9VVLWbwJYOSZKEkOvs8gcNy+wQJjqWayGtGl/nU0bhVItFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B3F606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC32Y6006692
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=; b=FXmSt+eWHR7B9IS0
	oVozOwSzMKCin9dN26ZyCt7XBYc5m3qO939jATjM5DsC7Pr7RFBKQhLqzDSiafN0
	gj5Wj3KmuhQ/oi9OALh/QCszu9zY/u4Rje1ZY/sxAmmV/dewVQmEWJbjJhpm+D1p
	bGFDHBbz5tXxxr4wD0j6F6mTO12YCn9g4cmfKTqJDvQyQBAUTpIUcaJHMq6WQ78E
	nfZ+q3PR1TMeyvwfOIm5Un3vSGc2MaChZ8t8YEa2+mlGbnHLDtgyk5c7ENlrNoM3
	yyRn7Fyi5G8nIa3PwtCcqCayNv5z+5v6bGwdG0sHnPMk8drKZhgfnLouX5hdebEo
	ZNH1og==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp27f1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:06:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so18521295ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798027616; x=1798632416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=WmLiAA4irNNyT/W1sISfWnvV+2k452/sgYhXibTUz8P2o3k3pORnu2w4xVs3rrBhem
         wwjvFV0sTof2xVbRuLs52TpWziITYznv+DfdX0Yu5jEQ7AAL3+YP/MtVa4ksrEkUInhm
         j0HaYGLPuQ6mVqb1mUs10T4D2WHyTaQYIzyQJUpqIb5uQkpxfrM6BTvhyA1olczRS+11
         r9gvx/W9pWp0Z61bSKAMwAydoeS/gIsv9AvI9STpFaeACXAUPzI1eLuxWxA4emvRVhiV
         7KwXm0vHboV9Enld3AJ8Clud8stT5v8ukSIZbgy3V+Y97iOc79rvC0oPbWRM/xm7MO4A
         P6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027616; x=1798632416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=xmIl20i4GuoPSBoN+viya9MzU1tx5RGiC4y25GZ2HZmxL/Cv/hkrZTJsn4co0XSSx7
         qXayrdER0DdpMDGvBIggS8Z1yH3exCMgI+g6ZhlR8xkweVNeDKtjgJCArIMcBksevtDb
         0QV4MKgq5fHeMQsyv4i8ggVM9EvBLVsAzSOXd5LsriO/5TXL0kMZhkdeb4zqI7eQaIS3
         VtucF5W3/ap/SnN9Qe4UxRooVaROagG0YJW772fu0T6svmh7ahrhSN+sEk+imvBJpxum
         ker4KFWsX08PJPO8+t6mJNy01p1+r/LUR3EYwS5kvNNT4lSdQS5+YwL9l327W6/cdxDC
         U1NQ==
X-Forwarded-Encrypted: i=1; AL+hErEJIVJc7sM1/iDHUuqWFEnPUvA922+X0NIOukgHDVFWYY7EQWe5Axo2P31XN+p4VR2Zioits2cxslamOfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdNao9b6HDR0oD8xIqmzBuOp0ee9lEpdxJ8JpgUEXD8wR7SHOl
	sxc8/FEkrJS1jA19O8Mx5syiYbhwK2CFQQsc7lQnKFsBuIIE7MVqOy0CTzEB6CC6Z07qwmianfJ
	CCqSWocWIEhUnufFqajoTxO9XeOZBBX3xzFEHrYm4h3PYTpW23ZRlt7tJlg4jAJ+NnSY=
X-Gm-Gg: AZFdTZcosEaArina+zMVk+T2AiUQHM95u19HSonZcttUFBVNIDNFAg1UkldaBOSYj7n
	s0rs7J2iDx7Zd2VndI40SlEh0Uu/y1enT9ou323uZXPNcfmWvOHAMzGQKgLAJiWH39nOBT4jchw
	Ls/kKJqy13Mp7lh2kZBNY/C0kDjSvAEAjINeD9PQtAElMl2+xUasWnFCmQSBre2wu3vXF6Ky/aH
	Y8fn+VmVd8u24Y1Hnc1Mq2tBm3r9UIulCbRnWEu+QvGOU6GzAZw/bdTw8pciSqoiBXWftSHtBPA
	RscoVwm6Ag39hpppdBuovpTMgqHoPgXGGhSQCj8qoIc3cb89VOQYv/F/7e9YIGuPCZpJE/gAQE6
	JeIbQSFRk+jtaeMT+kKXa9Hbiaa+JJQAFechbSX9A5/46v+OkBqLcR71i3Eelgx8RvzefpBJAOg
	gFt/eL4GWjupw/qg==
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34831125ad.10.1798027616000;
        Wed, 23 Dec 2026 04:06:56 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34830895ad.10.1798027615495;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Received: from [192.168.88.8] ([183.82.128.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm25113175ad.0.2026.12.23.04.06.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Message-ID: <b1223772-0513-4614-9ed7-4857151cbd3a@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:36:49 +0530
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
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
 <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Language: en-US
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
In-Reply-To: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2bb961 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=1VSHnFdfnKU9UjGYDkvCTQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=HQ2DRE5cJ9zgE-rZD6QA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 2DQDJw24jcgxfiFg0WwHmYI1Mjm6EoBd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX0v7891zq89/u
 AJcO44up6o4O+/YY3aee2H7FnqKyBAT4nCKYFlNEJQuaKW9P879viVglSF7lhLZgVBZV/9YpZTe
 kQ5z/SYN5UTT4kDnPHWnO8+JHi33W7s=
X-Proofpoint-ORIG-GUID: 2DQDJw24jcgxfiFg0WwHmYI1Mjm6EoBd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX03X3m+w+QuKX
 M+34doz2aJ9anfTFv7DnLMGAwQoJxgYk4jk/+4hc743msZ0MuhCl0z/1Oh5FhCrv2wS52/g9o+H
 E7tbY0bH3WGzt8zLDVKDA5hKpOjWoqMkn0DLs5iQvhL8NDTvYKEd5xRifJNlqByNNvjSiWOyASK
 ZDkaDUJD7XyP1FH97Exd7jafNR5AfE7VgVfjEyNTh5B3BIXbWRdXVB3m/cGC5k2ygHjgjF594MB
 79EfPHBCXYTmMiyK6IrEtLCSCTFccyfNNkHqmO/Av8PZ8sDaSiEFAJRAAUxm/Rvu+nBYmEq0WvK
 hYcD9TYWDxurqhNJCqx6Na8ao7M5trhCOnUtY8nD51yN0HRoTv7U7kvRKjDDqr9QkvKgDxEEEGE
 f/s+MUJoM9im4xL+mJAJQ+JPDGh567jJxehgjRf07m8o+gKqV2RWS3b1lJD+ZTmNOBfTGhpsSa7
 oj40FTfNBJOmXu5hLCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230045

On 18-12-2026 00:52, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
>> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
>>
>> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..7f15774f05c8 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>>  	};
>>  };
>>  
>> +&av1e {
>> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";
> 
> Looking forward to getting it in linux-firmware.
> 
>> +
>> +	status = "okay";
>> +};
>> +
>>  &i2c9 {
>>  	clock-frequency = <400000>;
>>  
>> -- 
>> 2.43.0
>>
> 

Hi Dmitry,

Thanks for the feedback. I have initiated the internal process to make the AV1E firmware
available in linux-firmware and will keep you updated on the progress.

Regards
Dipayaan Roy

