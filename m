Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051871;
	b=dw7qbEvy9Fa4uBvS4JBZGzzhhtM2Moysb3aWC+jqml5bCiXMYNT6Aium16Jom3kmJQsb
	 CTaARbnvRD0/R9+iweiOGii/+Nn5UpMO9qHM/4gl63atfS67Z53vCCjZRzZlz5tCFhNE0
	 5nwuGtYkB0Fbf+36Ca7ZrcQuFcaay50g6rgXtL31TwCvLMAAPBMrAqI2xd2ETnQtiKd6c
	 U+9xKBx1xd9fSxDLaCVKuICd4dV/Xn1dY8u8Mj5EFpFF0mzd+4FWgjO6vpSIW55J6bfji
	 h7iAsT0imdv198K8w5otYp/Ci0aIrEIkUtWshW7sIuWJ2QcuMLZDK+UPQxmaexZ19Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051871;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=ea8/UTNxkQ0KXEULp5vm7tIQepYRsoVMGiLERa7N2hY=;
	b=BnuKi6OzDbP+bZMPIdCwcYS+dq0tULlLhKi+p0iGUpyQLMYhog1yNkPTFCnv0iTTseVF
	 nYKupTO5hqaUdrJeantXR3xSDY2L1y5QIvu4paUgssFG+1hqACGaAvFb54QFvRF1zDZ5I
	 nA/ELWj1OZ+tmY21Eu6D2Bvr72vhylSxMPQ3xW4J7v9gMAvZyEK6zWB1oEPLt/Um+uxzT
	 6MXLTtyikfJ13g2ST7NoU8OEgvKUfxOkS8RQENZ4zC9NKt6qjRMr9E6zyKgE/NTK9t5qA
	 VK1lQ9+8PGWs7rDTHllxeeUFLn9JddC4NVhGJM28NLTSkSdfbT/R4rvvrcltForKztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=m+tG7OCz;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65466606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65466606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=m+tG7OCz
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id XsYdxOAWSV16IY38YxlbNp; Mon, 30 Nov 2026 15:17:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Y38WxC9YZFhzrY38WxwLl1; Mon, 30 Nov 2026 15:17:48 +0000
X-Authority-Analysis: v=2.4 cv=JY+8rVKV c=1 sm=1 tr=0 ts=6b0d939e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ea8/UTNxkQ0KXEULp5vm7tIQepYRsoVMGiLERa7N2hY=; b=m+tG7OCzREE3EZGebQieFSMEyV
	ekgRep7jvVIBUAF2ODQlwSOzVpLQph+JU2YtsC3RFM7vOgfItY4VEbmncZeSoGa/ROQmqFxINT9wV
	zDm9SgU00SVHC3egbieQ3SEimb/G8tm0yJDUkB87oMeBQB+ZIZHDYm0V9Hfk4DbadrndmtVUUtkRR
	KKXRow6swkf3rcVSnV3HtuMgRyPECtrSG6SVpeRdUbhSKlEUeKXlnLC8QUbzgJq9ekwFxTJe1U3ko
	IQhhUeP2OoVGQ6uOxO7piLQ3xtNpY6JVEq43OXwsHlXefo36DwBtsC2oEDM5WQAmYCpYafeAqiWPh
	hA1VKxqA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48356 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xY38W-0000000271q-0bSJ;
	Mon, 30 Nov 2026 20:47:48 +0530
Date: Mon, 30 Nov 2026 07:17:47 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (lan966x) Select the MMIO regmap backend
Message-ID: <e982d1db-e1b7-4089-b437-02a9b3b30298@roeck-us.net>
References: <20261130132053.82864-1-hppiscas@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132053.82864-1-hppiscas@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xY38W-0000000271q-0bSJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48356
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfM4BJnr5+aB1Bl+v0Du0v2PAPhS8/wp5kdOCI17Huat6LSte/CyXji8wtLmYOtCwIbTuYmu8Rg2AjgCV7V+jlg/Oq5ruACoudJs55+4Au+nShxq1lGPn
 E/yRSHQipyb9YPmKeFHDp1qSujpa8SNW1Mp8472l7MomQrRmorD408NPkzyIG57F3Fa2qxDZaQM8+oYxn/UJcaNMMDzY31sxSlpqLN/Kjyp9E3jkR6ueKivC

On Mon, Nov 30, 2026 at 09:20:53PM +0800, Pengpeng Hou wrote:
> lan966x-hwmon.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
