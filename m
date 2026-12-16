Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423367;
	b=Zxl/vASU5JoQy15lFVzFTo8fk2DTuWcLQ2P2y1gNoSsyENOXxxhSe/OunGToMR29nu6x
	 zxGFWLBlbIc8dePKdQJ+HHsGMlFXMTw1H8Ut5WMZjL3P4tFsXSuCyIp49gfpbN5xEmQm7
	 Wv4jAHqfGGnN4kj5NIOEqMBAKxF5zXkSJATfM9LFeibqvxekISWzIKZz4xT6oAhXRk3cC
	 L496A5egoJVKFVvG51YQPNFZmHaTiIpEdeEUCFaGJ7I+ZLSgfd2WKaub6I0lErfnwXhkr
	 YXIgdXOFPDAu9creelPOE4ItfjHvTovISfibbEt5n8gOp7QBYmmfaalwgbtQYT+csEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
	b=3DZ+fbYyNtpwKjNooGUdgiOf3K8LOuNrM+8ApYdl/WU9KxRfQF+e1Ar/j3WiADjgQ9Bq
	 iov3tZwX50cr+OQb1E1xGcluSGF4AKBIAWPmhCrhuMt4Kmo2ZKCZ+Rr7yqYBiQZMffkt7
	 SgD1FoqUf++uskgURURpTs6zrqjPglEsD5LGA7/5B8P4N/ll5W3LDlhpyxHpz0S0Oo3Kj
	 GDWAgArTwMVo+PdGxLNzcQUhoGaGaDEQALUecKZ0g9bEwbqAzndpW4SnW1rdFcRWVr+Mz
	 lO5xwH5xIwIMJDBBZXgtDICRqE3r7XFI298utQLQuluQN0omS+OW+tKBGWFEpgttcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e5/D8ykI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEduWgvL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B753606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B753606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5/D8ykI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEduWgvL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE5N2331025
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hMmISWTymQwQbEoXInxW9Qwa
	Kx6dS2scKys/auEEWuQ=; b=e5/D8ykIlID14cSJOHDu1OeUUWgW7ED0U8h55LYQ
	AxD3DiKnazKYZdihR9mBpsUaVJV9SzBo0RIKpFZx+l9coyTGmj+8wEsjxValA4yY
	IhB+kdwcR8KgrC//yZW+LPLUaXqzcD8gpEiqL6PQG47C5XGli26aCv694i2sknjA
	adm9oeTzBpbtXQ33/FxVxjq9ay6dr3qblQv0SzcY2Bx7nbmVRYIUftEIqfNzMYSt
	PQQeKXJuLMMrcK49eIb+cdl9jiZGhfI7rHvsRXNAPYP9K2AzZpOsc3ju0mbPxFkr
	7i23iBYMkfIXfXGDwBIrcX2kpVzYmH/gWsIyPoChqq0MGw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53pxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:16:06 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2638903eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423366; x=1798028166; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=HEduWgvLnFJraSdVN8aNriRRthnYJdi19DEIMRP1Ua4REJp3iSfv0xWzcCrL2LEbZl
         jSiymfKthuaAU2iXDXp77CA+HmTulVo8MvTSwiB3t8FG5egkdxHYdEhRkdE0K/845ct/
         rKSbWzrpwrvvO3Tm4AO7xZJ9OqjKIcEElG6kJ27AKAprHkw8M8DQC2gVqMbKJLwLWv+u
         QcSWQ8Jhn7EyBILgtPK13guVWSk7utU2EAvuG+4C1+GzmP2ucknY7U71FYmFVp26Dy07
         PNOvSknposUfHItJpyQ1DDDoN6j8FMADVH+xI16fHBk+fdQLtxfFNfBVlPvvkfK1kigi
         FACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423366; x=1798028166;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMmISWTymQwQbEoXInxW9QwaKx6dS2scKys/auEEWuQ=;
        b=d5iub7kjYmkngHBpRWoVS0lntCwNEhvq7LUalElUYNUTnYNr/vq71UYyQVJ4i0CXp6
         IRhIxOwS1DnVdkNiZIWJ9einjRw1SfyHIFsLTcGH6JFYM1mqV2EVJ5GapHiHWMIOACve
         Wg1qATmUXYjG31A+BMPUPHeDAlyt98cacIQNPKoYbF+SxQtM8wWNxXn6m48OfYQF6CNO
         rK22EApf7rKR/JFUoupnQJ/KMP5R9VaJVF4uel+k9cfURa19/75WntGOqD3igd1YEnd/
         8aG56uFxmLPuiIQtoG8OUD+I5LVQUkIQwhBAhSxSXlOGAakZ3j0uUanqRbUHki48WRKW
         gouA==
X-Forwarded-Encrypted: i=1; AL+hErGFZ4XPU13hNulQDSB5+m3XRvkRqDTBbDDQFkgIiCINEoBzd+r3U5rLb6v8NA+0p4gEvex0vSJj9b3FV9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6NJLAoGfKnSH6H4zFzpNkmQifc3Gn1iq5csJdYedYfpCfugJ4
	EISOh+9y0r5tbZRz+UsQKl8kpqIGZb2IXDmMJo5aiyHkcuoIQxgtyi7tKvbAChM5Tc62J4dYawi
	npvDFHT1kPlPG2NOIJ6aozbAheFdkQCV8oy6ku2nRupJJ+zavWqs3zO6rV9i5vnPl2fCojqzb2H
	Y=
X-Gm-Gg: AZFdTZfPz16Gz62xXmrUo5CtzTgL4276p3psEeGiYES+V515SNCGPhb0QQwHtVIZLQ/
	TYhXG6kgcFl/5Yoy0RC/QSxuFfL9wQvcc17QRw0zl5U38+Opl0HV4VI5dmJ6XkIOeTacUwCDzqF
	pdYanY3Mu3NYNFLasY6UBr7C28gFsW8pwkZ2PGPwjY6P0lWMIH4mHh0qqF3zdptAtcNy31O8nBc
	D6HhIsAVIirCEV6spUCNPdEtL2aV4EU6nnRXcQ4o6IWU7OFGfOVCHI4WMFwMfiTVAIeD/hFggvR
	QJawA9ZJcCDddVKsRT1mHi0hKv+KzfTtuqOv9qx9t6yTcErola0h3hhCh6ggB9Rgo4QAXSeE3IN
	R0Qcl/bFKQhh2/1WEUa1H+8KeargSlyXSFlulBmiHa4oxbvj/mgAEPY9qbtLJRgML5lVxXoYFeL
	B97jiL4qjg4WCZx0Tb2M0vbjWuqw==
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640744eec.23.1797423365336;
        Wed, 16 Dec 2026 04:16:05 -0800 (PST)
X-Received: by 2002:a05:693c:a78b:20b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a542e9231mr2640711eec.23.1797423364778;
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm12678579eec.10.2026.12.16.04.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:16:04 -0800 (PST)
Date: Wed, 16 Dec 2026 20:15:59 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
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
In-Reply-To: <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
X-Proofpoint-GUID: R9g-7yFgBRSCiPhgVOOQnCu2WwKhaq6x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX4KX/8cB6OAK2
 SpQyZYlz8Gv6Dm7hyHDXLSOGAqF+9jxCOI82Yp5oIamiBDp2EBjXBy0r2XswxbtBLU1wgS+9F3h
 GSukxvoFKEN76IUSFB9ubY4mbmqGA20=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228106 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7WYD7J2WsRJLVHhlOrwA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX5fQi97Zs8INo
 Mac0ch48FV1BT9Rg1mkOH+pJr751oTt1h0Cx0HQaSt/9ZyE2UcFjI13H9MlqS6AWAdgCjPSvgoz
 XvSs0OxSS8eUy3ZPM65LaT3SOqVH6vyBN4xhxYCahNinS0f/ukhM5c4azVR0yYqXysvqy3KdIoI
 8hDk5I+DzBBA4mYgcXlC1mYd4Wfhu4hcdFulxW4uzWSW99lWyJlYUJg8Nb4Pfrt6pT1b006B8VB
 yAoyx3E8H4nO3n4CdIOo+x7sRY0rnPPBCARNoR77C/Mjus0fmNbhTgzuhOZr7+bIP/GUqFaFHJJ
 WRYp3E75VmWKTZo4cE1UCIXp4reUGUaZb3tecpOxEJFX9yWj4KehELn7MxQYGQ+3bNJuaK4CvSM
 FgqTRQmQudMoTy0ePiMtyBoHOEXnv+vs/suV1bs4lPcp07oxv9tuSoIgWvA9sQAvV/AzQqlvV2/
 xKn2uQtAVu/ZXOjXqTg==
X-Proofpoint-ORIG-GUID: R9g-7yFgBRSCiPhgVOOQnCu2WwKhaq6x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> On 16/12/2026 11:11, Shawn Guo wrote:
> > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> >> On 11/12/2026 08:43, Shawn Guo wrote:
> >>> +/dts-v1/;
> >>> +/plugin/;
> >>> +
> >>> +&remoteproc_adsp {
> >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp0 {
> >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> >>> +};
> >>> +
> >>> +&remoteproc_cdsp1 {
> >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> >>> +};
> >>
> >> I don't understand what does this overlay represent.
> > 
> > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > we cannot apply this full version overlay but a reduced one with SMMU
> > mapping for remoteprocs present on SKU-AD only.
> > 
> 
> Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> follow-up, why can't we apply existing Nord overlay?

Because the existing overlay has fragments that target device nodes
which have been deleted by SKU-AD DTSI, e.g. cdsp2/3. So fdtoverlay
fails to apply the overlay with FDT_ERR_NOTFOUND.

  Failed to apply 'arch/arm64/boot/dts/qcom/nord-el2.dtbo': FDT_ERR_NOTFOUND

Shawn
