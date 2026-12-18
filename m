Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596684;
	b=T/s8Xaoo3V78d17r5NcDWk4qTf3ZRWr/HT+vD2pXlzXy9jw2YJ+GwYmJqTxW6nfyZzWT
	 P8RjjooNt16Nmwwda7ZUvP9tw3nMb+S36ZLPXqYMeRrjNjmJlu1iSkI96Sxs7MCqi+pRm
	 DtNQS4L+3SjKmkS+mkzfY5tzPPu1ovH68sGs7BL/Q6MpcWv7fWVR+apk+bw/jjJDxoS2x
	 FsYD7Pkbd9V2yYtjKJWUamDIaSPaYT7aZN7n55doAuq2L53noo6WO7qu55wmHksXkkWjM
	 GP+5cEzufNNiQTR8SZOUXyeQzyOO3OsIESSm8spKo310VCKUoJJpJL7ZB/AmgIn6Hrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
	b=QylWWvAJ4qZa9WkH20BTuRUoTKEs8qufRNUHZqGlyL2+Ek0u7ch7BSZD52/SsJ+9+HUO
	 r4kjcZSE1oT34rDs28MxyDUh8vfMTZ8kf6HpVfsYlOQv1CufQU+8ERw8lB8AaF9uMudWe
	 Rwoq1PrnCVNFgjuwbr2Q8PCXKUUvK0cuYlWL6sBTfKeK9eWsNFC0QS5upHj8CvmOY5t3z
	 NjM6ImRFPnXjDNFbPDReP6zUKWoIU5uzoZODtIN0DVqmtPku4Xy6dn1PSsghWGInQWCnb
	 uxGdGipMDN7bl+cUPK+gkYDy0T2Xl1hneHXnkcheo+1KEUj3lZVt4R2Uty+797oRFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24310606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24310606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsf12436770
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=; b=SvGPVVO1F5d9+zrT
	HZBQJntyv/Pp+AA+8qpuXWsi0jR2D/TgoFsDmRGiTC33i6lUOxPSazGykP+d6X5f
	Fi37p1CDoQhsGL88Z3bJXDeK+lwC2cBonyDsjv1svbWdd/tMCDDUQWtWjEfMuctu
	/wMLpo6MDPXZ/ZVUHEWh9WNjTqCPguMvXa86mabmP4yGPqHxAMbAX+xcfu7llZIv
	mkHZeGy5tcofeYkk9kgE8NG5eDxNT10kYyRm0b5c8Boiu86L2vCWWh0yKEn4s4MA
	YUYMzC8Tdt1qGHsWJ9t7y33NZzc9H25om4vlREHFvQFnkSvFU+A3eCKz7i36+vrI
	bhMNqQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2k6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so344339785a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596682; x=1798201482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=XPWUjv38iELgzJgjwFEFkA1YjQwX1FrVOR4shBsRnYB4yFagS6ZbTKd4nK0eFVBi11
         ZCIRT9P0JqtFdZjLdJamgX5sxPLczmKiEcllte1fKjnS+z6NzwmdmI2M54Ibl8LyVHnR
         N2/0H97rsY2JK0bP0KhykFFBhGM7yiWiXEgJS+MKNVb4tyAeVzeJkcwUyuXCVBKKl2KN
         0iIX5SR66C58DpOZHM/H5/CWNQeLMXip5NvX2Zp/JinvNTbmkv8HvQR7WB5nUc6ZhzDf
         DbJZcwYsUVyzjS41SRDspq1ZssU7DHs6UkxHNeZ/P82VTf/sntP3tzxNcXTfRFQDuWze
         R8Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596682; x=1798201482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=UHeCpS+gl7FCoTq0SsaTtKlOEwB9iiOWr3QPehMf75hxMEd4i+cB9ZHOnXEUdVvUxZ
         vsH2Rs2nlLwu2KDrO98/Gl37IRLeXfJj52a94gjgOjhIoaclka4joBtzJX5hYOc8yGJC
         AT1eGfle5jJymYiNBjnUhVuyDbta5AuIkKtspdYP4evx24ZcDqE+XzT627BC/TL4JjEl
         D9RI+j0DSJLs4WyHdEDfOfil/LO9VT//0n40XSDmXVwBv/DdsLt7WTm8aNlsiPrB6fdZ
         zW2CYjKopE9Q3odC4NGh6UJx2OXXAwMEQTA6Nogld2j86B26m3E5zQ6QpxtMSwfTudUw
         EgnQ==
X-Forwarded-Encrypted: i=1; AL+hErEzBW+/3In9TLv9lGbbFw/DLUaio9AYDMzhjEziYhdt4r5AYp7DCjk6Gnhd9aTMeijS2Q6oBzOqdfoE6N4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjs6uAQVadS+fkSlDRnnM6MB6NdJJ4VA5H1BcoLJuXnPHl9sXX
	iFfL5og2oVWSicPy5nNjmipRD4gRpl+yMeMcJZMJtAAUtxwozbdrn87GcfCtxSaRF2PXDpjTUua
	z9WBQO7HrZ6M1dn+EDOcIj1B43GGWfmdyVhYRefjGT2BouOULHfkXFc2baZ1tTSERUh4=
X-Gm-Gg: AZFdTZfNknHBfpnkihIPa6FqRJRSpI5G1+uvBiGFLZlzIXen5rO8Jt/IR9EzK4x1RUf
	czIp29F5d/JXuUqOEbeRt46s0cne5j9V7tmA5BDz44NefKlKMpWKD3KypS3m+Wnd55rWDsAqfiq
	pjcu6u6RPDQCshMxqfT36Nu0DO/z78En+TTwMp3srK+ZRTSe3iN6/rHwCu8IKl/roO6QCDSwIyX
	pIUS3D/Mto+io6uhHY+iBHtax4bOCTZjCXBDeEjMmCU1EDRIzutyqCzBcUkFUAcvGFribjcpKhB
	EiQktgOPX4Yqg8hv3TGkvbb7tMeKYVOFGHMFOEY/jA/ACXNL9rw0CCHWzzAfpyK7cUgI4j1Dqsb
	PK3En445ntQ/7vMLmqC2VAzW2+BbmcGMm4Jq1sj8Og4aWvaWJ7ZWwk9tVRxu+KTzvuGtKZ62PYi
	snIs3+NysRqcKdTHc=
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722110085a.64.1797596682133;
        Fri, 18 Dec 2026 04:24:42 -0800 (PST)
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722105685a.64.1797596681642;
        Fri, 18 Dec 2026 04:24:41 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2642938a12.23.2026.12.18.04.24.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:24:39 -0800 (PST)
Message-ID: <4d4bae3f-11f6-467a-b79a-17422a24cb7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:24:37 +0200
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
 <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25260b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=wwLmev_nf4uLRGVrK8cA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX2d9UEjFj+mkV
 fA46CAJdXyhx66e2tZpkBVaV0zqO9NgeSVNsmtsMqPnQVkp2RyFch9VhZaGmtOVGMVhliK7v6Xb
 CYFot9o+GUlNbI72M89o3w+3Fa1wuKWPXkTWcEnC2hvn+18ZKDwPS+54kAblL5krjW5u4EzCEBf
 ZKrdSv8WKhsIJq027i8RvOHoZ7Zotnmv33MM6Xi6PCRVqmMgw3rfxuOljRHZRNAue5ELJyA7Qvu
 GhqlecJZjkijTnz1hDGIS5O2+GIWQWclyXYIEChkuwwqHClSQV8wvKGcIPrqU5S/YwmWBUisJgh
 US2LXMsLCxrG6j+LfzQDhbD5Ij5gQJszWngJHHufYLQ85vQ5QyXE8VIAyJzJ/yhsOXiDvwMFb4T
 bVkEIMwzUuQhpwphI71H6GX6pUUHVJF1neYQFdic2BDF326v8iIjcsIaAqavwiiUcRnhHaAlJS1
 8HbrMbSgCKVVVkTgDrg==
X-Proofpoint-ORIG-GUID: -ud4mNoM5ruZ_uKrrCTd6owY9xk9uC7M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX9MBFl6e7Hzv6
 8x6fH5XNEBN2p/s7+bhry/x+rc33mTkq3RpkjlM1ITR5ZwxXnXsy33PQmtVbi2spjALUNwYpTVZ
 ZlN/nYjX24R5rW/5JiafTt3h9vLD3OM=
X-Proofpoint-GUID: -ud4mNoM5ruZ_uKrrCTd6owY9xk9uC7M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 12/16/2026 1:45 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
>> error interrupt sources. The port list, the rail levels and the QoS
>> values are taken from the downstream camera driver of this SoC.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
>> @@ -0,0 +1,134 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bits.h>
>> +#include <linux/pm_domain.h>
>> +
>> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
>> +
>> +#include "qcom-cam-icc-core.h"
>> +
>> +#define SC7280_NRT_NIU_2		0x2600
>> +#define SC7280_NRT_NIU_1		0x2a00
>> +#define SC7280_NRT_NIU_0		0x2e00
>> +#define SC7280_IFE_NIU_2		0x3600
>> +#define SC7280_IFE_NIU_0		0x3a00
>> +#define SC7280_CDM_NIU			0x4200
>> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
>> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
>> +#define SC7280_ERL			0x4f00
>> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
>> +#define SC7280_IFE_NIU_1		0x5400
> 
> These are file-private, so perhaps REG_xx instead of SC7280_xx
> 
> [...]
>> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
>> +	.enable_reg = 0x2240,
> 
> Downstream documents them: SBM_FAULTINEN0_LOW
> 
>> +	.status_reg = 0x2248,
> 
> SBM_FAULTINSTATUS0_LOW
> 
>> +	.clear_reg = 0x2280,
> 
> SBM_FLAGOUTCLR0_LOW
> 
> 
>> +	.clear_val = 0x2,
> 
> = BIT(1), please
> 
> Konrad

Thanks, all good points. v3 will use REG_xx, the SBM register names
from downstream and BIT(1).

Thanks,
Atanas
