Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302801;
	b=cnDP/ZbSveZM5ajGTxyLpKoQ27WSXOV9rN1wh508KOtnaDBsaTUujQWIhI+gf2jqdwvg
	 g88wnVc3/w0hnR3lEnFKg2J2DShw0NpTnfBMFQod6bL+ZUn/7Tvnvw5F6svcGbocdVCpo
	 kDuqMxAEuQFEseB34afhE6YkAawiAaBW5t4eish0OHYny7FSETb8ne31cddfFgYfMPQpS
	 vE7ssvx1VUR1BQdgJ43/D0GZfQTW5DiT1ljduDWoV+bwfbp6IW9S1MeWFslidoQ4iVHNJ
	 h4SJqUKDzMJkm9/x3LcQMxWPTzUCftRZDlUTCVCHoF+Esu5j8o/InWGy4ekDfz4QLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
	b=VF8JBFPKwlBBnkFT4hgB01GHI589l9ea6XnXwcDblLbwQhut2jDgREvJkbPY0YYOLVgs
	 7esfqaOPXFbMk85veThtJYrEaRp8zw1MXOyI4DAHQv2XxhzxUrwL7pZBuq3rlQ6cQ3n0K
	 q8ZQP57LO8FLQtr+WTcabAmi/xQR1pof3suqv5nk5pLNaVEd0ryZkh3whvEQ0ePG4EKKN
	 OZoZnHiVXEQT1dTDW8KxTN41iUu6N+9oGX7otP5w3r9J78DvPXIr/tygDmqtmiJ7v2Qgw
	 yXvpX/Oo23V/fZ85z2G6TlZPHl/3u82B0VVykDruadWrdBgfvqJZ9Obr8ZY2ma+2kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkPrUoU4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+5XQo+C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345CF606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345CF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkPrUoU4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+5XQo+C
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGOET1684259
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=; b=ZkPrUoU4XSlVOjK0
	MqzpP2Z4MFycaXnzabSQYdi+b+XqUmBIp5p76XKomEvq4y2KWFKJIop5NTAEnJQN
	nBupbsdiY8niL74wEr4D9VLQLhW6PN+SQwh1bN1dFqWP1u6S5SJnXqaaEE1VO1eL
	hVvq+nO4qJDMIEUOhM1TIOQRyTBBsx3lH7ccatI2kzIEw31b/KYBl/Cy1Y2Kh1tH
	PY96DrPNehERl3ITt5xFlVIUVn+EjO4q0oTvtfrTGYuV8yMcAdrtAx10fdgRmVgF
	xk7HVFOkl/y7YnPx6Lzsr4c/kFY639viaeTlpCm6aarHPOFT+gKHGtlTiuMuqcwN
	Z2I1Yw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durns6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:59:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso37632001cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302797; x=1796907597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
        b=A+5XQo+C9anTl0EFhwv/YT6XY6NxIKa6JxV7ArLvZGjKKLpXt7Lk2dIkwZ4d+PtcbP
         tR2UvvVo3hKdRoSSB7AKIWc1J3l9xu8m5DmdpIJZImYyen2mYGVXfwGM0mM0OMMJU+sL
         j7kBMC+WKWHcZvlNXv5OpWOxVDJaXLYZ857MexJefwmUOmMtemqlZj9Pc2znMkuROfia
         z+5wvEqG2+JbyXVDh/ix3Mamc57Hawio3eG/lE8sqFENdfphhzuaDjt5Lokn8vP5ya13
         N2wC1RiYmF+jJJQx7xO8DymTB8hUedIxGG8fWZbKan5RzYS1N7Fa3emgu9OnqkZL73+2
         K4wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302797; x=1796907597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
        b=dMIKsVYbkxfcm/uC29CscUf/4qPMAqZlcrqE1LZxUNI9Jqci9Ib2a9M6FTKYmBT75H
         vBnvr6vBq24sltBBsj3qQOMHSGUfk4455YLubYz1I0hweahNpBZwZxaxp3k8stUEDssz
         uePM3ckgtzKjDazmE91NnjrmvUdrmq78xhYwM6rfVxrHwRLSONpNQoPj9+aXOfqBkhxf
         fAZMtK8ZOss22pEcFQisq1gnAC/WbWbpPQ9uIaaWtV51prJz13rL3w6QseS7emyrZMB7
         b42iOiMXb07MRnOJ4IicgTFALuN9lg/s2kX8cf1YmQDWaHkp+Wqqz/5bo8X77LpCjJ80
         XBOA==
X-Forwarded-Encrypted: i=1; AL+hErH0P3yJlHNfm/gABpFUQdm9HHeyjmFOb3qUlzSIRobSOr1ICwSoz8g6QJ0Jtka4ckDEI1iO7dSUfzFUUGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t4CEftePdwODVnBlQOd1ANUzMPfVlNC5/JRr1WJIw8T6VtbLF
	o7QqNoKPSdamkji5+g3Wnhzd/JDYLcQePM27PCwUdjCm0hgaz1JS81M3FhNIXm4vQdyb9UG3W6U
	yhVpKn80FsnMMLPMVkDH1ri0xHXHpUMG5zq+SsVGkcFZErHXFXBvmMxJY5MirGqp8xn0=
X-Gm-Gg: AZFdTZetJzFqZIq2vYg6gfP9E6IJ3k7aDgiv4LIh1bE8dps+cl0EXzYbDhrD0mdNSD4
	5GYteDcFBAA1L7PHh8L5yEgD+nqqJBpKrOBXKFUUqiu83lCPzCyaiJSYH6pmXfsq+fGwB3t3vUu
	AGEW+bz1PLjmMMf39djkFLT9LNZr7NOZpg5ZyQxOKGDxRAFJZDw7svwDHKE1gREZyfDHlEGp5o5
	+BBUYNoBHGcebgnqz/Q456UVqndOUb4rzDikfoFpuF7N6StjdHv7P+RpcMV8kyig33/Sy2AkBt/
	k4KT39XVZ+odyePc8fIWtFcWKENlhePFOvuAdg4SP5inkorsKtHdRKXJ+qYhd13pQcdY3L5lt7l
	MB+xsHqXgtDE4bJa1uoOPMp75bdkXtQ1dSchA39vPxNqK0MTwSKPs9GHLJu9e8jDl9S+uwA==
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr21303351cf.1.1796302797403;
        Thu, 03 Dec 2026 04:59:57 -0800 (PST)
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr21303141cf.1.1796302796977;
        Thu, 03 Dec 2026 04:59:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm539285766b.52.2026.12.03.04.59.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:59:55 -0800 (PST)
Message-ID: <2d9225dc-161e-4efd-b8f8-0ce33c5c0137@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:59:53 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OPQf09jjIMqEUv7MQTKvpHfP5gd6NtXU
X-Proofpoint-ORIG-GUID: OPQf09jjIMqEUv7MQTKvpHfP5gd6NtXU
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1167cd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Z6V4XK7dVeOJASsImWgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX5Ud7lln7jGC2
 twnevc8FiJbqdNJ2OkNhij4ywM9+5O1SNi3BROGD5oUdrGQcCBm19lIek5FZTLSFx/x+2ykrGP+
 COXXWvF1raFne1g+h0NbJrdics7M8saCqR0K/mN65SnBKPlhDjFojxjE0upcFOsO7myTNbHoJkP
 K96CLhqEZuk6bMvmFTu0XJafc4KXGaHZ/HQbbUBI4dPLoW4R0i8E69dccvDrLyHpsqZ/ZmTw94N
 +7XHAIPHs24CBS+uRnNWtaYbaeIqgeqtE5nTn0NXNjuiOpSUNgU6fiSzsu3huc36tQ8QBNYxzra
 cpeCvC2EZo9fN/VRbpBOGWLwjhdMDwTJIV4wOKcbiTMW5mYn5CZwHXGvzzKN+gh1Yw+aMR5v1nU
 m3OiVtIpSuvfMUKPmFnMJn1SLD5XyXvSJDubJDVOyFxXqlUjvaqK0esXEveVukXR41R0LL14xN0
 epSawrwpBMUMED03W1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXwGioxQFPSnow
 /kERsimw/g1ThuA0WRZgcvp1BN0tqVw2jF5oHxbzy2fNleeuk8hw+0ITuRptPPc1Hui49r1l1vx
 FQ8GB4b9r3AyluOIxfz8j35rOZT6QVk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Add a PMIC GLINK transport instance for GIO (General I/O) which is a
> new communication model used by the SoCCP battery-management firmware
> on some of the Qualcomm platforms (e.g. Glymur): it turns the
> GIO_OPCODE_BLOCK_READ/_WRITE requests and the GIO_OPCODE_ALERT_IND
> notification exchanged over the pmic-glink rpmsg channel into a regmap
> and per-alert IRQ delivery. It registers as a "pmic_glink.gio"
> auxiliary driver and bound to a new "gio" auxiliary device that's created
> on GIO-capable platforms.
> 
> Also, update the client_mask to additionally request the GIO client on
> Glymur, which is the 1st platform to support GIO. Even through the legacy
> clients (battmgr, ucsi, altmode) can also be supported using the new GIO
> interface, their per-client bits are still kept with the functionalities
> continue to be provided by the existing pmic_glink.* auxiliary devices
> using the pmic_glink interfaces, to minimize the risks associated with
> transitioning all of them to use the new GIO interface.
> 
> Co-developed-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +static int pmic_glink_gio_write_sync(struct pmic_glink_gio *pgio, u32 addr,
> +				     const u8 *data, size_t length)

Fold into pmic_glink_gio_write, its only caller 

[...]

> +static void pmic_glink_gio_init_work(struct work_struct *work)
> +{
> +	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
> +
> +	if (!READ_ONCE(pgio->service_up))
> +		return;

We check for this, under a lock, couple lines below

[...]

> +	case GIO_OPCODE_ALERT_IND:

no 'default' case below this

Konrad
