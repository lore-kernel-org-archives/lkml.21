Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320570;
	b=2n0cSJIygB8FwPsKOBePg8BxdskbwEdSUhj6UhFHwODgfVnzUfyntZNh8VjRnBBhiupJ
	 rOzJL9Mf0tYQBv7r5KoxxjQEOc4iNhxx4ItpvNBxBvLYds50fUZTxHE0pfIKJ9i+WVBXL
	 NSu12rA8nRE2sdlGzpo65CMDmkvAE2Jfi+8JS68+U14mqLEg9BcEUZa5E6Gxgt0Pd5XJJ
	 9xuETVXxIdVabsYHZny89JKi3TZoxaTCa7AFxcWwdyLDjnXhu6/jBNWeZSmljSVYnTNl8
	 vvK0DU/dSBL/WmWttuerzL+qNG8MX/77CFiFX24H4IP6Y5FGOp/sMhqbYND95gs++cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
	b=P02K4ZCsOHBWQfD4UzvhL/+qnu2/yfMJaPgZgDvjXAk8FU/IdT/BHoBPS1H2TEkK3e3Q
	 kItE0WdwepvYaV0ODJg8cqcTZYbLyR/85J/ea0KeTiBBIjKsedinBfqSrcKCGpHN8J5Yd
	 hzsE8DVzzAN66W5Ydz31T4HbAD9jdQrrIT1x5jhOt+5lfJ8CojytO1OG64wvvuA3YnzJC
	 P0w/qLXMeCFVeai6DLDC4nFWUGBspu8WzFMFXdjWKQVag2demG0Ooy15/g4Mz6GhSDMGJ
	 7PSBLVwDbUdgS0OnKnNbRlAw20Yni9JIfH5B3Ka1skAerb879zKqV3RTTg+z3HEiz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3wHJ8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvtTenxa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7993F606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7993F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3wHJ8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvtTenxa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G6XY4125708
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:42:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=; b=aZ3wHJ8p6AttRU9q
	W7MXLhDg5cSs7xxHlska+uVWD4rU2QlOdVBzCqbvk4QWdviFOepqxvlMqqUEJfUH
	QusGxrNJ6Q4m+8wHu6iows6eyNfKMDPko6VMblOaj21VxBqDA2dzBXGkqOJsj20+
	rR8c813XdxBvo2aERdsEPyqBuBipdogM6S07YfiytpcykJ7a2SmHwf5GcB68yuNx
	4peZXppvBpMU2kezZaltpLEfkIzDFUQgo/ijMsHFdWOMRVfygvlIvvrdBaSZ0PE+
	kUjjpevvXXUTugxbB2xg7h+obqD50kQx/AU64qjiX02Iy/GZrSy9paake3CVsfDD
	KJYyig==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1e2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:42:49 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so371222a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320569; x=1797925369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
        b=IvtTenxaS1F6nxtr5+E8Qqs5/S4GWBz7WaYXzvIRew6wIKy07Pmfa/jKOyi5GHdj+j
         0iIdA6A1uBdd/ToWJRUv2hLdU51mcm/Q7NvTBsrvhEpKBV4xo0uJN9h67b+41Vl511Ru
         2R2jKNJLMoODaW7whQ5e3AVhmYvVkW+cd2c99KbFLIEJmWWfmk6OATWcRRsZrX8X0rAI
         4OnOLorOvgzwrDLj2v/u+RUI7NKyEaP6btHpNddAAnuWew0R6HlzB8pdBkCqYbdWwgGs
         cGYm4mU5Z62Ok19b15lJkNZdeaHgVM1HIb5w1kEsKV1yEEncd2Ilvv9+RkoWND+FjMwg
         tzZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320569; x=1797925369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
        b=OCkfosWHMhzUhvTn0lgNZvWSVl67eVroOtObogOd4R4PXvPg0BY39VTZrt4MumOsM/
         ssHTPf96M2DKulst6wsNRHeWR/zKrdJcGVNtNktpVBkOzqF01FUCS/0Fx7eR58wrEYZh
         InWrI+OHsyM9sqt+yM5S3Yj1HauPTySu8BabOGxxLQ6x27EpFQRvy5dkasAmSAA790XE
         HVljozT4THk5tzptvmY1iqKML1sPVGqTPDI/8FkfYHpIO1QL4aHvub/les19RZDer/0W
         lcUiVJq+kItfVIgVgskcLRnXkMnF1DpzovxqdBoZ5P+i2WSgENVPWDIyVBjTnBV+I8Bt
         gXsA==
X-Forwarded-Encrypted: i=1; AL+hErGTezTMRHh1Kom/z2cznRschlkI/zNu+wA0d4LJSUdH7IfBPj64A/c0v3SHst+WLNl7cgBG9bvmNtlC5yw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lg8kIlD4+Q7CmRmbB8AHjDe4rkLoBrWlX0E25ECoUTkbIWJdT
	maEleCgk/8ejsZWvAoYBqnk39TqHmQZXXhkmp3gQ0PN3nXnUixMiwDk6Awwig4KdUznuVixBP5D
	xagjSkS0T42a16CGw2VuKq0HIrzx791HMOnpi6e1eIoXsmJeMKfB9Uy4xoBdDRsvA3f0=
X-Gm-Gg: AZFdTZciqmg0NcH0Ckhgt8MbNqgX/LfxEx8vPhCxuXkw3xx3jE+o5adtCoOg1rl7YFE
	DWVaCvkcSSkQowZTpcHTtcThvv6gIHWsDEkkimb8zJGzDffQ017Iu0EnaiNifBgZREED3ltrD4G
	HczTdvzfn4xetAxZ6GFT79DodU9ftIRc1bq9msZVqpPdqqL/F65s1UGm+Jb0aN62CWf9U5zCo1/
	kJz0xa+AeDa/hDIDqeGMAHiGa3sMt8kcth5vMGyCr7G/DIjH5RWTZ3vLkFyjlElE3wax8zdW45i
	GxDsJwuEb/k2DXkN5Mp6exTu4HYzBKXBXLRnFhDPHoIQwXZGrV0FKkxhQil3Ez5jG8ZvLys2ufl
	z3ILFtZZlwKkuijMlbH/yo9vKWuzWl4hBDTDERlneDFfCdP22cFp01RK/tza9bfzi3VAFZMMLE4
	yZ7gSrp0YX++E=
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr8555619637.55.1797320568623;
        Mon, 14 Dec 2026 23:42:48 -0800 (PST)
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr8555591637.55.1797320568134;
        Mon, 14 Dec 2026 23:42:48 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c845ed7dsm776188a12.21.2026.12.14.23.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:42:47 -0800 (PST)
Message-ID: <851bf7aa-53d3-4810-9f62-cd7105ff6926@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:12:43 +0530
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
Subject: Re: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb
 nodes for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20ef79 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ElUkNBwdA5l1zHgjEKAA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 5OcKjjQcag9Q8oemVrCSaQFeZGz24wXj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXxxkQ3eUch4iE
 hqjpWAzulPlh+fU3pPkMSJ5nq9BnWgyOdgtrR4uAqHNajHAtXh7SIrvNqWDWv99lTCNXntG1iM0
 k/1soBtvnR79Zi1uO/E2mK4PxfjDgcvGYWJX931oF61PW1qE2bkiKSb0DHzc7LB1yBBgvQKyotr
 rL939nKDFsdbOy8Fm0Hpjz8PvrI4S5D0f5TB+awTJrwnkvq0JZwjRJ8ZLpVRzDQtD7//t9/WXDY
 L8QYmdD9OaLPmbdjZ71SlHw9SKuRr+EEwV9V5N1MAT5/11ptPGI30ch55jRAgzKb+2VTt7Bkp53
 A/bqu+JtPWX8p48yHMM90vRI29RTSS8d+lt3WkwZr4aJLPVwVf3xf64g6sNpoo2asqiDZngOnZz
 6gZRzOPaeHSu3kfIJQ/zJejzxnN5AUoPmIfdnu8PyOiSubqRvDKK3zb7e6viCRPeene+l9UNZjY
 lRgR5/WMKkehJS9JTbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX+RZFrMAF5yS0
 7S8iG0LkuolXNJnOM7PLT533BuVPAqVoKEn6+izME4OJiY2TMVfpfTH3pxvu66ohcAjTFRFWOFw
 GcaG3ifimHxcspZWMT9+A3gTC7X8sLg=
X-Proofpoint-ORIG-GUID: 5OcKjjQcag9Q8oemVrCSaQFeZGz24wXj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
> 1 to 8 are application streams, 9 is content protection, 0xa does not
> exist, and 0xb to 0xf are protected application streams owned by HLOS.
> 
> The cdsp fastrpc node instead describes compute-cb@9 with stream ID
> 0x318b, a duplicate of the next node's, and compute-cb@10 to
> compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
> 0x318f, so each session SID is off by one from its context bank.
> 
> On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
> sessions held open, to move it up through the context banks, shows the
> breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
> IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
> stream IDs 0x31ab and 0x31ae, following their reg values rather than
> their iommus, and crash the CDSP:
> 
>   arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
>   qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
>   remoteproc remoteproc1: crash detected in cdsp: type fatal error
> 
> Remove compute-cb@9, as the content protection context bank is not for
> HLOS use, and fix the reg values of the remaining nodes to match their
> context banks 0xb to 0xf, renaming the nodes accordingly. With this
> change, the same test passes on context banks 4 to 8 and 0xb to 0xf
> without SMMU faults or CDSP crashes.
> 
> Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
