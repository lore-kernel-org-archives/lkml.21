Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300872;
	b=IiURF9dLCyIt9Br7jXWfM2iooUg2wa+gtmnxqJUvKmRGZkp7go2SPQ5Ohx5L0j6IYWHc
	 wHp5n+lqtTfF8Zpfd7DeE/oY2RADXovdiE2MIMbwpA2kNu6pjTBvUl6YQrX6m11LGtRGD
	 ZsI3nbSwCT92+J7UxAxd72zAA7y67tkoCMYRzoDgrfDVYprxoEMUmlNVXaAk5EamNI8YW
	 5mVX4/5Ec/4xT2XDaBcNFxJLRpFtXgpL6yMZ0LaTZeAP5jSZeF4urBDHgAJfpSuOg4inr
	 OTvmmOSu+61w3LsGXa4/kDtFf1Amca8ARU8TYYG6zrP/Xm7HMgxaGHmpgFcd0rawZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
	b=LYqeZoOIJYm/cBWlbvzx7Iu4G0o7dd2GXZzK0U8Dw33ETY/Yd5pnwnpno9NgtovhDH1D
	 3F6sOttPDecgaUWww7FjcPIj9y3w5RGZmOGesBdUQyCwisXAGFc1mYzLMYJT/7zypDUPX
	 +k8pjF9zwcpcvGr6mztXctmqGU4VysPzFnuO7v1JvcR5yfBBIg85QkqoRJFWFrjth25D1
	 U1DBNuDcpIEmWEoWwBlORtpOcBodHXi8hTh1KvBLNuyyHhapXgkMMPFTGqOr/YgPyonaM
	 R76hJNxn+zDBTQnZDhKyyCe7r3ZM7usuZbRpfn9s5xxxLPKs93oQsmIwksG0wzQ7VUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/MtCr0l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47581606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47581606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/MtCr0l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGmd3707476
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:27:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=; b=T/MtCr0lDWZvhP/P
	ELwaAquomcfeWRqaXdebPubhqKS8gN/zB1SFj8zyAjxrlWSCqnO/vHi4ml5oy9Na
	pQjMjDNssdcDQMg348+FLfAgRIW7UUGIKnkF9HkdfDPOa0NPLhogf4DpZkOr+Trb
	6AEVSARAOyMmMbmiwFSE+A9cUSrLk8NStdBR3nLc/8DwZe2c6ZqaC0liBXRjPCXI
	tAjpdaZtdA920fW49YDDopaYAGPeDp0Np/lPz/y0tYrG+5u4E4s3kzROwdZmjeHG
	QIYeqQq5ZU7fv8TpZGTjOn1H41+LGYMxmET8Wq2UHe7yIwyo5LdVtXCq7l22dJLe
	69VEaw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rt7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:27:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so21682041cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300871; x=1796905671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=RP6Lpt8D+2Z7450hF27YHO2AenBjQ1dXM1mJ1nNHVEtMHePPk7/UAUbpR3cmCH9TZH
         PHYuGtdKPy6OSULsmio9YMbHWP5ezFKsETg3HEo6AmrLf7rl6lih+xnbCvtEzoZpe5Do
         Tyt+hLcW3H+7aqDLOL+BVZ7Md7ww8HuKD2nw/xMVl5mM4odskSjR+hyiX2ieB5wFFINw
         3hl4hrckEbuxokdP3yH11y70+qvMWdE8FVDz+GyHbWHNuN2GCRdLqWKCgXi3RVnxxxwf
         0bBng+a+NVxAAaHxZUuHzt/0negSxakq1fJpdGBrEwu1SMLLUt/TdPDHyOnVtwvcwISp
         LUvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300871; x=1796905671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=z9Pv/+FYhGJBE8UFziO/n0aC6IFELwujaKCSHKv2IW9rm/c/QIH+oUSyN/aWSyNlio
         dWgGTk7AQ4xxN8Nr7cwP7XEJs/bIoxxvwAVhgxR960bsxhEahFZr0N8kiNpRb6GqcVoL
         OMH3QP1zouXSV/yy57eTqebmelcadBjtJjPq5/S7cNeNhn83TGJ9AutukeUSMCunwAhl
         Hwzw6sPlDVFAcxdPTeK9G9kCF8b9dJ1YG9+f9cFgh5sy6jxmBtQDVCt6B+2q1DOKAenV
         NNgXWG7jbs2f2vQajKpgzm8HgeyGr4WB8e0/jcCa0OS8Zc7sxfsgm/omSwZSKJiK/0Bd
         XLNA==
X-Forwarded-Encrypted: i=1; AL+hErFnTKNXhpl6db/t+/Y7CaPBUW6/AcKVbnVQjpxMNhqhNlmfHdGsBnkqoVuigfVaOHqKsFrmfXJLHUAXTQs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3kwXJz0g8Z4ZV0u4x+aYC+5xnr2oD/OKcMrzQ4yn869ypAqPF
	esCJbXuM5TxJInF9Xges67AdgmVGci3A8tH54LrdkVvZcUCM9JLVrqRZgOMutm23kcpP5IUU9R7
	PuqPPQ9/r6G+RtUXaBkSLKAbjeyPeKKy/C0kRqba2HBB/ILnzrTC0Uiz67s1g5RKMZ1w=
X-Gm-Gg: AZFdTZc3lJeflYUtimwQid9x9SYuMgZYp/tNtMh7yb8m1D68k2zER0BgbLwobkUztpD
	L/mVBk0DTS3WRDPcoacSgYtg0c+nRte8RBJ4Ikzc160sOpuru8kFFRnm6/WPPNyHWLSJ0NFv2+C
	B0zP45XLg5YXtvNVOqGEMRVfjaF292YfM7CpZQ+bZslBlYgenZii0tonf3zTxl/AyiqqHh7GBrD
	KHQUhWo3rPgb5NyDd4Fu89b4KlmppJX0yOWusHQ9YwtMhwZXUB4nAJBUpKMo47qMBCwa5jrluQP
	Dm3ZOCMU0JrBprzmIW0vcm7+2fbkj7QPPcWJdC3qIhbjIVmPmbzouNvK3s7cv2AixCpB1mVmNZt
	FIje8ONFS824IMYGXRX+0g4A0efXNHdgUS8LGs3BrOb0HeLUlyVZ/YeF9pFKJ6G6Gpm23Ag==
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662891cf.0.1796300870828;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662541cf.0.1796300870413;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1481742366b.69.2026.12.03.04.27.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:27:49 -0800 (PST)
Message-ID: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:27:46 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: g1cvclNJByjAFOCMDlVi_xMIBGoMyqLX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX7mQiiWDWc3Aq
 nYHqP03oFQknUSnEPfKxiHSYzrcHL4wkdXutSMVJkZ7vL+7cAuV/8Qgi3g14zzbg/PALZAcjVf2
 QfG2sQKPVPwIPtCpp2x47w0q3bizsFG3sk0NpcPBDcvlk6+tXgsHo0eN2hlZfNr5a8Chc5xqSj6
 o1dLxyLvFx8gvFB/XQpqcXFqyI3HgfFi88WwK5ECu/drRypW3U1qT6flp+szJdgxss0IcPl7gjU
 q1qlyZ8/IvExeGhrPmGKt5GYhLQVlAKQfS+kyaRN1fcuB9hNKFqWeJoVrv6CdClUQ+K0jMzKVRS
 H7YQGin8J8IRi5W7VAqqX/FN6Hs9tiNuHxknGPGmmLX33Xi3C1Ho4wNeKbU3Gsziyz+VK0vBjR2
 j9bNJIkDbMirFGoGEIbLvyaocx2FbIbgLL3/3KEP+ysliD5s9Ih4r/9ErjW/W51HYD0xGLJq2Mn
 6fv1F+8RwiwdE9uTp2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3vGswPUQJMC0
 XAKlNC3EW0jnULUXq+eJZrNXlg5MtfnB6sF8yCm9sGMuxKb8kT0yuCSbMNiJHu8zmBghvKwaTc0
 7V4R/XD53sWHGecKwBK+dXm/wADtfE0=
X-Proofpoint-ORIG-GUID: g1cvclNJByjAFOCMDlVi_xMIBGoMyqLX
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b116047 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VZd8OULZ2DkZCbrbEmwA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
> carrier board. Add its device tree, describing the board-specific
> peripherals layered on top of the SoM:

[...]

> +	sound {
> +		compatible = "qcom,qcs8300-draco-sndcard";
> +		model = "MONACO_DRACO_EVK";
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
> +			    <&mi2s2_sck>, <&mi2s2_ws>;

property-n
property-names

in this order, file-wide, please

[...]

> +	expander3: gpio@23 {
> +		compatible = "kinetic,kts1622", "ti,tcal6416";
> +		reg = <0x23>;
> +		#gpio-cells = <2>;
> +		gpio-controller;
> +
> +		keye-pwr-en1-hog {
> +			gpio-hog;
> +			gpios = <9 GPIO_ACTIVE_HIGH>;
> +			output-high;
> +			line-name = "keye_pwr_en1";
> +		};

What is happening here?? Why do we need the hogs?

[...]

> +&soc {
> +	lpass_va_macro: codec@33F0000 {
> +		compatible = "qcom,sc7280-lpass-va-macro";
> +		reg = <0 0x33F0000 0 0x1000>;

I am not reviewing this further.

Konrad
