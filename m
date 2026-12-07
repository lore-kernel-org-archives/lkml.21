Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679978;
	b=paEWWgj1ssAIBRnjLeTvWx1SwSa3n7St9yF545E00laiwhmqMKE2Ps9tpqHCKOosDfKS
	 3mBTFv8Eu4behQ5hU4dsjh1NlhHFA+ST2/eppLR5C2ob//MDQEMArj79XHSjtxuQxsvPs
	 jUabdNoYrf/tjUNPRKf8LwxxnTMfNAxOELzMwn/F38/IJUQJRSnGhX4fSvUuZylpAfNWS
	 vuX1lsq+TqdvfCajFluv520yHqkSxwLOghennStSm1fkTguAEVJFyUbAu10mCtV3IqhJ0
	 4fCfZh5sFkvZ4xbX/NSiLYPvmdeZSYWTcmeqeBuwZAty6bVIKNJf1Pi/B+mo0pEXTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
	b=o9AxlStbzl62ulJqNdrNtE7aAKhdkVFLi+7536L+8WM7PLnRPG2TRt9oV1vZ/nmYVFZw
	 CP3CAzUIpoKc+OATyDy03tJ2Rmq1gMgx82ykUWcflLIrIZuQ0fi6l7WCoJItcg86vKjuW
	 GBWVJozjYn2AOnETjzhpj05g+M3tfK6IrxPU6PR5gVGAc6RsSopAa5gwKfC7EMmPZDLov
	 dJl31qcTcw1CoHkaqNzd/icAuWyh1QJy4wAtfAnFi2nwDpqRd0fEOvjQOXRNMAjyWtRMr
	 U7UVrUXFJrjuA6R5CSf2nB3jywTuzUGj6+ldys7juFYdhuGeSG8KQjrwovkN2ebme7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D01606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SZR1tRgf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+X1Rw69
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LDuWr1515649
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 21:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=; b=SZR1tRgfiD+ZxY/C
	J0FAXF4ll1gluRRRkwLrjO3MqOKD1tI6BWqjJO0Qby3N3+3ZUVyVTs9aQUP2g2Yl
	S/MNxC21XIIT2A9tZG/cfT96K1SC6wBFTYOVDCCh09WrFdbwSsxfVv1U7WqrTwx3
	4zQZEJLJwQQ8EmTzGKNQMvvx3mKgIufQ3Yb43+c/VYJnRPn6gu4TLkwSGEz5s3Hz
	VGATF1LrbzDU2BGV5f5oAu1k0/wRmWZtLQ9HzSClqTJThtCsaDYz4sC9kmoJto9d
	Z9lEfKsQhzfArB2Ob5Kca1L2NMDOpOfOG5WXby1g8SQ4Yh6T0ujWsXteB+A9hjVN
	Q0Q/PQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm839n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:46:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5853592a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796679976; x=1797284776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=f+X1Rw69YvjGHJEq465N+Diotj+EyiegWZ5FfPr26u04U/0CxBPYJf0jPI+dWipugp
         yENrBeLBWBpbIxZcdohLhMs/3CED2sDY/MMEwUk3cKiorvIQdXUtv0iCVJBIFqI+0+c9
         pukmyXJVgwhJx2hzGoClLljcpEwlDuunzkSrfNEXJexXW0PxoertReEA+AzD8Puhpbkz
         xc7II/1lo75vQQq1K+At4EvR7g5wVMvwnfuXSujB0eHPCG6Esgdo/6WDkmbTCkrRFPuf
         HTmrnUwz/Z+3G/ICZUwFz2tzK3sIuGGYS4XSxqxV2kWNa0h6ynVpzbrfmVbvKEXtTmvw
         R8RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679976; x=1797284776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xL8jgtMDBJsoh9W5gz6GmVXOCDdwFHRd/iVWcu4zJk=;
        b=ITRTxK92zbW6+o6sPaDs2+CUyWgDs37K7LO15HyPHNhvpJs/qXnm1IiCWzvXCZqKrE
         IS+Yq55XdFBZCBYviC842vtiRkLCAk3QoR1I1QgwlhqLXfgOlPQufio8li32Dx0FqFMa
         Zm6nvRf8vPQzb+4m0jXAhMtMNIj4OvUJG7cEAmj+Q+X2lvbVtpcjB/jP+seoRPSHKf9f
         SxPrRujiGu0s9FCAKs08Cw0v4NPPa/1R+IF+HUQIcSimVQ6YkMYRT6w9j5IPAHBzg4SP
         0knMD2jVbf8xJxsp6n5p1u7freJNVTCJYLR3bn3qujRm89h7AMzN4o3LSkCDcnsvKmpf
         xh9g==
X-Gm-Message-State: AB4q+uHSa1okQsNjZhOZrrBN1YLDZR7n98Ku+8Gg/Ct6VUIxLXbubAro
	DWgYt5gecyreBcpOGVKbW5BmmEuXk/L9jdFD6Ae5dQuAslXn0rHfzp98QjDNtOcPDXRKWmYjgxa
	MxILDK3453gZDiUBx95rbrPGQ7Lx1CdVH8eLPMbfFq1KW2/OAGlseBeUjcsf5KTq4Bno=
X-Gm-Gg: AZFdTZec10uLeAp5kNYMSkhipIw6kKawsAYz5WZaknxjPT9sCzEk36/4yIfptW93x4+
	s5sMGoDdGi7YBxKyLdc5ETXk6yQ9zI0SNFOCqEWudguW9jYWvKlTzGl0gPOivprgwsIpOw96C7n
	mVZN/za0diQMX64CwOECqEJWyqa33pZnkD9D/qcHb0h6Tf0ViS9lbIIPIh9mw6KmWuq4X5oMyky
	Ii9CItWMR/t/HfwS8U/6cq2ETQZWRgrwGIKmhZLHR6F/H/uhUue4r2vB/EvliXc/y5vsky+GAgy
	UGlucsEu3gMva6R0f05lLCRSZbRRPyf967z8F/XvcC2MVRCMQLLSbS3NpW1Rk0uOZkvWom2BflM
	8ZlHUz1CWwJHGrBrooqHzcjRup4JsCf7qhm7g8ZxPJiXgYoLB2NsxrVpowWUOrRC2Lswd6y3Qmu
	cvb5t+YNkqH2SQYp72W4cDfiWh7sg/kJH2/bWhJA==
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11961023a91.53.1796679976222;
        Mon, 07 Dec 2026 13:46:16 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr11960986a91.53.1796679975788;
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Received: from [192.168.1.8] ([122.177.244.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm892524a91.11.2026.12.07.13.46.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:15 -0800 (PST)
Message-ID: <6b530989-7e31-4fa7-ae67-5aab4115e6aa@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 03:16:10 +0530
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
Subject: Re: linux-next: Tree for Dec 7 (usb: kernel-doc warning)
To: Randy Dunlap <rdunlap@infradead.org>, Mark Brown <broonie@kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        linux-usb@vger.kernel.org,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <axbzbym3ZoxD150q@sirena.org.uk>
 <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <5530708f-04ca-4248-9a78-9414aa3c546b@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b172928 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=zq5uyZp/pLdBroSWIaAu2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8h-IKWCPG25VXuXgZL4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfXxjNRN+lashux
 bmDBUQbH47CQ4/IxCwBZdwk+VJ5snPir5sb7R31bfO+JH+QOOHdunpOVmNIUIRBpvKvQs4a19sY
 6V1v/aGkBqNWUj09STyTOrwggM9mNkE=
X-Proofpoint-GUID: GPfnyvRuf3oXJkYokCTiWPg-wrveDlAG
X-Proofpoint-ORIG-GUID: GPfnyvRuf3oXJkYokCTiWPg-wrveDlAG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX8MpIlNfaMR69
 ZINS/lG7fwm5gXnNwIAEDaof+bIeWBZ1l3eseIP01e9TfQu3caUmXP7R5qDXwRE2Cup3Gu8zyzO
 zapnak0Xe7FMzOY24CWKMVUZ5vcYrzF9t/ieYX1RpT+fzLEV7KIq1DyAITSD7DXToaj+q/u/3Z0
 zt74KQ6KbVBMEaNeyQixLIDCi8oJrDgcbH19YoPDdE46FB9df8WSyzWS5FUT+wmkkmQyAa10mkW
 nEoSKRhWwVPU6rYmjsoJq6xMB1mev9l5Yp+lrsKXeKBeAsWOEabA2iXg0DK2cy3U9VegZfDo7eS
 frIzdgzXhOMmZOR9IRoJlvJTg6RrwP2wtBXuGBRYQsqEwXvCfAZjMWw0PCtiukE6L6xZLKEnEOz
 G7bSdXgJw69LXSNAf/IZ65UdoK9W5jWKZmv+ChY+6dP2cXpqIn6GCL4Wr5Idn4dyvD/MZmBRp/5
 RX5mHgwA5DfxeFtQwSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070076



On 12/7/2026 11:44 PM, Randy Dunlap wrote:
> 
> 
> On 12/7/26 9:57 AM, Mark Brown wrote:
>> Hi all,
>>
>> Changes since 20261204:
>>
> 
>> The usb tree acquired a conflict with the qcom tree.
> The usb tree acquired a kernel-doc warning:
> 
> WARNING: drivers/usb/dwc3/core.h:1462 struct member 'skip_phy_init' not described in 'dwc3'
> 
> 

Sent [1] to fix this up.

[1]: 
https://lore.kernel.org/all/20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com/

Regards,
Krishna,

