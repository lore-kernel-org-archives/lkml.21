Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708315;
	b=SYIKBzrl9KOaRwyn4QEqlXuDax7MIy3iyBfqiLQUcUIq6x+Dujq99cn05kZzQNbgptQj
	 M1XykyF1xjT7RgBkhDi82+NspJwipcfJSWaKd0h5ii/Ldo17CV6Jybl1F8NouxqTWaS6S
	 zqZeqYyV3agUXyoPLFKtsdOM1WPvZ7B+BGdMIZJh6j3tV4MfrgQQterRcJyB7B6VAwKml
	 N1dd6xW+hN5aCGw1kRiLdn7tzG5HyFv+XepoS7c5omDdkpLsWt8JkWNRQ/h2riJ+Qlxuo
	 jp6ugzBHOBnh6WLFjEfgu6QxeAVHs9iORHlL9Xf5T0Iub1nmWC9+iO9y6gbfjxsj34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
	b=zbQR7gKvUSKmeuykv8URQb5JDee5/HBXkEGGEpf8BgqR5NJhvjTV1nUv3R+mYcbudJsR
	 RCfIAaBwTVq7nN/T/J5v50aSJEWQvPqlm8tyOcezOxcYp51cbe4nt1KLd8jlpy+FqX0oe
	 XkQqj+zpccUqjktr8KyLVd6cJF/L29M+2O+jIj2CnOLnZ7HlLoGiYKlMqiqVQ77zUmTUE
	 NeZOnf4NDDJL6wJQJqMC9g9pJ45U6VasKbchtdrVqvkp4ok3aveQ0HmcgTYbyfYPqaXF0
	 PySSsf4d8EDf7VUpJGr8YWdeWumcu+/tJqiLGFEpr1wH4DoODddvR+WuTT+FSzDcc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EB0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSSWdCxp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXtx7FGh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNIl1299621
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 05:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=; b=NSSWdCxpUvgKqqb4
	nySwbJtL685lKU//pbhGTOn+6epg2OtNwqdEz294ZBrmeb4206PIAOkz4bGf1Yp9
	/2/VKop57RwxoWtLPMluwooYT8cGKVcB35eiev9LJLkSZi53DOyweeqnocUbYVxc
	QDcf2pXUrqCjkfLDP2wotilx3+Qsfy4HX0QO4neBImW6EuhOZATWjHKrz9ts3Pd1
	zq24Po5GD04OXiY+x/wBLtdRg6J7buhyy7eH5oVHvFylp8PauAcO3wODZrvpfQrJ
	24CWmHp2Pc+Pd59FlPWLFBa/iqg4/AQjznnVxAvpiDgIn1F6DB1TREI52oUJuXKB
	Y894lw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewc8hc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:38:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1e7e3d078so30998385ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708314; x=1797313114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=eXtx7FGhe6utmNmGhit1y1d1uAY+5ipnSG+IgzTrGZplovAY4hFmXnx62dHruPUczg
         Lg6kFJvJrKXnUSZxyX+coRWwKmRAr//k7rJ9bEs8HcaHKDi8pDOLuMnuVH/VCfW+jAYT
         qJ2zdX2NPseLGo71/T4N2FO4c8r0SqDL0hI/wMINIJIMuGXOk+lXJKhruBhv9iUCifr+
         NZqvSFcJML9Hmdi4JcxprLZDVE2B1cVHAB8ArhwxWzareIRO5YVpRhuHT17Ow/fY+Ymo
         LP7Mx4C4FV103DUOP/VO5VsQ/tRxIwAHt1Rr/CkliAKQJm83UZad4lRJWUfX5U1veGxA
         /bkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708314; x=1797313114;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O2uUJWDNGAgcVsOxB7iGQGyHhIVmKqibz2r3ZcXtGHk=;
        b=fkfqwQ5OZhw+pNj/03qMNMtibWTzR3ERBX58HOdUwsQcs405O2iX0AAm5TsA3bWZOE
         79Oyhs8cxruEevopYqma7TR9F7gEYFUb6/VkYmauRXTgEBCaEjeG+wI3DsqA3J8T3rF3
         A5Hk3Ek4Oq/u9OLXtRR61Pu3b1B/phvCVam6Vm4+fCGiCI5GX45CO6YB7UWARAW740MQ
         kODKRdAKbL+6v06lXImzMp0DbWpxVqmCNAn+CoDhfRNSJCCwfHhTm4cmoeJJaxI3UhCS
         sPyaUFiAVCjT56hK61KtXwhcytmS4lDwig0akqW53sCCguQWaoiyXJ8dufY3DOT/aK+m
         CU9Q==
X-Forwarded-Encrypted: i=1; AL+hErGuqeSU1nNfEL98teirdFlu1AEjL0zPenVik8M2tckxPTI9BZQeR9DPQig8Yzvhjr/sL/jMiKQCKPvDXw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9TxMeW7kzVvl8H0dFIMsGl8ZM39JO/a8RUqDt0G6J5v+uH0Gx
	QiA2PkoQleX2hgbEylS99KV4Xke/5vgl27C52qI3gwchyJOIs7Nb4mzqe4MX071zMR1M7uxnXBN
	HOvXTnIEslDJ2t1Csw3FYYBsl7RNZobjvEvjPXqXvuQR5R872wpMGnbGTKzuqmeadPTkHzm1QV5
	Tkig==
X-Gm-Gg: AZFdTZcvOGUT1otmX3e82iC+EoOsvko+D7he9muPN+nC5zv+vwcCD97y2eaN79FodcL
	r3MzvZoVFrPMlYlFRIUpvdxsccP7n6ln75NgiE4bfrvbTu3smTp2ptthvxg2bea4F6jMsjd2Jfv
	cS+cjP709VkEd0PMyV8PADkr3e1ENS7W9V4Mqwlj4D7fi/EZQ1J1ESVzviuyC3xk0yT/TsCIlxu
	ufMEnez36zdWC7aobIBsoeGufX0BR9SEU/AKY1HXuPvzoLsAcVdCq1t27j0V4A2QjwPOGR7jGPD
	LGjzgqijwBK7O57tmEw7a7uIL1gCZy3QZk77O23cwwYB+UH0NfH0eg4z4Mbt79/ZMTMFkNZZGgb
	rARF2pwenL+dky701Tklk/i11Ouh/bJQMOC1i5q6G1lw8EB1RtGJAaEdMVthO/SXLDjnst/SqvC
	IFI7uJAnw4xevIt9IBwrpdQnYCs0vmHa6gMjQLGDmN7kA=
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488519a91.17.1796708314001;
        Mon, 07 Dec 2026 21:38:34 -0800 (PST)
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr12488503a91.17.1796708313549;
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm6390474a12.23.2026.12.07.21.38.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:38:33 -0800 (PST)
Message-ID: <de57976b-0c02-42d9-8c38-54f20d1f2ef1@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:38:26 +0800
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
Subject: Re: [PATCH 3/3] wifi: ath11k: add KUnit tests for crash recovery and
 TX status allocation
To: Yunseong Kim <yunseong.kim@est.tech>, Jeff Johnson <jjohnson@kernel.org>,
        Muhammad Usama Anjum <usama.anjum@arm.com>,
        Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Shashidhar Lakkavalli <slakkavalli@datto.com>,
        Kalle Valo <kvalo@kernel.org>
Cc: Jeroen Trappers <jeroen.trappers@gmail.com>,
        mike Seo <mikeseohyungjin@gmail.com>, 1152007@bugs.debian.org,
        stable@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
        John Crispin <john@phrozen.org>,
        Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261102-ath11k-oom-v1-0-f3c391bd63f3@est.tech>
 <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261102-ath11k-oom-v1-3-f3c391bd63f3@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX1TI/O9LnWsUg
 0L6SbW6gCOezXPSpMjy5H0S4uRzayihRp4+oAsl6RiIJ32fA0CChaRye6ZlIdWcZWYj3SBvNfF8
 7Pm+3/VQrzWn4Mw/B761LbsTuhaBe3XjS85XOcO+22x67A/0wyd7JV34OVpceEC3LIrfqKpbp0i
 oyjlkSC+IocBDjXr858kSSa/GGMVUPuYWLUXpRjFyphQ/2K78mR1QW7IfCejnCkK6hCf8D2yC/v
 Kto3zsL8NfFqiVA256YpVxydEOH5F9Ajno5h8g0vpWQHDYh7o81R42CmIhgLs9SvCmBCEL3C1D5
 hTsfdRg3Tjxqvls3iEvkXX8Y4JT19kdaAv7afqJAEUi4ZukZfaOuYrzyhn+POH7itKLw38W/xyx
 0ITg07TGAcEEpHOJJYE+f5qi30YNEqHbVa+G+vseU/PIc5o8tmZI/GKzfgXZLkqd3xFjh+4HlEk
 8SpGjzuAXF3HWLLzV7Q==
X-Proofpoint-ORIG-GUID: y8amf2BUpoz1p3PqW5UidmJlJnvWIePg
X-Proofpoint-GUID: y8amf2BUpoz1p3PqW5UidmJlJnvWIePg
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b1797da cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=ujTAPUWZACl3Cdm2ZhMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX588La4V6ZRyz
 N4IxkUvB+NaKICCJk5VsfNRLXoXQMr83EFCUfNa2Qja8H8TF/dovRRl7K8xNB32BsfWPSV5RVg/
 D49ovApE1ZEicE8lZJVlfTTm2dYZ51k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022



On 11/2/2026 7:59 PM, Yunseong Kim wrote:
> Add hardware-independent KUnit tests covering the ath11k recovery flow,
> TX status buffer allocation, error handling, and subsequent traffic
> rejection.
> 
> The test suite exercises production driver code without hardware emulation
> by stubbing firmware exchange and injecting deterministic allocation
> failures. It verifies:
> - ath11k_test_recovery_success: normal recovery flow through
>   ath11k_core_reconfigure_on_crash().
> - ath11k_test_recovery_tx_status_alloc_fail: deterministic failure
>   injection in ath11k_dp_alloc(), verifying that recovery returns -ENOMEM,
>   sets ATH11K_FLAG_CRASH_FLUSH, and leaves HAL SRNG memory allocated.
> - ath11k_test_recovery_subsequent_send_prevented: verifies that after a
>   recovery failure, subsequent attempts to transmit via ath11k_ce_send()
>   are rejected with -ESHUTDOWN without accessing hardware rings.
> - ath11k_test_recovery_resource_cleanup_and_teardown: verifies that
>   resources (IDR, tx_status) are cleanly unwound and full driver teardown
>   succeeds without double-free.
> - ath11k_test_dp_tx_status_kvmalloc: validates kvmalloc allocation and
>   kvfree teardown lifecycle.

Hmm, not really sure whether we should introduce KUnit test into ath11k. Even it makes
sense, we should not include this new feature in this BUGFIX series.
