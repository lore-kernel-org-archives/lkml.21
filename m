Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365349;
	b=W5kWUjpiYdpCDhjbsYSpbyYgL7xUEpg8XMI8ECF5GnB7h2ZDYh5kL9sct6rTy53jp6/k
	 WT4YzCWMMElOD11u8TvHkk+KNEf7+bO+eIYBt9hqYsnCgAWqrMUyrLcDVJ+n4EFjlOK9n
	 14cZUkkfJmgAs05PmNdIFXZvhXEXWj8bvyWde2Gg4686JBvJfd/APJGOLoEjZL64dE36/
	 /zI1MC6nW2dZ4Qwr0VcEZ2TqMMAfQ00ogO133L9rYCQ1mZRZ8GK6sBplMwyzyAbG+x1a+
	 Lpkbe4Yf6TImLRAnLns1sz/87Fqkc/EGT0NMRulXNPh21JbN2uf813afukVxep1RDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
	b=V4XvP4XfnWycN7AZqKg2dmnuZXsGGtA78wKOSk7Au+sgFxIOh1945tWm2ERFSZ3NOg0z
	 BNuik6gU2mVRRjz9Ux5wXLmvbJT9JedcxpjxOfoN8dHbI12PNPM8+T7iSsw5+9y8WaxCJ
	 eQXlvGmPjBvj6womlnB0SZanaSvJV2hoxWn0Hfa0JqZb6mLZ9IW+e45LkQpfsZoxv5+7d
	 C0qmfJXovMW8vNhR5r9z5mJEhLa+5/MeSsQK9uuczhAw4Exxi8BWNhfQA7QP1Oq5ho/ND
	 F7G2ZaaOoSsniORdZDevfQ9ISBEfFHGXCSJils24z+mytLiszdBwXmZfU/uvHlG75Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKW82eDd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEYnx1cl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7481B606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7481B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKW82eDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEYnx1cl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMVQ434489
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:09:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=; b=PKW82eDd8oC+rgkC
	l3YV8GcK67b728z5KOKUjDRu9A3eS9//3LV5cZPabXDsoYSYqlXMD297KCHlMP/V
	FG/vfZ924tn/3n0XipN60420vtBH63EpZVDbRV5FlxzMv9nVS4gGmDRaI+MoWUoH
	oCyn+DUtsIexQizLRxl6l9usa3nsVBnJk/pZKv5dvzBAKLvqak5vA7rPLTUEsAkW
	tq30B924eXFHnm2y8gRi6m1c/6fJltWChNux2qKa5grtdoE/wHEFy7emWUDS/dc3
	mFkgihAko0nu0lPaAP1V4alMrxxG92E9R+rKNykI3WTtd2ux5vzeUlgdV/hq8zke
	uPqbcQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8s85b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:09:08 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f7dso604989c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365347; x=1797970147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=bEYnx1clIT93j0na2XCeiySEQ8uuoFTvAkDnvWcIOIqBGgZIWtaUakcERw5HEXkRq6
         wDPLlmYmobccMQ0iU4EWwq4aNHglF3A0PjCOKAtBxH3mqhD77pQTC+ElDimRPbHSVSyv
         HhIYynCB3k0w6BdiLV5eq7uqHklUKEAYeCFn72wVmFj6W4/C9x/hy8Fc6n4gZ9TaTEYe
         yruvvEfTe0U4c1Aswp3jYgW+AjCgbX2gs6FVoJxmsSGv48t48DeRIT8SjL7RL0qYeWiV
         c+JN0/fiEJi3WnHvYJuy3IJ92yu9bhS08mzLNpK5p63io6AcWTtqIU2jST4A+mfdixWI
         IvZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365347; x=1797970147;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjr/swvHoF5aQPqjndnmSlQOk181ytU1c7QtujRd1UM=;
        b=qTPa6c5WvNTc5gwqPC0AdfTgiLqJ4GfLchu1m7fOpjYB2c6LAZFAvIa7q7PznMbGYN
         CY5P7cO8iWnkuZw4yI8jn6Uagieq7JQy3zcQEwtIIht1iBgybdkXsGSritA1k6h+rU5H
         A5PKuH/mILWj6UFSqG72e/3Aa1yp95HenPC9OJTaJaYjherfr01d5kmhNc7oRHh7rkOx
         jntNV7h+Ge7JLUn3XS4UJYtdR5NKgelALPTtE26Dv8h4z+O/tmFeBEDE2tqf6T0P05c+
         sLvynqKYZQ/im2uVBfI6jNBttZEVLm/BZ0l3YrmBwFwAxQdFfK9FTsQesjVXut7QttT5
         TxLA==
X-Forwarded-Encrypted: i=1; AL+hErHpGb0nkN9G2NxZ5kDY9+Q4jqKz33T4HbejDFy+OhJ4Qrfwuh0+n2cVco8MzWTJ0UMXF3zeE+33EAseFaQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ7i3wPD7mV4cyj0zWYxHMuRfLH4leL+nxZFaW/RHCcKmGKcsy
	0XDSNDp0PN+XQFnzjW9OkfxDm7N7TFxOB7L+GW96xzTtcRb9W7kwmnVFo0genzqBFk28mgDepIs
	4qpaPPzA99moD6/k+IQr3gkBY3dxxWhx89Q8Q7J6LdvtGXdAeTnGv/W5owWi+yUz9OvU=
X-Gm-Gg: AZFdTZemFTOrjJjIHZ3GUNhMaN6VTqEl7sznRWdyvVgJuph7Hdf8Q6dXsHUOZ4D9PXo
	EaCkWP5l3DK0ahVe0ZOO7C//KZvZDleVYWPn14Tg/xX98+4ArfYJg2jIUyx2dzxmWVF4nNx2SbC
	7MkGGOh94P1WfifeVSH2pTYgSqGLRV+yZmvVVBKH610q1mSlRlJTO7RdM73l6WBEnYOXmA1Sly/
	bc+JKVwUL5qdMF1IIwYzfQUmArtRYhPbMY2X7e02WVtmUHZ4GowxijoUQhzWoVj102Aa0FHEEV6
	KF7T3hA+2Md9JBnyoZjTL3Q02x8jYV6JCJhNUPE9vLQ+XvB6OS85kCP/Q/2Ili1st5vuN76dKNu
	JgVuspPY1GT6fgfxUcjpzFDtqkkXwrOpkaqbHMNX5MDG3dW0SZ1Vd8lyXFYFIVhVZx6XKawgvJ3
	ujGBmEvzQmvg3agOptb6QokB5kw4YWXABT/epn6bY=
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585818c88.3.1797365346930;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
X-Received: by 2002:a05:7023:a47:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b85baca1damr585764c88.3.1797365346010;
        Tue, 15 Dec 2026 12:09:06 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm5800124c88.9.2026.12.15.12.09.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:09:05 -0800 (PST)
Message-ID: <8f0bf97d-0f16-417d-8cca-0241c4fb608d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:09:04 -0800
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
Subject: Re: [PATCH 1/2] wifi: ath11k: validate regulatory rule counts and
 buffer length in v1 event
Content-Language: en-US
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
 <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b219e64 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=4TAGs_jsc5eInsCEe14A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: 7R_erqvt3tX1FqMQXeQQfcS_aSQIkwsI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX05F4cKvZO1wO
 4OlpZi1TE/39lUwmFEBfPR2cyERMAdkuT0IisqvOmvSBI4yMUv1NgcA0lR13T/x8kuLzmDaeqJD
 1xOKTEI4Vqx0gfdHavSjzhIAKfzCzMw=
X-Proofpoint-ORIG-GUID: 7R_erqvt3tX1FqMQXeQQfcS_aSQIkwsI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfXzcb7CcCm2QjO
 rMiwpZJ+PFnUxzRr7TbOAkUPZ0+jyXYxlD8OB1WdmuuDa7Lu6LKXEIQUU40rpkVKvBgsi/rkWpD
 +ZvhfKBBrGG1GEyOo1jSeSkd2ZSaZ110HwRchVmhZIfdLhbRGnBcRVplt33dMGhmULitsjcKAOH
 Hff+jByTFSk1S3zDmgCwfW8KOMwnLracsntl1WHrJ+U0gUJc20v+bsI8WUZCkUI50jSE6RCAPDb
 x6tWG3SNGY8oqvi+C8lsa42qnfgTQ9py7r7ZsL7Ndp2PIZ4ouuvCzkuk9Q/O4ad9WKezhIf2pti
 e23rIfLQ4iJRzQ6qKDtwnbG1w2jhI/N0tbTx4Ezfjm94bxH14FbTFCt9U3r//jM3OJbjiIuu3Si
 hb59MycZZDYUrOWygO4/k7Ar6rJTrpEIcdUOL/3KzOloPNIqFc1/udXPgtij+2ihg8si7yK/TjF
 mOZYBGC/4bjr/DkeQHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150080

On 12/9/2026 11:27 AM, Juntao Hu wrote:
> ath11k_pull_reg_chan_list_update_ev() reads num_2ghz_reg_rules and
> num_5ghz_reg_rules from the firmware WMI_REG_CHAN_LIST_CC_EVENTID header
> and passes them directly to create_reg_rules_from_wmi() without validating
> against MAX_REG_RULES (unlike ath11k_pull_reg_chan_list_ext_update_ev())
> or verifying that the trailing regulatory rule array fits inside the
> received skb.
> 
> If firmware supplies rule counts larger than MAX_REG_RULES or larger than
> the remaining skb payload, create_reg_rules_from_wmi() reads past the end
> of the WMI event buffer in softirq context, triggering a KASAN
> slab-use-after-free / out-of-bounds read. Additionally, adding two
> unchecked u32 counts before validation can overflow 32-bit arithmetic.
> 
> Validate num_2ghz_reg_rules and num_5ghz_reg_rules against MAX_REG_RULES
> before summing them, and verify that the skb contains enough trailing
> bytes for the header, array TLV header, and all declared regulatory rules.
> 
> Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

