Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596533;
	b=5P72vIueOyv3A2R7rGcqTnJfK0U+KsF7jh4BOTkg3BoFsJHMmmB2B/HL2mDViDLdmjGe
	 1hWtDjp0aqD/AhfuJzYqE2UR2yN3pJse/BnIRNb/7PIFvUms0xZjJnEHGt92DQ26RwApB
	 IrCiYeIDt1ww7wSsbTAMqdwC2FqtYLZ9L1JSm++lDE0YvP6/7n6hmILeRbCrNAOMKxROG
	 UEZXSHr3w7Y6Um4ZaJ76XSpD8Z9B0LOxGyrmDK7z8cJlQi8w8/sC5v9auHup7O6nhbnMB
	 +WMxouUdPZOUJ3tI0p1cYcneUyP1TGhed4oJ0ADsk+rJujZUjulhFnEAXcQtQB/cRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
	b=5gz6k5rQQYrB9gdIz68ZlE5LJ4HzqFmQDFBzQB/CZrUojsARW59qvYGBiYtnl+ECL7Fa
	 INtOn8lEj0x9pYEFeCIWFxfC/CZkjWg9BzQ+nIyKYnUxi6fiR2lm1SecBnc/5Ou6qi4Bw
	 eYWq3mcFDtKh+kOUh5J8r+4Y2AAZZIprNav9NjJ20MVDKI4b8w2sxuWdKRvEEy8pqqhRE
	 5ESLI4Muk7Ms8x0UgkKGwxX7LxgA5alh+LlOolBbG7ktreYR+Do/UY2GijVTbxz007joJ
	 PJjRqNbPtbFpjKkTF2hb3KTdi77es8yA8QnBJVdCR4+drphkJjZufp+ftN2giDkgmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kpluU/Po";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876E1606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NNtkD+2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kpluU/Po
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3Ti1084196
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Gd3jq0cBHnX9lvfMj9D5FI3N
	3j6M+iVhlNMDRrKNU10=; b=NNtkD+2bFBr3rtuPqDDSru3QR7cfUzRkvZiFtsLU
	/tFlCGT7MxQ9dKAJH3bCYbsNMIJIFzO3z8nObG28Vq6B9O7oZispHYUY7CQEv8BS
	XQZROh7UXGiphsSkcFVwu+p0HfEFfV/eEBxo2ABUgdlsx64kPLK7aec6Yt4S5CXk
	N+bHHP+ZV8224HUiUzbQQ3LIulS2ZNkYk1UgTs+CUs0mPwFqToJu31ov5YQVNoCQ
	z3E7bmcX7wzeGAbKJ33nrgP0uFtJeW85ZryztGt+Hhzemrh5aT5p3C6u1F2kuLCA
	QqzxI7QD4rwjF7qmluf6Q62+Hc9IJ2m3kdAGkreSt+lfkg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbnah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so2143076a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596530; x=1798201330; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=kpluU/Po1m8Afael9+Wm3mpomnF+fXmwUTQGx2dFEBCSPyiAJWE5EP+AS1uOUtVgry
         4TQgB9SHEC5gsjjEDuHrzEHWYtjdzOrZfkjQLQn6H5H0l5uQlHyjAwsD8B56rGF0hJ/W
         b/6c2+DqVJFIvxEV99v6mepRL9/Uj/GJdsANhxUQ7jMKUkU8yo91DqaAcfNqg1YIxI53
         RJUk1BU5w6XB2nS7a6fsTBOHnvXQLpNP2cmdxIowNO0pDmN1r7AilVCq8/4LtU8m+ujU
         8w2/IIndP0VhQt7vsDC3ZDuy2xDezvBKXyLn2OBTyxt2lwlxb+USsTDnAEq+C9l/p69D
         GYLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596530; x=1798201330;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gd3jq0cBHnX9lvfMj9D5FI3N3j6M+iVhlNMDRrKNU10=;
        b=L3NNJJW5xPb4aiu+TbbPqBhEvFEAIC+Mr/E5lCOyFoLfugOPxYygax7sAgNjCGI2CE
         /Fddfcw8xvKv06ynqwyOS5QJyFgj/nIhSqz9I5ECv9f/5B0bDWjQvbEpSDr3JZqC0Tjt
         Drc2CeEirA4arOCFbkgBtJScErhxfFQS0zdIoHL7ZdIAj0lk7czYfUK4RNJsazRUQy//
         sh7EzncTuECBxRoJ6am7EoQ0GHqBPfJMSyle3Lm74jAo7BblNhRpZhyVPPrfW9Od6cFX
         jZkGSwUZGMKMudG/tmMDdh/+c9ODn81QSd8uimjLZu6LOVvYSD0q3NMMs7IMF1p/X3uw
         8xcg==
X-Forwarded-Encrypted: i=1; AL+hErGIE+pTUqgqby/k2QLOrP9zUZRRn2WZfFW5nMjIhJ9nMMK6OLSGtsVJADNXCt8HoYnQ+ymwyR4hKBPzjIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ6lQo6gKmPcmdud8liIcJyl7rleI54iDtQGuUJ6p3jSjrfwry
	CxVQjHhhrC5u+PaAXjSanhnOXZ+qgPTDRAPnAAqt5sRRioQMWrRqehSETH7jviKIqgYoNyyZnLJ
	WMu6AiUMTDpBCbl3zd6ux3YM9wOXdN2+RH9jw8p7Qi6V4vJ8dgjv4zMt2Yt7KvdqeLwg=
X-Gm-Gg: AZFdTZcuSn/9VEGmcuntmJVB7H96z9fFYVXNUvTcvspgtnooyoiSSBALgYLGL53CfXu
	YUaAY0Su42BDeaoq9ekrV/p2SYJK43qjjMkXFt5rFXzgs9iavyop3pvPHASvOkmLdtgkGRuKxB2
	TY3vpwbDBRhExVgrO3M5mpn7NGp6RT37Psg36SEDSGBWrrRI9Cbh0Ku3OGRZpp6Uy6+HbwfhkwO
	ENPhITpw5kDWtNRiKUrQSzZ6NKc1jRryhFV5Ohg+1cOilwWf8XubVp0ljuC1Ve0F/E7Jb5k+kFy
	ZwdVysBXFU9LCIJGNkLgg8Kqs6jsPDqNHpei9zLB97bUeRu7CqQasooC5uWriyOjE+6vyT3RZ6y
	WRAzLyR1xUGsCI7xKPc/+gyonQlZbMhtNIHsUwx2LZNsOH3d4adL3SoROv55QdcSxjUSmttrZ6D
	FpWpcSSgh0zOuSBA==
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210051637.16.1797596530357;
        Fri, 18 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:6372:4587:b0:423:c44:d478 with SMTP id adf61e73a8af0-429e8f8ddcdmr5210019637.16.1797596529853;
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm8683926a12.9.2026.12.18.04.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:22:09 -0800 (PST)
Date: Fri, 18 Dec 2026 17:52:02 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v8 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <gntr5zatdpj2xzu53mthpnshfgrrqsrdnsa5vxzo526d5nygrn@xsi64iyzhv6p>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
 <20261215-pm8010_i2c_support-v8-6-bcc15d4e5c75@oss.qualcomm.com>
 <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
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
In-Reply-To: <20261217-acoustic-almond-bloodhound-c44b7f@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX2UbjJApwiL1p
 6iV8cpaWEXOz5urK3ktif5krq8M0+1G0k/begs2EG2vSztxv4lgw9/R4fjX5ASndRNexWq3NWUY
 Dr3jdc+Gx5+Orub9ichWAmMVtnPZ9KrBMCL/1A66Ojp7cZAOKnNFCFCkV8+Pt5amlzx+eQF3CXY
 10Jw3bKGCacCFLOzrOer0kbOwFaVr1FxOSGI6hVzWaUgZEbIswSTb9YxHZOdo5tQOXVrWuo9mmi
 h9MIct+1rSwp6EscHHPl4DWMwz1PxeCLnSSUbd0O2qsgPowAGJuDOQC27wuRHg+7TDBQ2Db7+I0
 afrCQEbfq6Dn9vQW61NrkGKzcnvHYpVXQBgIhQFz3rQiF8smQhWjxBl0C5kZBA4GwKkV5fLjXYF
 h4acCD/mhA8kk/cu2vqWTGUDxX+wNqz2avgWBLdeZ2CiCAMizEoIr8PFQjvZC7E3DaOABqAZMj7
 iSPKVFLbPKLrVsktv6g==
X-Proofpoint-ORIG-GUID: BAEJ6W71Szx54Pol8QHJssJfewxx2dY5
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b252573 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nPDFQX7Ho9zWGPWsYgoA:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXyAzNm4qnWn9c
 AJRgD3ff8X5hfGJuEDR6jxeDkWrPwCNVhRxrw/ufmJeRbGs0gBXmc8KmBvPlcPGjilJlnflaexS
 zeo4bNsfoTR8y4653Xr9EmvdLx/cQj4=
X-Proofpoint-GUID: BAEJ6W71Szx54Pol8QHJssJfewxx2dY5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On Thu, Dec 17, 2026 at 08:21:32AM +0100, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:07:54PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > 
> > Some designs integrate the PMIC with the interrupt pin left
> > unconnected, deliberately. That of course compromises some
> > functionality, but the core function of programming the voltage
> > regulators remains there.
> > 
> > Use an allOf: if/then/else to keep interrupt-controller and the
> > interrupt-cells count tied together while allowing interrupts to be
> > described with either the 'interrupts' or 'interrupts-extended'
> > property, matching the existing in-tree qcom,pm8008 users.
> 
> You repeated the diff. Instead say why do you need to encode
> interrupt-cells dependency duplicating one from dtschema.

Sorry - explained it in detail here on newer v9 version  -
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > 
> > Also disallow #interrupt-cells in the else branch, alongside
> > interrupts, so that a node omitting interrupt-controller cannot still
> > declare #interrupt-cells and pass dtbs_check.
> > 
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> > Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> > Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/mfd/qcom,pm8008.yaml          | 19 ++++++++++++++++---
> >  1 file changed, 16 insertions(+), 3 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 19db1cec4621..e409cd7e7bfb 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> > @@ -122,8 +121,6 @@ required:
> >    - gpio-controller
> >    - "#gpio-cells"
> >    - gpio-ranges
> > -  - interrupt-controller
> > -  - "#interrupt-cells"
> >    - "#thermal-sensor-cells"
> >  
> >  allOf:
> > @@ -141,6 +138,22 @@ allOf:
> >                  regulator-allowed-modes: false
> >                  regulator-initial-mode: false
> >  
> > +  - if:
> > +      required:
> > +        - interrupt-controller
> > +    then:
> > +      required:
> > +        - "#interrupt-cells"
> 
> Drop this one, core schema enforces it.

ACK - fixed in https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> > +      oneOf:
> > +        - required:
> > +            - interrupts
> > +        - required:
> > +            - interrupts-extended
> 
> Also I do not understand this. Expectation is to require interrupts, if
> dtschema has some limits requiring a quirk here, then your commit msg
> explains that.

Ack - added more about it here in new commit on new v9 version.
https://lore.kernel.org/all/20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com/

> 
> Best regards,
> Krzysztof
> 

Regards,
Kamal 
