Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634709;
	b=Vv4oYRvxGper9o73lNRHMp0QArPmPX5F0yws5sUofbyPgRIMsSZbZ7kT4USBkkZ87p/n
	 wprSnPQTTzr9NlKga26l5GjV5Jwa388LgD9ksJCqR9u9PtHcHvAl83z310NNfOn1mbKNT
	 CEKJfKmQ37v9DzNtIRuJZ3rqFIcWlMCZjSRhyJndiLIgqTncvE2/8Ifn+qqoFG7fQNWl+
	 nvrifZv+OvaaSYwTjb18GVtkTNesmR6aAeLC0xo6j7jORT4xelMhnPIra1zYJcgImhblT
	 KMHsLK0jNBPeODKLByLmzQ88x4TrlXhUxqzmHr2nl5MQU0OaLj73sKFxDZad13WhMHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
	b=2t08nh4CE9FEO0C7nWtLSOWm6/pDJxV/HVjSfH/Yljw4b8deTuVPf5bTqKkaHGRQnliu
	 2FUsZkL0jLqrhXVwHXGKn7YVyn0Ch1OoG78nehJeZRQckGNtt1kW9QCbuWWPnMWH1N63z
	 GmUBUAh4chRnL3skB2OEoHtlFyVYccFqYxTlufVtV0ejQ3z+uxSweJKD3XjBHy152V55H
	 /4dHVCpz3CF1WXO2Vl+5jPglqnIlYf9XHwJZmV+DXffOrpQQSsYF07gKTg7WaQ6+Gouvf
	 UzCB72OEm6Sr+U5c8kJ+iV2KXiWBtCo6XhM1B03x6ioII8npPbWRZZsr3X1N1W8W5iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B0606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k59h3655902
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=; b=d9iAmS+eR6zdyshL
	qiUpARpHzTmcMTXn+akiXsk+IVtj1BjulYr8UeR2o/drHc0e9CGm+tUIdeSWgSv/
	Bvfwi1qhYX6x7+nUuFIOPtAJYgwEd0Pm3iJeHGCui5F56+IGsswbpDVZpWaHyv65
	G1bsSHquG9y5EAa6FOJ3BfhWUWRahX/HbCqWIkq9+GCVOgMeFuztv9FW2wTVG6+N
	btmh0dfpBVFxA7ri9mgQBLADO6ayCjVRpraGW2r4pKin5vyMb+J2wmxO61FVYbBa
	/ok0WUBgoOfsSucZdMg0LnTVeUnTySdI1rYiEMBjU7wn7XruTyRPuBCClhGyCYEA
	EIqGQg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxtqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:11:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3bf3so460624085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:11:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634706; cv=none;
        d=google.com; s=arc-20260327;
        b=VOlbb6zRv/z9sQBX3HqYpIN6qXjmNoi2cHOfMzmCiFcB1QtZxlObizvMIYb6YnoPQF
         iroXoRG1AKAJxBYLqburcUfJurOa6IfUMJX677G6SPkzSto/EoCJYZBXMy43fXhIdRuN
         lIvtv1JV5/le7GrXunYhgt6csFsl3tvZT3gAi//O6hr/Ax6INTmsztarc8+gVqWowOVN
         0mKNZPYZ/swWDXsJgkMK8eXqJmWlmNl39AJGfEt2DUWjm2QEImdq6Iz3lIaG45WGbqPa
         YW97vgWZor8Le8ZDOWndWAkIYRhciIiUY7QbjRaAlbk4iZAMLOZA7pghoZgBEWg59HQt
         b+uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        fh=/4reCbxsQ4JjwKEUg/Uol1K/PV4Zj6wDuEEleihDIM4=;
        b=HDaPZPGFXguPfN4GNIm5LISAKPNUXt0FJ9W7FPbbu6s/vkZD2f5Z0MpCY1VLxwYYiC
         LkFU2DaI4tjk5eHPqa7NBoG2C1qqR4cPTV6oU0Ih++37QPJ9LFwrQmt+4co4Dlu2ShzT
         GbsNJVVsiDsdbdoA6QqUdcSgHzSOorhioGTKjpAD8XktpZPlLIfQzY1jGv2sD1rzGOY6
         Q9pBnCN2m41qKcgLLoj7AcQSD5cUyzR0L+XsBz0UcAOzFxBG8FBwox8giwfjjfSgSUPZ
         lqJADs1s6JodGpfcRi4Jlh8OkaHZ5K81qK/tGPezFqlYsOY5gyMC9tro3gt8a2/6e1Z6
         O4fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634706; x=1797239506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=kjsNxE62P7Z4DspIrrYiEzC7Q5btUajmRqSnjYlMzGnESLoSJk7NkyuarUtaiVIQ+g
         AR4UqFmxlHsHMx00hPkqw+Nng+GlX4/lHFT/6dJ4zl6aeNAMZ+TSmirciefzIqHZQzpO
         R4mLgqwVK0Ahino4+UvY2LnBnQh3GjJ1CdSI/Q6D+XfOvTxr8pE/bacZkpZygR/zg9y/
         BTDkve1mw2RvsGE9FStp22iaJBhqBcsR6+8mKl1+SxR9X6bTGC6TaK3/zaeB7uKKK/EL
         l/HljT2GJdcnhXOywiES74ilrgLimFTYT1t9kXBlQm1zybs6hACqHRRuYPu7+agkmkmC
         U/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634706; x=1797239506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=RGKK39kii+UYcShAsKWiTtwq6Ycyh3D2r2f1JsMqMwTGO556fcq0SkI9kK6OGsxgGe
         MbxYDshGm4F4pmSFTLCWbFUNhknyXLXQxeGrjOH1l8mKeucVPbDMo9w6mwdOZpIRX4DN
         E78Bc9yvF+Wtnzly58RZ0IiILxg/hc3HMADRCTDG1uBIdBNDQoQqkCqNkvxfarOSty1+
         84TT7vDVHGzOa7WNBFL/oZG9+mxR5S0+BcmfjcN3riF5vigG6Z5RjjthsP89pQhl73Pj
         bydv8nRsqXt1VwR7OrlrorvPyrz9gWpHbYwH5r2jeP/FuQbcY2vVJ5XVl+64xWMso51Z
         3Vag==
X-Forwarded-Encrypted: i=1; AL+hErH/G4aHyNIPPR+KzbEYhjZ9syepDIatQk64OQypcBKOx4S12DBqgOB//UkvUed2DFj9sU3wpv8WbUzflaM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W/WFkTTz7MaQiZCv5Z6eAYJBBAJSsvYip17q6dF140l8YY9ES
	+0UIRc6CrgVDO0CfeBz/7nrMzSQUvqrQbqE8WEfs4Dhw+RctfFFlqLuTMwVA6oDGHK5C0CY8SHF
	lUbYVWtB9KIbkRSdwFhwRTunm2UCQ+J7t+r90Bgnrm9sxRkKUT61RcPSCSA5n79jOkn9imWcVV0
	LIYHoucafqP5p60aN7IV/eT2HF13D83oQN8orLZgcFAZkwiQnTtw==
X-Gm-Gg: AZFdTZd2gAf8QejwlkneiFr+OPs1Kvf76GJZh4BFeKOFVjZMvNDpIMflrdjNpsjY2Ce
	TmNOH/tvDOf9+F3yYZz/+5QmajgfdEGOJmg+SBmpFzUT0UyDdv9AOTV/IxvyQK9zx+jym/o0t4a
	QnA5Ku+f+G9PLdFbOKrs/NqPv28Md6mZaZJE7pYtU3+XaURvvYrgv54Lr5iBgPyM6Z1azd9u+OX
	qfPqi6m3u6N6XUH2CHXHnxX06BVHhmBGH34f4Oqa/7jvPiFzm0NccVAR6VL7yu1RBOi3BHiNNCt
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id af79cd13be357-94a82692c4bmr1269812685a.8.1796634706092;
        Mon, 07 Dec 2026 01:11:46 -0800 (PST)
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id
 af79cd13be357-94a82692c4bmr1269810385a.8.1796634705509; Mon, 07 Dec 2026
 01:11:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207002900.2387449-1-sashal@kernel.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:11:33 +0100
X-Gm-Features: Aa3M54rLpBNp4I3vXTn_iR8dHvEV86XEua87dnCjaUJKqmJ4fuMZBPRxzihwFHs
Message-ID: <CAFEp6-1RnWyY_n-x2a+hwA4AByuGYthe0CGQCauYy7GjQZjZfw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1JJUcyYnRballF1Jg0wSw72lnekphau5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX8jHqZkQaYjfY
 FUedQfkOICvuSzNJeLpbbpMjFOWEOeZQCl7Ic/HtzEnhuHHmRNy8owpw8SNno4BnxDb2vHm0C2y
 r3Pd7uVxIPtp6pTUzR4Ee8Inrg3QwCQ=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b167852 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8
 a=qVRDvj91IXBe5As40DAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX3E5LYb80XrMt
 S8F921Huc4Nr5BhTxhcZw72HfTFKSJRZUTOjSyD8gErk/vpi4uc/Wrwemts54fX7i877+YxFJV0
 uRLRgzfbZ6e7MaItRfKZBzQIb9Mrj62yCnrE6N0g+vDfABsTOeURhFAf4QscVBmAaWYHpcbb2lP
 YJd/4QAlfdOSFMF7EAxPJRNzr/xtA3qMchZd+c86f2ATk199hWrRcmOMYOzHSkvPxQACdEzd3Xe
 66rQyP/FEwLQ6KV06XQMoTC2cb8lAAP5DjzYBHRzAFVRkLXWTlZin4Da+2KKGTkrY0vRgkRhnqI
 nmbrNaecR9/2SF3g805dT16Nl5s3LcFE4QvMr7gw58jYuBsyk7Wi03ycIh7Uv/EY3lXM/HAtNOS
 FaD0yxsgccH9bUpofwLw9fXCFIMu9MyHLU6vwJh2MovGgX+Qp2VyMt0QqSfVx90j5afhBdbBlNJ
 WkOfQb7KKTcMWNCEDXA==
X-Proofpoint-ORIG-GUID: 1JJUcyYnRballF1Jg0wSw72lnekphau5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 1:29=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
>
>   ld.lld: error: undefined symbol: clk_set_rate_range
>
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
>
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the =
highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp=
@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=3Dy. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
>
>  drivers/media/platform/qcom/camss/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>         depends on V4L_PLATFORM_DRIVERS
>         depends on VIDEO_DEV
>         depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +       depends on COMMON_CLK
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
>
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
> --
> 2.53.0
>
