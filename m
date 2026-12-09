Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809144;
	b=b9vgiMTBQRikF4m6HAC8NXcGoqVUrkN9+zmfQrIajfnyTIWgfvZyu5bxZ+OXIffQerEK
	 Xvq0yyfQGO5YWYORl6X6ft/FZUGUgr0ocCKGSz3TvZBKdaU1TjbnzXw4Fh06Z7SfB4EjY
	 eca1f+XwcfAizlTa+pCkREUPb9yDAMjkgfDG2CiaJRAq3XcOYb4YuE1kPGCc8/xmmknjw
	 HC3XImaq0XxIx5Q5p3jhYNXqMciVVkYU5RmIjTrzs3sy0Zr3tqGeHzI1AxGqBGi2W2F1S
	 4F+7pajTlhXiKZSEBHW3THDxYg5OdMk/3CTHG4lUNo0iHz+CtPWYNWIb/XSwvhsuKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
	b=4dz4AOL/U1tJIXaExbW0AFkW61+AKZ8YWbWe8T1i1P2cBvLOfmxVqe9ckSWSV3Jvut4e
	 900KUTm/Z+kruIlY9zK8Be5GFynCoSBQJLaEp+Im3KzQJkVPnciIzk5brBejdb6+KwC9d
	 Q7WRw9tblHW3K3U9ZU31Zu7yQ1IDbCT9KhAMWX4Y0gy1uvUS1X+SDO+TsD1nBiESie/yG
	 zQuE/DaUtAitOWtC9+0LAXCU0OW9b3q6UBp30NN1Ac2t3pB/LFdm5Gd7r8CsBDrnnwu6+
	 ocT1rkVXRZ3TI1fcv6FATLz5IbJm440cEjZcsvyl506sRpg7vJlelLS0XmOUJb0YUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etn4sT06;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632F4606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N6fTfh1x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etn4sT06
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a6fu3273184
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=; b=N6fTfh1xurnOeY4s
	aiF4az0SCq0ByoXqawwzA+KgRCx5LFbfYrCKD8TNTezsSpS0suwqw839ekkdAFlV
	++Me+Yzs8tMmIf/8pVaWacGxo3rByTTTOVeC7ul+xDoBE+9TNSW57ADV29SyxVCZ
	u1L3FgPCrRgaOwl6rbxOgCzHIAiMT6+GqyuJurhldQKbtXlrOzE6o40WWgBB8uIv
	vaTazsoF6L9UYJHAlhK6u15knqQvu5jr0457WdX4///511lLDJRbZADgRoEfJ5Wv
	b4xSqIhN5J3d6kpf/Nk2yN3GbUYnF8a/a8mgjTSQ5GFFcxMJbSydY5pp9KauiM2Y
	4dJVHA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a9u8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:39:02 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921dfa5b91cso1715726d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809142; x=1797413942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=etn4sT068XFKgakpY3+GMYXsMuXF5Z7cG4hbLEvAo1Y/l4E//KZe8j4QAO7dI2Qjrb
         R9lIZaXxRAScODbY+Ap/nUiV4/hECYw/g0S7McDhz7WqcdOEb9aJMsBbKDi8UfJkJ9AY
         Qzky/WjvSYXZ3X+ucN4A6xx2LqC504fNEEdxaM5sXqWMLyiwILxhI+rER1hAbcV0AGkU
         Qvuh0wwh0f75bsm/oI3xZqTUaIkniQpkXqbFI/ZWuP3uqFFVREIPwYRlAXBma0wKTyHX
         wtLtB9PduljPtEKk1u5hN8n85YthDqKRfn7LcUYKJ2+5bAh1djj2XPToHMux7+Kl67Nw
         CcMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809142; x=1797413942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eIkfNUI9DXIpC3kzes3V8RNhkR3FRpNYAnfQHJjWglU=;
        b=JkP47VN4Jed/W0MNi3b17nBy/HH9p990xq/yLP4pN08CnBJ0iFDN4wErbSRfR9y968
         8lkKesa9CM0yueSNg8UUHcYiHs4Z/0mTGAhHQ9M3TJwLF1sNzFu5t91mFu9TKFSUItB4
         vZQdOeoX4/zLhC3OLMBvjmVR2RhSr09Fw1jRSGeAch+H75dVzNWZk6fgXmUyoqZTpPbb
         5krko+G/KFZtrnZQDahYXIlD7RMRsT7efQlt8mg7J+ZWE11FgZlaZy/R2XMtt+6xjL0h
         RX1RXo9CPhpIDPzESIqrPWusy0qHinl8+XzRCk/RV/VvZmpuQeQX4VE4JzGH2RbVj4pv
         l4ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGmuWo26yqvkRMIC+MY2w07PnhR+iv8g2Z9YSIKDfAV5eTDrmfMVnyyTHDpw2H2Blvns1yUvRgZrKFnuZA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gaoNWkNY3GXK1MM94mhG4K0dHS9owqJhEglThco5Gu3y0rvPU
	Y6QrXSV/ptOCKqg5wZi2LrAEGsQzc3gi84eXLrDQOcEc9X/KTHonosmM/fspQyol4IzpqZAqXC5
	7ebaXvPlwTJRvXiBs6sQeOjvNZB6+sSiAiCpOQyqiUQm8Q+ei410Xk5HKLibEHLdMsbg=
X-Gm-Gg: AZFdTZcIZkGKadj/S/aV7lDXg+ceU2+6eO69UIq35OJI8aGTkYOT/RvRFOuOWWHTKIA
	WE02kAkmi8MOxBshkaYJAA88c7TX0k/4Bm1hki0jPRhs/KunNvA+U4Ez54IXoACkBxWEnx9EqDp
	35nu+sTN6W0VPArMlBl9w7oSp47bypElszEE3xhTkChCwrSw8LHS1gJXDH+sSAXWXp+JWKrbCJe
	Whd2BHoMfKyLZR226xz8F92CzQr8leB4mV7xhBRPRGpyU7pkQlqP0GZLe07w+Fm+mqgz4K68RTw
	Jtamz9lGmJxvYMgqiDEIo36eQEiusGAjuK4z34aT+zCbmqyYqknFnG+3Jma4DTrrRDHVVLbT4AG
	WGxsVccRItDi2xPKpKVO6xQwe+Yge0UnnGkAqJuXIZNuPv2TdGPqnMd0B3bb5rz+Y49Yq7Q==
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628331cf.2.1796809142069;
        Wed, 09 Dec 2026 01:39:02 -0800 (PST)
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e7d98e219mr28628031cf.2.1796809141374;
        Wed, 09 Dec 2026 01:39:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm64833966b.87.2026.12.09.01.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:39:00 -0800 (PST)
Message-ID: <f89acfdf-717b-443d-8169-acd0be52aa42@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:38:58 +0100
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
Subject: Re: [PATCH v4 14/14] thunderbolt: Drop WARN_ON() in
 tb_disconnect_pci()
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
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-15-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1921b6 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=RrsV2TEJT9L6CySx8DMA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: Sw2CSP_XRYf_A-Fh-nU6MXKRFuC5oAaV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXx2SDZFzEmwl7
 0whX5IbrD56/5Lt6fpLR99UJt2HRkbcfHDBbdbTuR5iScC+vP+hm+wVPtHe08tnwPpPhP7uq/D1
 zlNcjLiz92XMlycHsEYlsX+EQ9Lv4w9eaaoxV5vQQ/loBmvs8zjf/mZSeaf8uC+zsPs2guVKxNS
 WC1oCTVRWAZlbWRAndKTHK9IqQFAUSk3VnqujV6vK8IoML/nwpuVyAaM6nUMgIXfucQ8KwLXN7q
 yKlQOZ4TLm6/pLTOt+kuD68mW1MY2cDdTR5svsiL/YzBpPRfXyYOoyCJRk014TygS3E6623uCWK
 OdaIj7ArXFZYOKdyWDAdWEgoTDxGZc+c3oadyNaUqHjacoAijeqIvwdBOLZOq9TR+6JY3pFcNjK
 Wvx6vFe8tKSzjDx6lok/edfYthxO5EHvactcRDENk5tDvIyqHhQZHORuHcV/Xrw8AycLWfcBcrQ
 N1cd5haL/LR1NtclXrg==
X-Proofpoint-GUID: Sw2CSP_XRYf_A-Fh-nU6MXKRFuC5oAaV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX0oPetlBq2ehC
 P/d1xo4LCj1UCIkBDlhAzuc1P9Tnh8h3X8f2dbeWinkZS6esbpRLqv9S/MEOCHPZzb4subj9uAH
 ok0NLrpJQhf/SPVd+h0gnlqoCzsVkB4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> tb_disconnect_pci() uses WARN_ON() if the upstream PCIe adapter port
> or the associated PCIe tunnel cannot be found. This triggers a full
> kernel stack trace in dmesg.
> 
> However, tb_disconnect_pci() is invoked when userspace deauthorizes
> a router via sysfs (writing 0 to 'authorized'). Under dynamic runtime
> conditions, an upstream port or active tunnel may not exist.
> For example:
> - If a USB4 router fails to resume or is unplugged during system/link
>   sleep, the disconnect flow may tear down and free the PCIe tunnel
>   before userspace deauthorization runs.
> - If PCIe tunnel activation previously failed (e.g., due to link
>   training or Type-C handshake hiccups), the tunnel was never
>   established in the first place.
> 
> it seems unnecessary due to it does not indicate a kernel bug.
> Furthermore, it causes unnecessary kernel panics on systems
> booted with panic_on_warn.
> 
> Since -ENODEV is already returned to notify callers, simply drop the
> WARN_ON() checks while keeping the -ENODEV return.
> 
> Fixes: 3da88be24997 ("thunderbolt: Add support for de-authorizing devices")
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
