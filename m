Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952980;
	b=sfTDghBMpoKJyU5CgjOQQqD8aMsvxZ9RFcd82sFFnMyxZEpYRwTjtcgxPI3abWjSl0AH
	 z6MGRVTXiUOHGW1kYvW13wRQAemlx8KkW5tviirn8qryMt71YPQxayjgyS2QvLJlSToHm
	 4j2tq4laqaV79dYliBYS2FxtAXnZhoTTae7IAtJxzB4ingbV5ygoYAi3VdFJO8ti3ppYC
	 XaXdzDDNKZN/nsAUi1feA1YRApPfdDA1Ti3FIcM23V4/QWgYScKkxNZ1u1svipCk5C7MG
	 tfdL/eq/aokfqqiKnHpLlqnIKb7shLoyp8a3T/3iHyqwGzGKUh2O8KhHx4s+0j1WJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
	b=aJi3lQtgbeU1bSdNXJgtDS0mvBeRCRvIneE9jvQJQR5gXtihtYxCxlUzRAJ6DDUdZG1N
	 NZyCRfGpRldHVamajFugS0aspe/nfK1VRZEtoWj2lBC5Knl+a4Bfe2ZFX86Pir1UO08ZH
	 TrlSxwJjYP9GPVEVYX3zXVGdFS6yYfgpJGO0jvDuAARCO7RIbw2AN/jodKCARP0oAztMp
	 /k2V3x4GyAwo9zT5e7qggpF1F9rFgIK0/Gl57Y58BHWrlMt69lDH6Aw60oFs44j4uHFNi
	 ys3ZMoXgUMorxWzq7V7nLERwWCf0fvz5PcS2zpeYrPlfiRdgGaFrZR+VEuzu2ovCDBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72740606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72740606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kFeWUCeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLAjN8Kc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMYs1773698
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:22:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=; b=kF
	eWUCeVacL9Bklkb4cTINdDHUpF175MH8JtN2vzHaG6cwLflrxr/wMIiuwpqYyk3A
	2Y0YXrl+LQVxvx1rN48Alo8iWj8KA/CngyL7kj/dntDWEpoQYL9MbE68sXMGYexM
	0ffbLsBmYpQ9xYFKm3EuyN9ERPsq2AkX7IC/SGHgtup5UasypzRZMA2Vur/TP6Nu
	Vxduo+za9P0BOhVa8zGmtuSnpboHHvcVC2VoLBGxobP2kga1aR4AydHyUhVOFMfA
	hXEMRvW98NNBEi3dAqJHvtT3BnUlieiCIAwdTlOWQ+AfcggRWR912jMcfTdtEIrq
	B31fEIvEJNwHn3fHaJ0g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr91a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:22:59 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b90d7b55c8so12687367b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952978; x=1798557778; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=VLAjN8KcL0XqBF4FNLGZQgbLWvLK+sTNwE9qp39ujzDslVgYA5UpXaT8WBBSQSbRkR
         c4pnSiirU1Q1+tKdzTCk7QI2+pTA5SKtIQyRfKiOW/ar96SROOw5YjCFrY1c1JyzlQS5
         HXhcb/lkE5mpseooN+EeYgtyuL6vuqzLVfWUDBtQuBZYwStHNp0a7oWejm1BuuJoblEY
         KldOxGYKA2faa7wVDTXl4Yi1NoA28jb9/l25QfdSg8hy0wbg6RUkiFlxsS8mxpnG3LqO
         LufAogFZk9mDldtBy/+NVcEiE58OMotpgZqJUrWfOl3qbrilm22BZxh4+43+me4TzQ7f
         ZA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952978; x=1798557778;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiGLcTx6MP9+lwSIMpKURrFLkCkP3fiVlCRGwnarlQI=;
        b=Cb2ovIj2QoKjvWGRa+dus0b1GWWlw5SrKScYpQhf0chBxCKWgKlRKtMQGr5dZ5eqZN
         7qidXcUfvIwhZyE4lt52sXf2jJsJKsHRHC5+OaBDGG0vl4cWDqK4d/o9ryURvcNQ1Mex
         8h5isf4WBxB4k6bKbIziH2JrYO7SUU22AeUFfJAS5MZZmVKs7Bky7o21cq6VveIBXKIB
         p9txQ++OEWL+MTw16f8hAysd7sVBpcUSJ+mwSJx4gV8IkP2d4G+CuZSNXgXuBoizvlCf
         2IJ/xVIkcjqnY+YeMs9vT2pmPkaCuw2UP7YyHw21BF1P5lc1vGmshcREwJXGcY/iQfCq
         W7kQ==
X-Forwarded-Encrypted: i=1; AL+hErF6PG2gbubPpUZONMRvnpiyOIFUDQKR2h4U0wArIirJxGxc8sylDF7OIeQ8YXOPo7oqvCtPDqfkAAYgsDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEW6DRnr4LOivKPEf44uPJy/BFy4rpEOFYgqxeeVEaDvPsIB4j
	DaWLGnTZHieQALd+a5aHZgCsJRWJ9d7AMSv9eVao9CE6cgqZnNA3BzyvHzYpsBfZ3J+N6gcj7wi
	nB+NONBjqYj04/6pW8ToYIVO9bLa/KNgSzu7y/GH7DY6O6AbJrviQZiBXTyrl7y8l0ufpqsaNZp
	8=
X-Gm-Gg: AZFdTZfaDsf+LgjW44iKEwHDdTNDTIibvIDBymUVYRVmnlrt+A7D5Q5XHrYQeIwaSt5
	Rw7x+YleX+gYYWntgCuw8wqFfhxyiAXW2VAwLGaE+z+hDFjfQGpiLGweKCMmYvG93/pAz8aIeeT
	vZgTRWYrRfvjET2in2240IUDCh/aMH86DA0Dhg+fDmSHJlIXg7EhuNrW+SF48x9HVT/ONnIK98Q
	qshcssxYYdRtS3i9aufoZp1tA5cevhq1BfJCAeBywLvaB5UbOXbbqIw5NlLEmVJtRYNaS/aRmaJ
	d7RygkelcJ6EGcN6Y9ekdzupx29rzC96TBrQ4pjL+27GAeDxqTJ3Dv/nqwuFFlvgzYm0rOo55zL
	IttLcfrzvLdjF8wQFVdzC+0ezOFyY7J+7oMMwZE+BUcS3sQ8LO70ASZegjgxm7iInLwj4Sh9hU0
	WK7YWEd5AHoqYnmswQUC0OFVImMfzvaCQyW9YXMlChwkqKrb+4VSvHs1A=
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844337b3.13.1797952978282;
        Tue, 22 Dec 2026 07:22:58 -0800 (PST)
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr2844147b3.13.1797952977588;
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5d4b5sm49649107b3.12.2026.12.22.07.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com> <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y> <179786915085.75427.12696942905916941345@oss.qualcomm.com> <ayqPxxov8N6Kxfkx@QCOM-aGQu4IUr3Y>
Date: Tue, 22 Dec 2026 10:22:56 -0500
Message-ID: <179795297603.17988.15049690453539911860@oss.qualcomm.com>
X-Proofpoint-GUID: PkKi-iOZ3H0_KIM0VINK2EQh8t1DOmwO
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a95d3 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=1aiZZujFHS9p8XTvn1UA:9
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: PkKi-iOZ3H0_KIM0VINK2EQh8t1DOmwO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfXwymN5m7V26qy
 dffU2VVFsc4g4WCTuv0sFj373eYcflcHd8XT5+3/3cy7CU3DUq/0yvQhUpMpWUtrTkM0Qmx/TFn
 VteNdF5z5AYkpJPIxI5vXo1HliE2Ck8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX57WDl9skcErh
 tlkq3ZFuQ48IDWAY7Cliooh208ijpKZR4KN0lWwKMkYI229ho/tozPeEbhiupUfWVLXkkPENics
 TjeLlni18vtsXHMe8P4eLnsfQH0tbwyhekJyWAKhEp2VIIFdZqXjJcPsO3sFLmZnVEI9A/z9SRn
 2uzfjLhBBmBdrkkJiRkjXe9GwQkxDorCeSe111T5Xjrfji6IvT/9z/sp9bgaIxWW8IMD00vPexy
 gburz0jbIR+B1TRjS4/M+XMxrnkx+/Vlarp9Spw7OrOHrDsnPkTVV+qgRGJkHhK1Wd6IoVTaWX5
 FNWv6c4BAKmKK1xA9uf1Id261rVyU0BKc2Sv1+5gVMOsNGUx8ezeYd6j3eArnS5pO4leHl1JrGB
 DXnmzr9Uup2pAJfJIvP/5lX4pWIOH3fV5inMdfdjg4oye+A2h55SyY9/39tvSE56O01WM2j+maN
 DJnw2Fl2llLzQr19Orw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 10:57:11PM +0800, Shawn Guo wrote:
> [...]
> As it fixes a hard reset issue, we may want to have Cc stable tag.

Good catch, I missed that. I'll add the stable tag and your Tested-by in
v2 shortly.

Thanks for testing!

Tyler
