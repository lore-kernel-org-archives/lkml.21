Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348082;
	b=tn38ET0i/kp52tZm8rhDaRf0Mkbc8bBl6CMgUZKEKSDQbrZuJpTlbL1Wf6w8VS5QYCwU
	 RVl6Udq6msoIMbzxPlvt2HObJSm7+lB44WAHsmYc/IQypUmK8yif2av3xdNAs7NVee+zC
	 Pu3bcSk0oTKVzCsRBRjNBmuzj/b3TLXnINm39Wavs5e4pQBXKh0jYb1y0iJfHj+wxcsXt
	 hgKsG5chqealsPL9gVN4VzI9SQnr7kIiVrCRug8wGWis6iJJWjkVehZCvbGqpYein/NDP
	 K/xeu0dwHOHeZSuXBQ8J88cmXyGcHwpeGq32rsts/xvBVAx/uFGdqiihcE2TOUheMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
	b=FtQODbRfeYOSOk0sREfMbvZ7n+nN/E5k6XCpChD7uAR35dqG1zxpTpBqxhrWDRG5OaPH
	 JDC/vKFrqxhgriCT88JZOIqWQ7gKKyDWY524f/b3ARxbLMhAJOboY9CxwsCDbCXIbtaYn
	 UK+5iJXvBUZuB8XMNqM6CcM39WTB7cLTdHtLiuG7nGEzsnDzEDoCyvGM/4vVJ876StMWb
	 KGyMdk2Z5RHOO+w0N1+WM4jaNos+C3bOSG059ufvaOaUD5AhdSkmIrhicnTnkma3qV/1G
	 aUObAOwbVv/gUQ6jO5UGVnOXIX0xULzrWmX3/F/+DMphLwR9iEblE9CUUPNJNi0WHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WYmy/5To";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BA3606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYmy/5To;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHmLLp2W
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RFSX138538
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=W+QFjRn3Pcv04flYtqsM9RJ5
	HpYc2zvHXrfILsdKdKI=; b=WYmy/5ToESE7yIlLpLDnyg6n7fkl6Kzr80tYqgBc
	HMZyl5MYFXoWbNzdc8mRis06yO9ZixipAMdXmPeH/f4y2oga2F/5llFsq2vD6oQf
	qx6hZYPjeUGZY9BHbMm5uA87cXtS9Kio4e8Qt3qlwP51jDulsZ36/K9ogeY++YyL
	/nLwwkmOCYdRJAWaHw5xwiPG2zycfIkVlWkPxnK2S4fV9NyC8tajwX457lsCu4Xu
	IgJOqh49c1Wcso8daS6gawOXPwdgVAlXns5AF+7yDq8lQ3PMax3KNnZViZolNIKD
	HznlKf9/w5umn2vxG7vyU1cyRhYgi844ACcNAGgv6h4iGg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6a0sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:07:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so877178685a.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348079; x=1798952879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=GHmLLp2Wqi3gufQexCYnIeJKln5g6Gq6syr8HyTNOGY0USGw2Z3jJZCVhDk3lSduQe
         O0Q5+SrreagKnfqeiBgve7IdGA/jwa+7LJ5owqvpsLm0kxZq1uaZFM3+iXHdyMZ+1S16
         5aYHnljPwkXG17Cc/RGft5GKAJWzFIg+QlIC3Es6fXzM4JP79/Y2RzRNZIPlyhQIF8w5
         VLYKZKZKbtmtJEuR4weeJo5dSDjdcEQJoKz+btxKrKBZwmco2nLWz4eddU3x8hp8CqSb
         ZEfjcaA/0aJWATkbzOYdepJVKnur2+5A/uln6uraXSgODTURoXLv4wW1I4+Srax7pCx6
         RfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348079; x=1798952879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+QFjRn3Pcv04flYtqsM9RJ5HpYc2zvHXrfILsdKdKI=;
        b=ns+PUv1aEmmEG+UyJIbsdx8F6aG/+ZNh13aFkVohYpHNv2daN0qZt8RD/jRNtRVHlU
         ZVcDSmHhYZtw+MIWmMSW9ONokDTX005OUuO9UyM4FQ0rCNgtrpBKR2KfFMenclMdo1XE
         D1S2qLbeZbTJqqT2jqT5uEriaJAKKklz5BJOIPnpb4dgRgfF3wvRskUNld5MjjLwbVIl
         O9CnDuwDd2vLcfqfPlWq7YAZEt4D6y81XPRyR/0YfdPVce/QcI5NZt+QCDn7BRUe49R3
         hFTZm712PzAHwu/DkogAc7IFir+MTu358R+h3JHtF7kFbiVeQpABnInMP340EknHDQyz
         uQ/g==
X-Forwarded-Encrypted: i=1; AL+hErF1ioJVfDabBvuW0afLBF9HKpb+k6uz5FbhZsR0XArvkNJ56+yrFPIYS84M+Z13QyjUCvog2R0WDEM5RCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAfDVsMUjOi+Ta9Mm/gSL4gNodKyOLvYxISisIvp0lrS+4gzBB
	wn0OcM+Xsv21LaIfjJc5LzHDEWgfMf/yByepsRKH1EtQVWFxxtVn6Mw9N3COknlB8PjR/RocRa2
	TRMX3xrll3tr+zjDmi7KfYdGO8q6C3k2GKHsb8xFIDwiUO3u42ilcEPR1LS1NrwEQyUY=
X-Gm-Gg: AZFdTZfSY8IwjHdYMmwqycN16colsQFxHZ98ipH5m7h3X2sCucM/3If45joQUp9x/3H
	ZZredi4buNyNwAAt8Zdwhd3vCjgNb5rJ3/KYCHWeACI+d6jH2SAweM+cNR6hxsvCPNVN6EJ9HCD
	pDtf+8UGOE55YKMECABpYA3DBdSpk1h7Urz26xI/6KLFsBuHX5lNXkORyl0u8O/rJ4uZRuiOHcY
	WXEeqozzp3ZWm1lcywFxrMhM2oH/JzywIH/TqdiduoVhcCaWUS/asUVjculUzGQhPvmVcKF9kqc
	bHHlam1z4/e/8mngD/y/01YkB7cmMeKetMJ3uCip7DiYJbnxhZnXH0v1rOMX7rbQ/4qm0zl3bGo
	Rz1jJA2pvA4aqi+cMQs6dablpzRc9GKRx6BFS73P9ybAkUnTI1PCcPahKaMNVfWWe2R8eaMCSjQ
	lcdxuf5YBN8eqkUw393vrOtMO8g3IyZKWq/Z9sJwyTPzqc+FW6yxXJCd+1SFFnK/6653n2YCRB
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975427085a.70.1798348079143;
        Sat, 26 Dec 2026 21:07:59 -0800 (PST)
X-Received: by 2002:a05:620a:4144:b0:949:402b:f1b3 with SMTP id af79cd13be357-9562c6cfab1mr2975425685a.70.1798348078656;
        Sat, 26 Dec 2026 21:07:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f964bc48sm155941e87.12.2026.12.26.21.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:07:56 -0800 (PST)
Date: Sun, 27 Dec 2026 07:07:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-input@vger.kernel.org, dri-devel@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to
 usb_1_dwc3
Message-ID: <3pts2emdm6egxzmr45wcsydpllg7tcsp5n2zwg3mwtptqb5zcd@xn442s6mbet5>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-7-rofikcoga@gmail.com>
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
In-Reply-To: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Proofpoint-ORIG-GUID: XYJtjKoP4N52Va88H6c2B3fwKDHAqZPg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX8nfujfwcRaD6
 T0myD+ZI6F3W0oLPOCAK8fxUWwiLPuFui4JN6OyrL7yfUESlXLaaQ1hvQhkBo+/V5RH1svDiLP6
 HK8fKKQc/Eu+P9BQaY0cjbnJsNahLhg=
X-Proofpoint-GUID: XYJtjKoP4N52Va88H6c2B3fwKDHAqZPg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX1U7OJZxE/Oqe
 7iIHn3Ylv1rJ9ffOqHz1+1KT+R9/G9Ti90BwgZs+Eibi3oS5CwWG+7zlBxvZX6iBgKG8xVjfPp1
 MTrZFbblnYrmfT3MfjDP/nmK8q6rSvUmw/5Hkb7IFpfaZScofgS/dP4Xr0tPxkm4R+cDTnwISO5
 WqxIIjxyyNBo1jNnUylPj6/IjpJ4H5q7bgEnnbrD+tMQmTw+ZCVMF288XEBP0xm3uEroVlZ5gfh
 vcW6pY1bHOY/AsOGxHpuApU3/nfa/Wnk5ycS1ikKlZzHxr7crsCUjd3570tKx84EEQ0g2JdOhmk
 EgAEg/ngacDqpPmPQPiqkAfgzhXmp+uETZonXUsaGMm5VLc/nU4PG5vkog/MLcwldzPzY/QsT3h
 StsaIN8XEhkhAUy2WpZaiDOhSY5q6gTeifM3xcPf0QoRbSzRzSQSCeoVhjaCYDKrVCYudgqJH0u
 n31NguSHisrKI+vhJMg==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b309d2f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=CKX_rk4MS5otWgP3oqkA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270020

On Sun, Dec 27, 2026 at 05:46:22AM +0100, Abdur Rofik wrote:
> Move usb-role-switch to the SM8250 SoC devicetree, matching newer
> Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
> boards using the default OTG dr_mode with a Type-C connector do not
> need to duplicate it.
> 
> All existing SM8250 boards either override dr_mode to a fixed role
> ("host" or "peripheral") or already specify usb-role-switch, and
> dwc3 only uses usb-role-switch when dr_mode is "otg".
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
>  1 file changed, 1 insertion(+)

You wrote "Move...", but you are not moving. You are adding it here.
Please drop it from corresponding board files.

-- 
With best wishes
Dmitry
