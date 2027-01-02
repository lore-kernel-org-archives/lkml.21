Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872786;
	b=YvRzr7DSc46YoHMksAgl3nhfGb8Rmlg3H0bJ1xGtuytcKhnx/fZyTnxN1l05prtVuW2u
	 QuZRqIHqxbfPtGG9G9xdT4pzc/PVwE0ygDGVMdTXDn99Rxsvd0lgxgs5L81XfVDuzN+/h
	 NYKbfC/F6Hi7iQcfs9vo7TdpKukDgTttPV1WafUZKp21DvqzqzYD+lQb2QWZmQJt9ih2o
	 I5ZGB1ulUEFBWHIGn56Q4MRkqDvTDerdJvjLxk0/LiMr+le41SWRIirm5xiSzeGs1TVVy
	 EQfJIkWBLTm8ReVWceaAG1AQ24ycLPY2UKzG2An/o3d2UF+hEL0XbPWu8/X1/Nm1hrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
	b=tZLg+18IMW+RLMFyNUF4RH06MTT8rDif5mqn5PMsQUg5cKyTzehzspens1kkb2maRXpZ
	 57n13ywAIPfJdgNcBvjeaxoOOiSNzhyy1RjzSfjU133OhuUaOnzu1Vn6oAEbooYmBdLCB
	 T2Y823bh+BRNipLQX8Mtcn+bVCEU+o0nAHtOCuHJ1Wpv6VOul/G6hoLqEO6Jrisp6viWs
	 oNqMjDJD2B00GGubDWWBisdmQZyqHfzEG5Onh6BV2D2Ver4AEBbBsEfYZGZZ0qqQ5wT6r
	 UN9YSqqBYHVgjJTcuXYHp/OR3M19me/bNTMukIUvvzjKhyTrg8seiR6UjCHKsYcxinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA61606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA61606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCQMqvRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajGHUB9Z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026lYcC2989623
	for <linux-kernel@vger.kernel.org>; Sat, 2 Jan 2027 06:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=; b=jCQMqvRXMcEG201Y
	z9sGHElUyjj7xHwImgA3//O7/dMZTYZDFBHkI5TojC9bpObfgXYVG9zsZzQ8HAAf
	x8U+GhZsKvex1fauJnlqimg3sUlT4+1qkY9SYyRt7av93RN/7mG1vahTzw0PdVww
	6j8FsuLkF9FKOWEHmy4Wy/cEup9N87jUGPTrKBLXiOVS9oeRau4sIH8FOAjuUV5Q
	GFX4NzIpgPOjhR+5EL3fM6wAsvtd6DPMnNUrrLSMry0jzLe9fvAOvrqfA9P8FOIb
	rQy7tW11FmJ4rpYU258pb6PtmUpqsGQqGNGGH5ldCxonlSvLpqASZfdekickHrnt
	uEouzA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsau896b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 06:53:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa8523538so10349476eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 22:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798872784; x=1799477584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=ajGHUB9ZJsqij/gevZhnTEbA+uBTpoTA4hmgVKjTuhMft1SSWq2Gf0ihFcGR8zwOlC
         AAAuae6CpT8O2cDbdJ8kIkhDGA+J7drExsytQW9yDTGfFJOgGtm1kMIzgqKkWDioz6FK
         jw6Y40H0Sadc//BGLHvSdWhM6odblhEmHAek/1gKoYPM4m+WVeppYTw+gHYZk8Nqk5t5
         UcTy/qp1LQz+tPxf59YAPX4lSct98DHxQMikrPNtc+abuOwqwdRfeiUuIOEaNPeigx51
         xNKUC2XP6xFo0PtOxi3kHj44CUrZCMywmOW0Z67kmcjc+JMaq51wF1oQsKjK8y9lSoIb
         tUYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872784; x=1799477584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRTA9/0f7PXsXvnAPgMStHgNXfpysMS2w6pOi2LI8+4=;
        b=vDn5drnxxiVKIWmThc8ctVuEGsycJINvOwqTwucuVuLkeVbx0HIhORFMRFszlKnyWr
         Hyxh7QRwl0+86iRDwoc8n9VZ4h7M5KUf0gpGDyRmv0c21gFeG5ioJRgxH713wFy3Oy0M
         eYqAiSpn9hlLCco8dcbrTGiBjhJflmVPv9ITd1lbFNZHI48J/KusV9hIUuje/uJPqfAf
         Eym61qJuJrQ4MffRELZUSLWiN+Q9SWePUFOS0Ok3t0lQJKGAkwcp2XpKxwkEmUL4EXwH
         YyP5dUyBRaFHSEK+mOw0OVc5AnGk1CQyr378DrLp5RXijVv4Y6aRZ5+J1NfYMAm1ox8x
         LHqA==
X-Forwarded-Encrypted: i=1; AL+hErGE3WENjVbw0Rb/lKixklpjGjXY/NGfJs8A3NNhqNR8i2jSmGgqrfAJgSOhYUInBCu75NwleLTKVRjGeVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlZVzpudKNpTRXpq7/CLJXveoobn3o6MhLdVBC43IgIX4Ou5/r
	Mood+C86E8jQQq5wkYZy+1qWOKjHQmR7MlVE9mqZZ2JIpc4+rg7rFp7yRrbBNa6RgmfG9ZyzEt7
	NB0GMQ3NuAbvy7j9Y7g6uzbSUJYRbcS9bQLeDcv5ayurix/ZEPd5AP6XNa5cJrv6UfQ==
X-Gm-Gg: AZFdTZfOqU8ZUL1l1WktHfTti6GSbOlmUHmX7921tLe25DuAbHxJM6Gfj5xg86kYiMX
	amUpfmNP5qcf6tVK3Tokk78SMF91K5LE9SatWAEYXnGERs+20b41PKc0h3UnRRUId4wRbfwQcWP
	yjiJSR6qNyoO1FOAMtST1mNk/zNAKAlsQwkLXoYw/119dqJE7U6TQJnGzw5O6urlEJHEsd72NSM
	tWq6A1ex82+UvJ468q8KSY+ZUoU2Wa868ASR0JrLRm//YEf3WV0KayqDgxxlelkZzh5ZmHx87vA
	ni45inD1DrQ/poPgsiY2v6JnzSmNQuMM5sIlRQsfPXd7J4DgYiQM5hX2VkdKFItLiHm/TquuB6i
	wfPia8Vfujiv9QY+qmoF5++XdQ+0tqcAcbwhFeGQETimY2TWj0YuHAftNQlhUHSC7oh4Fz5k3nU
	6qmbNp5KY6jY2gv8+Q
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403153eec.24.1798872783599;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:bdf8:e70b with SMTP id 5a478bee46e88-38b278c53e8mr45403114eec.24.1798872783006;
        Fri, 01 Jan 2027 22:53:03 -0800 (PST)
Received: from [10.43.110.76] ([152.56.8.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm14497235eec.24.2027.01.01.22.52.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 22:53:02 -0800 (PST)
Message-ID: <ca1b0b9c-39b1-471a-ac73-8d83ca281dc3@oss.qualcomm.com>
Date: Sat, 2 Jan 2027 12:23:09 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gH2QxY8jsA9I8l9oCHt_54YdCC1uV9Ir
X-Proofpoint-ORIG-GUID: gH2QxY8jsA9I8l9oCHt_54YdCC1uV9Ir
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX4IxFYKzqjV4L
 TKxATdqbLLvy+NVcymK3bqJuNfeJg4xiUXSZbCJbm4Cc0FP/du2FMeMyr9YIE071d3sbseiVbA+
 GWCdhZU8PqaLtq8bKT/8hrcO/jMEmIe+40lzyFEBKsPTL8bQ7EQix8aQ8zJ8h5MgVm1xJ1Fc/91
 OewFz/MjQxd8Tcv4fY7WK+JKZfH3ZU9Tctjl7ALlNrVikltAg8XpYnjZZUYqaidzzp79aISH7q/
 974HOgd0ZQHUfhNV9k8o+8GY3JY6tw86sJhh86bZLUXbtz7wp0sgwQQv8LTq1R+XA2OxAlTaZXT
 5Saa2ldTC27VCiyHa3PYSTJ+j/SsuWp0dzg6pNAhVX966wOJFpzm3+y8lP+jZMPPMWbi12rCvEO
 txq05TGe7GmSGEsPWQGXZS/2eUCeLNwTQIPQl8hZ51aGK4xzgec0zAivqLotY1WBXeMvobXGdrm
 4ZZfNrErP/tf/rtNjgA==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyNyBTYWx0ZWRfX/EGxJcG2H67W
 ln6Q0tritAgYHA6g7Q/wMliOYV18BEj2jKQXZ/flhbueG6/QncfSiepNdLi5iFgCiMRj26fYmU/
 kEOOTcUG/ZnQfmaL8dOqZz3O5/g+xhM=
X-Authority-Analysis: v=2.4 cv=cq0OAF4i c=1 sm=1 tr=0 ts=6b389ed0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=psM2usBM91ZymK12HFX84g==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=jYvjVvsVEHYKiAl2ZLMA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 bulkscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020027


Hi Konrad,
On 03-12-2026 05:57 pm, Konrad Dybcio wrote:
> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
>> carrier board. Add its device tree, describing the board-specific
>> peripherals layered on top of the SoM:
> 
> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> 
> property-n
> property-names
> 
> in this order, file-wide, please
> 
> [...]
> 
>> +	expander3: gpio@23 {
>> +		compatible = "kinetic,kts1622", "ti,tcal6416";
>> +		reg = <0x23>;
>> +		#gpio-cells = <2>;
>> +		gpio-controller;
>> +
>> +		keye-pwr-en1-hog {
>> +			gpio-hog;
>> +			gpios = <9 GPIO_ACTIVE_HIGH>;
>> +			output-high;
>> +			line-name = "keye_pwr_en1";
>> +		};
> 
> What is happening here?? Why do we need the hogs?

Thanks for pointing this out.
I'll drop it in the next revision.

Thanks,
Faruque Ansari

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> 
> I am not reviewing this further.
> 
> Konrad

