Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256790;
	b=GadS6MODolRBepOpqqE+LpwZKvkWQ/fPtfi1pj34vlxoiC5aRqnaqjuc5sFCsu1ozjEV
	 oTX8E9BkbCLtvs+ZzXaRHdDzO4bks4XiSoE/yOQaFBa9jAGPS/HVpAcUBnl8hUEt4Mj53
	 TJ/NrwKvo7ynp631a7xYGqYzrIWhWx37HRsXMLqHkNXEl4tnrApW0XWv8NMoTouhIv4TO
	 K8fGJ6DZ5PUQxa+dV6D0op2Rt2jybaWxBjvVL70FBRpw44c8j0bv+3oLLWJ4GOIWoTiQX
	 hjlShc2Mo6thwueBUbHq8yRLVCSpXBgoHKSI04phQNyMfXcqDc0XMhbGbntiAcvbFWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
	b=upLTur+tnF7Iq3A1l3ZJq0KoJFwLRkG/cCC1sZ5Ei/oWsYtfgv83juw91od8uhGZNFp8
	 LE+5QvvEatXjI1uCdLg6TpBOrAtMkIu/DmTfSEN+rSbpRPdxCrfcfUFr6UFVAaIAs+w0Z
	 AMeCHTgdF/U5PwAU9TfiM+k2fX1A93PXCrYMC9gJn5dX8JKb8+7YDia1/ycCwiWjXY8Zk
	 bmJrWfga1Did50nDHd/8TEo0qvzCexUnS7F08LJWmsWE39F2p/QUjm3/DWVlsgel0qHLG
	 MJevPvWGjDJoEk2yoTd9rF4fW82OVf9MrFPBD0PlqIQYcmnPO7mRjQ64tez6mPUDMzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hT/J7C60";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BAC606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT/J7C60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BZy66jBV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvl7962917
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=; b=hT/J7C60U4SfH5P9
	AAzmOqrAaCGbIIKY8YGUJhk13qSQzb2zt3MBom1yTxrqz2TmriblEmLgWUBnNDq0
	ZIRKNicK5KImO6VZl3hsD3CtXjgKzVTeEgxtUcOACYhLCcBD8EB2E+hPmoaagzBA
	WI2U4tzDYQfwvYxCpk9W6Jv6o2sod9zqVg9f0hwUcSRi7Q36o/8eeNaXsPLNYPdb
	xR9+9wMUNcrQ19UzO4h88B1Qf2wDwlUgbbP81Y8yqaC3F5xQRsA20wfdJLX5CLVH
	qD4eW5cEgUWqfd1UvALLzbFPzm5udsmrCEhykC4P3vXo49j+EsaLBuODNi4nrT6P
	tg0pXg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsjg39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:59:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f1db45e22so2487061cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797256788; x=1797861588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=BZy66jBVL5l2apir16ZrOwaNC3gfZtwRBUImYCFB1lKBbPsZCkyFgGir9DMxvwEIhZ
         ct0AQ1i4LFdI8XWB1kcw3MdwqHc7/xq6WlSl6z4HbvHzQRx5VoltXPHilYqjBfinZpwY
         dSuJwOVKHpiw/2QZlMsTLCJtUPLI4iR7Gxn8yrZlg4tlg7M5rR6MyMUUOH61P5tAWTL4
         d1nxogOqgvGgnCYbykcb2eEu0sQVKUmG15no+4KXjRkoU18a5wt+oFBB+4+0IfQnJT4I
         YMFLQnMiFBv2HmUNB1acJJvdomIE8pCL9B9QpUYPaXQwC6jQcG2vhOD8Hq56pXPCkju/
         B3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256788; x=1797861588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/iNp9EhJhOnYAHwVcELjwtbiKtJcxYlosWyL0FidFg=;
        b=hz8PFy3Jw/rHGyYPDCUa2+v8R00vJF2v6tuQEKXbeyr4yDJDW2NLm4D3STJ6WmaYj1
         /j+pirDbq1icZInE0GjlGmesZSt45O7wsx/n/BrPVtTZjUCRhpBCdhPjLz/p9I2QEzXN
         iASAIWh4fgMZcLVTqAeC4HNwujN6heFEItf+1wzfoZHMkQ+4HeiAhQjGNiaKEuv7bBQ/
         rEMhyBPUM9Vm3onp99FaoBaaqlL8sHQsKDd2U2iaOYyfsmo5/tqOJrBsk73YO1fQPf4T
         Vdfg48WG0j0HB9A3AWwce+rR0DAnfigvMfTBSEUFMGVP5YTJUSvOYaY3qPuY3chSz2qT
         dpQQ==
X-Forwarded-Encrypted: i=1; AL+hErHV1ou4dH1gs3BJFyVsF/uAMEGX44lCm9CAayvl1RroJnAPlWPM46gPDgVoJqozuTA+MeaOSh7GHzA3tas=@vger.kernel.org
X-Gm-Message-State: APuU4Z91ZjeLowuXwUe1gWmhNZ0VWXIQh2m4a4EZt9V8Ck6NmJhUbpSF
	bKGaQebepkcoCYRv8FVetsbQKT7RG7KapTbJiLm3b/pq3z86PSr9Pods/lq2o6AbwrqeO+n3EpW
	IAAhWDEvh9z4cNNPKantfFMSQhSokrj1GLQO/X3skiN8SPSUe+hIDl+RKuDlplhpap1Y=
X-Gm-Gg: AZFdTZeoXPnQZPt7X/mtoJFnMJthJPBPbU0h9sb1MBDT/mVl+82BJX/eIDOUz3FybqL
	DNthSiW2hbxdDTJfUDc5cFYxsfVua8HA7VIkbfIFlUr+tmlfvt/SZT5g3RID9bCqLhp8+H7auxs
	qpBGt9YMSqfc4vVkESHhJ6+kljn6XogLGkjTUOT4SI76HYqFK8RPjTi0AWZuVnm2T7NEtAEzNL5
	XIBlsYO4GQcA1s/vbz34CQocMoBrUtH6sjLxxoipz63UbokdYFFPYFDupaxO5U1YjY66qYzUGDg
	86iwQs7/5wZEVa9F7Enpa2Tj7ru75e4BZCcJsMiU5pDHwn9yIvWQZmjpkcqHnP4w96L9cRCaYTV
	WF1QENSBNTFWwt5bP6A2MPb+47dO8ywUXjHWFOq9vYVWkFICYc9b+bM1mCW+RYIdV7eMoNLk=
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50470101cf.2.1797256788368;
        Mon, 14 Dec 2026 05:59:48 -0800 (PST)
X-Received: by 2002:a05:622a:4c14:b0:560:25fb:d98a with SMTP id d75a77b69052e-56025fbe2a8mr50469171cf.2.1797256787510;
        Mon, 14 Dec 2026 05:59:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b8631sm179251266b.61.2026.12.14.05.59.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:59:46 -0800 (PST)
Message-ID: <f8b20d50-795d-4068-ba29-af75fd011825@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:59:44 +0100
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
Subject: Re: [PATCH v5] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-mahua-surface-laptop-v5-1-352393efb125@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfX46oPBV69Hs/d
 j5X4s4Dt3o4XBrCgtwHXrRG4XPQ/5zknR3Lc0TJ9YjRUau8nU7SPWetW1XJGfR/lPAxAXc0z17M
 JLo66devOr+ujFBCupTRxmGxRtdWRcQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NSBTYWx0ZWRfXwIqlZc5tnOF9
 35qc9brj4xJgbtP0ZYHIStjedgJnw3ykNsjq3P4baBfQu3MnohqCU4sL+KaHrnAckhwokCdQjth
 /gAkQc1oQhRuf5NhikIK+PKSOuOasZrG7X+aCHAVCpTYSvLjzixQRE//00z3LrrZGc4m9GlP/qa
 L3qjxWPU3eES2Ag95i2mw90lGQd5fIddhDSRvK/fRH8GXwirui5WDJD1uYqL28XDTWlfWSexkK9
 7iBMAeWxp2bghWghhDPaC/2d/YbtiRxP6Te6U9rvsmSG56lZE+y7Vv3rBBgMnRgOeGqTMPVlrKu
 CvffiZOLG630M2fnn0qILHbWyJlAvbFRWxq8W2/lrggopg4/2Mw9Yye/Dn26ghgeOPlJdWwYj/d
 3EGJTrzWFJK4FF9FsKhKrpRZVtwl4RmXh+hgVy6EKnQH0f//WzKHm28jSHFguqCv+gWif9ASYkn
 /y2WTD+o1pdyHK19bUA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1ff655 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=TuWqWgRIRCgjWOJVHjEA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 5_CtvQN5uh_jTu0qYuziiD9dcOekz53d
X-Proofpoint-GUID: 5_CtvQN5uh_jTu0qYuziiD9dcOekz53d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140055

On 12/7/26 10:18 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.

[...]

> +&remoteproc_adsp {
> +	firmware-name = "qcom/glymur/microsoft/mahua/qcadsp8480.mbn",
> +			"qcom/glymur/microsoft/mahua/adsp_dtbs.elf";

Sashiko has concerns about "microsoft/mahua" and so do I..

"glymur/microsoft/sl8_13p8/qcadsp..."

(or just sl8 if the fw is the same?)

[...]

> +	ts_default: ts-default-state {
> +		int-n-pins {
> +			pins = "gpio43";
> +			function = "gpio";
> +			bias-disable;
> +		};
> +
> +		reset-n-pins {
> +			pins = "gpio48";
> +			function = "gpio";
> +			drive-strength = <2>;
> +			bias-disable;
> +			output-high;

The output-high is unnecessary, the driver asserts it already

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
