Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505257;
	b=burEKTs3C87UfN/ljs7Fu4CIM7Hwn7Rt7G0GuycT1nw62SMbPD0eJnZgvkrBKcU7lPtT
	 9ZKKbbZPMsJk86IdXz2PBLj2oPLzRkA5PP88cak0kIZHi9XoDxYfUYsTTqN/fY/cNsdlJ
	 /kFKWaZpQBcbhyWUm/wfPfQixK6lbFsk9nNbNgYVrKNbrWw4cHMuc2+147klJegVKbIK0
	 H+GXeKKeaCGQPZOrXrTnnCo7xJsuDkFG/vCoEUtV9Zc1p87oLMrDayyGUufIlhPAHcFfJ
	 KWKhZSTacz+Zbq+aG7/Vnb2Jq8UU0/yjV//EVSz7byS+zsZ/fEK+yPSr24GpOIZuZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
	b=BFsTPAJ0JA01D0fmYOn3DAP2CDfIqgkWwgRwuFuUdETzZdWFXcf0aU5FWz0bL8ti4/rl
	 U+Gj16p8PdG1pgOMAFBSSWfKdmMdS2avZPclHL6KVezw7k0r0L+dr3uOjr3/t3E5qLOq1
	 4brPbcVLL0BmZ+5RTkydoAnb8N9Dkcons/bIf3Q0kT4/xoRg1MnwDP0mZWmbiQ31BqYiw
	 Q6Gsltf4Omo1b9u57SpmV9bt/HG7R7/RQ2tbZdSHRORHCR6mhKlq9JNvTttbfqcEkK+FX
	 Kp26C7ZxwsboTwPl7SC6b3Zjy+QsCCHrGsQAxJMcfTZDej6ppqPXvbEjS7+9n3YSoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXMocGMO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C340606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C340606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7M5piP9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXMocGMO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoMxA4008415
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PvfCCKVkI25sjkHNG5LNdHrM
	P+5Ozgd515yd9ComIGE=; b=l7M5piP9rywxR64I0e6Vx3xe7toynKP3G1xvHnVa
	yQQuAL8MP0ywSH4JzUA66B1wSxFtasEbkoeBe6Azy8T4XGZKp5nQqiCdH86o1PWi
	ZpKOLa/9BdI0fiWEt6R7ULuGXEGwdmXclexQWb1ftOdsk+qEswWEP0uy8djTiDD+
	WjOkXH+2BQXZx+qZzxkNJKOjWX6SVX8TcCheOb+rWBBvJyCCcjObTTuqOS85IjRR
	Yf/NLL1G7bSBw0ncsIw//SDVhyH2C54RM8ZJdk4qphZHPsVX2kL+K0fn14vzEjox
	PeBSBrEE20T2DCC37jiYDb3MCkDbF6OHhyN4qZStH0sB7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8a4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:00:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so846159a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505255; x=1798110055; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=hXMocGMOXm9K55dVOdaBVYedGBoowLL0geleU193/2yLGL2ZiU53fSeVT+jmTKH4L4
         e011+Rm3bvvgiAzap7ilGSQjmpz44WyXQkX7mVS5BjS4fs9XdimUKpocDEtd5HZq3aF6
         6gZH0BTYbwXeX+JtAvuy3V6FrMP8lTkvGIK1VoZX4blu8X2hNBp5/tAUkI59Y+IV6JlJ
         SPBda5+9GdjakUpQjychkwHtEcqnm2AZl6aEV1Rq0ucxjxmqHZnOSpEcjJ1hSuLErdWl
         Lg2lpLCCdltTpZKwGsySeXwxhcNhiKSa07TCZTzXxNKqSZrQD2YBz/1JNQATpCSCxmev
         ou/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505255; x=1798110055;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PvfCCKVkI25sjkHNG5LNdHrMP+5Ozgd515yd9ComIGE=;
        b=h7Aht7GTEB3Bk0B0oLP1geiM3aEolJaBr5UNPpd/0sW3xhbkz8zecDN7RjBMlrCfzg
         0u53jPZaPWvb1tnUBucVu6raRjWlSyvIXcSIFZWdKR3KRRLTnbTONOOhB93WmtBZOwuL
         ZNY73TEG/ow3ckpNi7xKfNlUbIywKlm8hLJPecSvJDVwwMrVsgWGLBwGsek0wXsOgzwM
         CmBaK87xH0O+OwxS35RwCS7BpMXGLyBeYw5OLUY0e0T2FTY8YBCyndZxzFaag0M5RCiE
         +6wsLAoIvwzlSoNQwTq/Ppr49gyq8u4/qI1doYQy9O4UJHu4M1ey8ROtSDqxOGAeDcyI
         zImQ==
X-Forwarded-Encrypted: i=1; AL+hErF1HEMQvzPz0PAJnskQuzjD05AGaFYdOEmT318ig5UyqENsUfrOdauhDYTdnEqtIdGcFisUrCEqxih+mtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxXuixslf3MmV9Z+sTZ6PC6LpA9UgtAczp7frSVavCjaziaSv8
	608BYiamciBsirkUCO81qJrY0DN2eE3IlVp3UMCMg6hEPrcf8HHVOCx2QmwKc44reYAQs6vUYUE
	8kC1P/W8E+URN+A+5wKmMN7oDmTuQEcE4jpVj3wpkiw9Cb9YGWhhHXc29hwoMdKN/p9E=
X-Gm-Gg: AZFdTZeNgz9WIrKGopVlotdwLRVS7GMp3pyDuRbyIz79zjdmg18NkRznCh5YB2W9cGF
	uqtRwlWTX1nN/b0TxosAnnzTBs+abyUeejfJ5xpkH5CQNPBxq4IMublQaQuVYliZxRBxuZaeIOU
	dUtkhZCt/pDhptkTo4TOfYL8fFJZkxZP3uklFARpNCuVmGiG1/w0g6TN2sTgcsTG29gevbXJDNU
	3lDjA0AnPeJliQFLIabUUT5IA++cU/mdQ5Ap0VKUkcLWt9cvwxtp2gsuQenxWMBBrTSbT+leUmS
	uFIXazKFN2SvjbE6Xo693/lLArT/HyIkf2p773iGmRrFf9UClJj9GJvBZx6SKJrTKKJy4RjJAPh
	cNg1OZTQ4NB674uhYj6HP6oz40Hks6fvWq++eWyD9CgTHmxpTgUrHrzDKd64YgQTeRZF8b/o/ZF
	aDFQOmWnTGvwBFQ6IVSw==
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161458a91.35.1797505254700;
        Thu, 17 Dec 2026 03:00:54 -0800 (PST)
X-Received: by 2002:a17:90b:55c3:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b96ff91bbamr1161370a91.35.1797505252941;
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm15464055a91.17.2026.12.17.03.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:00:52 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:44 +0530
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: misc: qcom,fastrpc: add iommu-ranges
 support for context bank
Message-ID: <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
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
In-Reply-To: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c0e7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CoI22NZCbBiBGQKEAIYA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: pbFULptj17X6pgl7cBrR1oxNpvokol6f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyBdh9cMJb/B3
 5quZz2p0Gbp801ulaRnOPGuF57kgeALkfoPrtQmvV+2fozD45yGyjhVXVBSXhQ00f3jgT28k4jw
 RvBBbiq+0AK4ZhaNGNmMH2RVCVj5FjQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX8lA20JP+vC7n
 KJ9hEqiJy0JD/qGuaILVPRNIY3oNE5IzrZMqNphToEpfCi1xOmCAYUN6Aurf+iwzsYONHM12jno
 00yTHqAU/8tOpkh1m5ra1iqVkoU6enB+Sx6H4JQB1wg6A0y3hR8y9qM97kwj09bvHoPYYgPMCss
 Li2S5szquBZakS+WM57wsl0xDSVeGdhjzA5uWy71C/596VR/1inkGedqmyxbHmNvVOoXeYeogUL
 bhYNEInwIhj2SWkW0NiIQxKlz9Nb6HIruIKUHof49zLlmhxzgVxzUqKv8GECUdrXtJvK5IYTOwC
 80D1b+csPtMCewNo72Z08mDTYehCf6tckwspaHwivkqWFnAYdcWyaOsxxaFoD2YJFhlSgramO1V
 z2GpoVlU4afHlCf2sEYv6RVvKpXj7E/yqnPisQtIMBjU2p5NdE32fbs4gd5IVT094mCpnw21kyE
 X042wzOO9fW7nkLYyDg==
X-Proofpoint-GUID: pbFULptj17X6pgl7cBrR1oxNpvokol6f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > The driver uses the presence of iommu-ranges on a context bank node to
> > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > the IOVA ranges the IOMMU allocator may use for that device; any range
> > not listed is left unused.
> > 
> > Add iommu-ranges to the compute-cb subnode properties so the DT
> > validator accepts it on context bank nodes.
> > 
> > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > allow platforms that require 64-bit values in iommu-ranges to pass
> > binding validation.
> > 
> > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > ---
> >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > index e945c8ba75e3..f4ca9a767255 100644
> > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > @@ -73,10 +73,10 @@ properties:
> >      $ref: /schemas/types.yaml#/definitions/uint32-array
> >  
> >    "#address-cells":
> > -    const: 1
> > +    enum: [1, 2]
> 
> What do the '2' address cells mean here? The context bank nodes are not
> directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> matter anything here.
> 
You're right, they don't mean anything for the context banks; reg is
only the context bank ID.

I bumped the cells only because iommu-ranges is currently defined in
dt-schema as being encoded with the parent's #address-cells 
and #size-cells. The extended window starts at 16 GiB, so it needs two
address cells, and a 1/0 parent has no size cell at all.

Would it be acceptable to fix the core instead: change the iommu-ranges
definition in dt-schema so that its encoding does not depend on the 
parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
If so, I'll post that to devicetree-spec and link it from the
next revision of this series.
> >  
> >    "#size-cells":
> > -    const: 0
> > +    enum: [0, 2]
> >  
> >  patternProperties:
> >    "(compute-)?cb@[0-9]*$":
> > @@ -98,6 +98,8 @@ patternProperties:
> >          minItems: 1
> >          maxItems: 10
> >  
> > +      iommu-ranges: true
> > +
> >        qcom,nsessions:
> >          $ref: /schemas/types.yaml#/definitions/uint32
> >          default: 1
> > 
> > -- 
> > 2.34.1
> > 
> 
> -- 
> With best wishes
> Dmitry
