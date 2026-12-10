Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905175;
	b=kO1VpW9oSrhm4QMBve9x+O5N5JAaupHCT11VfY2rhXblm65AqF90h0kPC+lra6hyZhlX
	 ouGVZBR5NOkGkZv9B9tN46e6n0AM5GT40ux143byoiLZJBS6VvPQKfGutxKHAo3RL1ui/
	 hbF1ArQ8SaUzhsnrTn6RkV3XNQKgiSMWideJb2rYs82aMKXTYyEibPt0unJWltvj4FMtL
	 R05Twc7I5tkY5CD+CEnN6PVhZ1Yzmz9gHVA1eG+kk+k9UYjtfIyMU96UxEtLMaNic9DwZ
	 8GmfmQdjFmzKaxwCY3JfrspUQOSeHjhiYW/Vf71W+/CBHDPxE+RSHkk+akInHsKPthg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
	b=B30BoLghdVy3DKfq842xNzqnVy/A/nkA7lqtPJBgAIBTEcJgHkSWfHr0lX4W1fEEoeqw
	 aWxnh7xwkFs8QrddnaebTtTS65ExD+L0In2C2aiJMUAGhQnvoLszeh0twt7RCkBVungRe
	 POyq0IeLNCfcs+YU9Uy8+VY/AsuJpYWE//K64YFqmRS2vpp6SAGeBBWi2unASjuT+pa81
	 0h+S8P+ro8Oc8F9TNTbiQguKSg3QKL5FzoH73hf03b7CO556/PpPyDBLPPD1GJhDdgjKu
	 v0r7ykcUNUjLoW91AoK7RlxniKoFwOvUfSPZAVCbYVi8LN2o4WoZPcNr1GeIksruVmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSA8M5Tj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9274606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSA8M5Tj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8S4FX513405
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=kipAgENaISJLSI5Z
	vxHyuuwLegpMeWPTz1CDY4hSLInP129f7py0HXtpe2W+O84dPcsxl5ehqlDLVzKZ
	kcPFvNkgEP1cnOr6zLB+vum/B1WsaMW63VacbMHzUb4IZfKFFPRPgM0Lg5aI5Kck
	kAL1Zk6pQf5r2vWpu8rJ0nSauBQZcA8xt8kftj5hWnnhfNqv3DwH+3pfIWkezMHS
	BaUPKbAsosAwLgl4d4RR6g/Le9bvjtaEwT2ESY6FKWbwkbR/hV5Re6iUzkWqio4t
	QnsC7birU4zwBkN+l2kl7QKu2E/45jvA/gPh1t1a7B9QBxn2wg+rg5/96Byxy6vc
	vIQO3w==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3pte-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:33 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso26077241.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905173; x=1797509973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=BSA8M5TjgNoQU1Akb4rHoLa9sGZ/q2QXpP1UmGy2+ELRynRBGXBJzsQr7PyeXtTj1q
         g7K2MJJ4k2FARAfC7k/uek/65Pz+PuCyU6k43qraz6ahkW1YhTVakhXPuhQNtdUgNOnm
         A03oDTc7ah1e7Vt8BU0eIgIaIsd5sJJEezxpVDilk9X/4z662U+xSZjMzvraJGleGqSd
         Pvn4FapE5FXECraGkk201iHx9TodK+OKSC5CUkzyyKFv3ZZVS15I4nT4Pi0NeSwk+P75
         eZYT7mzlBO3e8559G/dCMTPFfH17sGAtF/seiho1HP36NxlMCDfomm8gT1e4wVXUhMlo
         ezKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905173; x=1797509973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=lW2GmmJIZZfNYA1p5cP46ppMbdyktVZz9acYv/PHCYxS96zN/X/XGl1oPY4NdDQDkR
         NSIMq8hg2FYT2QlsitTN69P1gfv1VhLyKjppoWa8UkZHTBmUUkHAyACjhK3M3Woz7UOB
         HLpvkaF5e3jtqKVhEQOWIRQ2eoVFr3Qwre3TTmhWJ9eEx+s+oZFuFIFANOJWlv1/x5mX
         wiHEsg95wCclzIz8MA9dP5aILVM7yvgV3JCPNOvqgtCV7LC6WGi+Nmm0XNd1E8GSnGmi
         Lp088AKgZMxTp06WVSa2IWUnB53OZ8VCfy1tRXIy1BKDVU37TMY4+suNF1QVK67UJoeY
         JkdA==
X-Forwarded-Encrypted: i=1; AL+hErETpQ1llRJt0whdmGJFv3fgwkxPXlttXp4MVQCM+YUIT/PSj/VXOhtbwBkt07aJ70/+VfnkZrwbpTRvJ0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVtcHyaulTt417My7GSmxpO8jPCjozWsALkyNXQhjckm1DSDPT
	ecLDBMTJkpl0zWav3IvsnEnOcMwtUQ2rBmzX3rEqUzNnVed5Gpkc6zZCMYukfPjqHnBSoLQo0xg
	e5zeDnIY5zoYXceVgQa29kSrRjHJmPDVaVbStaeSjx6oMrq8y4O831o082Z/0sbppzRk=
X-Gm-Gg: AZFdTZd6LvzuYTAJfPwlFPxAPPh497+xa/MfTyR3++qptw9VtksG2p4vg2B49kG8dQ/
	OwvUBYsxkRAN6MN8G9isqn407kCN5AmsOsFXQ5dDuAoqfukhd735zB91Eyw3mDyHqAoizOu6HGj
	zrsZu+oLxHb8yuZ7D1Eo11gNZnWRWu3OdkfGMD3tku1c0lKa7D4q+fTNqyalA7wavjUNX6oBOxe
	eKSNWcnxPWrjYGe4ulX25E4Zv2FvnG61PJcBjYIKzhoxBlHgKULDjR5H8l2Wlm+qkdWzB2Fpy9P
	YLSWgczeJAqt/ABNIBA4sT5eT8IeI7OP4Fc0edvmhwzqnDzcXWg8CpkjB+l7GXdFF7l+k/Rtabm
	3z/VOfjDI2LoBBVIOFoaYnYaZu2D3RWoEXWIe6pKiEFXHRWZJn3cLRr3g8+MfL3orFU7uTZM=
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042961137.3.1796905173021;
        Thu, 10 Dec 2026 04:19:33 -0800 (PST)
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042936137.3.1796905172537;
        Thu, 10 Dec 2026 04:19:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm183145466b.22.2026.12.10.04.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:19:31 -0800 (PST)
Message-ID: <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:19:29 +0100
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
Subject: Re: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI teardown
 into tb_nhi_remove()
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
 <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Yvoft4CUejllQvZSTibQIkOLbUcQMo6h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX/DwqUdqC1AED
 /G1hGdHmwtxibx1NmoFsw37xxbkf04w7MjhD2nAdYHhLDXJwAQAwcN/B14JUL19CHJpa9HCMzJT
 qAWe4967Xu5Vd/zaz+nGbjhpioDyB54=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX2rEe2BMYcnMv
 YU2El4eToRLb7EZRsrEUDlh90gPMZDMMvBvzp6hQYrihhERMeBrxcMcB5pClIjTvJSZmB/GAfPU
 ZQ8hGVDPLL27sRqkur2YrOkXyB3TOFsArT+pEsizSI+w7B2+gcFoD6n1kNRz+qSWbRWQXU7e9vP
 GBMYWWBoXDjFFIzX4+O5OAej6TNH/IOxGm/fDQcFY0tOjkwO05Q+liO+L55SSdP1ve5b6GxcbmT
 7ZUJR/v9NjuYg3/jDTVYloWVY93VqoKb7V7DHltBq1lR5CAOLK1hgiYGiEb6pmHPfw7yBwA+9Na
 sUxRi+5Iu7sSLbHF+Wm7WyzRyOw4MqK82PWnISdwWdaCU69coAAyRKBcxzI/XR/WT5ZJ5YKuL6v
 iSP4+6rVfFaQIJCE7+5Sxnahc+ySw2mkiETa1fpeNr2ofQNySR3NZDtbuU1yVH+AgMjO5XcFi2u
 1pi4pbaAZEsWApQzXqw==
X-Proofpoint-ORIG-GUID: Yvoft4CUejllQvZSTibQIkOLbUcQMo6h
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a98d5 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mpaa-ttXAAAA:8 a=z8MidYAX7OwNVtnhFbUA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the remove and shutdown paths in pci.c manually do several
> core teardown steps which breaks abstraction symmetry with tb_nhi_probe()
> and exposes internal teardown primitives (tb_domain_remove, nhi_shutdown)
> across file and module boundaries.
> 
> Consolidate this teardown sequence into a symmetric tb_nhi_remove()
> helper in nhi.c, and make nhi_shutdown() static to nhi.c. Backend bus
> drivers (PCI and platform) only need to handle their bus-specific power
> management before calling tb_nhi_remove().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Sashiko has some concerns:


> @@ -568,21 +568,11 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
>  	struct tb *tb = pci_get_drvdata(pdev);
>  	struct tb_nhi *nhi = tb->nhi;
>  
> -	/*
> -	 * On system shutdown/reboot force a host router reset so the
> -	 * connection manager asserts DPR on connected Thunderbolt 3 devices
> -	 * before the router tree is removed (see tb_stop()).
> -	 */
> -	if (reset)
> -		nhi->host_reset = true;
> -
> -	pm_runtime_get_sync(&pdev->dev);
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> +	/* Restore PCI device to forbid state */
>  	pm_runtime_forbid(&pdev->dev);
>  
> -	tb_domain_remove(tb);
> -	wait_for_completion(&nhi->domain_released);
> -	nhi_shutdown(nhi);
> +	tb_nhi_remove(nhi, reset);
> +
>  	nhi_pci_release_msi(nhi_to_pci(nhi));
>  }

Should pm_runtime_allow() also move into nhi_pci_probe() now that
pm_runtime_forbid() stays in nhi_pci_do_remove()?

PCI devices start forbidden in pci_pm_init(), while non-PCI devices start
allowed.  Leaving pm_runtime_allow(dev) in tb_nhi_probe() silently
overrides userspace power/control=on on platform NHI devices (commit
"thunderbolt: Add platform NHI driver"), allowing runtime suspend.

Also, tb_nhi_remove() takes an unbalanced pm_runtime_get_sync(dev), so
callers must keep runtime PM enabled on entry and drop the reference
afterwards.  That contract is undocumented in kernel-doc and contradicts
the commit message saying backends only handle PM before tb_nhi_remove().

Konrad
