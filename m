Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606669;
	b=r5Z2MTjJSv7H68CiT7Q/bWbCjZxPQYtkblxYMjefLnRhRnOqVEazv4nO7u6tSvFtyZkZ
	 YpMGfjl58U94NzooR9v/XTZmwW56zqnW06Xvxg3LzRUTDVxTsKL2JQjdLeIk9KwqCIU86
	 7fOAsqcD1+v4kkCVrWBVpnGpXgqUnj40VYKR9T8jquYoAHPmfvRLP2XbXkFiIM9KbMSb3
	 w0+xUOrxFRXQchGQiBA2yKGQdjuB8Wbpg5wrJP8koyEI5ZdRLiybmv7UmG75MgLVBTAbZ
	 xuVy/8BVHHB1VgNRDPtqnr6G0DWX+J8VwsNDdajO6Q0xc4osQUKy1pMr9mOSFM/Y6Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
	b=0fteAoEvi2G/G5IfqbeuVxcxeunWAsiR14vhYSjXkSxSnmbdTzfv2veRZhF/KG+G+uVd
	 /mOv6eSvmA9aS4BfRgeIsLxyki+QN4gwQxt7x4Sjd/m2/OpwD5hAzeSuOqs8V3W6+MaYC
	 ni1ecpMhFOBrusIAi20XVpl93Zi7nZbZ/3NCm+ulBfarCyBxZL3h3qzVOfAdDdLQg9x8E
	 Rz6Xg6I85dlwnLuJ3ZJ8ewuA/BEp6ajPSiUnN3BGiqQnY2koI+JEr5gzb0IDq/C+rieKB
	 yrw2t4INvowDpAGUIZxTf6TVWp/CBU4XflJxBCXE7VbGilHbMayUVPS+hGfJiUPjpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BABB606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BABB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbWiD1139186
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LInYKQHsRwry4lu6YlZfFbK6
	6VzafyEEFuXxxi0EgN4=; b=b2GnUXfXeecu5QId8Es6MILMgjvF1HMQ+JZQ1Ll9
	Fdf7uOkRN1KuTPoSues4YoybqeRsPHLbIJVv4Ou6GSOBA/7rQlUaTokkRDnsVLmt
	bb4CrZO4AhruZg7dDsFJUOMBqRxNO+meWa8p1frf/OapT9O+6RWg8Xi/44DM1Mjk
	jyruxjoCPOUr5TUN1ckhnjhviPFWbMbCih5vQyBexDDwb54kqEbqVA2gJBQ6Xf8p
	0es3N1jYXRqyg2xYVra7AuQEfdU0VNlPuep5B++qsLz3IArn22twZS7mTLcdgMLA
	vPHM4as25+0KXoeL9WF32nLnhlDHCFEroKW1unuB8iBX7w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbb87-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so2739823a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798606666; x=1799211466; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=LeGoyBK+wwiROX+gVj7IK92PSPB1GuUoe6m+rrTEaBPwvSWHdY8HVzAV8/So+aePws
         aHscKm2rDFR2ZEssQH6WfzrXGl1iA69+1FFJoZeOleZms2k7bIdZB2Zwr5jMnt0wTSR6
         jm91xCpcq/sIEG3zenKdO1jnfeIok3OIVMcGMzYJoQntg5DiyHiSU/ZlATltWhKR6vj0
         fiNtoXnCFehFAD/M8Jq/WsH7mlm/b4eVCHzi5OxZzsCsdZX1WiocTeq6VAjokFms1dlm
         XofNwl0HgetV/1O2NbOIpBlspQL/3Bv/+lzURrhaJ7LetrrkOJGgEDukMbWjP7QDB3yJ
         RsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606666; x=1799211466;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=XSJSVqrJCXOA7NEM/SLl/g33Lf5Hj61J2pH6uJoM7hfTVE3J7L0bXTugQluv5Gcc2L
         K2FKJ6hllrgE99PfI9PLNOVKcB0hwcP97my5Nmjiv//g6AvIInNVzdzFiQhbNoomAQKR
         3geK6BNvOuf+5qkH4hv21E/JLgpGwFL5y2ZTsCu4a+W32MwbT5e+TtMTGqgh18UUbHKy
         Uy5/+A9DZUWzvHf+uZM208193HeCYPvz2RVCObPSINGPigKIvVMx96vtbuf4ZCLF9UrS
         oVGFv1JpmnWffzyGhpMOMZo/hI8bVVREz59HT7tUYD9cyTDZRgqJn4gZMfeEtB1vhvNO
         WbDw==
X-Forwarded-Encrypted: i=1; AL+hErG20dEKjqgqziznXvx1GZMz31Al6jCN6RMgvbJT1lPwSHxwBV47IrjcBTQVuPa54j3nv1eTtb+C2teBNmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNk9LyI0TUjQfnbqvHe7I2KtDtH4sHb9lw+bUljtj79AZiV7n/
	6JXX3GV3QpelfNgexI8crlnFMNIAVlLgvlExflCwdytwqcP/fztAlPNbWuhAnppLzcHWOB3gW8k
	YGY1Gy0u0Ybi3k9W21+JWqULs90slNzD+rwA3mPLsWInxSHeSjy9hRsCE1j8tMXs3pNI=
X-Gm-Gg: AZFdTZdYpSIlwimv3XICRSo4cUGXy6kU6shodL6rRnwt9qEXDc6v+VZNbTN8GoQrSDB
	Emt6Q3I1J/QAg3FO1g0REsgDRLWb5TNGNJ6l6kV65jgo7rDhWsdR4D56vBv3akm3obuwdPz6IpP
	WVqkHd11+/xZIeS5Ydzc7G1CXNTXxK1R6ZrTHj3Z5sWdbDRYaNe4rgmgnoFSuN2dIcFP1jnGuwc
	zTmi2DjHEnUY/s3wOarcuPb2DGEeEOGlBIZsLQv2ilOfvQnizzL4h9J11SYjFHsZ4hJllr5gTMd
	ypHAu3vXmqQwjDOmiuKcYx3YQg73gj6w8y+cRrgQL2EWYyr9bQOFH7VkMMPemwIgtruTs7Oc5QR
	zkqqJoRjLfyDZ0TEMRT+67vRfacd73vFbYbotOjAM3cVmDrh8eHlQQpzvko9eq1dUJ1F/QfbJRw
	oHtESu6FYysg==
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069638a91.59.1798606666230;
        Tue, 29 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069615a91.59.1798606665726;
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm3543032a91.16.2026.12.29.20.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Date: Wed, 30 Dec 2026 10:27:38 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
Message-ID: <azSPQhl1lX2tBQSo@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
 <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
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
In-Reply-To: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Proofpoint-GUID: fkALaCPchoAK8wYSonAUAdOXIzIuNUSx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX8ESEG6D+qKci
 0rm0nBZXVKTUsMXWgVRmKVqrKgJ4ew1ZH9C3QjGL8zQOwSfqa8lBBxlrMSCCaT0AookiRLLjPN4
 pHYhE2CiYOnoXE4qLPyqiJ2OqClF+Sk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX7YLdVQrIknCr
 mRXyKbdwYPC/UBA/VyCUa057K5pi2NkQ32oERtiSvkKcxyiyk+TwlZx54vTByeFemk4dehc3bEw
 NkJ1bloEPe9TcMaRLS1KoxRxNyCCie9KP0maIWIEYwvP81l0C/DBAAQQV4qeN0KnoTsNj/7p9gv
 TNi8QESyO4gvuupPv7B2Vvi8Wgrtx2Re8+fT5Wpfgo20MNl2ilx+FmRYumXt88zyCSBHnmu6VCR
 RuiiHadgJJBl+EDUu53R89KArhvwEqtfRegXHbfdsWGF+gKfCqBUwkSRV7+7ScR5jpXwdLgbHYx
 g6Kw5MAbyU1ptlDRx/iHVG9Dcm1OzkS9BEPOnC6CR3y4Q8ofqcsxwMhJ8vf0EsYokWDsjLjNYgD
 0lgaUncwEJTFOCauVEtn5ioGgB4758y5oXRmH0n7iChCTTk3OGRteq/qRPfqjjxfQZKijZzHMWy
 gQ7+rpBUcKlJ3Kcreog==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b348f4b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9oSqxT1CEJnnbRxnmFsA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: fkALaCPchoAK8wYSonAUAdOXIzIuNUSx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300019

On Wed, Dec 09, 2026 at 05:23:33PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 integrates the SMBLite switch-mode battery charger IP, which
> > differs enough from the SMB2 IP already supported on PMI8998/PM660
> > (separate SPMI peripheral bases per block, a different interrupt
> > set, raw ADC-based JEITA thresholds) that it has no existing binding
> > to reuse. Add one to describe it.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +  interrupt-names:
> > +    items:
> > +      - const: usb-plugin
> > +      - const: bat-ov
> > +      - const: wdog-bark
> > +      - const: usbin-icl-change
> 
> Downstream lists a whole bunch more interrupts, plus the USB ones
> belong to a subdevice @1300, please describe the hardware
> completely
>

ACK. I will correct this in v3.

> [...]
> 
> > +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> > +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;
> 
> The second cell spanning multiple IDs is a red flag
> 
> Konrad

ACK. I will correct this in v3.

Thanks & Regards
Raj Aryan
