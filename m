Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808158;
	b=E0cy5XGJiQRl/gTL6Gln55xjHh+RScsX38mAhW8MWC8oALbUmrxp/ZzQYPgI90JqLNXL
	 z6vSxQoafDTD5zs/VeNPGLZKWFsbXW8VAlNA0QGQmEOtP8f2WUT8BLgbNsb/Re9MfEBkp
	 hXHHKoVWJF0CP2suamrJ/m/CyJBL8gnwAntjx/1xk2SB8TGXJJKEhv5O0sRidAkndeY0K
	 B28jysnakaMgrJCxB1Lvq+T7CxmzhH6nPLuzj4bt50Lhk9xoH7ceWNsCRT02UINI+P++L
	 pWyQcnGWf6TxlD5B4khAObK6xv0lJn48yTn6G46+O1A06lMT75HyRPOQnii5CGuTtrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
	b=dTyUIWXQuvtMhkeWnGekzZiyoak3dWl1+UTdzO8ERg+9yXaF9/Jff8hise51GTDDC4pD
	 xLswdYuriELlBgPLf9aNDmItrlwlCj0CcoLIoGZsMtcyTX7nTxgS/ux+vcWbluyM8738U
	 YhowIecqfC7tlPR2LKFj+Rtj8Uon3uhRpBq529uhTub+SZjPWiQgnAniHcBA4W/bLzLSg
	 LPvd1d/PyH5Goy65Ryzhj6NcjxAEQs381udPLcg89UhFZC4VKJ/b81OOFix47rkiUMdv6
	 VyLKaHaN1XwhEKUetdp5zWCO9cMhv+DSXjd/ZFahGbCZAL/P0H1yHAq7Yv1pvl82xfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEqssIoS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B08606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GpTxfXKD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEqssIoS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aCSL502687
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:22:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=; b=GpTxfXKD67VOqqe6
	OLYYlxSeqorQtPWCteXTfEXghPhy+zCDM2UZzqUUzX7Nx+gnHmymNrFfW89owcMr
	qzHdATGp3RrxSr6NT+Ry5hrwWnCGwomQQRdMGoz5bCaMHDdVo22qm/9WBdbitDCf
	U19dHRqGpW+sGohKBax9INq7ZphSIlvlQP9tsQcw05S82i5P5PKZlqZRl9IjqrPG
	vj0cFTKsAkkSDq0U31D6n54CuvTccF5AzDtv1kC7yHuuWxWhspmGjo/46YHzBb6l
	p50IWNUgQii55pcTYdud4wscdMiUKwVk9Kk0Lvej2TCGoezcY+uXopsx51gRB3PF
	jkSyug==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmsfw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:22:35 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so2002141cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808155; x=1797412955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=UEqssIoSJVA0jP9LuKlSkl6pIAXpBf14UD8+0yTklokWTjj/JL4GVbGjfsdbEsa/jh
         Xb4rOmatBCh7q58Eu3OYsZcA3zDi3BMAdCqXYPd7UdcPIoIqt1h4nAbLyNZVvUs7gODZ
         IPZyR5NrC4CsJLcZzEBC+kBGV0Qgtu8QVxh8sl7xi27/V4eRojtl7hlT4s5q9ANO2odI
         tWs5DeqX0NmeJkuPpptJfbTR9gYe9+Oz/i+YcS4nStMriLVvJRxOjxZggHJRwiHE1BOm
         b6NpDkXSrFvIWQiPVBR0Nt7tPon7Wy3bxKhpN+XhspxupTS+RYoB8WAp2eMhPklTA2DK
         UOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808155; x=1797412955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=861TK7S6xGkm17eHRQu1tgWR/AxqXn6Y2WwnLxLfamk=;
        b=qFzlZSzborpR12xXHV1372X3P7rZ5jWg6YpLUkjrGaqUVl3thoJdfpHAmQwrT7fvgE
         SnsT//AK+phZ/WipPl9l2EHf9eF/gQXBAFfAnhw2szQrPvZY0WLcAhul/9fy8RGz3Qdr
         Hdn1/Mn17umk707mQ3YSr2Kp5FtH4n1ewEtjtBJn+xmC8jM2FW0FuuO8/DemjNFWH3E3
         0lfZ+xF8wUri1xn2mSfF6XnitZNZSmI/lGy/UgWw0QTY++8BEfVLA87rKdMVO1e+6emi
         Jew4WQtL6Pz3uF7U9rdPmxJCArq0DQZ5EW4IZuqfL+zgK+dQdJ55OS4qN0+ZfqqAIM9y
         NIHQ==
X-Forwarded-Encrypted: i=1; AL+hErHVPm61tPmIBwjWmow0UWLO5530iXWtOyK5dlAALycSc+dd7MPUa2ui/+gaW8zTaTVxbx/KZW9KlOy9PfQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/BGUVUnzhJqPuQgt5TaQ/hxTigp9mbK84VbMm7JDCpSydtjvY
	/wi1flVxvUsDTgMFNwtd+sN9NW4XeUeZukozYWVxRJi82hye4tx7YWhWkE/VXhV4ix9iYkN50Nf
	rqyQFwGxvkyjxC3WP3TsX7M/vGikWOTmW7aWd7FU+9RNtX+kVh1IELVzlL38Te9GFs0U=
X-Gm-Gg: AZFdTZdJvvGAUb2T1XQxUqSLQHcO1/0ldDEBbBjLqLFI3SsXjp8dsP2tAs5ERiL810j
	ilPUyok5dPMd8raM6qkasOTcg3zd+iecGntYtprAJzffHi6sApeNXLCmvEPYYG4V7hEHLMnFmUd
	S1LKlr+g8CPNyX4xc4T75d2hDuFqf90Ayca4pPsA6xAF4RlI7WqFZJbBFObIdOtnF/7PTXxO+XK
	T5pKLjIoy5V7rNq+23+4zjRbQ69f6Zpgc2ZUTork9yj1vPMCHuUT1DP8TO2TqN9vKHikJmc8pGO
	d5FO9lNDDXg/M08srbrs6yFvSlbixicJhNgFKKF+ADX7aa+kag/J3z3cNnN9GOLr9NG9or4aX3X
	KEIczdh1WofLSddpngHMkPaGWc/JZ/lrO1eZUCxPGsiJNjSkLcViLCgRRFg3Dyu8bwrnlCg==
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787561cf.1.1796808154948;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr24787331cf.1.1796808154480;
        Wed, 09 Dec 2026 01:22:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm61939666b.37.2026.12.09.01.22.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:22:33 -0800 (PST)
Message-ID: <638c6e43-7146-4d27-9ef8-38254e4e5932@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:22:31 +0100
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
Subject: Re: [PATCH v4 03/14] thunderbolt: Internalize non-MSI-X interrupt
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
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-4-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b191ddc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=mpaa-ttXAAAA:8 a=bf3effRWAj9pZz7wnkcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 8CRprlZJcIdODqwU5PhSXbMRGt2WM_Fz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXw8AX0FHQR5oW
 8dO17qVlH21wGYfoWwAmGBj07XrVyVA1ZffSCXMroGygDFbGFrgfaswalTx4x07yqQXNu8bVFRH
 Vk9X7sfdpkj60K6l/CCqIfTZa+dYaEA=
X-Proofpoint-GUID: 8CRprlZJcIdODqwU5PhSXbMRGt2WM_Fz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXzjcpp7uBxRvq
 WCKSyrb+Ttz7dj0s4GD3Q+2jvGkRqZrppuJXN5ykoIYymDLei/ja9N4yJzu23cj5IyEEo7X5Xua
 z+G8Rc5JZmDJX7Tp42HiIJ3qEv0Qy/EMn+Jqn8wS/RMn28dhFBKGc4sRpQ9Ls1E4IJjcuabC57v
 kvMHd7AvkKyIaITYZDNMyrcgyHGOe8ogcmRDDhZZ/JznqP40QHnPXTvYaiw8ZoXQpc6i7NtuCl+
 Ma5Usw/MdcKhxGB4SF6LGwPN22RtuLoi017mHR+tTVru/Tsf89wtnpWVTx8rGppPf0oaBdfouEi
 QGXb+cUv8DjUI1iSArCSkexFWxkhgLVXJRJn5qAWCT2hRs1w94MREOmJH7mmq6zA9t3yRBcOim1
 J9UcxYbx9OUhTx92XTzthjBl0hYtENam6pNrEZLG71ssdqsXH90m6eaWZN0ZpgaQZzhVnxiDBIg
 zu+e6qEnzuUWt6tYZEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the primary interrupt request and work initialization are
> handled inside the backend PCIe driver (pci.c), requiring nhi_msi(),
> nhi_interrupt_work(), and nhi_disable_interrupts() to be exposed in nhi.h,
> and requiring struct tb_nhi_ops to provide an .init_interrupts hook.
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

>  	/* In case someone left them on. */
>  	nhi_disable_interrupts(nhi);
>  
> -	res = nhi->ops->init_interrupts(nhi);
> -	if (res)
> -		return dev_err_probe(dev, res, "cannot enable interrupts, aborting\n");
> +	if (nhi->irq > 0) {
> +		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
> +				       dev_name(dev), nhi);

This renames the IRQ (which is fine I suppose, but it's an
unmentioned change)

> +		if (res) {
> +			nhi->irq = 0;
> +			goto err;

Sashiko warns this does a nhi_shutdown() before init()

Otherwise this lgtm

Konrad
