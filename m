Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583271;
	b=IgP/3BpNlftKdQffEmSg0JQkp++2y1y2eNPPLiALXScTkaQQiSh/B2CbAQY6W6kLXtii
	 GPBMOW7tOPvtQMLjIpSKlonQPU99M+TN8YXcbOSWgriaRCrBE1LsTvHJ/ppDbH9+fPr8x
	 BHP9a179+2+pffX5Z0dr2jvDh4tfiOBkb24yqSKlUI4Ux0YTuk90DxdUlN4uEX9BH0cnu
	 BmZN/qcSl3yRbbe3lTj0/IanJpgfm5ZWzzpiYkF2HWdNj2dzu4bu/yBO4rOzLLIiDibzS
	 iCC+BLlUOZvrerWvrSdeZhvKogqmFN6QO+Fjutx7wjvsdK76IdcSzLJezzbfa7lI7aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
	b=yVW2o8f09Bu6f++EHmwBGrr9w/PKWilqMmtbXO9IizSvwgoirsyPGjff57iwuEe8/STV
	 09lvzZ+bSVE9N1Onp3z/LIylhZuL1l86amIVaxNp4n15iy52zDMufv8hA9pTnn/Bi8MaN
	 iKTVtgT+eW8ULqG0j4BlfVNuw+nwPx7EkgYpjFIKBQPwsFHRrUktQZRrx8Dj4UU9mC/Gp
	 FlVCq9J2gjx/gJxEQyoJaiblrUMKhLVA2jieWY+/v1NwcpZTJvvMwPZ9fJ+6y2f5ZFmRP
	 mgy/C216bwRgysonAL61DulFr4GLjOS6bKGlRJ+O7Sq5sPCnPSfhPYTaoMNqlrdIwhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKRPkMZm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo3Z3OX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC853606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC853606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKRPkMZm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo3Z3OX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6GjuYj1048192
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 18:54:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=; b=mKRPkMZmqCi11m2h
	g5lh8eB0VG8vzW68mULtONJ+grBr/TKZL3TQijqutDE15ZrtG7YnJCQ6Q2VVqfOA
	IZLA7MFoUiXZCkeIvPSY/ju7xsUWaXCxpFzeD812f2pULiCbIf17d8Uar1JvCeSe
	5LkrgvYATBbEf7JeFa6x/FIBUE7QmK1yoPB+PMke5SfjHdXHCb/bkaFYuJk+8Cjs
	agcm40crDQNXeZy/Cj0mKWtC9ufp0RmSSjQZnwpcGa+Zb5G36VTvVqE60ZgngWOp
	UXzV2t3OMbEAhvpqVGyg6F9DunffTAkrmmcBvmJqje5orT4Cj8VlmqAN4a4r8uZ0
	pU+QNA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk547mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:54:29 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0124f9d67so477121e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796583268; x=1797188068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
        b=Xwo3Z3OX8d1F3nl7wE9UUVPcPhJ5mNLmMLfTlW0u+HaznlIaGdEuMdMWoW8iSwyiw0
         C3bCx9wSlYn1WhQvWMyfX+qK5LewqukcaEDSbWYBis0KMitaQGLuaAdFR/zZ7r1CyC+x
         mlE+vkYwYoRkLhL4dE9su+rFDfd2JS78pAueNTxxiA57PotAhogQXipkOjruMov6M+xh
         i2PBkXA8zW+3vH4/4cX4En1x0wotUBAp5sXZ7akw3eeR8CFN07wHKKyf4q8Cus1TurSW
         VN5bpOjqK732+lJolhlLRXVE5Q3w007k34OuSlG7u9ejJfiNz5zOAJwqnvBUr+FLRteq
         QtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583268; x=1797188068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
        b=adRoByHFrKPRYZmBHA+ZM2K+5hEYu1gJXxUYLx8D3f4vSpCNyPFAxXZWoJacvrjvvk
         BOF+PX3SHEeVeF2JyGTrfLu0dKpeWddn/9D/yAD9fwsJ2oeCmogZL5d+CRrLyW6ifByf
         f+7RzLmiffk5ihs6oeplbsQbHdtuBQvJ7DiZzY36RPdXE2EoxNNkMegCURbuy3j5l9fK
         R2dEV1/Q+lbYWXqvr7VkF0hy9V6s74lnrXBsij89vGIA9GTPrMO79J9ytnfPnmW9Oy54
         b+M3Q62J15ZDUNqO5EfSvttPMJI8ERwfYPOcrKUgsHyD4dhMh72lWeONneBQGV5tI7U9
         JGbg==
X-Forwarded-Encrypted: i=1; AL+hErE0+LRnhk7enWflVLP+e3d178/C5pmJTQpp6g/LHNRp0idX9aTCeKAofDLx8mP3xXzxMCnIoYHA2Ooqn80=@vger.kernel.org
X-Gm-Message-State: AB4q+uHohLxii1oW65zyON+C7ofsBX/0AeieYcOPfv7RyBaJB0MN5AQ0
	5Nnd3Tp+lLRk7G7k71hssHBE1WGsUlfjNGIxU0grx5XE9iMKgKc4KuUwAhYEVVWN3G3QGnQm1MF
	ntnGgq2w4JWf3wB9MklVreIlyP2gIMTtZ5io4gE1I+uLmFZs8u73QqOSja9+XSieiyN4=
X-Gm-Gg: AZFdTZeh4LkVfJSMWvlMESgDbe7EIx8IQ+bOR2wZY05M6SHZnGY3W9KfOIIl3p4ww1g
	xEDr3ssPkVasszViRd2lzuN8GFx1Xc2zQRfbVSP235YVISqnvZUvxeLnSFXPk6dbV4Laxvl/rZH
	Snw6PXCuSnsTvavqHk6Z8wjBnZ580gWSJhM9bGDwZHpAd5W9xt5QDiglmhze2YXzBCh0SODyRef
	WboUoOfFN0Lo02xaaNLz2AXpgr0O/OyzEhuvEPsBx21oPB67J9j22IYmR/kn7JTIJ5vi7dy/plO
	cEjF90CKuhV79XmMLJFaO5iiKA3FkjHvyiW6t3WlkrnotVrENN4o+aIivPcdIR1tXdtaYhyhasi
	43to1G4ucJhjpfIDep/EbPFgcWraw1C9iSKJk/p9LhirjJwhV5uDHeo7fxonNZE+dWitVMwnSYu
	iwz6haCvZ3RNPGkyRMIEnGPWXq5FMMpXoRSg==
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db0d7cd917mr2353305137.4.1796583267665;
        Sun, 06 Dec 2026 10:54:27 -0800 (PST)
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db0d7cd917mr2353292137.4.1796583267200;
        Sun, 06 Dec 2026 10:54:27 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2fa6:c674:d4b2:6090? ([2a05:6e02:1041:c10:2fa6:c674:d4b2:6090])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18793220f8f.22.2026.12.06.10.54.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:54:26 -0800 (PST)
Message-ID: <874db29f-3f27-4142-8c7e-992e0446147d@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 19:54:25 +0100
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
Subject: Re: [PATCH] thermal/fw: cleanup dead files
To: Julian Braha <julianbraha@gmail.com>, rafael@kernel.org,
        daniel.lezcano@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261205182111.3229485-1-julianbraha@gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261205182111.3229485-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MyBTYWx0ZWRfX5ml7/GU5k61U
 80Kq+Oxc1H1fbTWdeh9y0koVkvTtvg+7kG8uVGYDvWjaNf2b1YA6gwGegRM80IQ5rF/V0C8Q0bV
 epEFoQ/K2OtzjnjPmAsxFdCYj/mjbH8=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b15af65 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=Bzp-ICZ9r8_NsQv6RGAA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: wRLWq9J46KVO_LPIxAWjEt8ZUcKpBb5N
X-Proofpoint-ORIG-GUID: wRLWq9J46KVO_LPIxAWjEt8ZUcKpBb5N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MyBTYWx0ZWRfX6o0D5P5DcrKB
 x++NCUQR4W+5YqAlNjaDDKk7FF+gU9FVGwSiGl0rdPUMoCus8k1o3Kd2PW7G8RzpRwrnuchDEvq
 LnrsoKIKqgCYgkf+Vv3Wr4LERs9MJNdeIyOl9VdcXG29SJVnhk6ABgqaa6zTjD2RiSCIZFq203f
 tTn8QEaoN8a1vOnGOpqSgGkaKSy0bbd6/7shL5lRcLa2uRg6Of/gLRXL4uVB1MOG3QgiHnVuZBx
 25AvlRKNR9/0kvtisPLmSQG9ZQaIW0XeFvK8dicoH0x7u4WDh3byt9V45JLTeURc2yR9lRi/RgR
 2Kg8mFpqlPugcVbazqrY9pxW0Y31sa03qtNWj5gJC/3u/vPk+F/cfhn4rEwHyITTAQjXw5gq1mb
 pJiFgGNH2j3A9N8BajZqVuUaYYdgssb3Z1EXq5k9/YPo/P8V//W2ltRQ8KDvcAI4NHVNxCCBIJf
 PWiE+375LCmj/b4SpCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060053

Hi Julian,

On 12/5/26 19:21, Julian Braha wrote:
> These two files:
> 
>      drivers/thermal/thermal-fw.c
>      drivers/thermal/thermal_fw.c
> 
> have been dead since they were added in
> commit 55c16e15ff9f ("thermal/drivers: Remove redundant error messages on
> IRQ request failure") and may have been checked in with the commit by
> accident.
> 
> No Makefile includes these files as targets, and no C file includes them.
> Let's cleanup this dead code.

Indeed :/ thanks for catching this up and sending a cleanup

Applied

> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>   drivers/thermal/thermal-fw.c | 12 -----
>   drivers/thermal/thermal_fw.c | 97 ------------------------------------
>   2 files changed, 109 deletions(-)
>   delete mode 100644 drivers/thermal/thermal-fw.c
>   delete mode 100644 drivers/thermal/thermal_fw.c
> 
> diff --git a/drivers/thermal/thermal-fw.c b/drivers/thermal/thermal-fw.c
> deleted file mode 100644
> index 47c557e3244d..000000000000
> --- a/drivers/thermal/thermal-fw.c
> +++ /dev/null
> @@ -1,12 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -/*
> - * of-thermal-testing.c - Generic Thermal Management device tree testing support
> - *
> - * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> - */
> -#include <linux/platform_device.h>
> -#include <linux/fwnode.h>
> -#include <linux/module.h>
> -
> -
> -
> diff --git a/drivers/thermal/thermal_fw.c b/drivers/thermal/thermal_fw.c
> deleted file mode 100644
> index 7c28bfada386..000000000000
> --- a/drivers/thermal/thermal_fw.c
> +++ /dev/null
> @@ -1,97 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -/*
> - *  thermal-fw.c - Thermal components creation from firmware description
> - *
> - * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> - */
> -#include <linux/fwnode.h>
> -#include <linux/module.h>
> -#include <linux/platform_device.h>
> -#include <linux/thermal.h>
> -
> -/**
> - * thermal_fwnode_cooling_device_register() - register an thermal cooling device
> - * @fwnode:	a pointer to a firmware node.
> - * @fwn_index:	a cooling device index in the cooling controller
> - * @type:	the thermal cooling device type.
> - * @devdata:	device private data.
> - * @ops:		standard thermal cooling devices callbacks.
> - *
> - * This function will register a cooling device with a firmware node reference.
> - * This interface function adds a new thermal cooling device (fan/processor/...)
> - * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
> - * to all the thermal zone devices registered at the same time.
> - *
> - * Return: a pointer to the created struct thermal_cooling_device or an
> - * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
> - */
> -struct thermal_cooling_device *
> -thermal_fwnode_cooling_device_register(struct fwnode_handle *fwnode, int fwn_index,
> -				       const char *type, void *devdata,
> -				       const struct thermal_cooling_device_ops *ops)
> -{
> -	struct thermal_cooling_device *cdev;
> -
> -	cdev = __thermal_cooling_device_register(type, devdata, ops);
> -	if (IS_ERR(cdev))
> -		return cdev;
> -
> -	cdev->np = (struct device_node *)fwnode;
> -	cdev->of_index = fwn_index;
> -	thermal_cooling_device_init_complete(cdev);
> -
> -	return cdev;
> -}
> -EXPORT_SYMBOL_GPL(thermal_fwnode_cooling_device_register);
> -
> -static struct thermal_cooling_device *
> -__devm_thermal_fwnode_cooling_device_register(struct device *dev, struct fwnode_handle *fwnode,
> -					      int fwn_index, const char *type, void *devdata,
> -					      const struct thermal_cooling_device_ops *ops)
> -{
> -	struct thermal_cooling_device **ptr, *tcd;
> -
> -	ptr = devres_alloc(thermal_cooling_device_release, sizeof(*ptr),
> -			   GFP_KERNEL);
> -	if (!ptr)
> -		return ERR_PTR(-ENOMEM);
> -
> -	tcd = thermal_fwnode_cooling_device_register(fwnode, fwn_index, type, devdata, ops);
> -	if (IS_ERR(tcd)) {
> -		devres_free(ptr);
> -		return tcd;
> -	}
> -
> -	*ptr = tcd;
> -	devres_add(dev, ptr);
> -
> -	return tcd;
> -}
> -
> -/**
> - * devm_thermal_fwnode_cooling_device_register() - register a thermal cooling device
> - * @dev:	a valid struct device pointer of a sensor device.
> - * @fwn_index:	a cooling device index in the cooling controller
> - * @type:	the thermal cooling device type.
> - * @devdata:	device private data.
> - * @ops:	standard thermal cooling devices callbacks.
> - *
> - * This function will register a cooling device with a firmware node reference.
> - * This interface function adds a new thermal cooling device (fan/processor/...)
> - * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
> - * to all the thermal zone devices registered at the same time.
> - *
> - * Return: a pointer to the created struct thermal_cooling_device or an
> - * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
> - */
> -struct thermal_cooling_device *
> -devm_thermal_fwnode_cooling_device_register(struct device *dev, int fwn_index,
> -					    const char *type, void *devdata,
> -					    const struct thermal_cooling_device_ops *ops)
> -{
> -	return __devm_thermal_fwnode_cooling_device_register(dev, dev_fwnode(dev), fwn_index,
> -							     type, devdata, ops);
> -}
> -EXPORT_SYMBOL_GPL(devm_thermal_fwnode_cooling_device_register);
> -
> -

