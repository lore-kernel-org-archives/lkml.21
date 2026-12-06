Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520339;
	b=TZ0tqgmvBhRd+O72M9Qltbs4D6RZe4vGzMxLd3XNGUH7+EBF7266g7HtjekUxS78tQKb
	 41xSx40E0ljAh/LwLmoNhEObaKs3C6ojUJiRNdbsYeB+BoM7Ot6RI4MbwSPaClX1q4QfC
	 uBmLTazuYsNppdG/B+ESIkOjJ9P828K5exMjCxlDO3MdvOG9qJ9dbYRVBHxdtIbU2JH3C
	 yOq1I05ymH4OqRKe0VW7zOxSXIaLMFRj8XhgB7ivfIlnS7p9sMovCYQ5B7K5Br66pFCex
	 3U0GMpEQvbsHkP8cRl6rLb08Nopl2dbZLV/729mRm3SOjYnOldD6baiSw75mg2oAryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=;
	b=mraf9X1X+bPxUDlF/GwOpu0bc5Q3Jj1GaQE0RzzOuBBqe2n/2H6nEKDuP4gxxJtLeDLe
	 mVIAaBn3sagL/XkN1Cf17AJGtz4jdMNzyL42hgb0tThtwxi7+m5n/el4dkJIno8izqw7Q
	 jfd6LOkXLi02NOydAHNzLb4krUPcHWdKpAI9dxP0xf9SkHleDEHCWRF6x02gLMg6UgtZM
	 koT2naT62kWSvGMKr2/QnjXXzVRBmPr1NACihWLLu+5C15WfZpAmNrD4yZwVovUtgs7uo
	 agov1b+mfApSDaA3tqF8WhxmTE/bBSLuwXcp9jmqMSNe9XtLR7nQx0c2Bfu6Q5Pa3zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sz9utbmd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IR1WgB3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B0C606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sz9utbmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IR1WgB3G
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na53r3216925
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 01:25:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=; b=Sz9utbmd1KdYMSrq
	RxW3/2Jk0m87tmAuWpU+54d1kTI0lGcE+rsHVvWRy2oKG522U3Sfpt1M2mueqPLh
	+9pqUrxj8i86//CKytRI74z4kHxS9BKGMa+RypSwRi3zngHQ8at0flrbFV4Q5obO
	cSfX0X2wi6Pfi2v0gGR9eH9w/1fAEhN1y99OQbdIfkNG9dYR8lrpKieGWcxS2NYM
	dL/uPbxduCxSIwWPUBq/9jjubh0jLptk2HGK/1qX0LYalIFBjNC8JCpxnAnXWRLN
	zxu5hIWWt/ESCDK+NNd/QG6fgFCLOIAzKPMdSsdCIZSd+gJ7zst6UQvlaygggO/h
	S0pC/Q==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc2hsp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:25:37 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67db2bc1b82so2679215d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796520337; x=1797125137; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=;
        b=IR1WgB3GDjIyABSCz+BIkyAF8x6cIAycbRS3u+wU2qB1mYVdUr9rtGXJm9wvB5bXUV
         MDs4iPJFa9SauYnPWPauF12CPvm40I1gHuOVXRWPjZRTNm2IQKFemURAI8SzxvvPWFVD
         eH4dJOJRc6TjTAUBxzw78UWWOqxj/K2yM4xtPxncw/6sGE9I++ufMa9/X0mw0O0ZAxln
         PYJuMk3YKp0GZaM7BfQXGhLkrGmmOfht01N/7byUs3Euj6HAKIE77vStXfvsyxS/ZWHE
         cJGCIEG4CDI+J7nWpEobK5RMnd7Pts0RxVdLZksEInKfu2mCbe58ZiE/fnLdG/D2I1YT
         sB4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520337; x=1797125137;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/FBfxmUGUAm7Oe+uh+VwsZFohLUgY2EeOSJmmugLbU=;
        b=wWrJDMFByPhd3MluvTFaT6zlLzA6jWy+ws8gdZoyIFZ4VlM+4dZ7XPGjHjtEkinqCf
         3BrBQ+k+ekZdULkstWFyp5iBQ+WUpfdRGNeLjBD0eiXitBRTjCa1fQGziIuWvtysp4uA
         mMfsa1sWqp6VXf4GTNJd0dURzXgYzddh3/4D3jwhV10KHKsUQAEI+Z5CtCn5ZeM3p5ih
         tClUWbIR619h7DhbLBR2fbeovSWlUFieqhVsLlBgBLDpzdi0oGDf+UN3eT1BFRJWuApI
         HWj8WGV7VTMoUBSurJnPbWoDmEmhQCrSJAanYhaFNZfSmfsYc7qgBlwgcGWPeZ+1NHxi
         +f+Q==
X-Forwarded-Encrypted: i=1; AL+hErFLAqu4m3N2aBIqUsmualY6KWIqVCjEr18h9Hi1TGin5SppvWBK7iXp4kc/s1u16mgH8nssk1s45QDL9dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjJVRZ7j2pZkU7pS6MIDOBloMiP6Ixmbj+Xd8ecTw4m+83KNYr
	MCocl1KAIiKPz/N5GFvrjwBv9oWwfHrzXFj5zd6EMW2lTeolKJvbxwe+IDFFiMCWUGmTgBs/H7R
	uI5q02PaLbCk733w0qRSXHr67uMQnTxtfzIuD0xWdrce+kMynm6xvcu8INdRbwvti9iY=
X-Gm-Gg: AZFdTZfXadWu5f7zZMac25WBqpRBWBhN59eR/jSozVH8MuPSnm7LmAtQWzGbogaI87I
	+PcKWKjBn6r5ugn75uTz/6RJRBOZjvpvkSZRf5PN6a82f7jRQEm998qh7GvqY6IjnjFmOVN9G64
	Wbnr7bjUn4QMZh2J1s9T6cl4g10duTP1EUPBybV0MMgRvJjrWinynXbNANBhr4Pbn2N97XZMqui
	n/Ygf9x4eTEe1zutoR8i/QTZZMeo+Xf4k0UbEdh7aYmfzcBz8U7cL1xnT05uys4dLAuKkUoSIwW
	peKzkKmM3lErZmBU5fj0HGnYKi+PszydaXgFTs3qqmgO5ICgL9ppOX2L4TC90oImTomvr+rxCQm
	dzCom2z/0scTvkGnvZv3W7Yq6iIDpVaAABoxayx/BDIUt/qWvK21jEKsopKFud+PV7Jtkl9oQf/
	ImYd47B4P3BQ==
X-Received: by 2002:a05:690e:140b:b0:67d:c165:7f0c with SMTP id 956f58d0204a3-67f6f54751bmr2975436d50.54.1796520337345;
        Sat, 05 Dec 2026 17:25:37 -0800 (PST)
X-Received: by 2002:a05:690e:140b:b0:67d:c165:7f0c with SMTP id 956f58d0204a3-67f6f54751bmr2975425d50.54.1796520336774;
        Sat, 05 Dec 2026 17:25:36 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm2935663d50.22.2026.12.05.17.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:25:35 -0800 (PST)
Date: Sat, 05 Dec 2026 20:25:31 -0500
Message-ID: <5358d85eafa2046cb09bcbfbb36f8a1a.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Andy Chiu <andybnac@gmail.com>, Zong Li <zong.li@sifive.com>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>
Subject: Re: [PATCH v2 4/6] riscv: hwprobe: Report Supm only when available
In-Reply-To: <20261110175048.82208-5-radim.krcmar@oss.qualcomm.com>
References: <20261110175048.82208-1-radim.krcmar@oss.qualcomm.com>
 <20261110175048.82208-5-radim.krcmar@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfXxLYM72Wswz8v
 a81DxAbSV9tZLJXqzNkiZHplY5fgl9GdxYXFWFlDM+TOs7s/jQm+fv/gL/A7vpKLcrIlEF7WQVL
 J0uK43xH6lAPVWc1kSptvcgqVAbML5I=
X-Proofpoint-ORIG-GUID: MKcTFCPrdl7yXASM3BNkHqHARkU5Kf-n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNSBTYWx0ZWRfX11rrl6d4egFF
 Y3WvFaR/LH8QaknftcLbADEjuytsf6MuwS0XuOAF0KmXwF6S6JFFWo5uwlyWpFzoe9ujZL96hJN
 Bk9t9+WYsAhiXUywXe+Zxx+Sk5CSaOOreK18ZQ4xisW2usBW3xEzwZq63fOt+GxxWWMK4rk+L9/
 J3wEgd1T5NXxK2GgCM2e11Ou6AJ38DIRuzRmuBlSMGomlEE7NQ2kGgaenpCmkHyHWgf5xo/uu2c
 yQvNhyv7VoUtiex/spY0yajzICtR9fGQc1iu54TWQyA0oA7WajIOwb7kpHer6e0dieFeJPSZqkV
 oW7c23wrz0SXljhAl3Lwr+EyNc3tk219H3YJlnZXcnTozFHOBw/hCTCYnejkv5nEPBOBi9qjDAK
 x6klYu95He3fRsgHDJAWQttTUQ/qSaLb3tczgBambQX+quJYEypzNj19MW2jwgsyiIbE2Ay6CSU
 THIJIGtJ6uA6Gfrw6EQ==
X-Proofpoint-GUID: MKcTFCPrdl7yXASM3BNkHqHARkU5Kf-n
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b14b992 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zFM2u76Et1tys7xqPTwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060005

Hi Radim,

On Tue, 10 Nov 2026 18:50:46 +0100, Radim Krčmář wrote:
> Our facility, PR_{SET,GET}_TAGGED_ADDR_CTRL, always returns -EINVAL
> unless CONFIG_RISCV_ISA_SUPM is enabled, Supm is present on all harts,
> and the user-mode is running in 64-bit mode.
> [ ... ]
>  	if (is_user_lpad_enabled())
>  		pair->value |= RISCV_HWPROBE_EXT_ZICFILP;
>
> +	if (riscv_have_user_pmlen(7) || riscv_have_user_pmlen(16))
> +		pair->value |= RISCV_HWPROBE_EXT_SUPM;
> [ ... ]
> -		if (IS_ENABLED(CONFIG_RISCV_ISA_SUPM))
> -			EXT_KEY(isainfo->isa, SUPM, pair->value, missing);

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
