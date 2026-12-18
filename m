Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579330;
	b=iun3QCalChFgOhrmgsN3W+TEO5Cha90duuuziNlp04KL+yzX+fUF0OcI8YS37Mz94mHt
	 vt22/xlPiqqZ28ifN88LmpoaP4jh8l76+G18+P4r3dvoh9nLThnGH1LJ8dCCDJh8SWRPm
	 ft/Rn3NEO7x+yNKs1TeweQOBjGH1asV8hoOs5mn20nUFpYtBr5cfividlcfH2h8oby6wO
	 tA07nlJc8uTjhroX0EloD6A31twwpwF/UkKc8qeLXZOflhkSCnX2o10wAo+NjZquH/md4
	 KDvTThKrs5zQjrQ/ieTa/kogdYrxRmKYtAmaCw6w9DH2I5vZ1n5NTRKVZRTaolbMBKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
	b=4gJKeVjxbkhhbV0dmv9MuN1tlWRMzO/wsf+3Rvh1HPFpUlGYbNXNyOY72gyl90LsAaeG
	 vOVIkrYoF0cFK/dfLbom/9h0BpSs5J7rMYT45pcB+2xSlbr9BhASfR7/PbCFuonvXQRGM
	 fxfXOXLVcGBgprqxLkvgb1KItpTxYVUBkZBWLoqa//cm81s+l8DeHkhjOwR2d/ldMgEO2
	 2w1hvptCnY4fvEaQ8oNE04A0a5n1gzO8L4CaD2rtatirCiKRSgf0q1gEhZHV+dhJT9S5I
	 NB6i4qDfyoO2IOodJYwXTGYlu4qr5GFypuLbyfGL3ghyhj0fdRCWY4z6rYsNvcx7hgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH3JrUUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iFk/qyhb";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBE4606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBE4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH3JrUUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iFk/qyhb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Ps7E2852072
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nDQQFiuFNr28Ox/vNuNNDpLa
	Hne0gAr+nCNsD4baoXQ=; b=DH3JrUUbkswqTnhgONJnXdVDEyqiv2ndvDXjbhf/
	ZilhFtW7VTXk3Ie1ATQfeaRgaF67v6dRjCGjjxslnS+4f0b6DZKzMahogQ8Cp6QJ
	/e7wQl8SK6u0wbIlicafTSHUhrY0UrJP5bkjkX84YfwZlKAJIabNF95lZxPtmdXy
	RnCaZ9Z8qd3zuO5NU4tXBBQ+RetsUvfN28rFy8Ufdy5CFszpi1PZ5UHAcTb9Iw19
	0gaj+cwvNWieXkMe9lY4t16wOoIHsCpS/pGnKFgIivUPoNyhlAo4uWZGeyq9PNHc
	0b+m6zaUhyKv4DeKAAJ/5x46BfzGyaKDZ+EJmTWX+rBbPA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb88sw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1024545a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579328; x=1798184128; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
        b=iFk/qyhb7I3OpRhWGefrYTrm24gzmKYDJdD6xJQ5KG/FxeNgBb9CoqlUqJvLmLdCw0
         6dBSX8iGqMGmsoI4Hbqf8JJeJAAdSmsxleVdqPElvgOyCfoLmY1FL+R+9vlhTqpw0gY7
         wBMre4XaEL9YwKri0/VmsDfRSlG9HrMJijJJkxFOJA5g439/L2++B/FIeDFDZL68bd7v
         T/kAB/nflmb6un2G7Ymy8fSy8mK0k1YQfSinbdYTjAFu/lhLr04X8Z3Rkct1qhd824uK
         VycfWn9S4A4+vv83bYpsgYAj1LdoU1K2RuWlquNjP/hqtJUcWxay1fBrSt7MO/AnO/6D
         Ls4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579328; x=1798184128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nDQQFiuFNr28Ox/vNuNNDpLaHne0gAr+nCNsD4baoXQ=;
        b=DtAnjonOQusGJnabWsAYqJh677T9PrQVHvn57MsBfPzB4tslVe/ZCzA22Ehvx1TMee
         BwmdIYFo/RlihWcY754XOCGqvew9X8GiM2MQMTr/nqRDnbThh/JmgL37p8KwDiePFZb3
         H3d5vSwwRTD8Hyji586+L0xPBmI/1cQ6/Qnv3SJlrAkTZ9cScFcss3OZoOxcBvV088rx
         6elhMboTvtemza/NUn512R15ZsDkJVjQ5SWBvM7KKFet+kAdEWs6AaUwxrbLou1J1tRN
         wHf0MPwH+HFMvMiOFTdDP2w/I1c4+KUfVZLToUyUY7FKzs/EvWIlguns01QSSPwy3Y4B
         sILw==
X-Forwarded-Encrypted: i=1; AL+hErFQwKVtwBO2vls9QjnNkvBQTtQdF5cAUItTqmTMcF12uAtdxAFg1tlk2c2hjlFUY5sWf2Exgu6RZb8lUII=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPoebKHCqPwI7cKraMRD834mHgZKr/sHM2jZ+T1RQ7vAx2KYi6
	wtRcMiL3s6BqOqaPEiv5k7ecTAa8I8p/S8380ffY7GeIq4odFVz3dXsN3Xh64Odj97rfXnLg9g7
	oLn4D6p29QTWIAAzHvovCcQGlbyHsNny10CCcHIUdz3mDTGQGMx48OA+E6gi66G6nyxsWxcxu7S
	c=
X-Gm-Gg: AZFdTZd0z27wnGSk2ic0KefWU6ryJnwV7LyRlg9p/hbtFFGh7YYUlaZMEihwDImtowM
	wvtfBy4ytp72EGdxjCG4Feuissbb+TlBe8rxrGyLy66rs9Jbq3KoJ+KrtQSanvO4GHTDt/yHk/+
	V37Udfge4p4VldaHd2e5L4dSYxPf+SS7ESZvuTb+5su1znj79AP+olx8SOpXvjWLyAfdPoS4Efm
	SJkPbMw5QON837lY+2A6Gvd0tLhSEZKztMUy3Y1x0ixC1i/zWD4Kb/kaQKiWwg3ofJwyp77repf
	xD0flm93b8LGB9s2orTxmbXth6DN/nIFnFpfDEnq2o+AqLHu0L4QudkdHHoXRZIVYqhsL9uwJc9
	dXammg6pDk1xfN4zNOVOXmieDYK0sKMzjiaZAedk3qZFpYkW5PgXRecVLWsWh+zdTQ7ex3XUrcg
	F8feO9Dlfkhq89F0zHZg==
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id 98e67ed59e1d1-3b97013afc6mr3172406a91.16.1797579327957;
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
X-Received: by 2002:a17:90b:2791:b0:3b9:6151:fafc with SMTP id 98e67ed59e1d1-3b97013afc6mr3172377a91.16.1797579327253;
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
Received: from hu-vkatoch-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm1411794a91.2.2026.12.17.23.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
Date: Fri, 18 Dec 2026 13:05:19 +0530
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
Message-ID: <ayTiN7fVtTz/tgYt@hu-vkatoch-hyd.qualcomm.com>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
 <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
 <ayPA3FHymeT3nvnt@hu-vkatoch-hyd.qualcomm.com>
 <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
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
In-Reply-To: <oqjxlq63m47zgcu72xcjgpqntva4pbocamblz265px6wtr5dmj@tvat3upuk74a>
X-Proofpoint-GUID: ZJqQODQmviKekRhisJ9O7DJdQO-FMq10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX6jUATk1kPfm5
 JGRgqHTPeTUfTaoBuYrQUcP0/jJJASHem4P2a5kCRTDfFKJKQe7l6aOIe2hJS3Douy8JdQkUKFO
 Ny3n860NlHI4mYFfRmQZzTZ80EK2eL4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOSBTYWx0ZWRfX/nlJNIMDKDjU
 Y6OO6v4JbvhZaE0SPCYcQeXhR/a8wQV+hvOq/iP1nSHo6DKmvMZ/etoUPhABruKh9CtyIRAAUec
 zTjQiGfdYVNt3UXX7v754aA1bnQqtS3J+dvq/5eKALKG7cBLFTCrmQiqKRVOyg9h3FueCxLOgZe
 3543KpghZJ7n2zNX4LMAc1r1Ygz9X5nybc3kN3cwk+b+/nyMNKVtL1NNznkSsCYRr2z/y5lfTb1
 DDq/uj3sv+x6+lC3R0rGfZD2Ux0SuuMzooFA+iKcfN3HwjRvgpDJCQBf4AWO9UdNsE6wFhVi3hV
 vSP1AGN8WRIc5eL8mn1aB7RnCYJpp+ZlML47qYwifU0wSZMh4l47E3Q1A5NBJpsMvyivvYOTXRL
 cXWji33fo3Nc0OzqgW/Ld+ImYuvlUyfxGPrqYNLNatjvaq6U4w4iFa9yvycp5Juqn6dsvLlcuRM
 gCD3n78UHax0o3FDn3w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24e241 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=0F2k2dSXWzj-clFhrPYA:9 a=CjuIK1q_8ugA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: ZJqQODQmviKekRhisJ9O7DJdQO-FMq10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180029

On Fri, Dec 18, 2026 at 05:42:04AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 04:30:44PM +0530, Vinayak Katoch wrote:
> > On Wed, Dec 16, 2026 at 02:29:24PM +0200, Dmitry Baryshkov wrote:
> > > On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> > > > The driver uses the presence of iommu-ranges on a context bank node to
> > > > identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> > > > the IOVA ranges the IOMMU allocator may use for that device; any range
> > > > not listed is left unused.
> > > > 
> > > > Add iommu-ranges to the compute-cb subnode properties so the DT
> > > > validator accepts it on context bank nodes.
> > > > 
> > > > Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> > > > allow platforms that require 64-bit values in iommu-ranges to pass
> > > > binding validation.
> > > > 
> > > > Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> > > > ---
> > > >  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > > 
> > > > diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > index e945c8ba75e3..f4ca9a767255 100644
> > > > --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> > > > @@ -73,10 +73,10 @@ properties:
> > > >      $ref: /schemas/types.yaml#/definitions/uint32-array
> > > >  
> > > >    "#address-cells":
> > > > -    const: 1
> > > > +    enum: [1, 2]
> > > 
> > > What do the '2' address cells mean here? The context bank nodes are not
> > > directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
> > > matter anything here.
> > > 
> > You're right, they don't mean anything for the context banks; reg is
> > only the context bank ID.
> > 
> > I bumped the cells only because iommu-ranges is currently defined in
> > dt-schema as being encoded with the parent's #address-cells 
> > and #size-cells. The extended window starts at 16 GiB, so it needs two
> > address cells, and a 1/0 parent has no size cell at all.
> > 
> > Would it be acceptable to fix the core instead: change the iommu-ranges
> > definition in dt-schema so that its encoding does not depend on the 
> > parent's cells (fixed <start-hi start-lo size-hi size-lo> entries)? 
> > If so, I'll post that to devicetree-spec and link it from the
> > next revision of this series.
> 
> I think that's a better approach rather than writing zeroes just because
> the tool or the code wants them.
> 

I've posted the dt-schema change for iommu-ranges [1]. Could you please 
review it?

[1]https://github.com/devicetree-org/dt-schema/pull/219

> > > >  
> > > >    "#size-cells":
> > > > -    const: 0
> > > > +    enum: [0, 2]
> > > >  
> > > >  patternProperties:
> > > >    "(compute-)?cb@[0-9]*$":
> > > > @@ -98,6 +98,8 @@ patternProperties:
> > > >          minItems: 1
> > > >          maxItems: 10
> > > >  
> > > > +      iommu-ranges: true
> > > > +
> > > >        qcom,nsessions:
> > > >          $ref: /schemas/types.yaml#/definitions/uint32
> > > >          default: 1
> > > > 
> > > > -- 
> > > > 2.34.1
> > > > 
> > > 
> > > -- 
> > > With best wishes
> > > Dmitry
> 
> -- 
> With best wishes
> Dmitry
