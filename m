Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008410;
	b=Ri4z0qXxeRfoLN5KQhtht5WCPvsoF22HjGTjDJOc16KbWcBXSkKs8gZbyqhA8LnFllSx
	 ZFEA0CHjAOkqiIIVMbEdcLQRBDx9TBQSkQqH9wl0iEW6I3Te1JysFczOYpFaMipq/aIFA
	 AGgYNplUbz8SPz0WejLr21U+DXb5GQRQu+Gcacz88f3Nlx7CbyVFdpt+zoYFlIBe42dJx
	 XZ151ajk2coARP6ote4NnpA+xTZURFgQSNmYvjzPg6+IG+cNTmUrrXrH4zWJKLC+ATrEz
	 mhnHc6xtRPFssx4Fuevj5QgiuJ6IBzf1KmqohOsD+9Brj/V4TbzAk/TY50HxJeBB3ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
	b=p/qTUTCcL9GTHZqgfb75jClQ+EhEfq5CgXkq65n4fbu+Z4Knq6+1Nwi+QJfeuS/NNTEr
	 CHO/mhrWYGM5QqCdPXBNxJxINuqquzaC0/fcvQWCpIFiZ4kuiUE1Ud0AV05iXhMuDH9hL
	 K6qAn3FnMUqdss7P5X9Q3Dxbr8qAVR0F4WbBUEBNY0pMizzhWcpZcjgazeb9PWfskHuX7
	 WuZHp5liPuKeYnKXB1Qa3jHJh4PRSABTU1SASPdpTMNRF6bGUpG95W5Dq4xniplZRpbzN
	 CNK77MGsZ15iyqIiteDowy54Jqv/94aIxDZiy10jWcQbdgkLXpnrtXO7usEC/XqCGyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhhEWqRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PquLgVQN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34B9606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhhEWqRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PquLgVQN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuxJB1998299
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=; b=IhhEWqRUWZKXp9Ax
	tfWggr6/ftjEI9F8S68zp8NtOFxrDoV1lqDervXgOD0aQvI1WH6FtGMh1QfHD0Co
	ubS1RXUdVX1ZX6ZIjlQ7Te9pYJh5f/D4o+/C3J0HOhA4Rf8JfAzRwWsLdm656RiD
	y3Ztt32kQoemYPa+EnWWObY2kjEf8ZG+B6ICcLrx3KORd4gNuzegQpHhvtV7ZHXc
	3Lr64+azbTvhCCPmiLuDzg9LR+iN3z0l03ts7iniupuUmcPChKbj/PDE/wqFnSlS
	2xbdWA6KtyhnA7TwUBPWKqfX9qFlHZlFIW123QDD0Ja0g6hb0i7AnZMHV0QkrZeM
	0B8cFQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpbf2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:00:08 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso1706241eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008408; x=1797613208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
        b=PquLgVQNMMNHOs18FNxn52MAfJKQgMa9FgV0hsyFHqH7FwJvcf+YFhr/bZkTVP5L0X
         XJh8BoFKXyktQ1OSPoi2CnrnVFBflivr8LDGXx1EgK6k0nth/K37y13Ng7LDdRkyRlk4
         aeiy3DMxXs2fMlsf57JmmxfyA4syqDMq1gzRcz2mBxuDklUzB2t/Uur+B9QzsY9LJxzg
         yrSzTRpzyzz0WscrLVil0IzZ4tKMy0t81sGHje/t5gR6gbk1zOGAZn+Wddf8+XSmYHpI
         eg3utPMPAHOstv5TcBerTy5SJFYvINX+RpJeDK40CnDFVRN+e8I5unJzpAcUxdWM1nly
         HZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008408; x=1797613208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cckA7TAIyyGRay4nMsMG2L16oyV4BkAydB9AfZwfBW8=;
        b=nXlfgp/RytwlHQkbjjJEpMgLl7e0oZhfsaai6WDBy2/X4ie+uvWuBNhedNFKi3K90v
         K8npwT5sWbPZhBQjCv6yuHU0vrvUGy27obSUsQHUuz5p6XYoTt6KqdGd9MqQRFco0Wzg
         d3pF1xFwycC1npHtKU/+ktxZrGLmqVudrrNLAVW1MDRcFCHm1MfGkjUWVl2T0ED3YVF9
         29/ClsmGal8HhzbneXUK6tW3BtNnmTGqmidt1QTANpbi5gqM/xKDhQ+xTvYtOf41FnYw
         D+52oy6bWgPMnM34gKyhybmw6MVfrkMobnxDXgqm5F75gljgtu0Oxppgwilnou8EAjfq
         Ywgw==
X-Forwarded-Encrypted: i=1; AL+hErGKLnELXQY7t3Hue3aRsmFn0x+6ATXdiXfgGb8bRd+Us6TZpLLU9QX8dqEh7072bfA8ansJpxbOKYyvivo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFyzra4lWpKd2T2yyZGFPsWszEZUtMBauajail4MecBbbKD5Af
	JIhE7HFiwxtLygh6E6i1pve8VBrOpOX0ZhAuFUIq+rpDA51jAFTFZnZM/xkOZ/FO+cm7oGb23Po
	BkdajsRC6HNbZ+XNdUxgS259oPHRseBVbkMytlxbPaNEVDLTT3NZOD4HQaYGnSeTrvhg807SOhU
	0=
X-Gm-Gg: AZFdTZdYmxpgPLqPNON/UPC7RQ0ZWvwoh/b/hGTQ6gOutsCblFpwBJGEH1pPwR6HUWT
	FeDS6RZ9jqWNqawZ6eMA0bp890uIuEvgK46ktWLAfTAwhIG2unwQSYzRYb3FMjdm+5KPIa8AtyV
	2wq3QNyK0cHEBSjMrKRPMdacyREQNsjiiKyC8NdzwTtAubomNxpaiirFdrnxSxhQNy9Vdvr7p3B
	UhnjhXeIBBrGCRBJeO35wcnlRV+oTVh9ZvF9hMVllDgNCosF/NqBi07dPQ5CuTM/yzaON3S20f/
	phm4pWvACseLjwPHG1GAe2Qlgz1s3SWG+pBsVyQBp5bz71c97+OGRyBIzuJiDlrfP9euuRyiQrj
	ZnPaAqPOobXqH/A5rbspiNCiWKtpif5nn5Sc5ZhggPxHIlIzWtX9018ZSoW8xkwJpqJJg/nx6wg
	7lgbdjk3JRtWcWxjSp8UIsPME=
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389e3605fe8mr3177469eec.24.1797008407623;
        Fri, 11 Dec 2026 09:00:07 -0800 (PST)
X-Received: by 2002:a05:7300:6d22:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-389e3605fe8mr3177417eec.24.1797008406742;
        Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77968e2sm7694009eec.16.2026.12.11.09.00.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:00:06 -0800 (PST)
Message-ID: <9857e4b0-935f-4f47-8097-03b73c0a2ed3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:00:05 -0700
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
Subject: Re: [PATCH] accel/qaic: Synchronize access to dbc->bo_lists
To: Bilal Hashim <AeeSec@126.com>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
        Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX6IbnPS7pr9dW
 PQnqatd8cD6+RaKqOVBd1ZhQr7La7UibC38WUHzqH54u21RYUlrg1bMLUVOUX4LCzk6dyqbOOof
 ulmPU7NZe+NAPVqxZMcWsjqkAGM12P8=
X-Proofpoint-GUID: H44tYGHLSBFiBP7MVrhcmkow1a59LO0o
X-Proofpoint-ORIG-GUID: H44tYGHLSBFiBP7MVrhcmkow1a59LO0o
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c2c18 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gnbuhwpKAAAA:8 a=4O3EUyK0OcZbYpYB6GsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NyBTYWx0ZWRfX/HqZGLag5wYw
 LeeXlmUtwvJ5WlEbzsHadyIqVUqcxK1xQUNzq8khaDXMwWCOPYdaEPWOeTQq/MMYcVaRaLKy31T
 L1JacHwWosz4YJ6DScxOMY3CGKu74ArY1rLG3vvDhXX6am2y+zNYoI4wp6rWXMHi/rWoawdI2ka
 MxkiD8kY7RRfQMctEpnL113LQq1HT+qGjVO7/wcTxN0QygpYRWoN8vkWGbRVbMP9S+SHguS5Kxc
 npU0UcoZEM/18vGcqhdebnuSkHWHitxtzvC0eM9jJju3ZKo7zlmllr97vdxxqfbnELTMyLZrmho
 TAh2k2bP43UXrm/g+sAkBk7cRW/I1RYkltwmDTitu67S5cgJyA14Y+vjTfELiuS5DRpjKUsyEOV
 LDkSkeKA7CGzNkSdnYAJRTTzFDCh+vK0U/kKJgpJf2kUqhqk9yKGDgC8kvic/V/zsgCwYMVhouO
 FueqZZ3dpEUvo9Tg9RA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110067

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> Each `struct dma_bridge_chan` maintains a `bo_lists` linked list of all
> sliced BOs attached to that DBC, which is modified in
> `qaic_attach_slice_bo_ioctl()` via `list_add_tail()` and in
> `detach_slice_bo()` (called from `qaic_detach_slice_bo_ioctl()` and
> `release_dbc()`) via `list_del()`.
> 
> However, `dbc->bo_lists` is not protected by any lock. Both
> `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()` only
> hold the per-BO `bo->lock` mutex and shared SRCU read locks
> (`usr->qddev_lock`, `qdev->dev_lock`, and `dbc->ch_lock`). Two threads
> from the same user concurrently attaching or detaching different BOs on
> the same DBC can race on `dbc->bo_lists`, causing linked-list corruption
> and potential use-after-free when `release_dbc()` later iterates
> `dbc->bo_lists`.
> 
> Add a dedicated `spinlock_t bo_lists_lock` to `struct dma_bridge_chan`,
> initialize it in `create_qdev()`, and hold it around `list_add_tail()`
> in `qaic_attach_slice_bo_ioctl()` and `list_del()` in
> `detach_slice_bo()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I acknowledge the issue you are pointing out is valid from a code 
inspection.  However, I do not think this patch is a good solution for 
it, and therefore I am reluctant to do a quick fix unless you have 
evidence of this issue being triggered in an actual real world scenario.

My preferred solution would be to have a singular dbc lock for all 
operations that modify a dbc instance.  That minimizes the number of 
locks in the driver, which lowers complexity and reduces the chances of 
lock ordering issues which has been a historical problem in the driver. 
Attach/detach is not considered to be a "hotpath" of the driver, and 
therefore an operation specific lock for performance does not appear 
justified.

I know someone working on this issue, therefore I do not feel that the 
issue is ignored and I would really like to have a proper solution.

In conclusion, as things stand, I do not plan to apply this patch but I 
do appreciate your efforts to look at the code, find an issue, develop a 
potential solution, and propose it.

-Jeff
