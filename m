Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347638;
	b=Kh3IdwVOZ2otiVQvkiQswVlWLSUk7icCfUVzDxR1CzI1s6vXQDygJ1hRY7nfgX4waPlS
	 I+iikyqZsDQfpUcHOaIYAxlu31xWCllht0ODJ9FXKt2JkwRsy5IOPsClsccICMTDCE2tl
	 lpLfZIvkMtGg2qTPEhP5hEhM49P9qY5RT3/BL5qy/2Y8EK26UlxfnOJqOJZ0bCLKZ9WNq
	 uw7zG5kxXwMn94dfG6OztTTXlpdGrD9TWgM6a9bZ4lPgq2LVMYg5H8ftsurGuVMDl4lcX
	 Pd0dmYyjEyld1Ezfkn6+LghCTouwi8PzWQpknNijlg+wLYpYLg8eVyS/ngTUNLOzpBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
	b=xAYk5QXEbensn2lzDlS+hyrOsLVUiGxPYSUZhJQ4mw03paLOTTpLdoAgjCHLuxNsidXQ
	 LsgrcWUrgkfgXTkEbxHB2dGiUTJfAtPuZvBn8oxVpequCsmW7lw+sYzZ9Rm6wbacWvhcc
	 T4gNs0Vel8d0037jlKfjKxuHYSAaBZ1m/cdVXAQwaoqx9VAgw/+EAcHmw1m0dqP/oUPEg
	 NIlZQWbAeucL4rxjwr/OToibuJ4bdXCIikw/96Dx/q41ZSjJRLj+tGo1GIM/YGPayMtoO
	 zfRkVFK26NH1Fq9KqtT+cvG53bdFccjhmJFmWKxnbrnBz4Jy93th2GHeeFZXTKJvuuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A13C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A13C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14So3191560
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:13:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNaRCxcOu+KxVjM+/kkIXHhA
	ny296aNkmznG/yB0bME=; b=KuKEFYzs6wxo8OsPG3OjkinTdVdzoR5KfiqlnAUd
	cswUYxlMrm6G9dh1H7hySonAO9jQ2ItcjZNB25LjuNT0ZD2AMCb01MzZsQs1uztU
	NqUkXZiNZFjUMqniP9xzm3xzOl0GYm1D83dIrIBbrZRuakCK7FPdLytQH/dM9PfV
	nrYZQGlHhlxObBjBT9NKoEesdJi3wQZlTqmQf9tYy4cj9YG1J31aSmvB9vyUz+a3
	H6pufGsFkQCdRLOwuiNgNoOKPW76zXfRVM+Y4SRg23h4r81FcXdYNvGkXxwzuFO0
	hIyhDbT8O5cuk/3RwsR2GkEKj+OnMMTXJdXNKi+EMAsWaA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e21j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:13:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso852875a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347636; x=1797952436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=WGj2OqU6yG94ohBHO6KDfIHUiPKcGNDVV4oZSB0MsxU+C0gIYYB1bYgBkfdf5S+Onc
         xtfnXL8zY4q/OP1aGYMKRogtoNmzunBF9ecbzfVyale+gU2CjwlkI+D++v2OZxakTr2B
         iMUjZCg3E+svCoib1e/qDdLXguUdIskPcIPoXu+svMNA6MDYhHMEvs4gfeg3d2j4XrVs
         k46azjc09GZrNKk829QPWNGwv0u8mAARrNAdCQ+qdtoQuAs6/EHUMyEHQiQgWbPwRKCP
         jSA4rMlD21llLj7K7MOJktdbVFlfR6vfJBlvyYlo9CCiG9VP1Arx9Bmsr1TuzdP8t0R9
         Z19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347636; x=1797952436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=WwHJOEMu5mmuF39c/LPFGf9Denrpyeta98TxJjJHSdhQ6bfrBQxCxkXu68cUvuSl83
         RdaS98PW/sg55/J+0lVUBXT9ng6Zx/AQNCKMsEWbNl3q2VDdP1BAjtlydXDE8dJ3uwYA
         NEtGGMB3yw97UphQhQlP0A72R3xUkL5jmpglTePevttMx/Ddwq6QxRqu2ulk6+Kmvxfo
         3SA3uB77ojcmhJVvog6HbTZIQF6egBl4vte6OrunY9b6maUJQNq56UdAG49WkT1Q8QZ8
         bnprNOXhF/QCeQrH30LO9cjCOdbmcCHoWgsgTprUNV1adoKTLJpSgel1dRqEfRUyyj6/
         fiiQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ0NymfqnFdAoyWrdDl0ugrgoRAzmNdOv41bkg1TtAdL88OkhU11nY5UPkgc822Td9U9bbZ9dC3PA6rMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbUqvNRLs4rgro4CXeFic09ClOKxuCagCiX27kDhLg+LiHiGKi
	V2hKRtsd6qNPYsZQgspP6adfCIuO3B1Y8nMionprRLff1wp5CEfQoXrz0iaefjPnA4HmEkygmCK
	4xHN3IJ9yTUHjhCrvKJqutF82qjocbDp/GYFIDrGIVx2yQ2S2iTzQswv+8QRUu/hVPlg=
X-Gm-Gg: AZFdTZc13MiKaDenGQCq+rRm2/F5L9YhacXVTuYS7iW8tM3hDHfIfe+oq6kwOMugXyy
	5YUyOPNCJCJTU9t9e7Df8fCEB9hCFYH0sIgVzvydGlkeZhynrKgj4EogWmA9R5ZcgBu76/6UnQq
	5YGM229SJQoHKM8hB578UfMrAQBGJpiyHgwPLXRul7OjfMjPXbgCfgdQRP9kEUwpAhEyfAHoFKa
	GceIytsc3dLIcpFrUDdIfNzFaLqNVf3XeHiIKsMlNzijkkyS2HXgrP/UYxx5DdJc9SmqKvL0XCQ
	tIYcOCqXKRV22AY3eYCxoRLQNotq2P6F6CQZmRGV69cXE6kmmPe5zzS5sm6tod+B4I9oCTge7UD
	HYLDGnwKkRycLBWUZCAmzqqkRB7SqL5Dhzw85D/lpexUvJ1yintyAlQruvjxk65MXDkYYZ4UOh9
	tNO8sCLzux+kl9
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720187a91.33.1797347636003;
        Tue, 15 Dec 2026 07:13:56 -0800 (PST)
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720144a91.33.1797347635460;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4693605a91.10.2026.12.15.07.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:13:54 -0800 (PST)
Date: Tue, 15 Dec 2026 20:43:47 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <kmigyh2bv2ilazg4qgtiaef7fbxrtgzlvjar55nj5m22savg23@hnoqjfhccskr>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
 <20261207-galago-of-strongest-luck-bbfc95@quoll>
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
In-Reply-To: <20261207-galago-of-strongest-luck-bbfc95@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0Heitn7EfpHB
 yplYfQXnC2cmHTMATO8Gsywuf5gNIsa03FhkbBWJYSPUoHQwYMhKq8IkXxd2DKoFGA054NSgICy
 u2VA1+ckob8Gsv5aVKyF5QVUzu40HDo=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215934 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r7wLNM66CcO55qlQdfQA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: LmB-pHjHErDQ1eBN7Ngfs7IAZxS6Ybwe
X-Proofpoint-GUID: LmB-pHjHErDQ1eBN7Ngfs7IAZxS6Ybwe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8apnR4S5L2Xx
 1VPAv9n1fp7sSN2cDL+msHdvtlxyaMrPGZr/kFpwf49S72q80nfwd7F+/e39A/cg5F0dXzmhtJW
 ZK1CiCJLNMuxLpbtR89Fx1iGcC7+xFjcRGSLSJC93CQp1RpxNOEpgFwEuQ9hSJa4gJNInZtTgOq
 hkMIkNl+k9I74emAEOIAK13ZY8FCPt3uFBvz6xnZsbNUvqIzlYq6noh+VIKahZ9s7rChJM8btKN
 ONYb6oshd89YKaIWJVjAs4PnR86McL6eUtmxSePlRLUTQCak+MDiC/VscTAKBuzwxHaDFUoL7n7
 w1tMu07wXFQAn2Kcf7b+rcvTk+jGSVaB/89RP+9NFP81umBMnPtOE/fMsiqYIE9dbeQbrdQxf6B
 JVOPHqvu2wMpz5QDZzeX7vjqbAwuVvY+f8bwK5DfjcYN0sIZdyw9ETqcxV1zgobxDFQPYz9tbPk
 ZvAXtc+bpQJUEZRQdgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 07, 2026 at 05:04:41AM +0100, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 11:20:04AM +0530, Jishnu Prakash wrote:
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 2701aa755f31..64d4e26d16fa 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -82,11 +82,42 @@ properties:
> >      type: object
> >      additionalProperties: false
> >      patternProperties:
> > -      "^ldo[1-7]$":
> > +      "^ldo[1-2]$":
> >          type: object
> >          $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes:
> > +            items:
> > +              enum: [ 0, 1 ]
> > +          regulator-initial-mode:
> > +            enum: [ 0, 1 ]
> 
> Here you explain the meaning of values and provide path to the bindings
> header file.

Ack. fixed in the latest series: https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> 
> > +        unevaluatedProperties: false
> > +
> > +      "^ldo[3-7]$":
> > +        type: object
> > +        $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes: false
> > +          regulator-initial-mode: false
> >          unevaluatedProperties: false
> >  
> > +allOf:
> 
> Please place it after "required:" block.
> 

Ack. fixed in the latest series:
https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,pm8008
> > +    then:
> > +      properties:
> > +        regulators:
> > +          patternProperties:
> > +            "^ldo[1-2]$":
> > +              properties:
> > +                regulator-allowed-modes: false
> > +                regulator-initial-mode: false
> 
> Best regards,
> Krzysztof

Regards,
Kamal
> 
