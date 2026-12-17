Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500955;
	b=q3lDwduS5tsrGqKc1TWxD4TMpKml6hWzUP02OKMqnIIb0C5gu59ZIBcyssKNIHRasCe5
	 gBuryJllTUKPuuSNSJACaFhYqEk5LJhB2ruutd2N2bZU0h7Moc2e2CL6tC04r0rKKvwfX
	 l24fima/qrO/qd4Khzn0VEqmou2uYelCZCuFCfVyQbro943W6c9I92xmYsScuKvptGEug
	 NZy5FMaMiWpjxxEfWpMrKafjeYL52UItv2XiZYMO3TYsrSDaAiWxSzJ8/KRJrMEAez29X
	 wwkQKhbAGmdmK7xv+qGSe3M0/7ovxjGpBpt3cqRotu+t623+9o99plI/zUpa5/R4YWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
	b=mlbzu2xaPDLbDuEVbuCXK0VvD4FoIpCpavfq8LBI/sTr9FJAPqOaUfn2B3nTWb+osqEP
	 kEJX7YlvlAyAQvP+iEgz15OOssvbSLS0gu1SZaSSGewxwXH3rqdFdnEBM/U++dtvwdnfR
	 l626Vi/ZuixosSoNMZsnbuIa2em5k/63tLnopHBi/pXtjZoLkOqrIIk7qyybON3heWn2Y
	 h9yGTTUdkydt2nXzLtnLqUefDWdD5wohsExmL9ryUnMELwP2MIFg7YDvLpCG0hwCwbDGa
	 Nhr8O9enIJK/8aSjxy49nxhfNJckl5TKdMkIgtZ/OtcrXjWPhyZOMuuVHbSPZMFt3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC7C606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC7C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHtqLAcu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VZjD0TsU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iTZo3860037
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=; b=dHtqLAcuCA/JUqiH
	xQQr1pEGJ8O0t0XbfpUcdhU3ZaWdR54zHbh9mOuMhRTEQlqsGwGUxzKyNVbk0QGI
	6ybNgCTfmmlviIdef8AuVCqiDDFbPxnYXatmcw1jnN5IA7P7vp89cKNZ83Lhgyyt
	tbAWLqNCpxwOO7gr1kIxM5kJLcTyQjXRYODwa3k/YCqRET78oQqCS9sm2R1WY4oZ
	uCEcqqsC/L+O5ry+UArrWMQvqIqG9XxLcqKU4lF7lsMod+qZOGO/ASobULVj9PLV
	bEQgZ9DR9BLMOPABOmOMv5CCHYnpepQiFzWMejPeBPqC+Bp/kfdpZNyc5ovaAKoj
	JSZc5Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce80qd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:49:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so16188185a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500953; x=1798105753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=VZjD0TsUMf6SouzeyVe6o87Xnvw1pV4uoUFNWHDOOcdTp1HTYc47DU7FXUQ7yE/SSp
         rKFg+/C32dDumRLHYRi7yeqTq+9YhRric8V901H6cDojNTquTo3ShViUWmRarRk8hFZQ
         A+SQMcisaw11eAXnHY9INeAeljWlQRzQllNAuxL5c2G7vVhEHXhZJFTTW1ITDuxkXtaV
         Y00bE60yNBcpA2MQGadnop+nY8dShNujVECZAQoDQHCvcz3K/QjE1WMDEVeNrolDxD/v
         R4cRvil4eUFCDOld1/GotHKzJ9GC7Fy6RxjJO8dGrwyZtKde2cq1NQNsa6rKHdZ5sIig
         Jixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500953; x=1798105753;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vlYEDsatsxwWs2Obtl5deCFN1IxxG0myDRPzebqjes=;
        b=w/s6QFcWcZDs1B3eVCjEyeOM1qqNs5LX9W8wDyl1auusZ3dRKYiymCXlW97SWr+SUu
         h8hcC020qe9lW5P1jEEkMBh4xH4VCSuiTo435zSD8s8JbhWHJktgG/SAcb1AjixTsDK9
         wQKNqxAF/pLC5yEZFDjRwifz76NGaHgKLHKK115Ia3e0bpeJ44zspL3eA+nSinen34ZM
         hJ5Oi5UHcsg0bKDrsWXCJrnViWSXml69pC3wsoU8l0Q4pSnxQ16gl0M144H/IMehus7w
         wd2sNlvqsV8hhXvtqMd8zAD/spyqkQ53gFxjK/LIvWA6uk2GDdwDmmd5kKOqGgf21vdX
         mO2Q==
X-Forwarded-Encrypted: i=1; AL+hErHtkgAn3cJZCajLDiKgyC1ap9t+TXqeItKZ7gyQFVtcN2C8pQsv+ni/XQsnfAzuWt4OeEDzZwa51glpZOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHStUbZf3k9MDbPVDqM/VlOdRYsdaMK13wyJwK8aGS/xVPpPPbT
	Q5f1WcpQGNT6I/NAKJgtMCSTIjxLC6WYtD+7xuGvw0nN0JWUf3tOG5IdA4AQdHExBQw26/txhEj
	EBuM+Kkz41Gt7GSg9p9QTZLCRDjuZVKGf1S8HTdS3nHG5kMBRybEyRlpeD+ZFMpBbQzM=
X-Gm-Gg: AZFdTZcFScboDfBdl3qsPI8vwN8kL7kWth9rPIU5b96DM6hCFx//8A3LFUqWojSq8K9
	xBSZUGV389gjwgTwGX4xWrrIeESS5KM6999StBPLytTiXFCN7pZ/x7t+VJ69TBiSoyHY6lnLjdx
	ZsomGYv119A3w4/3UAof/Q7OLXqvYv+6pHfli/FQ9AbElI/UqmGGWAbceCq6z3200+Ha7L2rlma
	c0c7k9WUqmaO1hPyK1wcdVJzZ8hIkl/khOVN28xew8K+5jBw+oryj8q43j7C+6hpCY54naiCYFV
	8nrmHfdwcW4C7HJM2B/9dnY9PlQWCkV6OSJ1heAWvN3H7L5bZkN/ZxZWfnlzrvOz4z0JDOw1fHp
	+YjefIpxPvV4u6frbUkgVNn+o4OhOku9DvBHYBzoSn3jVtfXVqQsRrD5vW3bY1J9OIe8VfeBK7V
	zzRdxmdw==
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179458485a.6.1797500953457;
        Thu, 17 Dec 2026 01:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:6305:20b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94f13943aa5mr179453885a.6.1797500952748;
        Thu, 17 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm2632952a12.30.2026.12.17.01.49.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:11 -0800 (PST)
Message-ID: <5b6c83fe-0f45-4cf0-90fd-b21e91116fd2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:49:09 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: glymur-crd: Add PM8010 camera
 PMIC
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
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-4-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b01a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=42T56PQHsZoP4MzVX0cA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 0U1-r7cRmCzKcQDI6408RZVfTzVsVlfX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX3TirrcSy00Km
 npjLkEp2h7GsTUIj5jg4yNk8NNhwtY1UihU+ODyyFYO5s/N7z78Tpw5CDE1CxB1bGQyDYJFjfFC
 rUP9NTathHObskOpHCuZ4YQskzsdvaw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX1QNLipIcvUf/
 FX5ciZGzDVVRGkJmwkXc3qukAiAnausSaugpvep4HnUDT53wYY8jJxgehV1955etN/kJJZ7dfms
 F4KDQKnUuXH2jiy4B+XLCauYiLQe1RVeEXkhXsxpOKxw6JZHYk3NBY53nL88hflDiUrV2gGVvoz
 OHwlIxBpb2zcEsAO1wOKxQBFujL1yqVSdPCFifhjt9vzT/3mbmXFp0Q9okAhl5V0LdCpsYd21+i
 IAZrD8z/T9IBIsMm+2ruV89DsqMV03HFDW9b//MASo9U7iTIDk5SMHo19rKVBD2bKiRB8hW+TYC
 6omxEbYQGZv5yvuwl54xnfj0xmPmBLK5CYrFxTAAbjd1DU/XnfSfNj+DbEhppYBCMsksNAmVyyz
 GJsH93MilpetsxE/ItJotND2L+batcCRqtNMW1KzBMj1wq279/h2vPZnoU61sUESigPcExipojS
 IB8ov4FeNXwe28Y4YBA==
X-Proofpoint-GUID: 0U1-r7cRmCzKcQDI6408RZVfTzVsVlfX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> 
> Add the PM8010 PMIC node with seven LDO regulators and pinctrl
> configuration for reset pin. The LDOs are needed to power the
> camera sensors and associated hardware.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

[...]


> +	pm8010_default: pm8010-default-state {
> +		reset-n-pins {

Drop this inner level, put the properties directly below
pm8010-default-state

Konrad
