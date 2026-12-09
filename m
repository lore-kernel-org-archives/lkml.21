Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811658;
	b=yWeGeM23ReFgGyuOZfJb3M/+FcN7xCMqi7TLbm84u9VCYk0LW6Mu0NCcFIXlR3MQWsCT
	 wHGfCKXLeYBBbJU5GURNIXQnERW7DwIMs056e+mMPg3ozm84S1vkQIroV+NunF15q0bYG
	 tgUNOlfUeetzmjORpg0EHB1tCNGD7fqHYn439sjQDakoDw8H+l+dPwNgCfizJqdHa/xaG
	 M6Gf9m1AYRYEVJrUYYSSKfDE3PdxXNaQGXVeHH355l6mfpHpBhFTJEaTrDvTbcxA/8/po
	 sEhH6IJ4HHOf1VUNcH36SSXPuj66wtw82/ELWlLMoxvNTTU1zljw29/ORif2fBjHoew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
	b=B1Zb8Lw4B9GE70NhQB0acAVGMAdsY5yIa2gXYkmeRK9k9sUJ22/lkYSgZ6+rsLpcbogi
	 6zj1uFIuDYgb9Dp25wXkYx3Xh617s904XReEHTRCOafNz7kWQe4wckVsnwruXNOqyjDSB
	 oFFgfv7bOicYSKn+FnTGLoAboX59USACTCvPhKKNLaSMfQph7UgJCskllOOEvYoqZVmHV
	 srt9tblFLHj9AgBPSo37K9r4qo7F0CyFl9afYJKV3kV3qwGB6usfsLmdjKIomlH9TmQk8
	 Nb4dv/dmOYXNMoFkzBpkBxDSrls7OFMn+v8aXo/CN+fQkcblymX5VO+tojeoVlYDaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2041606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2041606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D3PFeK8e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IB8Ja+9G
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZmWO1928937
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=; b=D3PFeK8eLHm0d8T4
	6OpQ2cZ/zigaM/OOboyrXvMD4q/IMRFi61rmRoYL8s1/7/FmYQZyhXux+rly1gJe
	YKvwsAQa+kl5myhqu/Bzu3UOx8pofkPRDYB9iJL1L2vaw4BqCyRR9ojJGiGiPg7J
	cIHBMZNvXLwZi+YVmUBMGoKwyUyLrtpHWY4Y5DwrLDLQOK5UHmuN4bqnR4umTsZt
	ihFPg0VRy4OwSCS7Q7H4uy0zRv3bLQgERM4wIlw2nObcgftoeA8jBQtT/pxukl/N
	EXYoSrUXbn1/m3cCxglMx4YuwAFgxVOpqOL46MokBaBqeRuGlO64+qYIYA0GTIf5
	Nux+cA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgsbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:20:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1492471cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811656; x=1797416456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=IB8Ja+9GZvA1J/50xouqTin1/djaP6/vgdQzxYBDvRUhY9ogBaeItuZoq86N+yLaKk
         95+KbqSUG8RCtN2MnhaLPSRU/JpS88E5B6Nssv0spya29oYRDUH3HquNt6/45giBjVHe
         Zle/HXyjbiP+cNY5IJlBZ3sCtJ9gnNOXP9MFsZhl5KmbUNgkRnppv6yanMDB1oa2ovkr
         3NY+5C9casbx/6KSlRb7osYbCXbzbahuSSK2jWnwWAB5a9pb+Ex2eO7vlgAhE2Zu7KXd
         6feItoh/6NufhejGxb5K0U9kTFN7wdClCD4TTFh/Rnt0RfBm5y5ubMjdI3+bIkfqpymU
         Ro9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811656; x=1797416456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7olu65qBLkQLXkL1tSV8OcVx8k31zgu6+H60auAsOTA=;
        b=B5Hnk1WkWQlBT/iNemAcFIkCtlIiK2SyiJxN+E6thTDnug2YitWqoLAgt+egHi1kaZ
         7Zq9ERABkvaMGfYkQEOpGFeCc5UBYqNPRIHKsSAKsBSRWciHv44moSqCXaoBEpyY1mlv
         Q70AQxpdnEXf7lJfBjraXs2kP1oSoGNhGLormQsFcajkOALUqK3RXqZ3wXnLQdaof6km
         eAbS56fkekHfBMF/IiDld1lkPXp9Kz23urjy3OX9HFlzdTT4PRyL1P3FtrPCG9NzwJ2B
         mRhK2EhsPRFPnWRbMYxZPf9Tle4LEMqemWlx45Ky+kMlL1HJzy+5ST1NdyH/O2HG1FNX
         eb/g==
X-Forwarded-Encrypted: i=1; AL+hErGlUOb28d//C96AtrECpWPMp7ylfPeYfms6vwPjhyWTgkObXQrhoqWIOTbTsAw3UoWUdqrZ3QwyR0mCSVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WsR2QjOlOS5gdrDW5xFeYnl8TOIyIyGo5Yx8d0x9bMycYeY1+
	2bazuw28OKRLoSn5SXKNudWXuniRfNrg4ojXiA4GKXVGmH0X6HztJlGjMh3uw8u1uGjLNwjNHIH
	PsWu2bp6PnJ3TIVcjJfoCxZ+HuAbMEJMxHB/gwamdMA0nFeZsu5o/Ma8E8ETiX0VHZEM=
X-Gm-Gg: AZFdTZf+A1c+5n0f9Ly2FFNgwWR2bpZa7jSABzCVPnzTVl/hAWy3fclxgj+cgB0geUJ
	wjMiIemeREQdYdPV98LuPJ+aIXnT0lP3xhRMdMfWFXsOyUfExzoXl7xV8WWOUkXR76AKw7xBy7i
	VpdvunkiJv+2pce2Id6UteiKSWQjPrWiKYvVwJQ9H8nyn7I/J2pY0IuwO5PFwPd/e1IMgBS03po
	3J9DswSPfXzNHlToYofZm4sM0T3x/JLjUVSYI4kGt8ttitK3JqrQr1ZhSQvcGFb8E9iy2soyl9N
	TjnKv6UUV33G5oBBHA4iSgGkxBRoLnHgo6eZmaPFFzEw+BYU7cSCeTqPXjPjW9rBYz6TA1HeqVC
	AfiVMqf9ybAr3xnplDWvW1a7nrksD/YK9QAFuMZnRqyEuwkcycmTRC5J3UYePjnCxvDIhmw==
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708751cf.5.1796811656011;
        Wed, 09 Dec 2026 02:20:56 -0800 (PST)
X-Received: by 2002:a05:622a:e3da:10b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55e850a4296mr8708471cf.5.1796811655636;
        Wed, 09 Dec 2026 02:20:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm67901166b.2.2026.12.09.02.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:20:54 -0800 (PST)
Message-ID: <d05c2aa8-4a3a-4b3a-a50b-ecb6c807fedf@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:20:52 +0100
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
Subject: Re: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch
 support
To: Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
 <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Gd6-cXsgck6TNJh7sBAYD9C15AndE8nb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX33ed8tbO3sY3
 13AvdwlrB4qlM4qq7lTVUmhHSVa9Boay0Yh6vM0n1SVx9qTJcd1y0Sou/JMpJcpaDUR2v9P7QDV
 SPZtV+H9vMd2ANdzNo8EWcwk2HP5sPOFoxP26GiQz4WF6zi0HqDR6hQ9+HTo0cvj6pXpP0+pWkd
 pF0WWqG5NvfVYAGO33Gno3U3rPSiebiqEvJ8jAo6HizFX/TnZV/tygYY2Lfn7xVia9Qzfz04lA6
 UVUMmiYKW10V2xJ/44Is12pGqMKWAtQ1SnSAXXFUUWichr97l1qYLvXIHlMBoBxHXLDFJGalo2Z
 1qFYF7RxC+KHEXHyRDxU2bUrIp1y2WBcpXYHdj54vd+EXgXx1/aQjwlRBRNvssVd5o00WmYiXek
 SdRLq66ebAXrJUcUFsyOnpJsqu5rc/fbiQHtj4JcuJsGnllE0AOakU+Z1HrY+/Wx2c6mXqXwFno
 IFTdzBbvk47vuBsth/g==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b192b89 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMmcJe5R2ypCNwiyceQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Gd6-cXsgck6TNJh7sBAYD9C15AndE8nb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXxroiGNeNIopt
 9yLQhakpxnpS2hP2m9WjH1IPVE7ralZMCyw8nGDF3wnCf2iwafE5N5tKqLGv1iNi6uMNzOw4Qrj
 XzBcZRKmvebxiHc0Z0bxbDExFJJTsP0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090037

On 12/7/26 5:41 AM, Elson Serrao wrote:
> The EUD hardware can support multiple High-Speed USB paths, each connected
> to different USB controllers. The current implementation uses a single
> chip-level role switch, which cannot properly handle multi-path
> configurations where each path needs independent role management. Since
> EUD is physically present between the USB connector and the controller,
> it should also relay the role change requests from the connector.
> 
> Restructure the driver to support per-path role switches and remove the
> chip-level role switch. Additionally, as EUD need not modify the USB
> role upon enabling, remove the unnecessary role switch call from
> enable_eud().
> 
> Reviewed-by: Peter Chen <peter.chen@kernel.org>
> Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
