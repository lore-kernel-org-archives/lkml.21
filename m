Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720217;
	b=y6/QjhKN/timuiw8hg1IbW8m+798ne6g8Nj1TpeiTza30D8SflZcUAszVUL3omSxezqB
	 wsHYCeLb3nkNPbGUEJBYZ7mh3/Aa1ZnU+BVyTwLkDRKG/upndNlwOVzPFzMxflV3D5tkk
	 SIcNUwtJoqwjFfGnfnIvKSWvjygKNGYWG8wlDFnWDP9ZqKg2QqOgtPrJn6BixzelvmZsc
	 s5nv76HyJyJYyiipnqlbFx5P0m2cABTvcn6oEvSYl777ziiV1hvQkEYfrFkRMcjDb0MqC
	 htnfippTEQgAkbRyRx5NuSL5ahZuYMaehGEaG4aEC320kcx+Y/LLH832zGQGpHUfvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
	b=uff6Y8dEWbuGqro56N1hJa7rmICfqHeBHYOzwp/eMqOJ5QEH1czz0EIb0nyI1MZT+NLo
	 pzYWqPetX9UpiTahClA0eDazZ4g3/itfdZ1QCMTqPW6bynH3ktdjAHxTS0jP1M22GnOSG
	 5LjtBXz9iIPu0vyZaRsHDoAZ43fC6QHZi285etN0sEo81D2RLmlGEd7vtsBzRV3dS350J
	 NX7kPcQXRMk/aG1Ac6cZMIVqhpTdGATKrmL+DPCtPbU8nHHp3C2Xf/aX0mrZpXicYq2Ht
	 FG5IEz+sVsuuNiz9VMB2HEiQh70ON0iLhDKgJGbZuE3g6bCd2J/XXIlKqRWhMMMteQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A0F606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A0F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886uxB2871964
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 08:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=; b=WJ9KhHGff2EGeLcl
	Pl11qQr3sqLnC6cXqLLZXRFu5uq5X4SgFyw3haIUQcwVtaMTws1C/H4+t1HyOJyo
	NSg9LrbaKaDg9cEJmKqP7zSTyVjxlDqgMTRCBgjjGJ8uf/L1IgV7M5XfqECu7Sqr
	bCtlYf1TRyiWI7kiMZPtjmOlsDhdIgW4Q3hVtley+FMjX6LLmlL6JkcjQIoLICcc
	wlzUq9w1/oWpvNhDErX8srM2uia72ekIJI94jJFYhhPzuHjb2DknNeFIfZlpJstl
	HOnVzEz7aMUYQAxmpppOek0sFOB5unoU4iYu5rI/pi4M91MqWxB9ZmgXttg2EkSu
	2K92mA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n868n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:56:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso54768175ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720214; x=1797325014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=I8SyGVJK1NqFM1b141V2i9+P0nf7MmHxmdEsNJyd6A3v1lIh6n+mNSPTXDLT0TTGQ2
         10TUJEz7IRN1aDgQloSGvri/wRNFlkHksgetKgs7JnmsPhDz/ReMetz9cTjLgHS1P3o7
         o4I4Q7RUZNnUC6GTj1wwjhjRfdO3cWoRUpIst6gwr0Nu6sTsKqoahdsePFu7UcOx0r6y
         OCdpkUZ5ZukCyqRUYUcjiJKmWILSrHd/lJ4XQSm+Z3qnJxFcj8J52cG0eN+2xQ92C9hC
         szvUNpxU9IRB0QmZcbWEZMesFDPvcn99l4gpG2wduR2HnMKwOVHQc3CNXz0/qzYofsWJ
         oHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720214; x=1797325014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=R5ajyIYQ/4+OMz4DlYucCusMzFeS11aXQHm3cWaDVNkfuQvdIJpfV3wYyUNo/Egtdb
         Ez5gNaWy0izKwmnM9iowVMZhzeGOOTEc0FRhZZbcBSEyVuU6nVfmy0CLWmAUt6y+o8Yk
         x+P/LV2qmTpiWnys2ntOgFZYp7IoSpjm3KzlmvbPwKfm6tZNkIyS98KgTax+9qi5owTf
         KQz86KqIr2UoPJUkaaAPxeV/FV2G+V/6hMgAeo2Hll55isd8jorDGEeSbOt+rri2iHw6
         fID9f+FUzgzrfQ9DqvIKim676Ax1y8Inf7mPYMGz40JAfDWP9HZUu41UF/XuMaNsIVto
         skUg==
X-Gm-Message-State: AB4q+uH8zQVsi4X2sJxespAvaMax6oeM67UWG+XC9NmufQM1vRnJkpkD
	Q24RNKraDCHrSI9vO6hIM5b37yDRClJt/k9wYl+AmquXvNFshHXIDB5OF+tPH2rEgyyd4+IMHGp
	7pf1cMn57b1fIT1SxGw/sFoHmTpe0O+q9qXclsZRp/1eSgtNhkjEaMoaBaz319D+0GNM=
X-Gm-Gg: AZFdTZdsEwWbpswGd0ncbFbmv1Hg/jproP3Xwjp10iv2yo2MtEjE5u6rQ/QdV7bcc2F
	GfmqkgmWRSBUkKOboCDKkrQrzS6jy3XHW47OuPufq7AFHUVsMZgMtCAgU/XtEnHj64Yr0mOUWpb
	6Z1lCOPdiYhQwERYrJRGDxXMwX7XzPjo9OZOv1ctwsYkvVJdeMdmcsie3oC8b5FqxDknxSduNTN
	q5m3jWICR5us61A5DK5/C5AgcrVwkK25v7UDT1BpH+MgeVKnJvJcJmX+z8wZxz1fXgqL4yigHz1
	BQhe+e/NYwFqZOXSxbr0S/yMPPiq0MNObf+GZk/a7cfsIyQEV+8+hYfkM5PNqtM5m0ig4YfOw1b
	WKMXdPwWQ3u4/X++3QdYoFzjSzYWNMylmadhZ38Wvirr2pil837xlCyfP8uGLQxv8X2MlwGrzLy
	BV
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674605ad.43.1796720213714;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674435ad.43.1796720213276;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:56:52 -0800 (PST)
Message-ID: <246415da-3c83-40c5-ab7d-90f74c1bb47c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:48 +0530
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
Subject: Re: [PATCH v3 1/3] iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary
 device wrapper in release callback
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6pHx6kGthFlyTdvg59hJb0JpCaOcIwbC
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17c657 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=jDxGEC37IVxvce6SKtsA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXxtcFn2nKl7Iv
 af+dKtoXBnNhqHqCUb+4B/DA1JpXUqBlX2BC1dr3zz1lPWgsV/TEe8MB2l6+35RivToKQVC83t7
 41ZF9frOLFNwSCDPmT8e7ZxQwRF6vuU=
X-Proofpoint-GUID: 6pHx6kGthFlyTdvg59hJb0JpCaOcIwbC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6wgh0Hv7JU5f
 v0BDZp+7KlY9AFRQ5lXz0qV2WYPp9NTANnv55/36uKhARBy/wZyptIXJ8lrIWCcaInPDTVVTnyA
 Q50En1cSqBABY9319zExUTZI5M2OFMqT1+vQIoofx2IdgvXa9yil/S21s59r4RBCM07RBaUe8Ix
 musL7drHuF6l8O8fd1WDQfhwI5zcnZrmSqXwBVWXikcjftWB8u0sJAJPV5BAUjqPKY6BL1VlGZC
 ClHDEoovf85FXhCLHHgS9Q9Z/sA4Z6c5E8bzN8uuJtMYpdaq/+1WcJZYdncfY6pvycavYAZ571/
 hMArLg7APqwaM7XycMuebNCK+iFC34JpkkMRuur9H3GjcdA1qTPtuKVkFSJOa2Itk0VISmoeVnQ
 G5PF3rKZcndtyObfXyC3GlIctl78gg/M9Pqy9+RBTO2i9uGqg0qDAfOWI110KBp2iEHgoi+Rnky
 Yap9BfNq9QSoJ2Cu5Kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> struct tm5_aux_dev_wrapper embeds a reference-counted struct
> auxiliary_device, whose memory must be released from its dev.release
> callback once the final device reference is dropped.
> 
> Allocating the wrapper and its tm_props array with parent-managed
> devm_*() helpers and providing an empty adc5_gen3_aux_device_release()
> causes parent devres teardown to free both allocations immediately when
> the parent unbinds, even if external references to the embedded struct
> device are still held.  It also leaks the OF node reference taken by
> device_set_of_node_from_dev().
> 
> Allocate the wrapper and tm_props array without devm, release them
> together with the OF node reference in adc5_gen3_aux_device_release(),
> and register auxiliary_device_destroy() via devm_add_action_or_reset()
> once the auxiliary device has been added.
> 


Thanks, the change looks good to me.

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-b738d116-f32b-4edf-aa73-77827b79a407
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v2 => v3:
>  - Rebase onto fixes-togreg (resolving devm_kzalloc_obj() conversion)
> 
> v1 => v2:
>  - Include linux/container_of.h (Andy)
>  - Move auxiliary_device_init() earlier and drop devm_release_action()
>    unwinding in favour of a single auxiliary_device_destroy() devm
>    action (Jonathan, Andy)
>  - Move tm_props allocation out of devm and free it alongside the
