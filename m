Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585366;
	b=3JK2b1IY3PjYriCWQcFLZ+IlihgOm7ZSUWon1BF5ga/7BcTv5sXYvY8z4xtp58rZo0i0
	 lctrT6sa6zHez+r+14KmtXDkQ/Tv0IEAzkRYHy9KXs5axvke/0iUla5jlK4W672HJQcv3
	 nMvQ9zq0ASnOQF7XE+saXels/39Ow+7LpucooJPDwFuaFZPsSyWD/qrASEv+1APcMAEJS
	 PhvJ3iuUP3ZXvzR9T1A2ZTfgXpMiDPFqBX9CDk4uR25KWmMAEe9qDTsbqi3DHQTQzefnd
	 8Jge2fh5NNgTmjSu29AzMWcJJ3Tsf+eQEnnS/uEBNAthK2Ax/wf48lzslfECuGlmHzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
	b=sVMnGRRYHOaUq8sVuKyFlOBhr2gzoUDjPRUONKVrW3XKrKdgceT+r0+p1iXJjSJduEYz
	 YluxyIuWh/Qs5vKtvJeBu2aGhEcewj8WiTisDJx9ERF1tcEzY1/9tV2s/fBUAXX2nNToF
	 G9Ds0QFngtbNEE/yX1/ofJpc3Qx+VNfmtgp5wGnTkY13EaLa9mh37woh/OmouNPcOjgOS
	 Ft44/j0BjjBXSLyNzTg5zP+WHaQ3KnsgZ6K2ATN/ur7VhRwy3F8LT7WXY8jkSXb3drlMM
	 WX4aK96F7A8i/wV4DVfSgRuWceE2u0J9UblzOnJDqHtN91YURH9ipm6YMY2S4TxV2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCN+fj7q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lI3m+g7m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCN+fj7q
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEU91837686
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=; b=lI3m+g7m50wVZBE6
	OBWI3bfzwNT9e6PxsT0pD2HmBKmtTKQxgTt/wntTvJAr8KHCW5jazTzl2BZv5EN6
	NFJYBzX6Ey87AuROINXaq5ju/Zi/lZuLs/6+diKwMFsV9K+4lh91uqjxvhuIzeFB
	ES/lSABiUPhjhNi2eBTVruOsCmh8TiOiLfCrXbeMKc754jLhRkT6shexFj8FRoQl
	kTxigOX3gAzmpsLMoQrzf8gKnV2hxW+GqhnBdXtfxflfdU57Tvlvm/6juiIwOyza
	lChlD8KCsY9v3tB0wgJT2FIhjQ6fFl4sk0tkHfjBoz4zekRS3Yt5kx52n0vIS0Zk
	fkEJvA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1ufa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:16:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so4140231cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585364; x=1798190164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=SCN+fj7quLEj0XJNnTg09UVgMrqiJsE9/Bd/4EVQcRtJ35r795wz/lMiIr4CvoYwZU
         8s38y/6AP1kMGL9O/s618sItlcm/9A0RRInFpRvvPJlPewadZBfQhpowoVyq04IA4e3Y
         VifRIYC7K+2OmnEvoUm/ZNVYE2bSpOvDX6B6SVeDosF/rSOSNRARKxNMOHr/EWxEdROo
         gy4AsB03TVROFjHrDXG/nA9RWqR8SwjDFRRzvul+WqLQQ7TvWSCCqcFVKpvOJPScm0B8
         voMpJiGaFtrsODMNws590ZWaaFg+ZEUFIRvUXGwPt5gT9UF/wPsDGJS83fuhmpE4baFs
         fwtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585364; x=1798190164;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pz1lCz6ozRz+uoMI2W6ejIPPfAVYB6sjZiHDHDpLb1A=;
        b=v6+zROXbb4SRsGOjmB0/6ovQK47S/quQQV+8HZxJn8ioLELqK0bQxhBkBfvBRsTivd
         /MxX4VxWUe2LvWfRZgH3/np1llUpBQn5xRfZ8Vxo16C7JAUXVercAlgX/iZGQgEZ+swd
         6Y4RTWt6sEcL3kwoe2iiqbXlFHoarbM3qBJv0oM9K/mIA8LfAuJRkIWoMPpMjlWhKXH/
         d4SWjy8XlPHrgkjfEd8ywuHN7/gXexmkKJBGN5EbJxK/LghVMKewX9O+egg9RN0dunog
         ApimUg2FMJp9VhmljCzA1pVWg5TEeFvN7N4IUmPLmSYiKfLhgdRckkS0fwdHHedD09ub
         v3WA==
X-Forwarded-Encrypted: i=1; AL+hErH7NsL6bWz3+CKyYdX73Q/87dEUejpFtQpxk7DThoPVQd60hwtB8VyF1Rv2Ct+jaC/YigVpIwW+fh1vnHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0N9R/V+ek7/Wz/LMipnloohyhxjeVglvPzcZKEQSV/90sw6WJ
	cZbPyQg9xGEy+0taNnj8FZwkjM+aN1Mper6mVJUa2d8mDNIj+lBJ1vlW7D8EbZm4fyzWZfkL8/N
	lKU/ZY+enXrj+gGq/rg6+Kirul3H8rZfam/axvatxxcG/IuZ6Ye4nX1knKi2Et1Ji144LgmtniM
	4=
X-Gm-Gg: AZFdTZeW4ERPESnSml6VF9wCSYwZTAuAh0JdqjdJ+mV19l0irlfrKYV+rspXKligzeL
	CuNJHQd5mINXOs3rv4gOEGzqhdT6rv4t6aZa5Gdwktg5UhTedIE/H9bZcHlSFyz8th7Uq215Nt9
	kcfN1hWzvzFqSaQu0eg+VBEWG4O8MrkqphtsOeqNU9SDsl/DuJSHEBdYGhTqWXX9/afFR/mK/3H
	++IQwbfl/iy4fORs9JD+JBSGT9onrjF5anuVXh0v6tuLbv6yOfPE5ffeznu8tT6qVYj1NG5YC0M
	1Vnw8itJtGkKFcTHit4T72m0MGvrqpZrot3zVKbYuwR1sUKJu2pQ8zO4afA7QoWtdeq8WZHo2KC
	jRS0yKm0Qo43AEao3xv/bNqaZYRu9yyzEWda0lVz3JfF6AqeVFVwZ+UUZMzxyioryroY3yIsjvh
	97DDSdqw==
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482301cf.2.1797585364191;
        Fri, 18 Dec 2026 01:16:04 -0800 (PST)
X-Received: by 2002:a05:622a:a8c1:10b0:560:25fb:d98a with SMTP id d75a77b69052e-56050881af6mr78482011cf.2.1797585363829;
        Fri, 18 Dec 2026 01:16:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1457104a12.32.2026.12.18.01.15.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:16:02 -0800 (PST)
Message-ID: <6e6bcafe-8b62-4844-adc3-86e0d1f42b46@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:15:58 +0100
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
Subject: Re: [PATCH v5 02/11] thunderbolt: Internalize non-MSI-X interrupt
 request and work in NHI core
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
 <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-3-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24f9d5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=tT3uqtBeoT4Dnah8c6wA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXx5Y/1FSYDqWr
 6RqCBTUFA8Yw/IvGFtb68H0yxOzOczS+M9exg3nSGUvzV7NW+zSBy6wgxBTxbRkHfcC4exCiWqH
 YoZrUoa4fsCC2RB9U57Qv7R1ZBeuUm1rjdhJA6REEsO/PJKWEf0Mb87h3w3oUxdRknHMOj95n9B
 gR6pYSRmJO2R+ssCOVxYEf9VGnCMeh4H+Mh4+8C9hmEAIUxnik4KOnOsjaPHRrWpoM64U98B5ad
 otB2TUXDfgHblPxBEw4r3Jt630hg7GJAvKIRCTvQpTyvUgPN4BUVtjPctzoeFfYnRQqDIdsY3DB
 iOTWIHBkDi37/slHsQQeHVFVmRQI0wS1Tdl9cnq/C1ybFQ2abkJ7h9oYaYdOH0OOl+mGf2Vo/hh
 7QWC6rzVZnI0LP8C9rcwGEbWt9Sb28C8ef6Lg38tnyxwcZHCtSYAAsV0+a8lW3WIWpIz0N25elx
 udw0BUesEzdEEYwkulw==
X-Proofpoint-ORIG-GUID: f6JCuU2_KG-XeG9FSlb2zP7MSX-95wYY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXxEhIso6pyBXk
 BXrqmdv/QEz+IB8qM61oW35W3I24CfATmKOC6hcdEdEutUsOD98uFLF+eSIs0G2vetBP/eJRzpD
 xYhNnCjXAwp8MEbByXiMQ/SRpsayf8M=
X-Proofpoint-GUID: f6JCuU2_KG-XeG9FSlb2zP7MSX-95wYY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in
> nhi.h, and requiring struct tb_nhi_ops to provide an .init_interrupts
> hook.
> 
> Since the interrupt work and ISR only interact with NHI core rings and
> locks, they can be made entirely private to nhi.c. Backend drivers only
> need to discover and provide the IRQ number in struct tb_nhi.
> 
> Move the non-MSI-X interrupt handling into the NHI core, drop the
> .init_interrupts callback from struct tb_nhi_ops, and clean up the
> declarations in nhi.h.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

[...]

> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       "thunderbolt", nhi);
> +		if (res)
> +			return res;

Nit: this is now silent

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

