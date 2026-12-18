Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585548;
	b=Nh8yQO/2tNO+Lh67wRAuFgjBPHczaEnmq76N96r00gyuD3lMxl0XRWtscuHYBzKWdGEX
	 OFqVDLum1crwm/hsRNc4DtLA9k70qRx1mww/iMz5/ZZech/b+xyAKMkiyrm+72PRmrbsE
	 03RlrE1X8EAKn3LsvKKgiL/x69JN/60F1JlTJBhIlV3oKru3c+cMZKxpiwEuaswt7dqyh
	 Xa1+t8GDX4lCdcuXYL+ILi5THgxlCatnaQ/eCxHkaXeFt+3sLzdz7GheQ2kj3QQ80R/hQ
	 quDnfpDlJMkyScgzYnJCMusYZwfTRR0BQC9OJ6oPVfzX2XYJ86LqCOPQhA21tXZ4vVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
	b=AUSj3hp6b2mZ1oravPpwTRifxeJz7R2jYHqV9qBtgtLzdag8fWyuU2+CPcCiW7MZIsdA
	 GcVchfHjMH77njCbn59d+czQhB9I0JctmdzJHh164JMqtWUzu+Q5sVwScSJUThruw/gWz
	 n+fFvwljtrbbPFvyxvRbkFo6tdWUyI7rln/v41Xx7E3Wyjvjqv8bFaZDOwwhYIBVxWrcL
	 zianCxAAWJe3+3X/P6eL/mqNxKs5tXoNDdY6x11xZEcB6vYA0Kpl/+UIAQ3VKPrBpnUsA
	 jxQ9o/uC7MdtN/V7NyMODWZxEEB8PzkilYCE+EPnkuUVMsf56TPyRySvQ3Jo8cpAzWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiWAIO4o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3gu4r2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1886E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1886E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiWAIO4o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3gu4r2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q00m923036
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=; b=XiWAIO4oKoRoCf6G
	q2Hw7kUz16rTbs9KdV83ImoylRz5vplV4VToEkEMtD8/bW5tf5/+dm0BLgQkeov3
	Ahq3PjO4pFzS+jdy3iLv2GWSUwd8SST9d3qmd6nqktt/HHlYmnMEYvCS3uilPhje
	xqLpJa9NhBGfySBM20ezxuX0uMLuUrki6HZ1qUIVsZtvly5z+eH6XVVPphkkiE7X
	g+MfQJr7G9ya6Ha+8D0CaAnNtBqgcKbuRNIDrieBGs2ID0EpTdUSPlE7aCBqTLZ3
	Mnx4CV9ECzGEXuxo6qXL+qLaWmyU1yJ58aEkrMP1h6zXt8JD6Ohb1f0kFzt6SZF0
	xhI6Bg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htva8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:19:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso4202151cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585545; x=1798190345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=dL3gu4r2/oztRLYRZnbD+HF/T0HpFG1lkAQsXvQ7d/Z9j575SHgaIOfpg/U4UUfXvY
         a26Eznay9BN9laRpSbmHy9On+lYLJgScmEAlFPGUSJfY5WqpCe4QDh2W1c6WmflJPUPH
         BlBWxLb7JWN4yaT8GCSKBLWLCtV0ciMn3O8Ho5EMEgjK0Ep1yBoDy51DobZSem2Tmile
         Ahszwp2AnVp3UdVvE+ZopizTakghDjJ+HYQn0nYeqMG3dHU3gD1kk/dwyET9NgDBMX4p
         F9+j0TROWQRKM5BJncqNRKNFZWya/wn+6DvdDO8qDBr2TYrmpIwUtoJolBA1xzoZRpGp
         83gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585545; x=1798190345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbvN/n1uWPG9QWzPbIvfZpaeycARwYoXmFYoMNkeVHI=;
        b=JY4Mvzo1wkzkvvyjMSjRm02+y1yt21aasYFEhz3rmzywyN5IbdipwU6zJ75vK5SBr5
         r1N29hozJrd3ZYf7PA6ts71VZRvpyo8zte0cZgCyS4rp493tnHlfpNf2oLUbu4pLNlHa
         5LcLS/m5KSx51RUE03wrF7ZMJZTZ7yP3vlr3XFniie15qs7FIi0qjkLEjoUsa5ocUyQz
         0IqItyLu1InQY8UbHZSpT7p0+eLrUX4DPFU1c0x0SfTbYTX2z8001uooKU75dPf3i46C
         qIz2MdLx3iyqM60VYdcdpniZlmHkWlUHCRgIHtf5eiqx/ajuJrvGDx4AFScN6wuoLu6e
         1WRg==
X-Forwarded-Encrypted: i=1; AL+hErFZaBpTK9zBX9b62b3LGv3G/85kgpMGRSqnt9EFJEYEWMlZOsKurNa66t+Nel9afGv9hcSAFtQzqmoiyrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI7Ai93D6jetvvnu3S6WH4cmhBuWCklmPWUmqKXo5IEEzQkQQA
	inCSG0Hdj4IfJC6e6973CZecrtiGhTh6yNtmTekN4WSE4x3f7HgGnn9rEL0GBw9bvmj5vrY3S8Y
	O+h4sPXNJXupBDUT5xDdBgq6qEuRYfLrvscy3QspXKuF7T4Yq9xfM1T6Tq8TJfruzFd0=
X-Gm-Gg: AZFdTZdw0MCXGHkIexEocH1/aOI2L/tXm6kECJe5F3cd0jAV0XMEy7NPUW/ake6RqW5
	K3TxmTQhj9xTCL4u0g1aNUpS74QqP79Rt8ZZea/hZSN4tFJ/uaGF9rNGEUZNlHE0Iq7bqR8ho78
	oZH47yTyWpFjv2m5MpgIZMCHCCFn16YFw+X594h5AfdJAWB2SCDdWjNGr5KPagdEFazD+gyhmv0
	BQAvRRQBvp/5wzfpqxN4djgVp8Q3+gOb8dtTUllLGtrCwjMkOgkrMXxzzvVVmtlxU0acNgmDNtt
	bU0jzj1nrtbekZHrbxaIxpC200b8OYr+UPEm3jyJ/dbM73OQ0E7fQlTnWizB0HTwG+U1qOSTkX0
	FVJ9KNE0JesNugpHWr6a9XvDCVq20Tz6xw/0Pc/9N0657IOH2SellWUP4Dh5ZDSmF5GCLxOO+Tk
	WHmCWzKQ==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176811cf.1.1797585545361;
        Fri, 18 Dec 2026 01:19:05 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr75176411cf.1.1797585544845;
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb19desm242812166b.37.2026.12.18.01.19.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:19:04 -0800 (PST)
Message-ID: <686a9d8b-598f-43c9-8a34-e86a453fb9c2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:19:02 +0100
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
Subject: Re: [PATCH v5 03/11] thunderbolt: Encapsulate router device type
 checks in switch.c
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24fa8b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=mpaa-ttXAAAA:8 a=nUA600qFW2n1PCYsR7EA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Mkx06TOstuBicd-x_40TkmA0nGuIfdeD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX2vZFhXOuHHkB
 bH2paNZAAqI8K5u+JgORjUSebXhezbk2UivQ8A4YDkz4G99rJZNaz99SYrDgXOa1gXzK0lPBBgn
 8H+mYrwY9KDMJD8ykSIYuAwB11HT1xGKfEyE2zHijsz55H7q3/lLu/OT1kwxm7ZPqB4SnFXFNL3
 oZhSTyWMLZzo9M/J5dQ+/TnFWKWSU0AlVFpWL9p0CMUjYtXSxdhJMhf74HnPLlKY5m5o3ab7tlx
 Btyelo3noh45gM2n+FKRd53rQ5Xa3fB4iEgi7/qPIfn3X3ZlU7ofpfuqG2ctFyaBvmnGtwZZd5/
 2LzeNfNxC0Uw4ABhAF5nImll7r/OKsb+hopNlgkgkRnXehHfnehU/ND3Lf/f0fflRJYjpJdEsf/
 oJLRqS0Fg+mT1wjHRW+A8MgnfODI5aTA21ITlkRTC+xW5XsX/kR3RscdLlIVatwqzcMikQrbE9d
 +j6IapOJuIf+egcgIPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX2pgFM819uB1P
 RQgxD9j+uJA1lBS64UkTCKqDprud4XchAR0aY1tGW7rDFp8OyK4pjjDrIKn+AX5H3ekmOkpnKzR
 tn0wd3WNdNlhKZzhAM/Ew4TGq0RcC8I=
X-Proofpoint-GUID: Mkx06TOstuBicd-x_40TkmA0nGuIfdeD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, tb_is_switch() and tb_to_switch() are inline functions in
> tb.h that directly inspect dev->type == &tb_switch_type. In addition,
> pci.c has an open-coded child router lookup in
> icl_nhi_is_device_connected() that calls tb_is_switch().
> 
> This directly exposes the internal struct device_type tb_switch_type to
> outside files. In preparation for modularizing PCIe NHI and ICM support
> into a separate module, make tb_switch_type static, and remove it from
> tb.h.
> 
> In addition, move the child device check from pci.c to switch.c as
> tb_switch_has_children(), and also account for connected XDomains.
> Without checking for XDomains, icl_nhi_suspend() would incorrectly assume
> no device is connected and force-power down the controller during suspend,
> breaking active peer-to-peer XDomain networking connections.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

My LLM points out that acpi.c still refers to tb_switch_type:

static struct acpi_dev_type tb_switch_acpi_dev_type = {
        .dev_type = &tb_switch_type,
        .find_companion = tb_acpi_switch_find_companion,
};

- this came around in November, are you on a recent base?

Konrad
