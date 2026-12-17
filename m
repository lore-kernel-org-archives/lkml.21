Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516529;
	b=hBHo4h5LQCDNW5kn6gDldMpDDvYWQbJnXsHa6iOgY8LQ8a6XBqwceIKv4/mNTJ7OGi74
	 nGuj/ZhPIs2lPhKMUmE2ujbHmiUU4OYIoN0QLyN4075OmIjysV9OHHjp2pGXjgi7Ij6wW
	 cZtjtlNOGU/ibLXOe7Ne0akS54PHvs/AAXBlgRUeJ0PYl0bV/n+mW7qZm2XiYkQRHDYeO
	 v0IJbc86HT29rOq9JvGp3HwAXmPFnloVXPTCsigmP26AbJhXNV6LU6Zi+zY1WpLtk+7Cn
	 2sbDNf3+TKZO1S/pehq7cJYLOY7V39zFwIOD9EWSm11Wggkp3VefqtN+mYGoaydwluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
	b=JaM04QqAkbOBS2V8j6MTypSqpIoW/YPNhgfHEBnhdylUfZNlaiFnSe3v15dpnrSz7in8
	 6uD+mE9vpvDMeKIFqmaXVDa786y2bZxsBVmwZc9iLGJQOJrEs2qPplfiCzoLE5/jksSOl
	 nBHu4IGOL8Okc4eMnAz+Se/lXDVSZ2zuWFB6BbIqxxF4IjENHIbeToNF9YRENrjvzMOLh
	 NpgP57FzXKhNmQsRClC5bWeqNkGa6VaCt5qAqHE+gcRwtAcjtwd6vS+ISga7ICs8Vk9jY
	 mIlDsKZ7sQ1AYD+XcIB541jEqIdrBMeadOA5cyPoD6T5RGKmvpvY+SzHswxyW7d23Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftJg63Fs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C4606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftJg63Fs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBRGWu1024050
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=; b=iplBlMpueSoajLon
	Xz6Q7AIkCCfy9UIYoiJAi+sm3UI59FJ2M8LovoRPWhbDmNko7qqeO3Mu+cvThUfl
	NfDVp1wBpIX5dv4C2PsbVDlj/APu9EK/ghU0JK62jIdQXq96T88Dx74xG03+kWd5
	JqTLc53PkpFa64TpLAeXMRlum9r1UJq8IJeOVewAgJ/bv4R3X33rWreH9lHEjV2k
	tbcc1D8CFiapZhpAwWN6MFwRqeNi35Dq48XnUEgZpFn1ik1U5esh+AwkILJHOTdH
	rD6dW+1KzH2qVQxXpLNbOZn2Jbpww8dtxDyWvAt6mzhZNAm5LBqKsyBUc+201NOt
	t3/efw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3x9k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:08:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eafd730b4so2251691cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516527; x=1798121327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=ftJg63FsAkneYzgj42Llrw8CHVU78yLIqGCe1IK7c0GHp0cW2LSNSaRFqZSPxkYv1M
         Ci35bShKY7gZCJh5N0uIzJbrBKwznuu2RJN8E4le8cRdRTNPOweIHnaAfvs/QXZ7uwGU
         i9/wlmx/9YMYs6qd1q0U5U99HapTviWKKvBYT+iSc6I7s3KhoiLmOSmfldFOYbbPtx2x
         oT2BddbrPAzAQdcYJfeq/ifmxmcEFV7gS6/BStesYS64EBN3kKoNQbVTgV5hMtG5hfSf
         JePXB6WoigUFF7yF2qvB+94N5NUAUmUjKS4/m2SaTMCaMsuCSjKNxydrgVGhPEez7pt7
         gbPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516527; x=1798121327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=YFoXlKXOE4RIV2RxUcmgYDHqBnwHrZ+aVrn8NIToeo3cGILpvO6JhbbvF7SJWogbZa
         K7UNBQotPN3hTc9kBgbZBbhTtzutRXNcVsDipcbSBJbiUlruYhX+BUP/NVNf1JOAGUX2
         kO3n+Ah4i9efx/09DMX7/oky1OEuhJza7JG+JbLZIzVul9wzAoPllAuH7HeB6EZYsYaZ
         WblmMXil7XcFjVMRSJUwLnyLRikPrciQuNnx/5uUpwzA3n7Pm7W+oI4YBkQGdUhzeSh3
         J/ftQqjIbzuGO8W1Uqa/71Vu2SnipqMFp9iwFcBYbkbAXHm5E0SiMcfmRMr5MA0Puylp
         7SLA==
X-Forwarded-Encrypted: i=1; AL+hErGEbkw6pO6mEFInpljFLZQlOfkSiFQcRb5a4BelfD41AigQ0VIgnC4jhLUZIrQZB5niQG54EawS2f+mM6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhvye6dfYDyuWX9j5mGc06UZuZEMQbbE/U9Wg2U22W9V8aslr2
	HcOUnUneA0BIcPKUgjBDEPcdZ2SvqF9PaU/ErXC+2xd0m6y+y0nY/rpcFalJT9Sq9lsAk9L/Kne
	25zCQUWqJO05wUaF/+fZe2vwFDWf4/u3oW6X0nROSRkKeLfMc3F7p7WeGQKfVDL9FWuU=
X-Gm-Gg: AZFdTZf+rtrMJrPcqObtCOZwXFzKTEfMlFHPTX1lnWxo2x5BaD/sfPKesPzxMDmlVJZ
	qiWe/9OjdkeRYvWctYutRSBeMR9tLZUisJIRbJ1g8wAvhF0Ux2h2rQpudccnTSek5oOjAP1+OMm
	s0wa60ca4GK/xMrPCc519doL2RQeFUjkMGG+9BHRxjVNYnLBwB+HHX3t0/kq7a/ecfD+1C11nXl
	sIWJb93Y6wMHP3Kk4bTh0+sIOZ8YeIFKPhk2p0CSW1Z6+PeimrTPJm3LFvbPmUpcvPnlZniL+l9
	BVRAdENdDBS4Fr8a6s3Uo+2465w67T1/B38gt2iGx/2X9vfPoqto5omo/SNGaOfUkJprXOKcUOZ
	hJtoVuXANoUOM6XwWtGYRttHcj8lBZPL2Zp7mQ1xZSZe1ixfdXMdTdQ+JJSRBngw8kfCb618GBm
	v6EbWyfg==
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21200351cf.4.1797516526570;
        Thu, 17 Dec 2026 06:08:46 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21199611cf.4.1797516525887;
        Thu, 17 Dec 2026 06:08:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm176351166b.71.2026.12.17.06.08.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:08:44 -0800 (PST)
Message-ID: <1acaee0c-48a9-4a99-918a-c988a46c4e36@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:08:42 +0100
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
Subject: Re: [PATCH v4 3/4] rtc: Add Qualcomm GIO RTC driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4UBNO6wClAwoIRGImkXaKVcPlabU6YaP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXxd1WZDizbkcT
 +00MyXp0oqnsyhuWMIXka10H/0NDHitds0lCx/OFTIjeSnWrVaUvj9jtYEa/Xz+9AeD2CyposEJ
 VviZmNu/WEKsH9vCj4OB7xrowVPJcxwFZH+LeKFUYtZ9qdUQd/RpY6c/yob5uFq66zVVERZmzwT
 YQmjrs2NWWTa3/bM0QDyO80jtD0aexQpVQd8XFWeTruTPLrllFOPVK48Kvg1ENK+rukM8+ChDUY
 LfDpCtXK/Nn26qWxGBA6jiFNMNyM2jc7noBBxx/zcrEjPqYMjISCKLfjkHRDYprHTPfTEMABe4V
 0nQV4++BPXmRmedHXMlhhpKd8L5LAomWTSutY+xznNPl8AbvbKFXebCvUsDgYbG6Sk1LZzeqPnW
 +bq36vUeh3gQLrYOSHEiYlyPJ1cebc9fYGZWyMI6Q5Bn/3igkkendDhAs3gyAbVSfv3f9fqTGZn
 mZIq4CaM3Cg6pkdWvsg==
X-Proofpoint-GUID: 4UBNO6wClAwoIRGImkXaKVcPlabU6YaP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX187z2SAIBXlS
 d2rv1C0VWb69BscTLZZjtpPVL/rhD84j+7lkuK6IQta6yUAzBRi/Oj00rgOE1GsVTDr5uhqunMt
 dE39tpzkZjSxdmSGdnCqDIsngFdRx24=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23ecef cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=a-3wY1TRyN_1xzP8-Y4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 12/14/26 5:13 AM, Fenglin Wu wrote:
> On the Glymur platform, the GIO (General I/O) interface communicates
> with the SoCCP battery-management firmware and provides a set of TAD
> (Time-Alarm-Device) registers for reading and writing RTC time. The
> platform also includes registers for configuring an alarm timer and
> initiating device boot-up into different power stages, such as:
> charging only or fully powered-on system, based on the applied power
> source (AC/DC). However, repurposing this alarm timer has very limited
> value for an RTC driver because it does not expose an interrupt when
> the timer expires.
> 
> Add an auxiliary RTC driver that corresponds to the auxiliary device
> created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
> by accessing to the TAD real-time register block through the regmap
> interface exposed by the GIO device.
> 
> Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
> +			      const struct auxiliary_device_id *id)
> +{
> +	struct device *dev = &adev->dev;
> +	struct rtc_qcom_gio *rtc;
> +
> +	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
> +	if (!rtc)
> +		return -ENOMEM;
> +
> +	rtc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!rtc->regmap)
> +		return -ENODEV;
> +
> +	dev_set_drvdata(dev, rtc);
> +
> +	rtc->rtc = devm_rtc_allocate_device(dev);
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> +
> +	rtc->rtc->ops = &rtc_qcom_gio_ops;
> +	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
> +	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
> +
> +	return devm_rtc_register_device(rtc->rtc);

Sashiko demands:

clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
