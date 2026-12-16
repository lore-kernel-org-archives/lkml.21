Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424170;
	b=F6DsArXaPZ3On6KWnaa6W56laCC9u0TUYjAlQSiK2is/0ooTQJWVEybUEVt8k3H42+ov
	 +3jyi+I7RgGzG4/lACnGeLKOJtStpbFR3PT2vQnXvDiD7Layw4Uns2OBIN59I1RThZC2Y
	 dFchToTGszfOCNCW7bCqzKYr4caKAXfxUhqjctajmvYSMy98Y3/4wKP/d5Kc0Ycz7AQNK
	 xjofE6fDdVnhTd0JVHFQw3vIaoPzcQ9XIfQmNAEqUP4VrhQE1xKtOqrRXrnxaCwHPOYdf
	 WYl2WuwRMKWTjBmxewdX+WHD6GxW8vt/VJJu6mqg1iREPKjl3QwR4HCu1YVBuoZluJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
	b=qvDaZ4mdr8VwpnG/KYiPazQC9jDkgwGvoqIhPJU4F5x/fj3661JXGZWWhwvs8tkKX4aA
	 GyPOs6GFF3dJ7fJ6+gAYAUXMtiPQFG3rHgRDgq8aTzPuNfs4b6TxOSeHydL7/yHNtUzzk
	 zshxJlfzX95/sdZI102uK54suZqrTFFCS/jGdK2l4zt4qrSbjhvJeFVT9uyvFAEz5Gxdd
	 xmhjukGEsRyvF8fe5eoQWHHJo5jMgYwRHPGBDJav5wv1bP6Dm5jHDAf2OsiauoSnc1GYV
	 cp3B9wH2WsvLZgtW8yEWbgX9C8amEriaoumIj3WjkdsHUT5VVexttYRrDZMKwPTKjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGUAPKXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G33YV9uu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE183506327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=g+XhQCzl2opQq8PXqfHVqQE9
	VdZsv0b1qoCCYXdbhyE=; b=WGUAPKXLQY+sqUnGauVO+Wee1GCXcA7xGsYnb/jk
	HJMlJGKyjHaIFtcVISJv/rg2nnIP80vklMY0VNLpmuBqllkGnqxq7d/Dhpyc6RcA
	CSWuppWvaJD3uF2i7TXlQyEqQLTzQJz6b5DhdA7lGu4OFKa9K7Dv4LWmWUHCPiPU
	GXB94j91hcCtDRnpel3xSetljEFvq1ZEm+yaRYN7MZTlz//gzd64sdZCmlpa5AV8
	G30wTRwxW7taRYELv4vPwY5q43OK4m/erhEAVjaFZIx5Ic1covDMJ+hq4Vtn/prN
	unHWqM5Fr/vEUwc7H1103I6gvVFteeDb/fcny5J/Zmqu8g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tx7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:29:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602169ed7bso37250591cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424168; x=1798028968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=G33YV9uuYw8r4QK7VuN7uGKMz9fZsMkUQIb6AhegZf9iuwr0vvNB8kt3CE8ty/1QBn
         VC0Tw3mGpRr8t8Rsyg8TYMc+et4KfOS5rr67VRkFTUxWYHbyxs0FL/jgixVPgbHn087a
         L6j5MlUL7oqvbsCsVyJf4hdG0ugF5m217vOz16CSE2ak3r2dygmW2gQxseCzR6/V0P62
         dodmzdDlewcq5Y81uoyTg4ZFkSavOwLSgmaqdaf5xokMik5qdk+w53GNryQnIFhSWlOj
         WO0p/UyvXnp3nG9I6hLtZN/ddmXU+9ucTNgU/JLq0nw/309U2Uw/d9gwytQSQKnXQnqp
         iD+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424168; x=1798028968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+XhQCzl2opQq8PXqfHVqQE9VdZsv0b1qoCCYXdbhyE=;
        b=jnqeLi0gFXQ104zmLI5k8EpncX6lNgNjKuWo4ABkblDh/7SLRkDumTcXe3tyaEnfdC
         qsiQlY8ZEq9g4syO5i1emF36eEGrh/h4dk27oEjj29zyrSneeniijRa8T3LnRPdU7/gp
         G66nl+w66U1YBT8CJtynconTLgI1cpSGD9VZrflxkbuuvovjtx2VEW3Re/ocDo2yT4TY
         iz5draQ7U+anPAtvZtVLgdGC+/UR9y10tyYVGWXYQgSYfaMHlGJuLcjBSdAa49JRCeI2
         6D69M5y6sfez+UjUfizqapUYouXceuTzwSCaBQh4df8Uk8PO/GfqJFCKKVSydyQi6cKX
         N+nA==
X-Forwarded-Encrypted: i=1; AL+hErFiZBJ+TQ/eTYDxdwalIlnFBNVp6xOQGA8Nou8a6Uj7zdLTCV7PBjFrloPzNh4a3+GOXq3PbDcsKfbxvYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuMvVAZ5KEW+74Tg7CVH9szmccCCAkVS5OdRWRdiDKm8WB21Tu
	FDu/pUKXBSr3cXDYgKwEqheK1YizCgNphrYxccUMUWxO5SpZaNhxcHOouZ5xPFRMLPKcA3PDS6V
	zKPGS6cLfHDxSmICCrAhUDQDSynb0lEVlqmc3uggE+jN1mqrRTEBCn1yAXyTzlYbyyGU=
X-Gm-Gg: AZFdTZdlQNWpXMtU1ow2KouCknpL7InbKyvg6/6CRnfYExInHV91w0ra+SlvHL8aPcE
	LlDeETXOSdt0jodgSnuwG9H9e0cNAC7x7FBm8L43cmPJd/+o3xUeN+4rQW9tzrKiQGU4duI9TfN
	l7P4Tg3GcUdxnJQz06KfghEo3/LUwj9r9hBn28R8qF6SgLGM+Kge0RAe+oFL6KzdUTim8JrSjX+
	fQrnB9kuSk8f3g1kodcQN3Q09Pht4kThPX7aaojDT3lAss2DFdJNJxjFs2YDvQGu9DtffTfTvev
	g2JKW6fzqtbABjDOdnewRSQhpg9bzbEG9opUBBshY2q2ZT59V7bijg9NlY9bt91Mhm8mshnq7Iq
	174ON+iul8Qmuk346s53Y1RG7wVz6k36e1xb9OQV6Z612PC7WHz38M26x5vfiGU6EVCnxW7kdt5
	+T6KLumj5Y9DP4m990LjbP1NO7XyrLflhDklFzjl2qKzG/zNAKKG+m7G7xmXOvahE0pC9mZ+sz
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147861cf.29.1797424167647;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
X-Received: by 2002:a05:622a:5610:b0:536:691f:b7a7 with SMTP id d75a77b69052e-5603dda8d74mr41147611cf.29.1797424167277;
        Wed, 16 Dec 2026 04:29:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df37627bsm6113941fa.40.2026.12.16.04.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:29:26 -0800 (PST)
Date: Wed, 16 Dec 2026 14:29:24 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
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
Message-ID: <rhxwm4kgyel3avii2przixvayml2klaeapc42jbxc7a4eivgdc@cggaeh7pdcve>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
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
In-Reply-To: <20261007-extended-mapping-v2-1-5dca3aa2c2d3@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0AJ8MmHqGHNO
 VCXfqPz9PFUg09A3+BkVISxrXX8MuuFbWTudCg5m/A9vWI2zVF7PFqjkf44U8smYCoP0cbma0y+
 /aEOHGWROrkv0mm9mn/nLY8VvwhSZmwa7Vg07a+OJEy3xWE4H/Xi630GYRTVX27tx8I9h7p49om
 nFEif3kO8/S6MG+xdgSjiCxEhhHcYgEkzLvZ28AUgUymfKU1UtkfAW9JQ9DgVsZ1HN+p4AIDc3Z
 UR2YXZRCk7OBkWCFVHUF5GmsDO+Hrc0jTiDcvJmfutfn792lOZ88rrgIgrzG1ojv7BFyG7uBD8T
 BwcTwYv5YJGF9MS8B9KHxFeMsIY+AqrYwJmdaTOPuLdP/Q0GUbfOFQ14LtBfGoT/6lCm/4QdweW
 obwqTc6M9hSxayvLIFOLTatgu76Itbq81RuWCXRfF2Seap+43Qc0TD5dwq+jgWbiQP0RVwSqXfT
 /BlKIp7GTTZCucAqIsw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228428 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=GMoaFNFQSz3BR7jWtz4A:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyJKkAvJ/ovEl
 bwt3OgzNNfl9NyWmd6TJ6EL4OA+DaN1Qnya/3VPjqD4F7AdlkJ7Yotx4dd9KYQgIGQDiRhDsupu
 L61aewWOhHf1RcJPPOztMvuL49mhY+8=
X-Proofpoint-ORIG-GUID: VwKnB-hUOUHXShb-rlHxPk2C2aDleHbT
X-Proofpoint-GUID: VwKnB-hUOUHXShb-rlHxPk2C2aDleHbT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On Wed, Oct 07, 2026 at 05:07:48PM +0530, Vinayak Katoch wrote:
> The driver uses the presence of iommu-ranges on a context bank node to
> identify it as dedicated for extended IOVA mapping. iommu-ranges lists
> the IOVA ranges the IOMMU allocator may use for that device; any range
> not listed is left unused.
> 
> Add iommu-ranges to the compute-cb subnode properties so the DT
> validator accepts it on context bank nodes.
> 
> Relax #address-cells to enum: [1, 2] and #size-cells to enum: [0, 2] to
> allow platforms that require 64-bit values in iommu-ranges to pass
> binding validation.
> 
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> index e945c8ba75e3..f4ca9a767255 100644
> --- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> +++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
> @@ -73,10 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/uint32-array
>  
>    "#address-cells":
> -    const: 1
> +    enum: [1, 2]

What do the '2' address cells mean here? The context bank nodes are not
directly addressable, so having a <0x0 0x1 0x0 0x0> doesn't really
matter anything here.

>  
>    "#size-cells":
> -    const: 0
> +    enum: [0, 2]
>  
>  patternProperties:
>    "(compute-)?cb@[0-9]*$":
> @@ -98,6 +98,8 @@ patternProperties:
>          minItems: 1
>          maxItems: 10
>  
> +      iommu-ranges: true
> +
>        qcom,nsessions:
>          $ref: /schemas/types.yaml#/definitions/uint32
>          default: 1
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
