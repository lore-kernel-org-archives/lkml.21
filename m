Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518705;
	b=nJZgL/so6W81l+X2fg/PvUNdtwsk0X3Xmh0F9f0hFm2T97m2N61EnWlOFxpwfjvmeC9q
	 EBZiyI4GqF2jDgcjzjy5gn+WOgEW8/gFL2ynIFY8MEEzzYoqxV2OKas/aZfTlEn/wPtju
	 QN3jaBV21D/fSDBGtCSRfA3H4USOr73pQSuvrpEX65OaWy87TckBBF0CZDLvvt/UBnkrU
	 DdEgvACn18t3aJO82adXq01RmzAu0bIyB5X63D8CxmQK7jL0FZAg0cDUA9p1ds990sGfa
	 VZ6MOsKaNeiW/XfXrfzDJtM/8qjjURNZhDNzXkYS8CUaKVdkFldTGrYuZCUxE4mDlxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=agjwdld/R6qr1OssGoBDqH1DNpa8B+S4JqxLLWoA2JY=;
	b=KBjRnlDdAg0M4dRI+N1gufMh9lU6otzzXDfoD8YJZvmF6UaD1h1/cGTXf/k96cFo5oG3
	 OOopBQZg5BOcqHOJE012Nfd5N2/RGc8e+PaJauE/zjw4PP090gN56DhIuJ9FaXvfMAP9y
	 H4P9s7jC8+djBTghVkY58ubbBGG18csCvfFxLoxEgFRFlJxMccFkMgragVfXHqeT0IQF6
	 +9+MjQUL4+fX7UnAMwA8DiKjW2f5cCt6u+ogMhfd3GfVZ97nXGXGXr6D/GA/p82h0oydp
	 u5dwYkEwnbL6QXyuqq08YZjTN4kuiBEfV1p+kYYKJ2ebwA3aitXmptS2wXS1I6simuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWOCyTty;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdOyX852;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D28606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D28606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XWOCyTty;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdOyX852
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbRL110315
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	agjwdld/R6qr1OssGoBDqH1DNpa8B+S4JqxLLWoA2JY=; b=XWOCyTtyAAZGXQ9H
	SIVv7l5Z8OpPaeM/12p0qrmUuBEvbz3lDWKWku+z3n5CElzHm5UfAJ0KTK9tzsSq
	v0noxffEv2fkVxmnQoV7kZXxMv1d+EvM4w5dDwVvGT10hIBzrsRut0ouNsWQQQyC
	l5GG4sXqXyN/JRv+fKtZNnbFhB3OyvyMIqM/jzYdAtp2qlryKz7hSy/8aps0o0jH
	hg5zOa81DLqKhfAczQxovN/bUOf5A3ugaySPiFElB0/KNNvs78oO5xs6OH3dobQe
	UrUPfPySYeV2/RQtGV1Ul5ZjGvufHzVcALBmbYljCTbtbTIH3HsEPkFuX2o7jVyl
	LPMHGA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0wba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:45:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso8264645ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518703; x=1798123503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agjwdld/R6qr1OssGoBDqH1DNpa8B+S4JqxLLWoA2JY=;
        b=AdOyX852SCh8SMDcx/ug+cC/R15/HYPxj+5pXMd6dPN8+5iQml7BLSY+HOqk4C/goi
         tWx3baq2lKhmSuXEb7rH++FzFuzhdIlTcehBeCE2ACCt3NGUOrX0wKKRxKxkBO04ycT0
         fQWHklRxIgYtWix0Oj7O6zgtoeq5ylnsDRw6mrnKfNIr3N1LROB+AO/cX0ee24Ii8G+q
         ZWdfaBZ1fEVRfxbMGYUL8hmr9q3lyUNFmyZszFpbqt1c+b+CuXExj1LTqY+iUaSzfWBe
         3nHCeIdIIoYdG3LIUeGC0i17FVUmHsaU5n21rLhDQxgV8Vjw/fd4myJHY7kYo8ePV8/l
         MY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518703; x=1798123503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=agjwdld/R6qr1OssGoBDqH1DNpa8B+S4JqxLLWoA2JY=;
        b=Ml70kp/O08QxspQEYvbTtrBCWXa2AiS5mNDFd4+1txf1r9FeXCIZE2i0i9fOEBJk4Y
         AIzVjPUT/XoZ4S/pYu6IoZkKTTbx/hOP/C+zaStPjBKMkvwt84Mtet+e6yUYGsdjF/mv
         p4ht6e4haYTZDG0yH9gj1uWQHCxPTO9D8rBiN5jOV8G0ROTpg2rRhdmJnFg2UTidah0v
         Tf0xQBf7xXuzSXXtGh5GIhxfNUKsAh39YrlhC45GONHE8YtFja2ZRP0FuXKnF0STteyF
         evnIwWw6X+o480CliskOPSZM6prEUKdq/Cxd+D201s4nG2j/SQ88deDZoODjrEka904C
         N6ww==
X-Forwarded-Encrypted: i=1; AL+hErE9wfZYBd5oqEOHh0bFQQPobia0dF6/4R8984fSw/uw7fkjpDaFDwZ5qOCjJeVUcqaUIKshGuP3wrYYmm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlf157IHmRGDR+++e2cKPvhOu2rBCYzlpYlXe1LOE9C8MSQySt
	4vfPw3CSpZ9aYsOQTIxt/sJhyxmPG2eGhSJdNU9G10pe+yV9F2unFu4vkXglV/kvMOWA5/67+T+
	liyW6A/RFvV9VZXkqRXJ7vbrpi9tCZwOng3LzKSkaDi0rBQPflGXDGtbSLaDuK1dx9RA=
X-Gm-Gg: AZFdTZeIfeS4JEtLW+sLT22pRjOo6i9AYFgp6V0ICMfXTtsR4JOLOJj5y7JUAiBkCe7
	n2pbMp+uquklP1bWuAxip0cGmjgFjrL4/Mn0rCBUZCswe4eqb67cyUpvLHAvMAGxpdSqZ8SZoIV
	Mg95D4ImTGOQDhond5vaxFPYVZdX7/eHhY8q1cBbTpyj3Os6hP+c3YauVauyPWN54RXeIdTAnuo
	QXwtzY98ZFgZs47OBOtvqHWuQTDQX566I+Zuw2SubPY5cbzSBX85pGdtaPi4YRBOKUbKER3wcTz
	eCHGDJMholvtwwoagO2uBUTE+oChcTxNj6o7w0zRwY+C+bFSjDpMIjgNk2/IVGMK2/pbWSXHAhn
	n8yFMZSiy7Euv1nvj5aLiCWdQFDRWmz7JrzDMhuegWyiLVxePQUnk+bsPaTRQqiCLJxfz7uVokG
	nI15iFNBsogr0=
X-Received: by 2002:a17:903:1a2b:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f548a01d43mr17086055ad.13.1797518702492;
        Thu, 17 Dec 2026 06:45:02 -0800 (PST)
X-Received: by 2002:a17:903:1a2b:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f548a01d43mr17085735ad.13.1797518701903;
        Thu, 17 Dec 2026 06:45:01 -0800 (PST)
Received: from [10.239.132.66] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm76182615ad.52.2026.12.17.06.44.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:45:01 -0800 (PST)
Message-ID: <82f50c82-2be2-49bb-a448-c22c6387e2dd@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:44:56 +0800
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
Subject: Re: [PATCH v11 0/5] Add Qualcomm extended CTI support
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
Content-Language: en-US
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: e1Hd7lALv_vWPW0rlm5LlAWInWgk0VRH
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23f56f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=ZywOREiRFUGGO-y_rKIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: e1Hd7lALv_vWPW0rlm5LlAWInWgk0VRH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX8LxV1KaqWoIl
 ANSmBbTaO1yLkUaFEsBQPDLCcbgcjyKX9y18MVFAhM5y/4TqhsbySXychp3JRgvYIxDa5pfndz6
 dn0bIewfhpyyrhUO5t+5W0HZQ+K95XTxN4jd8ynt7XRgAUcFANa8sL3HlLY7Q722DrbVjPJwIIA
 kIIFiu/FzBGc7/jwm24r6NkkZeFhiIw0PdKjf0yYKpZntF61csgv7dO01bXXw0c2vRwIht1bYxn
 874NnmlKyB6qBzL3WPrkIQHXignuatSMjERE3JVIWoeyc2CvMYFpL0+Y45y/cpz2L5tamKQCOrl
 MR6KsuxkMpp5Nnsz6D4ALOTlXuF3npuhE38PjLpzgQZPn8K+JpKOYtU5woLLdqZh3t7KWN1fkCA
 7dVw8jPNJT7XWXpURkOkoUDF4d4iTlwf62+BoOYLKJZuM5HWt78dk5P35ejwJcMreqLmZ885MeH
 85lnsxzNCV3mJWklvXg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX4xdNpJ++cek7
 eJAE2CPER6gGE436aXMkRHuzn07xsi4tUfX5XYvAPzeIuiBT057MXxqvdDJgrMHdJg7fXp9WqWB
 h3DPjQc7ap9Ilpk+hI4PYVIrlbqjeKo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058


On 12/17/2026 10:37 PM, Jinlong Mao wrote:
> From: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
>
> The Qualcomm extended CTI is a heavily parameterized version of ARM’s
> CSCTI. It allows a debugger to send to trigger events to a processor or to
> send a trigger event to one or more processors when a trigger event occurs
> on another processor on the same SoC, or even between SoCs.
>
> Qualcomm extended CTI supports up to 128 triggers. And some of the register
> offsets are changed.
>
> The commands to configure CTI triggers are the same as ARM's CTI.
>
> Changes in v10:
> 1. rebase on top of linux-next-20260609.
> 2. patch 1: Add a bounds check in cti_allocate_trig_con() to guard
>     against in_sigs / out_sigs exceeding nr_trig_max; carry forward
>     Reviewed-by tag from v8/v9.
> 3. patch 2: Move __reg_addr(), cti_read/write_single_reg() helpers into
>     coresight-cti.h as static inlines; add cti_read/write_single_reg_index()
>     variants.
> 4. patch 3: Replace the direct CLAIMSET clear-to-zero with thin wrapper
>     helpers (cti_claim_device, cti_disclaim_device_unlocked,
>     cti_clear_self_claim_tag) that early-return when is_qcom_cti is set,
>     bypassing claim operations entirely for Qualcomm CTIs. Fold qcom-cti.h
>     into coresight-cti.h
> 5. patch 4: Add Reviewed-by tag.
> 6. patch 5: New patch. Document the banked trigger status and integration
>     test registers added in patch 4 (triginstatus[1-3], trigoutstatus[1-3],
>     ittrigin[1-3], ittrigout[1-3], ittrigoutack[1-3], ittriginack[1-3]).
>     Also document the previously undocumented base integration test
>     registers (itctrl, itchin, itchinack, ittrigin, ittriginack, itchout,
>     itchoutack, ittrigout, ittrigoutack) introduced in kernel 5.7.
>
> Change in v10:
Sorry, this is changes in V11.
> 1. Add QCOM_CTIINOUTEN_MAX to avoid creating a lot of unneeded/unused registers for ARM
> standard CTI.
> 2. Update kernel version in sysfs-bus-coresight-devices-cti
>
> Link to V10 - https://lore.kernel.org/all/20260615-extended_cti-v10-0-1c1694b6d8ed@oss.qualcomm.com/
>
> Changes in v9:
> 1. rebase on top of linux-next-20260518.
> 2. patch 2: Replace the "encode index into offset high bits" scheme with a cleaner
>     __reg_addr(drvdata, off, index) helper; update cti_read/write_single_reg() to
>     take separate off and index arguments; add u32 index field to cs_off_attribute
>     (moved to coresight-priv.h); drop CTI_REG_SET/GET/CLR_NR macros and
>     <linux/bitfield.h>; update commit subject accordingly.
> 3. patch 4: Add three index-aware sysfs macros (coresight_cti_reg_index,
>     _rw_index, _wo_index); replace string-matching visibility logic with
>     cs_off_attribute.index field check;
> Link to v8 - https://lore.kernel.org/all/20260426-extended-cti-v8-0-23b900a4902f@oss.qualcomm.com/
>
> Changes in v8:
> 1. Rebased on top of linux-next-20260424.
> 2. patch 1: Use devm_bitmap_zalloc() with nr_trig_max instead of per-connection
>     signal counts; add bitmap_zalloc() for filter trigger group.
> 3. patch 2: Add #include <linux/bitfield.h>; move CTIINOUTEN_MAX expansion
>     to patch3.
> 4. patch 3: wrap CLAIMSET clear with CS_UNLOCK/CS_LOCK; move CTIINOUTEN_MAX
>     to 128 here with comment; fix macro alignment in qcom-cti.h.
> 5. patch 4: Make qcom_suffix_registers[] static.
> Link to v7 - https://lore.kernel.org/all/20260325-extended_cti-v7-0-bb406005089f@oss.qualcomm.com/
>
> Changes in v7:
> 1. Split the extended CTI support into smaller, logically independent
>     patches to improve reviewability.
> 2. Removed the dual offset-array based register access used in v6 for
>     standard and Qualcomm CTIs. Register addressing is now unified through
>     a single code path by encoding the register index together with the base
>     offset and applying variant-specific translation at the final MMIO
>     access point.
> 3. Removed ext_reg_sel, extend the CTI sysfs interface to expose banked
>     register instances on Qualcomm CTIs only. Numbered sysfs nodes are
>     hidden on standard ARM CTIs, and on Qualcomm CTIs their visibility is
>     derived from nr_trig_max (32 triggers per bank), ensuring that only
>     registers backed by hardware are exposed.
> Link to v6 - https://lore.kernel.org/all/20251202-extended_cti-v6-0-ab68bb15c4f5@oss.qualcomm.com/
>
> Changes in v6:
> 1. Rename regs_idx to ext_reg_sel and add information in documentation
>     file.
> 2. Reset CLAIMSET to zero for qcom-cti during probe.
> 3. Retrieve idx value under spinlock.
> 4. Use yearless copyright for qcom-cti.h.
> Link to v5 - https://lore.kernel.org/all/20251020-extended_cti-v5-0-6f193da2d467@oss.qualcomm.com/
>
> Changes in v5:
> 1. Move common part in qcom-cti.h to coresight-cti.h.
> 2. Convert trigger usage fields to dynamic bitmaps and arrays.
> 3. Fix holes in struct cti_config to save some space.
> 4. Revert the previous changes related to the claim tag in
>     cti_enable/disable_hw.
> Link to v4 - https://lore.kernel.org/linux-arm-msm/20250902-extended_cti-v4-1-7677de04b416@oss.qualcomm.com/
>
> Changes in v4:
> 1. Read the DEVARCH registers to identify Qualcomm CTI.
> 2. Add a reg_idx node, and refactor the coresight_cti_reg_show() and
> coresight_cti_reg_store() functions accordingly.
> 3. The register offsets specific to Qualcomm CTI are moved to qcom_cti.h.
> Link to v3 - https://lore.kernel.org/linux-arm-msm/20250722081405.2947294-1-quic_jinlmao@quicinc.com/
>
> Changes in v3:
> 1. Rename is_extended_cti() to of_is_extended_cti().
> 2. Add the missing 'i' when write the CTI trigger registers.
> 3. Convert the multi-line output in sysfs to single line.
> 4. Initialize offset arrays using designated initializer.
> Link to V2 - https://lore.kernel.org/all/20250429071841.1158315-3-quic_jinlmao@quicinc.com/
>
> Changes in V2:
> 1. Add enum for compatible items.
> 2. Move offset arrays to coresight-cti-core
>
> Yingchao Deng (5):
>    coresight: cti: Convert trigger usage
>    coresight: cti: use __reg_addr() helper for register access
>    coresight: cti: add Qualcomm extended CTI identification and quirks
>    coresight: cti: expose banked sysfs registers for Qualcomm extended
>      CTI
>    coresight: cti: document banked and missing base CTI sysfs registers
>
>   .../testing/sysfs-bus-coresight-devices-cti   |  90 ++++++++++
>   .../hwtracing/coresight/coresight-cti-core.c  | 168 +++++++++++++-----
>   .../coresight/coresight-cti-platform.c        |  26 ++-
>   .../hwtracing/coresight/coresight-cti-sysfs.c |  89 ++++++++--
>   drivers/hwtracing/coresight/coresight-cti.h   | 127 +++++++++++--
>   drivers/hwtracing/coresight/coresight-priv.h  |   4 +-
>   6 files changed, 422 insertions(+), 82 deletions(-)
>
