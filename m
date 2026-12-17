Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500725;
	b=xxGganl/BYOE2a8FVos8AMQR731fpwKwcbsQtOH8+aL05qvbS3DZvXuMRv9bN8XdKEQG
	 9sDz3XhLFQlDVWeHYYEJoPSrlnWCaubXVQhb7GN0LItu6EpuyQZTTfMGketiVSaZ+iwVa
	 ECQzbn+usd9vUzlkFBsmGHK9UPdjM/VdjoZA4e6dlnQSX3vKeLdGmetIPmdsi0fB/ZZKH
	 BfTOEauXpVRUR6oPXgjq1s03xIYGRQu+dODaPUtLbwTSVOS+8fTDkz70ZdxPjB4gZM4/S
	 qXTN3AfKzMwKfDL3Kfy8lBoOmW8jENW+ldyhGcs5ZiagT7zzBLTxvNQYsZVGlNzSziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
	b=Eds8uuwL+hI5qb70bD/ex7Ug4NUwRvrRDv7HwS6GIWVsTl15PdEGMVwhmzcnnjQfyeDs
	 w/nnSPzjPdtx4WPjPjuCm6wwCfvlKEMwQ3zFnnd/5KrI9deTLXaIYDto+Yy8iIDhsuCmk
	 Quk8sdnvbjqMx3sJXMiiBO/8XRa/qrCp7rNa3ReJ26hYTEY1Ih6NzvD0ON6VdRGnqBKX1
	 5K17GbwZ9yNHYdGozXjW3cHG+GgtHrKoWV6vHkz2T9W23ZFGYr+4cYyH0vomEoUyo6D06
	 /eMOEZ2fgyrVeDgQcy8jJp9VFo3YEVYoWeVqDvsnCm/CiUA4MMx3RE2kAQSoiW2I2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C16D606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C16D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2Fk1418348
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=; b=b2Oi6rQsn1BqHqCB
	4yU4n640hHujuUdzljNspfZUvS6DYv65Nf3IrgSZ0os0NptSP72ObAd/IewTlLFJ
	QVMGBEsO8DyusThDPPmFaT5AnBTgznZLHPtHC9XWhpYYKT/Hem8F8Alhnia3H1TX
	pjIUr0/Hpl2bzKBxJkmIJQbTjqZC7VPGlgY/cLKCcwC0MEdiGcV8wJqHasOXkVJp
	ibapiqh9bDnV7sW9WKUgyFlXZ3qAllN9HAG232eo/DmEQsxhG02xfB0ddUdrYGeN
	dWHUwq/auKbXp4hHcpt0lZxFWSpwA02votLnqAK6NLWVC9g6ZdsQ/EsXxTXBS3c9
	AWwPOg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxry8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:45:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1571381cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500723; x=1798105523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=iihiTntCh7G3snVU9k+FV6g5EGQ7YJSRDUGJOSjxQSUV2pfv8OibxQuTz6op6hJ1sb
         3FD8+WMW+jYiMkliHCW9Sgt82cBbSo5C5TnDrTxfogMMjoxFkYxNs60MdUEGQP3ChM3y
         ZiTEkWdRctzr7uyTCiXdaQHG0orBLV3rsiWMFlPIj0TuoZe2pWuL+U4XPgengmSZahuY
         p4/iIqaBLSmiM6lMpx6samhp/867jKiiNHxVDqLuhUWnJzS5iCW0fJ1jP5I0bRNE/ZiF
         716p4u7B0iaWmAHPdoXn3mqegB2iSaZz3pFP1Y4V6BK8taiT+tvBoJ4A3x08IC+NcOF0
         FfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500723; x=1798105523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=MdanD/ZwOsExUhoOHNCRou7IBpmiQfNw0D8BUnCCUpOZKYkwyoSRORwyTxHnl32+rv
         jHhYvCfms902DnADLtykcf4oS37Kj+bjjZpNWj8TiJadWBWbUdTisDYntLiqEfKr3p/Y
         fZefA+r8OTmTxsZGZ4QcQ7C5rgt5oV81H3ONuiJlMg3+UUYVuNeuCnDcnqA8Mx1NmicZ
         wPmh/jAd+XjjeaT3VnyE2RmVz0XswdBSki03WxOQL+fjGnmCsdvrHna2fflyV/rDiPgF
         FXjDonh7GRAhIj9+SLoaGW+tLMsRIU2/8qzQww3R4dt4JbNvwqQuxX/IVFlBswKkxdan
         NtBQ==
X-Forwarded-Encrypted: i=1; AL+hErF1Ou0oma7rb9bhasULQxUuXVJOG2fBQ/34hKxnuDea+arA8Sd6Cg3awBBPgDbBcFCNWco5h0iPxtp0gaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEUivWoIoMyZj4k+afGkeW/ZcdBlEsiSgvCFwvzkR+ENKpuFaZ
	UpRKR5dySzdA/CqHf/fs9sRFKfi0AeQ/33p/Jyx+lPLHXJxaQTMTgQSC3OsufRv+irklYwHbMIy
	QVuT6Ejyv2q+o+/gSuIkDJLYHCvyxG733MiWKE7hqAHah5HbBNoaXTlEpx8zjxmQfgKg3QA9DBe
	E=
X-Gm-Gg: AZFdTZfTB28QxGyl20csLZIqUDiyp75aR2qF2ZLNZDLGxPESAG4FsBfB0ascR4Isymz
	Uyj0Gw2KQYLqCFhk/Gd7zb3rfhEFYlRQ2erqXRkI1HsYTRKu84DR0ePSQUsgyumbV4j+lhHCsHB
	FdaRE9SdrIdwi9KPgYjn/Q1fXphWhXRVTOTC9vHFlaT7/lKWyk/Ln6m3a88cqoMjZ0O9vpeSzk9
	KO2EZQausgptAztlxWr8wxKS5sexv1fKKLMWTfU7PmVMfKz8eUfzTz0SuRdJUQGJAfLxHfkIm96
	SGZxF4igKoazuVhNa84BmzL8fpdIOkjoyALQ7i4W5HmPVDzr2ywgXip89M7lpjTD8Q4asrwjo5u
	sxPHZR8DTKSctTUB8hTyrgFCWn4jMmcEhI5ugvJlzfzfNx92xCh0Z5xKrTm1pwNUONIy19+406j
	o+VzoO6Q==
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601471cf.0.1797500723054;
        Thu, 17 Dec 2026 01:45:23 -0800 (PST)
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601021cf.0.1797500722443;
        Thu, 17 Dec 2026 01:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm162273566b.18.2026.12.17.01.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Message-ID: <15665ab5-f980-4fdf-8054-db89cb6b7e8b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:45:19 +0100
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23af34 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=E8diq5zZyDmVptx5oioA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: OnYPSDPsJaVc-u-4DyFEnXKXAvyDmuP5
X-Proofpoint-GUID: OnYPSDPsJaVc-u-4DyFEnXKXAvyDmuP5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX90uUWfUN22Aj
 CaoGI3SlAz3CyXg4NySwDWUYyChtEEMjb7EdezikBa9XQOmPxCUuqSsxB7ukO9DgRk+jSC6Jnr5
 zsbdOJEpqgoHNArf6WzTmbfGO54v+ZuAAVGoUEpnFHKDrsrEc2mo2gMkNnga1SxH/BNmdmkjZ+p
 hsIfVdm7gt0p1VHxHps4zRJfvBxd21g7QlMKnBOcXLXKXHja3bQB69hyFdttuFw4oGagI7kH7nN
 wj9Vo1W28N7kO6y6N4pL3NfzSDiQO5MzTxLxL2Bgc6Pnt9zqQEDsLmlsMIXg6iZ8alWaswBskU9
 dwmAQjhDrA7yG/ifrJNq2sswXH3PxAMYcfCrwsCiaLemjqiKR/xRbzMdHVFdCYkX9fiJSRAX6ej
 HDEH6dcJ+yVgY9XyTerA/vvwLepeZ2Qz4cO7G8Ma/CphYkZtEu9jb8CfQV0QWjP1ADFS2zmUKuj
 QQC0T1FdGjbBAMj6dAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX2mxwlXoBTfM6
 TJyKNIAAz6OsP/V9OShuPAQ+KKdIYYe/2nZF4JIZNPJ5UWa9EBESLSFgVtSc0s2Jlf0qjQGvQut
 URnXv2mitgr/44AwvfDT4qDX6vGhI8k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
