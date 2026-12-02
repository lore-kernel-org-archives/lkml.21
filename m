Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228123;
	b=Xpa7JJpL5j1kdqGNIaRh6z3JIRxuTVfHvCCQ7kLDbyNq+w0MMPT92rI0MBjHgW8o8gLP
	 I5DYVCqaCnivL8FoNkhrQG5zOvEW7Ya1FRPyy1YJhwhDtpAyxvxwetaRuFZlAq1TZ3KNY
	 uDlm5s0W3CmEmK9L4O2wW0jSP2pVHRiU5W1RyyA6Gj9XNXqcuXVP4QBb3uOLEmRtZe65A
	 S79Orl7D4mR8vdZC6DbnFWhZdaENCGvTsI5M5RItYA/vunqO5ZQD03ImDuT4fNAwl8+kH
	 QrT7zGSG4nz+BafGfvs2J5JlghEGlGBPAvD1RWoxFlp4PMHNkCK2g+8q7JJsYLcJfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
	b=5A0JYbnKEg99o5PIJ1pfuO/vJm9T00cifnmvIdmKHwgHKZ9yHeNuDGSifPC9S6D5EU6g
	 6+stJwmVrSswobv0mXI6uOlo5seaG8bVEwwRcYlQnKHqv0QpSJF8Bv8tYzgd/O5TCgDL2
	 qXeqP4WydOxNLNN+r6h5h/dWBPergyktQ/3QBHzLGXwG0lldrXXhqsc0wQHmR4SZ0ZRjt
	 va/ZPVY+0wGjhliJgYqVRvchIu07UCAbuqAxorHQ92TXnDWFbK9ePI8+qS6uQzk7CqWx3
	 xPgEMOsChzHmPkN9ZuEhlKuN731Wuax7SCaspCFAAonJ+U3Q1Oh+gz1yDLVRlshs3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F292B606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F292B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erp7SYeF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlEuwP2p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQPBB670324
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 16:15:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=; b=erp7SYeFbxCzW06u
	6MNlOgxxZBOSLrRNvJYql6jhEdcjyuuYcaSh36Iw6TR3St1RVz5ZZEzvzVKHwE7v
	LlAjwoctKx+rgk/YyM4YFnOD1Lv/TsLEHtLDajwX2A0YSvKwxna3GnVl5ybM1otZ
	DD1n1g+tnfu7EcXQ3TIx1/LZ3bjmISorBGA7x9fZEAqMGK1khP8ZN3efylNcRV31
	tY2iWsaCsUy30krP3D60r+bmJNvQlyuNt6MBx4To8dLOlxKsREmbPAAc4//MPd/v
	n1i+JrsHFlzXM0kF43I3rw0G6yJLSqA0iRdrbE6SScBXkt134gCy0q7zwBkeMmFE
	WsuxJQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y11dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:15:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0099faf4fso29025e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228119; x=1796832919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=QlEuwP2pmangarKhDP/pWz9PosPH2Tc/tZmdIZf8MZgmBe4ngnH7Htd7vNY414/aBc
         rWx6ZwTUNrn5/ocYIrnuEqpQEHPQe5K7Oyx1vvHQZ3BHG8S1xCqF/83E1hvbudFpMwcC
         2ydpi6J4+Tzf+JXIfPllQPw+Bl84xvflocs4r0oOwCMbpPIUMuZ/R26QHXfryEqFFEZb
         zwls6yJYl/ZdxQG/Xa+pVxUhJFNZ1tfO/ZfvkORlDHsDXoSuMpRrqJdhzDK6w1eEGuZv
         ifpUXavamUfj19pMZC42gx4ez3NvbD9AOyZtP5OTvBZY7qiSuZ+YeAXfmH1eZXjPatrm
         IT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228119; x=1796832919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+FfKQiX+fBR2H2Gbk82bZ7VaTkdIEcpWJ/HElxB4rc=;
        b=RGoboFt2/kK+oVFyljtzPQrD/JaFtVNor1jx+DA05rvGPqtk9E1UkLiktwdyK80xtg
         +r8fLDHmaC3fKvA2MPKXwMnUk6YDIIqzSfcsG6QzzjvH+7XFVr7kj9qDmOgSSKPtCR53
         hiJjL1Tdh5BgqcyYsXAkBQpTQzKIrvQBrEQexMA9aF3P9UJ8ujNjdSGLHeaOeALIUyTN
         GbvFT85aJylTglOmSboihDuMhMOWlPTEu/BxA04vExzCSL5TmAUv6hoiXB3Qv/B9VV1G
         /6qjp8CRTLXUIF517rKIJdEJazoSsoIXVzhQSc02hM90DGBsIcteeA64mr1941P+h51p
         ej5A==
X-Forwarded-Encrypted: i=1; AL+hErGHeqpo/vkiYCL44mJPfdg3JE0G4hJXosB1OXqWHNeaa+5AWQkOWqTUcf1z0Tm5vjl3jmAKKmYKZRnjVNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FEGQ6mmK8mzc/zcXBNlDwqvycXPLLrslTqKeJe+AvaVV0XM85
	xocdo+Jp2bUEdPeA8R6S82EMclMgERPJNSxjc7zibkEAegbQ9Y5viYMfTnIbYgSdqVwQ4AzyT1K
	aWsCwnRQazzZnKT0rvd1MX+AaRkI7MxdhHGp6VW2MTkFeQor5vFE0SitpbrUckm3emQE=
X-Gm-Gg: AZFdTZfpnOjm3KeNJ3pS6w3iDqZawY4to6oxks/bJIFLQ+uZNwlkGJmY5xLJ9srHIEF
	VeoEKYd3LVNfV/erV62WztcKGOQmfnXqZaIJItemtYzsFMm9KDYWj53B7+27UF4maSwdGsj8saX
	RoEl9RKF1oq+99AXG/6nyza6ZuAcmRwwS5KUrxbYWhymvonCKbpEExXuQbFNRsaVbTdWxLER41A
	FyvIiY7txoQT2F2ZZ0rJQHFXLds218ae3o6bXIfVgmOndc0jYGZMfPM+Cz6uA/Pe/FaVeayIBIH
	wHIVbJvHJR3AjIwGancii1B3YuoTRyfu92if46/+pU7xKtqTogO0cAQv9feAzSI37oGXEPdzUg+
	tvvgOXukSxsfGV4kC8orAzz5EzJRTxwxloe4+kgoeT8Rf5InRfytn8JLCCEDNB8VJ0mTkJw==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709952e0c.1.1796228118734;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr29709874e0c.1.1796228118277;
        Wed, 02 Dec 2026 08:15:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68887sm1391871466b.20.2026.12.02.08.15.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:15:17 -0800 (PST)
Message-ID: <28316948-3d48-4b81-9203-06518d9454e3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:15:15 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: lemans: Enable audio over
 DISPLAY-PORT dp0
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Kumar Anurag <kumar.singh@oss.qualcomm.com>
References: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261026124151.1086275-1-karthik.s@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5MuwI0KqPwfqyHnXwgqYoTJLD37xvxsz
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b104417 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=wFFLIXNFJxrFBD_84vAA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfXx69HZukuRDqu
 8AushNUXHAOZIMR3gEsKonbMHpM8ogY5by94GgwQYCzxebBKYRtgzVOCXHjJHBCiZ48H6XJNQJB
 m9OotL+wn8avM+XuZgl/zn06z7sMjmNHyjiqdlMWXvGRS0iluCHatVPgJfOjTxhLGL1Bo70ZYFi
 0rCZ6D/5UoN0/YHdFV63N8lhUyYaDbmEBSKxF/Z3F/jr8L+US53XZQxyoIv40zSM4E5wH4SLgEL
 5WYg13V7OQrgYlVFwzhjNSmhY8/gKvDBsxmEDUZeqi6TEOwsOwVn9x0pmuBV4iq6EvEteJ3TCxG
 FcTbAzItrxYsFV4cmm2JLnI1U4sW88D+Q2HWeMWbFaRVF4qar/GK4zvGfKzdUSFxUIwcXOf/fUC
 ewjCeXWNuXedgrCezqL2SA+q/OCpX/83i02aBA3YBN8kBSseKu0Pv2iaTR/Dk5V/JPq4403obd/
 oqdLSW91x2q7cSLah/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX26m3uDVhS/B7
 fGT/Z51xM+QQi5uvuUJlJAEKrxLSAVKgYmXjL+9NC5Zdi0d2Kh54xKqDTO5CtkGoHOjMAMn1rCj
 xKFQvxe2nyxqoZkOc6NoDHr6YXiikfE=
X-Proofpoint-GUID: 5MuwI0KqPwfqyHnXwgqYoTJLD37xvxsz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020064

On 10/26/26 1:41 PM, Karthik S wrote:
> Add dailink for DISPLAY-PORT to enable audio functionality on edp0.

*e*DP0?

And why only port 0?

Konrad
