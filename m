Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329653;
	b=fgKw/CO9goltOVvfZkuFUU+aOhLo72bT5IrZgCbjdqGMaiu3ygzNA9FF3qa8V720AmcF
	 GQGRvJZGZ0X+QfYVIU0CD7G6+ljltNEgkh5M51JtDyt7UHkkt5p6h0yidytzaAbCDgnEB
	 Xn9rw8B2PZtiHQPy+FkYuuGRKk6aAnA9OxeB7glY6V1EYSLvO0JXoUL3shSupAVNu3DaB
	 QBT/ojdjAU1IerMFluTLA2xmfTeicTEMmKwSM89eYW/NjCi5+6R/FmH/yNoKgGFQnvHyK
	 AXwm/lcgGwLUxIKmYetJFAXirl6fg96IF9vJoFaUW98uvbDmpJpxrRalgts3JVfVM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
	b=LQaSRIIYYxJqXxn8vdnA4/qKYG/AEWHX6UUnecYPVq8xHyJkQxRjNbI6TIN7VBjTSjGb
	 zyPJ6a/Ic+ihqa7HoGQ1PmVYwTCurDdXPoVFA9jgfXaxTaFJeDWUQS7LWmiWkKMK2XhzN
	 Z1myHztJPPiTBrlrSLCIDbXxDJsX1Kd0407MSLY9Qja+yPkBeR16bkz1ehM/FZ7A37bBh
	 wlRCVtBxhk/A3zU1fuE+013NDdKEXgk4/XFs1yz6V++TtGUzRz2YEde5cvNSZ6Uv9F4Ry
	 jWyz0t/FgkhwZ9b+zNzn1DIPg6mtDcwB73kkiCZrA5idHlFFrrdKDdp768qo5H9kIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OiCk/YoZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E3E606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E3E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BlsMAU97;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiCk/YoZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9x8Kg144732
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=; b=BlsMAU978OKLkD2c
	S1uhOpw8W46uyLaVofo+Z7g+/z+OjmWSzrAtFLftB6zEQ7yLTs2EELkv48etKFpD
	c+HeCAO1mfcslXggDh9aFTPprrD39DaTyV1lRUq2GHceFJQAznRf/ZmhIEvQj4/M
	GYlVmr0ElpT7GpEVmMkID1M7NPREHCZBernP+o6GZpW3g9YOxpQ9Rs8l6CMf14sL
	DFXjN+lYUxBE8DHLrrYSF29K+A1Q5QQyiYwCKFXBWplEWvm/bjQW7S6FpXNFTlD4
	nYOvRk6vdCDi4NvVU5D3UhWliyTVBifaEmW2In0jvTjaV1K2JJc8QlxEJ9OW+aXx
	cB39MQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh9x1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:14:11 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so587897b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329651; x=1797934451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=OiCk/YoZbFOwLV+F0inwbCSmz4l3sQ7IDvhFar0kWAQESymHRpvLLLCXoigyGVKKu0
         zNOeKH6+NsZrPXZZjXYW/74XTglPQDm410yfWJwU7k+xWb1opOyXjwP5XUNs/BFPNCsK
         jYLDBri86wUPZe0SJxnq+ppXZ/dYBbBU+Qgu9cd/zG9P554grx6ct8HaeFgMyknoJsb0
         OhhSgV1Ru7O8mIwL0FBDMlwhmbXk4rTHUP2KOiHHPDouX/P5hAcXYn/6WtuMFMCuYtUu
         o/JQfDuzK4FWZkgNILRa1MBE1CR4XPIsS+J1skQYYaZQJlsc8wcyrmk5i9wE7T9Hrc7V
         NmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329651; x=1797934451;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mNXnUIhwS6TdpIDNf4sXJ0N3y6HrXtl81y64tn1x4kk=;
        b=1zoG6tYU1sW6IGGbLxFitSHYV18UeaJefTkRYDc8RS6voDhq3Uhzve0manwjhtIV6T
         nDlrEG2ezeu2diW8TyLc9x6QliGsT6oApq1nPC09IxTAwKugqQn9fBgnaUCQanQYfKvi
         CScwy7V5mpfISqIhQX0nlpZa44IzCPzJlynGfJ4zDnRFDocyJwGsfzVLCpnURc+bpLzA
         1S40AQHyKrpjmAn6PokJubydSzeciS/8zmNA0P6ZlJfzWQSpUO+WvwZHYnT34U33O2Qy
         gyZd8RwWTBcgJqjygS611EOz43nvQej8N+QHnioarNV29Zf5Rvt/KoEViLgBC7FQu6Z9
         Vx2Q==
X-Forwarded-Encrypted: i=1; AL+hErGQMU8EVb0RPvJFW5gx1fy+e//6tuwZTFq/S3TvmLaK1vYVGmaOgK24etbjWwc4xXGmTyVMEacKBLXG/0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHM+qYKDmrCSzVSBZeKdqBVROTRwriC9+jQgjBh7RlHi5M58r1A
	LSoomsgRnb8/vGnPPjVpeJNm56umxPHxO4uo+BuMRAMTpNxhFsDAt5yjSPWIszCuBA5Da+wbF5U
	uhojN1I51Yp1m4BO9r1UVjCQl9E4wlvk7Z5hxA3hrtIr5BGEoUCZ3bYqRgF/CX6a6qN8=
X-Gm-Gg: AZFdTZcpyYnB3SMHxwOTM3g8mTtJcKIEF+vIrK+Dgy7Ay12D+iFI7HrX2X7YjESSp1t
	K33dru/9Refxa+aDJdW19m7/fy1s9X/izt/1jqvhzigb+TY3EN8rRRN+YvzooGxcL8ltyePCtpu
	PwadGlBivkINurpFq0YJX7BT4x0HDq37pgZPeRyB+hM8cKURCZwCbSS97r5kk+M9KVvCuepogvM
	FNz5edVpeGgbevH9LRMgLlyY5+v4ob0yC3lOvtcnuKCGPBnrgeinAKwCoJeWqP0NYlROrtl2yIX
	R5MsYu9yBv+c4TygsCJazAKEWQnjk4rnVNsUY8tKOu69h7/NgolFHHjhDP0MBXA2WNl0iPC+6vN
	Kx1OHKDOQWPUcCchqspPhE2AxKtgrkm5ZmdISDzGigQyl3sbqyuoSUETdXDiVPFtCKRZlAYXyld
	Dl2EtPcEq5MyE=
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264166b3a.34.1797329650908;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8e9ea8c0e7dmr7264147b3a.34.1797329650436;
        Tue, 15 Dec 2026 02:14:10 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm1546280b3a.47.2026.12.15.02.14.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:14:09 -0800 (PST)
Message-ID: <6c640143-ffd0-4a8b-8414-b1aba7284887@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:44:03 +0530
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
Subject: Re: [PATCH v6 6/7] firmware: qcom: Add support for TEE based EFI-var
 client driver
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Basant Kumar <basantk@qti.qualcomm.com>,
        Apurupa Pattapu <apurupa@qti.qualcomm.com>,
        Arun Kumar Neelakantam <aneelaka@qti.qualcomm.com>,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com>
 <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <20261105-qcom_uefisecapp_migrate_qcomtee-v6-6-c7d68ce05c51@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kWzlrV5wkEYWCfCWlxXg6z_BMCLb0rOj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX0nW275U6QyF2
 I7epDz3cVrHIQ1wy43EDpMUqh/1F+7/yDRG6KKTVsBoLoSgyiA4nJEuzAGB+l8mAG1z8GE4r+Mv
 slx8JN8Gls5+9tObHthb28hncZKvB+LhzMrB4PbwVI5rUyG1sYZ70nX3bB9W+jRxw4ankXnyiCb
 DAyDU7vLG5VOZY/N3PYJjRQGyOHrV8Ey3tXi5zf9liV8g4FCEkXgvrl/N4X6Dp0VGKBItNoL2gn
 1ELP/l62rfopaNWLY0IrKBg/LhLkgsrSypKyG58Yg/cLs3yD4t9rsGrXliNpIPsShZz0nGpeRBM
 4vp9Cpy4tP5hD+Pr9OVHO5iRs7eVhFdHMZjBgCwFmhQqQdmz6toRNbz9XMJtxscR1o8lHZn/6lU
 ojjNAx7t4J6ZH0L8lKDM4z1WPigapg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXzdoVqlzfp2MB
 PQVIFHw0WwDQaj/Mmplj5rTTHzRNtYKapjcNpPFkv8g64RZpsbmyUBuR6Kgzk/6XNMbPHOEWJ1p
 43UVM1U8G7kKh24et0ItL9emeBD20pg=
X-Proofpoint-ORIG-GUID: kWzlrV5wkEYWCfCWlxXg6z_BMCLb0rOj
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2112f4 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wuJEmGSlvSTsvW3_EgEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150040

Hi Amir and Dmitry,

On 05-11-2026 04:44 pm, Harshal Dev wrote:
> On Qualcomm SoC based platforms, UEFI stores EFI variables within the
> Replay Protected Memory Block (RPMB) located within either the UFS,
> eMMC or SPI-NOR storage. The RPMB key which is one-time programmed into
> the storage controller to allow authentication of the RPMB frames is
> generated by and only available to the Qualcomm Trusted Execution
> Environment (QTEE).
> 
> The legacy QSEECOM protocol used for communicating with the QTEE is
> deprecated and replaced with the use-case agnostic SMCInvoke protocol
> starting with the Qualcomm SM8x50 series. On platforms where the QSEECOM
> driver still probes, it does not support a listener interface with QTEE
> to enable writing of non-volatile EFI variables to the RPMB for UFS and
> eMMC storage.
> Therefore on such platforms, a TEE client driver which communicates with
> QTEE via the SMCInvoke protocol implemented by the QCOMTEE driver (and
> registered with the TEE subsystem) must be used to update such EFI
> variables.
> 
> Add support for a TEE based uefisecapp client driver which installs efivar
> operations after obtaining an object reference to the uefisecapp service.
> This enables the kernel/user-space to access or modify both volatile EFI
> variables stored by the Secure Application (in-memory) and non-volatile
> ones stored within RPMB.
> 
> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
> ---
>  MAINTAINERS                                 |   6 +
>  drivers/firmware/qcom/Kconfig               |  31 ++
>  drivers/firmware/qcom/Makefile              |   1 +
>  drivers/firmware/qcom/qcom_tee_uefisecapp.c | 654 ++++++++++++++++++++++++++++
>  4 files changed, 692 insertions(+)
> 

[...]

> diff --git a/drivers/firmware/qcom/qcom_tee_uefisecapp.c b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> new file mode 100644
> index 000000000000..2d04ec44367e
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_tee_uefisecapp.c
> @@ -0,0 +1,654 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/efi.h>
> +#include <linux/tee.h>
> +#include <linux/tee_drv.h>
> +#include <linux/ucs2_string.h>
> +

[...]

> +static void qcomtee_uefisecapp_remove(struct tee_client_device *tee_dev)
> +{
> +	efivars_unregister(&uefisec_app.efivars);

As discussed in the preview v5 of this series, I have sent out a suggested fix
to deal with the scenario of efivars_unregister() returning -EINTR causing the
__efivar->ops to become dangling pointers.

https://lore.kernel.org/all/20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com/

For the issue of efivar_lock() not checking if __efivars is NULL, a fix has already
landed as part of v7.4:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/drivers/firmware/efi/vars.c?id=8f8dc0d419fba286722611dae31119c48280c319

Do let me know if you have any further concerns with this patch.

Regards,
Harshal

