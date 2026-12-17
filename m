Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527457;
	b=xglOthKsxRLqjb/dxPeFUcFC8se2IQ0uer0EK0RKPMjh72mE/lmcgitPEPPIjSuQiL7p
	 dWdWsu4d3msHWjqE+wvyMfUjiUgqxX5aH0xi05mixXhtRmwjfLF13F6bHWT8/LZyDYAEU
	 Uz5ROn52t7DuQ8phDN3zPuvCXHmBzqnkjzdcPDiALLzkrji++dZNWMExDbNmAG+A76Ty5
	 uDLmldD41srOhUYEAGwo4/Ob2Yh7ZroFryIw10Hb2EdJ/S6qiMJ5MJHHk3c9bKb1BUYND
	 1CU6NGEyIN7Br381ZSptCq7VNLCPoiXh6tgNSt4KK/rMHupIWPbIPVk69FCEL+bOTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
	b=bk9hsKLJMqD60bWtIe3m5FSoj5k2HroUUrugmw/FkfaQZsYPiQaOwdeCcbDQknlmSvhg
	 G+O1Z8utNjKJ/lO0RGqN9hnmXyMg4QErOX2MExRmvr6ohJk0aUts5qIja+sVwH8otlr29
	 fn6a7E8LicMh++luy5vOMa7rQEFuffgzOicCg1m3nqzk4z08QF30Txfuqw+KixXg6e94E
	 F1yooWSYOUYmwvP66KRGKXo2ZCBtU8z4NB8UW5CRlYDpyLyeN9SAE+6AOolUqwrJPisnP
	 mwuELLsGQO41xb1xrATCh+D3mwbgJS0r04K2h4WtsNOyBZYI1Mi2uzspxJ+xLKypBlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA2F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8XO01232745
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=; b=gBILOPo6Y1lpHUaU
	u1ZBL2GKP+ziLMvnNe5XsPibMGUDUWyeR9APAc47zJ/8hhddYjXVhqDPy1LLJAbH
	Y5d6XdG0jcq2SGUIC28kaDJA+bWUH1BogB4p7yW6gTIrH47hqZRaFpg3s+qCXn2P
	zb74xkA3V6wQUmOa96Thjc7kbAxbvKqrRYg7Va7lafOaCn15aG4A7CClxxB+TkIm
	axHcPft6/gc6AiMb9NObsRbjhESs4fS9kg+dgHZGfcKdsghbi3Rb+PnOL/zWOdwg
	bdDx+stcONgZLAMsSdQODHeCjOlAm27ZZKDwBZyon1H+sNukvf0ygj2L2fQVuhSQ
	4HTjVg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2tahw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so65507e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527455; x=1798132255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=ft7G56UKFu0ieZbho2QsUgffkxgtmLe4ghuqmL/keF3x+Y5n+OCsNIQibKTtCnkxod
         tjSzDd5oBoTQIyWDe4Vdzny7QFcCeQlGjHP+bOoi6qXbk/37PcxadLXZrccboFRpiGDr
         vWOJu7AMqVd/vrlWidmag0SYInUshvobqLShXaPtmLkitwjWuMFYNwszrQcSHi2RFjF9
         WGeivcEXZNp1TIaaPgMhPDm3mq20YAtDdnhqvxvsxFQO3SjV1iMCPvuwI0gWVqoc+RD8
         NrhJRrN3RInkCSplr/srkBsMWuD27/P5tLAPNcbD7jfvPf+R6/ndo+49piC6ydkU+ocF
         IWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527455; x=1798132255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=j9v2pZPuJ72Rg8psyZ7vwW5y3oaagcSRS9ykk/we1A704e3KD15RoUmHiE3SviKX2E
         KpCdhCV6/xNRWrH7ZxD/4aq/mqhI9Ae29Sc9xrdTlJR9XbHz96ePR1P85ZWG7vJi5mcF
         4WDl6en0bqvQhoSMwjtH5TeXMxRMWyQiZ1GfpylvawlwVuXcA6mF5wJzDQk53ImhRQSW
         QOcRM7mOVJw1yFx5Ce1M6eydKJJg3GJt2ExtUoyCIQ00Zg6/fgG8M35PMv1FMwUorGk7
         lZDEMBWXyjDUgnUuxf/zFCF1nOUefCOBuyvsfMRLLBJFCe1dwtCU3Kjj7X4Rqdi4QbSH
         kRcA==
X-Forwarded-Encrypted: i=1; AL+hErHi2tbbCXnmz4Ue99c1o1v2hLUGWkHnqO8nmvUUymmFShxd2BfGqJXfHGNluvkigjF3++M3tZtfPeaikNY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAywedvF7Aw7Nd7vPIHg4S+Ma2BDwsR/8rsNm0iH5sQX1h2X9p
	Xzjyq4M2CFhyz6IUxrGpPvfUgVUJG5kXxZdSO6MN8F4T4wL7rHAOK2sObg2fjVBz0TERFoE4CHi
	9FJTQzwxUQ5GX5z2HHLzYqLFchF65oanBE8xfBnTqpuUvIiGfKhrbfIBLoREZMq8wakE=
X-Gm-Gg: AZFdTZfRn/mDJRAr5rT2x1MDw8f08sBi+fbuksCziDuvOuZTtysQsB33U7dY75V+wQa
	ytK+vd6mm+uIhZkt2wXXXtpVwwXyf8f7/ZAuQ0J4bk5Xl8s52rpia5N6gSXCuV6m1S6DPzSdvgn
	VJZRETZlq/K0kBzKGr123S4Pi6CGRpatGyK6wMVS1XtES+XbPMVcALCvTMdZTmlXTx0RUO6Hj/T
	q9J5OlHpdIyZa2W7Wgu3KGCm+GO0LL7gEGy8hC5Py4a1eHVmpk+R+I4WEjf6tGeL7OptBjOADpx
	Fb5tJkztpIfzNVC8tNdOd7ZHhyGhvEQTsmWwxR1PEuuel5s7gXsM8SnUR+7z4SKjIaJ0cK7REsU
	HcJhdO/+nuq9qYeF3WhepWxp1/ORgoollPyHnGxDSpazPzlX5oKnhxnuLGy0uoFDmmywubvW2/Z
	FkZcG+Tw==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597772e0c.0.1797527454771;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597726e0c.0.1797527454251;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm188147366b.28.2026.12.17.09.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Message-ID: <cd3e7349-c1fd-47f1-8b8c-a4a86b08d835@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
 <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Yju5wMNDAF8L6lULlOBuXIkU7bLujcR5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX6EjmCrM9Nixh
 t08NHeJyirUpO8jNI2dTbA61D3NHEvcyf0lTHGHIf14b07bpCPaby1H8Yq8Tdy1YyX0tE3gnfjJ
 GnyqwETOH58BNufkSFb7+LbODRMQ/uI=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b24179f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=3N3u3Bh3kxdobwIFldIA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXx0Vby3Djpp1i
 TO17Fy1TXg2E0caC75BERZOZ4gwPSgr3nc2060pYQv7r78pzvKUpCs4VluK5SER/zcfyt1BLHss
 QAm8t5Ik/k56+MMbhjFHeawwCm3mDNJJOlLpv3J3kqxBG9FkQu4CKw7e9b4tIexh5jfAcmpOHge
 /GwZIP3H1zpM+GKw0hasaRXRh2l65Qr59ZYaH8IEcnMucglyvBYyLaMqFIzir51Xka72CBoGdzh
 4Bfa45gIRNA4mV9bn//g+GuKt5bNnZ0bnpCTnl2G8MLRLUDM90isN3UZ2x9r3aUxhJuYqKLy+N0
 aK5yXSoSQdkOG7XFkmFBkY05LE32DH8RFmeYTQA0hhE6q8BLIBajKxTiLJ9/iv1nOSmhs956g2y
 P067VL/VI9rsGbTGzsZyvug8K86qbazAQ+I3fDFRB5XZGS7DPsAxfd5nHulV95xVnJmjoC3vmxG
 hF4Rz4PufDbj2TeBVlg==
X-Proofpoint-GUID: Yju5wMNDAF8L6lULlOBuXIkU7bLujcR5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

On 12/16/26 10:46 AM, Shawn Guo wrote:
> On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
>> On 12/11/26 8:43 AM, Shawn Guo wrote:
>>> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
>>> have NSP2/3 fused off. Booting them with the full feature DTB results
>>> in crashes when the kernel tries to bring up the fused-off remoteprocs
>>> and the NSP2/3 CoreSight nodes.
>>
>> Is there a QFPROM fuse we can read and deduce the state?
> 
> We do not want to deduce the state in kernel, do we?  Kernel should boot
> with a DTB that describes the SoC correctly.

Right, I guess that's true..

Konrad
