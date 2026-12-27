Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798337147;
	b=AkIh/Tz0YKOkVaOQwTDK1E/15dCrj9KHGKvQVKz2CWrhcgh6D3pqvEhs1i23w7L6yl0M
	 PTl7RZdQbdl0FsxCo5ri813Xqpw8t1xJ49mqO8FuTdKvYQfJRBP/K3agkake0AnO/DMk0
	 WoPnoJr1VfckL7NgTyOZfF1cRCPQdk+6eX5LgHJS0Ns8+HFHA8dxWXs6eETQq0qzQQj6l
	 YPDdqYv7mBIYT9ZJv56P9W7Vx3oy8G+ufEtfPGm17lmmruPWjKjIO2ydixPfpOobsK9pY
	 PJOAnIt+NWLa+eCA8URIC3/w33h5F7v6UFIjmPazrsHPR8r1FrBMf6UaEQTHjppopOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798337147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
	b=IfNh98v/b5tpgJedUzIWMIoTZEfxPbifwx7G9/8Slu3hqPpsMSMBhlS+E6uMWLUqI9h3
	 kmqyPTkMhU2OW5koOgWmG0CugtAlhmrva2qeXK2nOuW+ZZaz7t55UDm6xw687SM+sLfLR
	 3DXCvV03qHjCZQ9vfhfO2/dGb0CyKylWB2f+Ye4rgZr1qB8OurKy1U+4EjKaNgwT9jcIG
	 Ur2CnH4DtNYOSxxJvI2iA+1LVOjsndoRnXWR+dyku8Y+m0qtbYm7SWvsClBHbFw+mw3O0
	 LqfKzxexMWzubrfnOrVK5Ll4iVKJ+S/UKilTOpFNvl8trtXyGJZJWuYO73ilq+TpmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PGZ/fDBj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D99F606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D99F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PGZ/fDBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=elhDtz+0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR1QN0b3860818
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ktNcohSi3ZA5SW+lpH+mMTA7
	HGWVEjv301lskZv+YKQ=; b=PGZ/fDBjdwZ5slsejf7JvEgsC8KN+g6nfYncJy0H
	qwNPgl9tdSlDdpUe48tFN+B1qxM9zY00ZB4LRSt6ej1LtuVCwdo2taDQnyiwSIy9
	YlcQiehLz1cXcq1fRhun14RmytANwPrysNsPBwDR67zo5Yf2TOku7RpLh+2Q3GAt
	2vOUhwBIgr/ZSHQqUh0qXVCewL/9a2FPU5/G0vAB9GMjoZyL9FecrYZt9R6syNSW
	rCiV7TsHJsEL+j7lbvJ2DvlH9TO8hqWdXq7YK//azWu9fecTktn8Ex4C9UL1lEci
	5/2QRPawavko7jUIYD/maoomXFwSLEZ3/PBKGQ4+zCSYeg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f9ua2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5973826eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798337145; x=1798941945; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=elhDtz+0QFBqZ3PDXT8lKGKIBn0efbb4+T2lMrqqR9RSFavRXTB1aq3UY0+AmZ+41B
         wthHEWsADu4jjA8O/IunZhcuDCuUEJMPhJZRuLiAkU7VCsNTM6wFr06HQw/Ne7EeyNAC
         YpsK6d/ZYUU9u4Cz4upxkTZ3z7uQzzFU9/goKgexWynEKMOAOthe/ZMLy6M+oD5mzVDv
         lRhKORyo3ou+JNJwnl7+RLTr4WbzMbov/y2dJsDshYNR6uzfqfwR96HmscFX8Mcdanob
         APWL3G5gwC97GLaFxqf7XrgZO+bgUqN0wpoHg85FM7n528jjRxHDeJWaBnRWMzVoNmur
         OHsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798337145; x=1798941945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ktNcohSi3ZA5SW+lpH+mMTA7HGWVEjv301lskZv+YKQ=;
        b=VpUGfBAICIdA9OCIy9+xBH+EfjnOtU2UFufSUlioqA1eYDSgB0h8dMAxtJVCSKNuGt
         0qpaT5f176GUbRLn4vJsRLf44X171y5t09to9SiwaIiZScv16AyJDk7Fmt4aWf3CkX1+
         8I7+Asxz7g6Xj0EmNA+yyZ760h6zYT5xD71sA16KyGEoil2z6Cilksamxzdbi4hPS4Xh
         TrTAnCQPoyJCiPljQ4g0yp0r8EFkU+9wpqFa4je9+voOItwFnNZ0pvg/paWATc3KzAcH
         t5ENUpfN6FgsDliZwFCTd8U1J5PS/EfZdio+F8QCi4/5g0vunRJW8vpAx1WcmJ/uID76
         DTQg==
X-Forwarded-Encrypted: i=1; AL+hErFovCR6cABMeMK16Lzkza1NUQF36YqYl1KdVECZaUQJgeKmPoM1lvA/tPEUCeyHX/fMQkTPDmjFTOnKqPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFYJLcTtcisWNIGO6dVSZCrlQ95RCY5w6kkVOTqQB0fZX61F4B
	x95I/rVR/kcJa4ySdU2T1dZf0koe9EZSbcu1GJSd/ZAAamTx9QMW5Q5oYgNu3DVaWPeIWkLXDZ5
	5RZkSYmp+RnTQ2ypDzRH1DB5NXLSuBqvOHKvpwcqD6N0q5zjqY/kLF8Ry2O5F4SZ9e7w=
X-Gm-Gg: AZFdTZcdh65LQVBq739SGy+RMvlp5XMGEqgZ1j+dxbpZMQgtycdnx6/gWIYH/fO034U
	22ZzIsHxd4guId1XkWLLxMUhnObeEgMzyzFqZnkZwsM+TpOI0QynaBAryzm6zqElYY1vJY2Y3Kt
	15QKSuaj4zhCiVuGIF6XZj520IOIx6m4+q7QxRPorNkkF2wraYvbEslYlnrIg77339V7lFB2tbX
	XgYbQG08aGZgwh3cE3VtKFXbDGb135DbmdKsoBlCAw2YWvF+/uPbAghlrF4BbdLxcurCHx176he
	CGUHwNIfZwA9ydrowTl4kBJozQDVd4WFxDNst3SAeyaVg9j+goeTqsdhAkgGEDVCvJgIR3U6wjS
	nx0RPsJWtlUev5qqj/ViXowLOLZ4Lol0+kjXFXEszhNauirtmmwt3YOgfOgoB/IzVaelB2BsguL
	1WT7OrYNZ9jhq3YYNDfZTbwE7T+90=
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271801eec.21.1798337144985;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
X-Received: by 2002:a05:7300:30c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-38b2783196amr23271762eec.21.1798337144460;
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm13763834eec.18.2026.12.26.18.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:05:44 -0800 (PST)
Date: Sun, 27 Dec 2026 10:05:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Message-ID: <azBych4FOoFuohuH@QCOM-aGQu4IUr3Y>
References: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: 1XT3yp7k1cwUDo9Wl0qIxBTZ9xaA8eIb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfX3gO3dlgShCMQ
 ph+aOjImoArun7nIfmAKSPPuYsmot8EY3YBjllKbO7zLjnvX2qt29J/O05arrQ3GaFKJ0Gx+BrU
 spm7Cim3M4fycHxjKbfG+6sB5sDM108rY0zQcUEX2L/H2nUmV8NdEWalwJ2A4Fwhx8u0Rd0ptEJ
 6Gt4PsFTYZ0yWOH33rHZ4wkzJNdczW9usMkIsFkY6bGPRNTZmqXYdSqOis96AAOsbyqkZQn8t0E
 ilZVMMo9pPEf0vfPU0DTQ/uxVSXDFa3joZKhfBkZ+3GcDZ03pl/AuqQ2m2kAWub8V53Wwz8hZyX
 Cm8qquuxAbczuEpfmpWtim3/q8fTA9bkTdjxvXSmYlCzFxolS0P9oz7SyJqZN62nJ8dYD5gcFY0
 dCdGW1cCF7o2Y53MyB5G4PDhQ2mM/ooxOo8sOxuR9ah7BJxEVDmDm10nmgdRwjRvyBi+qu95ki4
 51unkLtxNVQM44zmf0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwOCBTYWx0ZWRfXxUopBkDr72Bt
 rRB4M5MN5kWTaiU7VKK08CRx7+intahANq9ts54RGtwJY0iXPMS3i06wP3FaVqjo8En9s6yk0BF
 sfX1L74bgdjtJ4JwcVP1b+FG83K7jyo=
X-Proofpoint-ORIG-GUID: 1XT3yp7k1cwUDo9Wl0qIxBTZ9xaA8eIb
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b307279 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=XRi0YwBIyqE_1uh2Q7cA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270008

On Mon, Dec 21, 2026 at 10:55:09AM +0800, Shawn Guo wrote:

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> new file mode 100644
> index 000000000000..ca2accfec016
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
> @@ -0,0 +1,7 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include "nord-rrd.dts"
> +#include "nord-sku-ad.dtsi"

The full-feature and SKU-AD DTBs of a board are identical at the root,
e.g. both nord-rrd.dtb and nord-sku-ad-rrd.dtb claim:

  model = "Qualcomm Technologies, Inc. IQ10 RRD";
  compatible = "qcom,iq10-rrd", "qcom,nord";

This breaks loaders that pick a DTB by compatible. For example,
systemd-stub and stubble wrap the kernel with a set of DTBs (.dtbauto
sections) and replace the firmware-installed device tree with the
embedded DTB whose first compatible matches. Since U-Boot selects the
DTB for the board and SKU, the matching itself works, but with
identical compatibles the stub can't tell the two DTBs apart. It
takes whichever comes first, so an AD board may boot the full-feature
DTB and crash on the fused-off NSP2/3, or a full-feature board may
lose NSP2/3. The shared model also means "Machine model:" in the boot
log doesn't show which of the two DTBs was booted.

For v3, I would like to document new board compatibles for the AD
variants, and override the root compatible and model in the AD board DTS
files, e.g. for nord-sku-ad-rrd.dts:

  model = "Qualcomm Technologies, Inc. IQ10 SKU-AD RRD";
  compatible = "qcom,iq10-sku-ad-rrd", "qcom,nord";

Shawn
