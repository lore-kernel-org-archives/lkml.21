Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259699;
	b=TWet0XMVU4mP1Zp8sZ4o0uyG6LzOzlqDmK+LwBisl/HZFxvDEPkOTtK9FBawYe0xDl67
	 8dKzRx1OEnVXgGZ6V6FzVFMCfc/OYR7OvwH3Ae+EMgkixqTgCXHH26/RWO4QERyyrZO5W
	 XEb5Wt0zguJsBaRr5WKEEsBt4QZxLszz7Iy8IVRFBLsmA12hfa1whWpy5iuAWPlP6KgIx
	 KZ2JSRCQLZz5HQVOrLMNwGc+EJmQCetdgyuQTtuugMNgT3p4xJEdmUNOt106wu1WOgNed
	 ++lQIZeQIDfHzODaeAeqTTSmXgJ9Eu5Q/neWCbLM2/PS2oEb7ZY+ApBsbrzNU0EUP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
	b=D9cNGuu8vGrXrcPK5xVNUJ2NTLRLC78pwZUCjmuknk8cQAXDvABEpCjHwX7Lgp6M8A2o
	 v7WsK8Kdl9X94a4rfvlqHP0Kq7Iw0l8VpGsXT+ZWJTKahKSL63tKsac2BrPRxMVXXiwrC
	 JVcIOHd1AXbHqmqVMAOIRJIV9I9IZxN8kH/w8FjrU45yqyNuwRdPMKY+KNRHCKJPm6lB8
	 +ZpTI6y1RkHDKQGwvbAS1xKu8SzuUysbmBGRoa5o7X2q1lI+uCG4Khpi8c7aRf2slQqrz
	 pz7agpZPQkTDc8GooWnN8nz/nMCbaqQbuPsObmtYE75QRBzmX7ahYVqgHg+wEjr6ygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQcW86TX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j47RC7zs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D771A606D35E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D771A606D35E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HQcW86TX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j47RC7zs
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkSCg063997
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ypUGd0rikbsXB+8zAwiK2Z/F
	sqfwuy65xHQVhJvMoIw=; b=HQcW86TXvo9P/EXoQhvxO1HlL9R83UVOxZoV5SOT
	nLZ2nwTzzc2oiX1GMml3Ui74FtKxgRSq/0YKVQOUSZ1u1tfvCI27YL61du2txWOP
	eWpgsx1iAyw7mlTQ0uk93iB4I1t27rRi8RFXpUjBua7lobJstAeOfpBG2EdTofuH
	n2m8lL9ltRELz90+ka82PQJ/MPnBR/CXPegZGb6vVZlobSeU9I6CPEnAIWV166e8
	UYpDeXcBh+NYvL9pLgdzz/0W54il3lnzZnnbQPF0nMHbBVAKw03TzGso2nSTpTn/
	kjgG04Tk91XnJ1ZCa0qeLYQ+3IxTrR3wBn6Q7XP7kBMmiQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgxet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:48:17 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso3684441b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259697; x=1797864497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=j47RC7zsYo1lEMNtflIVoRXYwzC3q28FNybeBsEE5rZagr9XLoIjeR/g1HEBqLKo9J
         7F2wzNVx/qLw4lpsXafmHBZLsuZX1pykYJhbiqorHv/bptk9IWp4fZcn8K9tdiV6FPia
         KNGJntUr2SbLXpTZDaLut1cyKhLR6BLdFcGFjcWkZTZz4Rtbi4As5N7PqhUX8HRCAM6J
         MJD+7EOZ9G1iRhW0MCzJ6Asjf7B9VBbx3PRaTOvN0LeemKrmPoHNciO11ruMf3tV4p3+
         zYESt8MxknbsnYX2YLTBSDbimf+IbZ7fWEgTZ68apfipe2km1fQjAZEbs2dpcWl1UMaa
         B+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259697; x=1797864497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypUGd0rikbsXB+8zAwiK2Z/Fsqfwuy65xHQVhJvMoIw=;
        b=eY79Mfh+mV1q+DIxikBnBwsslthe9I1Mo3gntCm04PxW6udCz8OuCmKtf/+OLKzDRa
         C0CtM0X4Jbl0hE634gvhBId82Ds7WEGLHUUmFos86rvbXvaY4gFx5gLwWpoCoJiyrDt+
         D5aCXJ62uHvq5HbP9TUFvgtSMrmp6oMf9YUkkNEasi5H5EoqaN49Y7xQcljWkenyQtJt
         AEji9LtVHB/KcEGBoRQMtUxGYg6ycjBSXdwL6QnFvszSl0RR8KmtNLHo1l6LKlgu2wRS
         SSkWUXmbGOHJS2zbNCDU+91U6TvExzk9Qb4jzP+K6yRkDQ0do+uylL1+SMP3eL85UPDs
         Ywcg==
X-Forwarded-Encrypted: i=1; AL+hErGXDs9y39++5PBe6KcjMKGo+8ShnzdtkhrE493XzjEX6+6qceufstzgT5P+4EmS8c82NyptcuqaO5Zj7y8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4etJ/jJNrpfE3NvEyYdl2SmnUQZ1EiDUeq0wBWRm5HcqVa+YV
	KRz9N/i8aL9hMoXbQhXD1lG24O+/3e/0bA4W1oUvrRCYX9WfkV4DZn9Lnj7lI8xKGdH58j/nIIf
	wBA2mOk2BQcllEiPzVNhzz4st/hM/cHlPDCw2tB/kc5AmPy1cLqAzOY4zi7OYdq/onNA=
X-Gm-Gg: AZFdTZdMM8cPbYZEOrlgy21IqO7A+DSx5YXMmyId9Mt1jwCXyfdq6t5ni67voWeS6/L
	CdGzBSdIP5nL9vMzAN8yekct+eD+gyQe7XxfDX8uM7yVuV2nW9N2uLR7vqPkXwgoD67wfBMJywP
	nckR2I8iXVT7weWs8pcpTc5C/lXddIiAUb5J9oyf97FbACySbyoz5Pc3LsYiXNausHHCctgXpLe
	tQ+gCNTriljjXlu7qInBnfLu6f5BICUC0JNPbhmv5HZUWOjlNqpHcY9552d0vqCfd/JqYVUqS6j
	fPmCJJtyygcpKxA6YfKwMjreQnO14cPVka27y/HuOCJAkkiRVK9pkwtkzQtm4aeAJStShpyjvJZ
	R5e5kODp30Xkc8vMgQ7lG4qRTLlDn3BxfxXnV4uwE3Sy3OQqtdS4zf22C3YOc1Yw=
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212472b3a.14.1797259697160;
        Mon, 14 Dec 2026 06:48:17 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr5212404b3a.14.1797259696472;
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3845732b3a.47.2026.12.14.06.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:48:16 -0800 (PST)
Date: Mon, 14 Dec 2026 20:18:06 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v4 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
Message-ID: <ayABprw8u0XkM2rf@oss.qualcomm.com>
References: <20261117-shikra_ethernet-v4-0-c41902e5f2fa@oss.qualcomm.com>
 <20261117-shikra_ethernet-v4-3-c41902e5f2fa@oss.qualcomm.com>
 <20261118190745.GA198891-robh@kernel.org>
 <awLTl77S5Pj0Maok@oss.qualcomm.com>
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
In-Reply-To: <awLTl77S5Pj0Maok@oss.qualcomm.com>
X-Proofpoint-GUID: Tir2rEWjMay-hI6EZu2GzCA-4Qobt2G6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXzwcoD0CPxeqf
 t//fDmEqQmvzjOSxRgPimc4qC0GG1770KHtfcZWOEfQO7+V6MVDmluKHpnhGM13il4cGx0MDMW9
 C+Kzr+dNClcOb5Qeh5ANtTZLtUc98rAA+cyif7s8OD0Mt6sowLDgMYcRKpVgveds/0l89LNCWfd
 x/LiLkxJu0pTUDWdMc4Rq5mWK4ZO94v/sy7fBexfOV9lIb9rOjLzwPOSVsBfwK2kxiM9mrr7Ut/
 KUCEfonaSKTY4K8Djpdhh0ewMxQarO81dEYVlk6rDRPkH6kPXeQOCp05MSdYFaNvkQAm2byyq0i
 V0QGtsIFFCi3E2uKikCUCJpZ+qs+H+6fioRqhOq6zLFkruTOHot66bs9fwgqRdIVUI/ngcRRQiz
 /f1S+6bE/yUR8/G7XVrvkmXKNu+MHAc9CCDOvd+9mVSx4O+HS0UWvfB6wndy/3rq0/1Wdsli5ri
 W6I266u2tSlYDSY/jNQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2001b2 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zJRZ7n9hHp0yZA7PVPgA:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: Tir2rEWjMay-hI6EZu2GzCA-4Qobt2G6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX+XD/jeMJcqPx
 X86BCIFutcDk/lVT0NgtOtUscl2qPUkmqm0blTUa/05LF9LehYmGqDnp+aCJcoVQiCfjUY9qoVI
 sjKqIGO62iJgUii3MoVRoZVxx6TJxNs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140058

On Sun, Nov 22, 2026 at 05:06:01PM +0530, Mohd Ayaan Anwar wrote:
> On Wed, Nov 18, 2026 at 01:07:45PM -0600, Rob Herring wrote:
> > On Tue, Nov 17, 2026 at 02:15:23PM +0530, Mohd Ayaan Anwar wrote:
> > > Shikra's EMAC requires two additional clocks for NOC interconnect
> > > access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
> > > OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
> > > are enabled.
> > > 
> > > Add qcom,shikra-ethqos to the compatible enum and use an if/else
> > > block to constrain Shikra to exactly six clocks and require
> > > operating-points-v2 and power-domains, while leaving existing
> > > compatibles unchanged.
> > > 
> > > Add the relevant compatible to the binding document for snps,dwmac as
> > > well.
> > > 
> > > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > > ---
> > > v4: moved operating-points description to the top-level, and added
> > > power-domains as a required property for Shikra.
> > > ---
> > >  .../devicetree/bindings/net/qcom,ethqos.yaml       | 54 ++++++++++++++++++++--
> > >  .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
> > >  2 files changed, 52 insertions(+), 4 deletions(-)
> > > 
> > > diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > index ef520f810577..6bd4bded650a 100644
> > > --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> > > @@ -14,9 +14,6 @@ description:
> > >    dwmmac based Qualcomm ethernet devices which support Gigabit
> > >    ethernet (version v2.3.0 and onwards).
> > >  
> > > -allOf:
> > > -  - $ref: snps,dwmac.yaml#
> > > -
> > >  properties:
> > >    compatible:
> > >      oneOf:
> > > @@ -32,6 +29,7 @@ properties:
> > >            - qcom,qcs404-ethqos
> > >            - qcom,sa8775p-ethqos
> > >            - qcom,sc8280xp-ethqos
> > > +          - qcom,shikra-ethqos
> > >            - qcom,sm8150-ethqos
> > >  
> > >    reg:
> > > @@ -57,9 +55,11 @@ properties:
> > >        - const: sfty
> > >  
> > >    clocks:
> > > -    maxItems: 4
> > > +    minItems: 4
> > > +    maxItems: 6
> > >  
> > >    clock-names:
> > > +    minItems: 4
> > >      items:
> > >        - const: stmmaceth
> > >        - const: pclk
> > > @@ -67,6 +67,8 @@ properties:
> > >        - enum:
> > >            - rgmii
> > >            - phyaux
> > > +      - const: axi-noc
> > > +      - const: pcie-tile-axi-noc
> > 
> > These sound like inter-connect clocks. Shouldn't they be controlled by 
> > a interconnect driver?
> 
> On other platforms, yes, the EMAC AXI clock is only a gate, and the
> interconnect provider scales its rate along with the NoC.
> 
> However, on Shikra, the EMAC AXI path is fed by a dedicated GCC RCG:
> 
>   gcc_emac0_axi_clk_src (RCG)
>     +- gcc_emac0_axi_clk              "stmmaceth"
>     +- gcc_emac0_axi_sys_noc_clk      "axi-noc"
>     +- gcc_pcie_tile_axi_sys_noc_clk  "pcie-tile-axi-noc"
> 
> This RCG is outside the Shikra interconnect provider's control.
> EMAC DMA does not work unless all three clocks stay enabled, so the
> EMAC has to hold them and also scale their frequency for the line rate.
> 
> I am hoping that I understood your question correctly, please let me
> know if you were asking something else.
> 

I will send out a new version with this explanation in the commit
message shortly (along with the other suggested changes), hope that is
fine.

	Ayaan
