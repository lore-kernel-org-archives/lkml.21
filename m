Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246469;
	b=ZJxDnl0FolTGdLqOECHAGpiExgLB5jWMIqk+EIbp16BdvgKoGFiUZiOsHCrWPAIxOXFL
	 7Z/4BQCacHGHTqdJ1jN/rW0dJruKJU4HJJ50THrXBtteP/zGjChLA+kzmX36Ge9N6/erg
	 +GZIzO68YDNYR3l56x200QSrcZ0xLRcreblK+Rl3hBOgbe/jDwONC0Z1JWR0GNgttanbh
	 G3QygjRFtL200uDpbXnaOUhfAgiLB/TECAH0xY375hVDbIKiisbCxeHuLJ2LdohvSiE27
	 CyaeBs1fL7XQIxxEmBaMbsm0/esWuHVYFIVPvqXEcOYwpUZiie89MbypYnVlZXcHMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
	b=EE+jMEA1YO5YPZE5A12aOarAK35ZnmnhT/AA7GViN1HTP/0Kg8T2aJa7RWzMCz/dCdZ4
	 z68Qa2nodHSRYzqaR7EP2Q3NX5IWI0b3eQbQCb4qkuGIOIVS9sRYxHcFmG7vMZiIot6Da
	 PovXaylxk6F/NLPlln7KQqR7qlopBMyMoMkdlt71mbJ383buMEoz8dQ98mJM633w4pkFE
	 u3baPUc6vj7LPXzn19U+th+EHjYlCc6OQf3tuFbUoNP08boyQMrj5ezClJLJ+qsnJBv66
	 ftcgkiMMKNyTkaiXz6+VdES9y6/k8s+TzRpypG1wNbIPdtqU/kLQlYa6cCThFtis+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F056F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F056F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhDud726772
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=; b=Y0qKcRRjzaMdanqw
	Dhd3XSu3uBiEtibRVVVouCP6XhEVheUbLlcR0Lpc0I96Q/r/MxFEG3K4n8YRGOdW
	WAZQyfozJWx+GOVGp94tOGM21WEH3yDtbIFQb+fc4zL1Bow7XZnzDtUqt0ISRBmZ
	67TIpMZQp7K9ljKAlNJykLoS+x1MKhxUxtz93GdWxab1pAhqUbXk/xUsMwNX/0ee
	2oGZe1arjjFudzG17ZJrlTHkFo1HP+K4bCgUsRHUAA4u1S8xbeCZh8NX7vxdtuIL
	UXXCjPbl7WhbUPyvCcjIySw+d4GDeylxckQZyFBRG1Ymk9+otVMd8uV0Gi/yPFib
	ErPR5A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgk2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so108065137.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246467; x=1797851267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=M1pxBGxIoFNdPYA75kyq1BaL7rW1CZ2VTzVXDxDV5ZDl2O2XqNUIqHLL6NKqJiMb7l
         j0yVCdQ6F6xAJFcLe3HA9XWY+5DlaiUoLTEBhxN/c1KpBRuVoskUGYi0LbbHTX7PdM/A
         LodIwuFwwOGvX7CEKESElNyTqKaXEquzccP78xXj+HoG+AxsTvd16Lga/GCD0D7afEFC
         oxRTuWK7+feHeTB06ZZDgH0sqQ7g/1iQPLewYIaouAcfilcv6jnxvPagI/7yOV8DmXvq
         inQWLwAlQmnZ2ra5I270V2i6SkyvsDd0zx7cd44JEJ3e7o4NrfnQdYubpqSJ1Ei9zkgx
         aBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246467; x=1797851267;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=cKimbqQ0fRpuTmdlJ8R4xlB83rb5OdmoZfw8NhpLJYzVzUGj8vQzu+L7hJILa5A0jD
         QB4CGQgaQ7johfPKpY2dN20XQAo5y8iPbub9hlmDTB2+KMCExcvI+71oMFgYpOm6re6C
         yRN2Xmxymt7N/VGfokIOr2yQ1xyMxjF3mXuCA/eDOq/2cJTbqXwZEz0hjpogRkNAZOJl
         4GnhCgDSod7j310mLTwS6yEpSIH9uSORTdMG0FwMAfW4zdxCB6fCGS0k3l8jHn55kbDz
         F80XmoAPkA02kNmCn1dkUxHp6Ae9Jq5vMvOQ9K9pr+UTsMwo2KGeHODeCHypTfEYci3W
         Qlgw==
X-Forwarded-Encrypted: i=1; AL+hErFeWmtzFefdlTo8HC3T5vVZvLfiishqD8sFEeNc5XhpKcYzAGnjri9UbK0zbGjaRektFWB/BlgjU48va0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1epNvjBeneo5Vah8nDvCA7/ycgJu5CtroodiA66aqtnCi8Ank
	Jq+Rztw33wcvKzq7Gqogukx8pCz95TLjQfQrYtRcleZxYF2fDItqb58a1t6dh8zn1/RtF4ZSxYC
	+zkwwZO8ckGxYtXUcMoBuI5fsrtzBVJrhjycRwmenIklfZMOyjV3ardyYQjN48tMo4yQ=
X-Gm-Gg: AZFdTZcQ5JRY5Hvp5AuW23IbtNdMmPWcFwwGrO3oHrtY1Uf34jUW+uPIVwedqrQrtgr
	InwTDAfsh6dd+1WP2s03z+UyHTSAwzn3Fj1e9osnJ8MBVy3pAXdSsiA8rrrzi+qhYV5LVn4yEbF
	AJcKKiVDbsn1s1y95eLFeC/5dIeWpnjr/rBkZT9A0+e5hsUoGwCL6HQ2suzUP4eLz4ne678qwiq
	z9TCjsWHyghoczPo9BCsNYl2vviW1N0eZ4hRW+a9HPo0QZq1wMeOZJTHrpTaFVhFqszIS9bUZtp
	LlJKcTNU1qrBM6qgaRhLBvCWtCK5FV/I4Zv5FV2qxfYGFV9lTI965SarcBbm07+NNNGIYz3YQ14
	bMSsXurXuns3cVa3pRTXKV17PwhumKlTFv9fN4p55avITC35aGRxGHOGZ/Tuie63mFmMu4Ac=
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273062137.2.1797246466833;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273051137.2.1797246466367;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04ada7sm1881875a12.11.2026.12.14.03.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:45 -0800 (PST)
Message-ID: <ed3328cf-132a-4aaf-bb13-58f8e2cbb931@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:07:43 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in
 cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX3bpLXT+mwsYc
 +r9h2Jgxs9SOEqRSxv2NeU7PMZL/qwtnFWfPSV8uOpkUK5Q5ccyC9QaBxcmbabI52/y7M7F9pjC
 zwPyqmjzg13tchqwQxPcZwlHkh5r8HkTnWe544Ofh/66CstfJMWFqRVf0K/VcVgZD+bXGP8IHN0
 DBDzXWa4BxZFUkx4OkzwvunXuGRpo+rjVYCSvQ+NJDJqFLetLD82XdYD2YNPR3dQUPOFzb3ONtr
 qsZ78rHVyoVDHF2I4xNU+BMFV+JU2FqOTEKQv4AXgAQV5vnE8GrMrTgw4rRgTbObfT2DYxIAP0i
 /jv/IV0ReCCHGZWzsHgsYmP5vVWZyEwsQnZ8Er65oxw64BexOjYrvUVT09fRer7Z8YiNBoS2l8K
 cAxJrP51m21XTlKXAhIHD0ioa8nQdqQN1Kqld2/y7Z17mrKWwEjjBsJOUXDoI75ZLT9AHtpPNpz
 D441FI0gW9AetBhNLxQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fce03 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=RMfEcbvsf8JM0JnZggEA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: mQ9vqhecum7pXozF0qJXcoiMUf9Kivgy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX9llHR0FKy4Dy
 RQwfMeniRrxlhom5mlwycv7ULKUkYdt212bG9g/+qinWDcK0pVz4BFgX8AqvrgWSaGToECdKhgr
 smwIjwJiBeJamE5PU9QoLC9xpRm4xUQ=
X-Proofpoint-GUID: mQ9vqhecum7pXozF0qJXcoiMUf9Kivgy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 12/14/26 11:14 AM, Jingyi Sun wrote:
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
> 
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff = 100 MHz,
> uV_high - uV_low = 100,000 uV, and max_volt_scale = 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
> 
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
> 
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reduction)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
