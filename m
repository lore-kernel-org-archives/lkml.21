Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365312;
	b=ODq869QChgtYMcAJIDDOK+a9oCEYxet1vlj2sX2jI0c9cdjvzAMe45KzJEfpTnFIyHcg
	 8kU5owcz0YIUwddndht6qy2HtmjlyknFrfn4a4/MJaQZZDvj9UmXPR9YABvUZDj6i3AWF
	 vmL+ioP4uDtjoNENBIT9v37DmI3I90j2lXvVMCcMXsWoXPyTAgk54dcre5RgAJqUr/Ukg
	 fuGlMjuMYuoMH06fnN4banrOXuPW9+PPWfQfiizsja/nCQm+QJIire9uQa6gZp6yJ4psW
	 MXyBS6Dw5040xVZjSNlD+rtFBgcbBlBJOi3iWz7o6UcyKXtuy/vVO/S1kHsvEyUmN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
	b=x2/ZS9S+mlU7HN9vQGRxS9oyaSyV3kJN2BqW6ANL9YqpNe5BLZpErYB/DnXEc0e4fZ1z
	 d8m2HbZ+uzyA8iBNRoPvWIKF5g3nB5xuk+GLHveNws5uBzP1nCojc+ryD5J7yDo/2JVur
	 DWD07uHYdjGS91NXWs5wMapSanXdpVf9RWO3uepWhsIouhGa9+9ZkOzBbeg9UM9t8tvwQ
	 sIJP20LEgANO4+mm6nJm6MI2arOagN0swv8VS4qYBsb1JlRNYCNyvucuvsR+AsoGP2FUz
	 UEjExEg0ZSPaWxFiUn/EVr+KihmavvAi9uqdzmH+Y7K4mP58vzsI1go60jO8aSzRoAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jc4c8719;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THDl+AfA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB4D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jc4c8719;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THDl+AfA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe0rS2028438
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=; b=jc4c8719TT2VWVfD
	jGYJW8xsy+H+czKqcdtcFPjFIJyF7/6XwSQ1TNY/nrNvsPDT4sl76+9SZZIKiL3d
	NoOBCDAtHK7rna+CChuxVSotCMW7SwbJp631mGSyUOovNJj2KjxR+gPQs7QDKlwa
	6tkRgZxAIYNVAuhCelCsYo4/rFdGn8nd3Z/kfOtj+i0wHkLHUmnYBzUt8sW4p6BA
	iQfg3VFznHeiJ7YDjzg3F/jq1+eNo5cj0aazNVkszoYhdUcnopw2sYqDbiPG/eF9
	VQJcMMvokytgaDSPpIC/u+q2eSRrIqVNTTl8O1n9ATAtYjmrqind0zon1UyT6CK7
	Oh8eDQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0aj8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:08:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2015816eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797365311; x=1797970111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=THDl+AfAp63DLwGdRmmK2RDEW9DQbRSR3dQ6u9KMsfBCiwbVzGJ5nct2fZrALm5wDW
         jq3QgkcrJVUeBfU8+lDSx4ndDvAlENTiUaNEgIkwEGFuj8IrTFkvYYPSsz33spAa0czq
         GhoWnSWYglasr1ncS7LOI1ENO+iabYzi3+TYvg9q2+koDPLom969f0qkAXz1oQ08aPp5
         QXUHxzQOZoqKqyYm6MlDZCC0yRgGeuOk+pUJ5GUPJgE59jjrFnA2up86xw9BJvjutgt9
         KamN/5D/lHDI1DEgYSq7YLfSI9kbuaawdayi9IeAwZzJr4B1/8T0wBJKKrsBcK+DFSwV
         Mejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365311; x=1797970111;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JJi18+Z+lgM1ODwUgdHEbIu5nRMKV86aK4EpuI71Qko=;
        b=jkLhEJUXS2x0N1WrWLnP6+Op1qf0TyaPx/OiXme1gRRIcz+kKUVAYF52vnjzH3/cJs
         YVfjKaJoAKGL8qRgBLAAiKZrea3n6h4IcPh3JHfwH2zdBfZPjPh2Gw1EqNBPDBMVZG93
         wdpDtE6SnjUab4jEYjtLKudPYKishqHIe3T5uIZkiEbpScTXIxt8fzubAxHl7mIwgh19
         jvDhDbP92nGxVPIWhQL/WV0htzX8fcYpq1JW/okgqM+x7z4pFrXIyMjX9i4R+axlXlf0
         0K+J5/ovsIsaQhxPXppTSbcthtOsGGKEOSqsDahog/ckY/2sqvqh09Zio/M+mPwsxYpl
         UKEQ==
X-Forwarded-Encrypted: i=1; AL+hErHtuZV4ixSvWTqgAMt2xLLaa1bjswPTpwdxOsJZqOGCLFUi2sec/VQU2rI5uacOkeX3tgx9UEGFi6z9UqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3SBIujo8GkAZMh/0IZrW1RJVwqVBq9uRUf11ZxRSr1FVL/Mys
	IIyrnv0kqoWfxbilv+FaPmyJ+EAUijPi3GQrzfhd2ONmJ3nu1qbaHLGhNLH3Jc0fWqkLdCgNR4b
	141oFdCA7TGS9ZRyOhZul5L4RdIjBJqdH70n6DyHG2IZYUcfLIUQZ5Gp9XB0cvV9GdqY=
X-Gm-Gg: AZFdTZdQ76PT0f50XL9V9IrKrPBTO9gwBnYc5tV4lhkci9h3nYwf0LGzoGZ8LqmUyqU
	eE+fG/vFvo0uDxEFbZXCpXWsMuLBVkMIgBO4ONEzbSO3rPaLTLKVkr0Va49ThHqLqyJB2p86GQs
	nltj4NmQ9t9qcQ0zOj5KHBQOnBbSVqf4NDPVWmvkxkAibGNKZSDS4Crno63lOmQ1XYH/yW3gN1t
	/W7nE28GuH1Ys8V5Y/ufdZYcIGXr8UlVyKV1VxaMHrsoN+oo23g1iBOcJOHqSLLyoiUPuWNzPrK
	CLVwWUeo5aOsD9lQYg+p2b3PVDiz89Hecyps9hUKUErpQOgUu8o1rlLZbDoZtN9nUsagKxMdVS0
	LvIa77C/Fmteidkueah2cR2D+1nP8dx/oK3APiOTAkKFpzdPtvmuo3ZG4juE9wa4GlqOwxBuXTw
	48Y6PfRZNVsBEjLTECyyc8cQXmfUOf+y8Z1N+dwQU=
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550128eec.30.1797365310703;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
X-Received: by 2002:a05:7300:7488:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a5437ae9bmr550087eec.30.1797365310093;
        Tue, 15 Dec 2026 12:08:30 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm7015205eec.1.2026.12.15.12.08.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:08:29 -0800 (PST)
Message-ID: <87becb6f-8fed-45e4-b3a9-80dc6a249b52@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:08:28 -0800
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
Subject: Re: [PATCH 1/3] wifi: ath11k: check parse->ev before dereferencing in
 fw stats parser
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208155523.34570-1-hujt25@mail2.sysu.edu.cn>
 <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261208155523.34570-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 1yQEIyZb_oW6B8ej20EIsbKL60bawAz-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX8OZ9JQRRXu2F
 +GVPQQKmwNT9Pys+pWCuZPMQEmh2kzX09o3bmHH+R/UxDvr5KRLbDJPJhMex3xK7xmgCwX2llYW
 W2lGiIAnFRH86D4WIMtKOycVXS6mO5mnbx/xTh0k+O1FGgq2oYw9qG0vWIOvia2e/KqGZxpVk4m
 LZ2bGX4t92RbgaNeU0OpDgdb+HlNuMfjE7xfdwNPkhJZZ76X8WgkArOyBJlihVeZF8ZO3ylIrBf
 vA/pa0HdRvkJrwHoIn2CzKY6yImchD9+mNpVqH8Yxh3Y462ZdP40n5bXOQYpu2MtiYsg5o6gJGa
 nnoJNdS35LVarXdIcQ1a7F21Ce3OzvxQefSHETzfmjqQmBDAPHLCTIKR1uvFV0RhoA9IF9SZhyI
 ssqbjANmM8lC+OUUvIGcWlOKZ7DnXF3sl3+0IGVH0idU/Z7OdLDnyk25cOk/Ws6wYY00GDWrhiV
 MzaN4D9nXGbbYzywCaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MCBTYWx0ZWRfX1wevmusuk0Ay
 xOXKctXUJLVE7GvFhzuvhS7nlgVK5WzQUcgNIj3sk2q/ylfKcj8ynOtauv1g0M1IhxVASTlNcx2
 TRTqfim/YUqaGIHWXeWL6Dst4Go/1nc=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b219e3f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=JlzvZ_q4JRY2hBijbvEA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 1yQEIyZb_oW6B8ej20EIsbKL60bawAz-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150080

On 12/8/2026 7:55 AM, Juntao Hu wrote:
> ath11k_wmi_tlv_fw_stats_parse() processes WMI_UPDATE_STATS_EVENTID TLVs
> in arrival order and only assigns parse->ev when WMI_TAG_STATS_EVENT is
> encountered. Unlike ath11k_wmi_tlv_fw_stats_data_parse(), the
> WMI_TAG_PER_CHAIN_RSSI_STATS handler unconditionally dereferences
> parse->ev->stats_id without checking parse->ev for NULL. If firmware
> sends WMI_TAG_PER_CHAIN_RSSI_STATS before (or without)
> WMI_TAG_STATS_EVENT, the driver hits a NULL pointer dereference in
> softirq context.
> 
> In addition, WMI_TAG_RSSI_STATS has no minimum length policy in
> wmi_tlv_policies[], so ath11k_wmi_tlv_rssi_chain_parse() should also
> verify ev and len >= sizeof(*stats_rssi).
> 
> Return -EPROTO when parse->ev is NULL or when WMI_TAG_RSSI_STATS is
> truncated.
> 
> Fixes: b488c766442f ("ath11k: report rssi of each chain to mac80211 for QCA6390/WCN6855")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

