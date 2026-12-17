Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502331;
	b=WCnr0sv4ytJBZzBRXPlGl7ZhTgkqGIXQAdoWb3n9Rtw9j3mto3Bh/KdKRuGY21+MXEHt
	 fxSUFyPRclU0aiJfrZHaqPsnzEWrSIUqrIdC6D7GGefhtOb3QRmr8TCoJIja9zar7CTYx
	 /HLMvqDya8zi/TEJ7oz+I9o6epk99y5JU+rlccGM4Lf2OQDCsmsWi9zdvLyBBDCwtYQ8C
	 cl9E2FKOYeIYmEQvcJEga5mVxBYLTI0kQANUyPEVlfzH1Zriv2MRy94gixqj8TN+PNkJd
	 VtmGY9iMU5pCQzShYCh0kAyfg7XVjs6NHykprNfGoiQMqEZ8jmFGiB1IL6PcQ6BUgZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
	b=qKvWgGar84RznMCOyRgZmLOl7RHkgk0RDI42gilUwnp7WGh/Q6zgOo4KookpA1tiyWSx
	 j73oyx3LzAtt59vvduRrIcM1GeVaK+lHGWXPHLh52b6pVCXlhpSeYGvQ+zZYMo2Rabr6v
	 gnIFlz8ljsCFMEvVffasd3pZRCzzePhLinQCim2g8zJpKfxolgtLW+2yqZKrNT11k+9D9
	 gucN7qRP5EN/qpM4Y202KFYyvZRzmJuYfng2oB0ifYIIJ+dHRDqKB4lKfHHmhjbbNhTZU
	 8qmGP2t8NP/3Cey1WTJ5kiUruRRWVGwKioXq/IL/G5z0yK74bDU7WJakPwUwPHLBbNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P+YNHi7d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrcXeNSm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7975606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7975606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P+YNHi7d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrcXeNSm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2Wb4071294
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=; b=P+YNHi7dol25sL/+
	IJzW7JRrLEPAIsUDkwJROqENX/8o1XRUU7/Oqqu7XRgx1CF9GeeD9/WXtx4ZG0v8
	XbnrrPNfb1pylmmxabym7fIMruOSz2iBtob5104SrSpYxfs8qYtm9dnLxt7t7Rz9
	p8bgDkJJSgFc50N3AyJX7OToqKv0nLJpDrFTnjTDNSLXCmmQ3J2tLZyGzC64Um4R
	8z0JSoRMl7bCnf/TuT0c54RtkhavpHyEzjb4B3oROuunriJj8LocAGSUOz3PPqCQ
	W/eBYAkZmK6GbMzHM9eaP3K7FaU+NnoiADZwOSiEW3UUCZJN2Bc0Bp0RrebI1Jlg
	F1RI5A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4g4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:12:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so1540841cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502329; x=1798107129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
        b=VrcXeNSmHnoF/25DrF+9xTX2im5dlo7EbwFpP3ZQzemwcgCKC4HLakcBIRPTxFglPY
         7efJ1gOmQAEIgkXcqUWs3y05XbrN5lZfPwoGKEZ3NmFQiAiYldJG8p3uHgsLqFbVyV6N
         VrFOTm2oY2bvnCg2jjfYXTanDb9WXB4ZY6m53uH8K1KkjdZ/bfRSEGs/3tCO8xU2ZzGb
         r7AxQBwP/AXLBHFHQDM4iQZG2GdWbpldTQlQCLd/67Ntp2woRyGyazPzPvIXgj+6MAJm
         66Ws0hja05fWVCFouvIcCQ9MdP/EJdvpvvKlp9OCz1YfvChCsgvgyY9ab1C45S76jH4J
         JlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502329; x=1798107129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
        b=vn+hOVRB1fqC4Hg2k9KP4X46xbqHga00Ep+zMBpdy+1/cqjBWGKvqF5GTLeet2U3C8
         06VCJEk0b2G1KGKdKDfZWzFl5m56396vXs0wiDakxDO21PDuy/HCni42cvOz4FfCLJ5m
         ehrq8j/+I7QSpBjfKQ+k8VmXkivPqWajGRBMCahr/4Soh23ip9Rvoa6+2cGGEPRCYOcv
         Ckz8eFKbZAvBVQnsZL8PCodKDdXqDuPg42HP07EDIorhnPjCC9ofvnzf2SyubQObo68p
         1XKAmHkxYO0yHfzIU7YyENPNxiKCP0V0b8YqvwTUIi9ir+VryugQUHupBs0SwBVisaHn
         5mRA==
X-Forwarded-Encrypted: i=1; AL+hErFpp+ZZWjY8C/8e84O6YVhjOpKCNY4K54tPssGelIR2CgT0D3bkNFkQRtBnq/M5FXKsluFDbzwiU5wc3wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOJCb74hznEwivGaIkT9undgunjGG7qvrpGsKjwyxvpQvkrjOB
	yC8XzDdFbBp0UiKS/bACrSP8toh2TtvmVqF/ontHOkNu+Cs5qRDARN6vDEPJex30ce9o2ET5dsf
	Kl0OQhRJEmcf6A2+DXNG0IyeEKwrIrYH0z6gheaDZ/RttB4FOL6CO6Aw766RvdUxNUFPuhPqDul
	4=
X-Gm-Gg: AZFdTZduIfJsBhKrBRPy4MPVUTvOX6wRUBTIq/3qheRLhw6RMAf2+4aeLF6/NcpWKXo
	z/ot6Fy/j9WUKqmw8upnd5IJ6EhtT/mq6t49u0TNeHdFyDDGJn5r/uDtC1KnxTVBxp8X0aa066j
	ErbaBBxKlig7eDQTESKGo1a/HBpsRFW/5FaPPQjiFLe4VeXhQt3DOT6WMRn9s1QIXLfsLFpXS1A
	fRAS61NGpSv4bGKm1E9TQL3f9wVqFFnQIKNsOlgkNW+3TURCbVIomgPfqdURuMiB4uvE7zSOqfV
	SWYTbAFCDAJzClBOWrzM4qR8+R1/C+5JxoSQf1NRTKIlHXPQ2B7urRhgBlBSQuAsdG1GW4dU0Lg
	v9J3wN2HZFjvQZelJvr2WDePDNjdkySU8jcXMC0XFjM9wp2qp+77DxsPEstaKS0vI+yV7NyeBxH
	9z80+axw==
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr4158751cf.4.1797502328966;
        Thu, 17 Dec 2026 02:12:08 -0800 (PST)
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr4158401cf.4.1797502328529;
        Thu, 17 Dec 2026 02:12:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f14867sm158162366b.85.2026.12.17.02.12.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:12:07 -0800 (PST)
Message-ID: <51815f4b-f5e2-475a-8e8e-78b8585cd7a6@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:05 +0100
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
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
 <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8qk9GdP69Sth
 jP0vIpTrvcHbomRYynFD/unYWxb1AWshKjulWoE75vZXCng/tGPnKrNaxJtSOtaXFJ/aXKNDlb9
 9I2nrmNEy7umrWvS+J0U3aQAF1z+v0qhIAg2q30trh3e5NfRnY6zz5Y52mRiNdStIFOgJZdr7J9
 DPfK42jSBgfbatJ8Jg+FtQXZ9nUiLKbZKA5syckTCLxS8Ei6JV6SuNA2Jb7lep4EM1pA/kuJlUh
 XTIJ55s/4CyOMOsZSVjVdH8wWy2A5V7Qgmq3p2SV8EdlP/JLxVxmK/2jalNT72JY3HbYIpnUrTW
 e0t+mHcaDUNL3FJipBgkqJ7C0d0cZaVyaAmWrKuWL+0J/++6N/GZmx1rf3KjLiEyIM+pMAs1W5i
 gIPbQYyPNScZCnfLkmrviWYnFiH074B3mXN/wqUn1JzB7X0QuXlw06lJ9h6BoOXBXyznRdL6Coq
 e79nzUmDOc08KN489ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX9fOnEu4AVcN0
 b1rnFYpmxUhRNSa/J9CnqbZ7VeuWSSUM5HqVosLlVDOuO1CdhS/+pAng8598kGLl5IJ7qJIageg
 dKJTfwDkIDm/gN1Aawdx3HP7tIG7zrE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b57a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=EqMYrQhDHu5staY9nacA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: NboV-RsWg2z3P17XcW27pOdA2Wrl4mr5
X-Proofpoint-GUID: NboV-RsWg2z3P17XcW27pOdA2Wrl4mr5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/7/26 2:33 PM, Jeff Roach wrote:
> Add a device tree for the HP OmniBook X 16-cp1 laptop, based on the
> Qualcomm Mahua (Snapdragon X2 Elite, 12 cores) SoC.
> 
> Supported and tested:
> - Keyboard, touchpad and touchscreen over I2C HID
> - Lid switch
> - NVMe SSD (PCIe 5)
> - Qualcomm QCC2072 Wi-Fi (PCIe 4, M.2 key E slot)
> - Two USB-C ports with orientation switching, USB PD and battery
>   reporting through pmic-glink
> - USB-A port (usb_2)
> - Webcam on the internal USB 2.0 host
> - eDP OLED panel with DP AUX backlight
> - DisplayPort alt mode on both USB-C ports
> - ADSP and CDSP remoteprocs
> - Two speakers (WSA8845) and two digital microphones
> 
> This device tree was written with the help of an AI coding assistant
> (Claude), starting from glymur-hp-elitebook-x-g2q.dts and the laptop's
> ACPI tables. I reviewed it and tested every feature listed above on the
> laptop.
> 
> Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
