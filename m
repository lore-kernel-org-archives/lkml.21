Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121339;
	b=sKZIUdcEL/b7HJmbFmjyrlWFkMtxGE7M3lCbRk6pnCAZxBTZcjCk0lna0K45EAVf5Tre
	 qVj8FpZf83Gn59ez7kPWByv8cAs8JcIB2H8GsDHKTAG3hDl3cyrqbeWHTmTyhXVaea/m7
	 MW4hK0szVbV0NxS9BilxPWaiYJjdDX5WV33iRPYirY5cVlSKEP+Hk2uCzbFSUn2ROopaD
	 Ru4K5RUW/5l/GkV6OJRIZQ8imaYQJ3ogd6mWOhhV4mUPyHVE4EMJHEK/7WRk304ciAI2k
	 udZmNJ5h11+z1iC47H+osWh6Q8PNswjQcuoCGXcTOv3SHvZG8VNNIc0wmi+1TqXqt6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
	b=1vmFHVxfSy8r7Bph7y2e8gPK/kJCy/i7wsdMJSbCeldh7vVyohUuXnMAarja3k5uBmB1
	 bgaoqQEZyH8UJRLoSVnFw53nmVL8YhiqSwh9Q6X20b81A1jPDE14ojpwU/wqc/EP3l2Y/
	 LD+Oys2ja59R1He2ZbCPuVI+cMYJ6rMOHOjY0PR9NA7F00rzjDu0k5Rj/lLYUDxXC+gdA
	 wItqIul5WyB8K3dIgF+SlSnnyLOuuO/AR7KD0unQKajVMpyrrerlws6anh9Zzyw0fQaC0
	 NGHoPQSOIZtMBS8/neDPs5RegWRJ1V8I/zx/WMvk/20dwqUpmXI3xByXSlR20xqJmHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AAD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6AAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Jsl474317
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X4Ld0eZkfGA4Mz4XcTQjqgKd
	9fPWsX5wk8ve1VkNVjI=; b=hMt6GmGQItjPGHf4zHG+kzPjjwIdj8nF7x9pb47x
	dGfHQgl7cDKli+ab05E4igXtbe5vyouVLcelGvzYkDHTWbuw+RLZ9Uof3hC/DVbE
	H5BjrpQUzWEGBEWWgipBw2rZCrm6jysVyWB7X2ALohTgFQnRR6KrQot7LC4f6Lu0
	U5yRWPoBjIJz0wbOB1QcZXw5pQw/FYlEYAIQ3lCas0lKd3BKCg7hFrTEwUGf8fDK
	mhlTIKp9tADSgq4vEwlSd4JqWlwjVsrOrEYTQ1EN77VViUr/5F49goSln1ayQv3X
	+07oTvf7+QfpGKyku5RMy3rHyAaCgkFPcYO4m+G+q6FywQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnghnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so615113085a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121337; x=1798726137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=QXEsO2Lms7OAdB/I+yL/kOYGZXVT1fjJzdHmIsOuxIWp1PHYr6hmlqARC7w41SuAd7
         HiRRUwV3Cw7WqLS2bsMCmU2KftSRcPasOQ93asMAu1i+y2MVDsNahyNrzKUfrOJHMyOk
         eN+Ou6372LcU0T1TxqNVME7e3CviEp1NShmYk7jVhbTqdN9rj9ZoepQeYu6ELCE6UJAL
         yy3JhNlAmhbMnZdueQwQtW5f6Df2tk+riQvrOOm4xhNufpa1akvE/yUc1003XD27e3i6
         G5hvnlfRsAY5PeVFYPOnxS0PHuhF5mwSCAYCcH3gBcJ+vkXZweU73Qevdpb6tzv4JNbH
         dAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121337; x=1798726137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=wZM6CzAYaXjb1H1112vj/POF2rvpEJGyCZ+rx7KS9VyPDYibnY1VB7C77jJYuoGA0V
         ZckPOgrnWqtS8wPmIotlqB6SS9NZMLWsMnlF+IERTp7zC7Qby3fbsd2c17qyaohlvBRS
         TU+QD0wlRr3iFc8bc2mVnz45OVT/6TtRtyH62lcgkU1gzVKaiY/K1yp3qvI/MqalWl2C
         stCLDEb954sEkCNzLBExBJsbzaYONIFGcR+EP6Ke/WohubgYcq1Ji72ycJ5AdmVd7BbP
         06wj/zNxFLlGMtXsnsYhjmu1QZ7cWHlXj2YfeIFbMuRovMSEyKwY8DeG1tpreCmWHeP1
         4Hkw==
X-Forwarded-Encrypted: i=1; AL+hErEhBp7B4CVR4/wvV6XzJvoBEHoiTt+B92zzxgQYWgz0lXwuki0wyoWqRU+a/qXOo0SxHfC7k3nLKUVpLfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLm8X/f8XpNyz0S8Xt6UUBOB1zZoJBwre/eDfWqGyrpf1aUdef
	TDvhE9fNbHhrsAzIiLsNKj20rfaBircKM8h0qKsTUT+tocFTf6on9eB48dnt+v3AXsYifSseQAa
	1rUHiFsvp+x2pZvc0tzTX/7nzc5/vhpPRs2+gfteBxY+C3VWfEOpabZNMC5lzJhP0jPc=
X-Gm-Gg: AZFdTZedvW7JxdlVkIEtdP9BqSAFd8iS9GyNoWLhZW4YRgVKJa58uKut8ukyFRbgoPo
	8FqWP9CwZGyfAwFw9OOr8sdyOygUiWz+5tDgczt6XMu/endMt9M/9L7Teh09IviDPPwRqzX03KO
	J96JzDHNlK/nYm2rALhyHSdtB7fxlv8fxRetIDjdf2Z31I/qER+ZMVD8Kvu5WYEHKR5WmvPcoQB
	dnvDyBQXvfJRq9C5WxDJ7XldBJLc9wzJ2SHIH6uXkZoUJMr6xQagyuW+6Jxoy6baX5kpGC01NJj
	NFIh4c6mxNtODoBu5ZFx6FuQuMz7cxrDOrf8KM4kjOPyr5Hua7yDQntRvh4CD2vri1fDBxyKC0A
	1y2XKl6N1s/GNqZtK4VciuDkd4cCYvVxRuwmXmVI5j7O7CyAarYLKU1yyhHkjv4mrvu8QEiiefD
	/X
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592159285a.15.1798121336798;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592149685a.15.1798121336218;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm35636948f8f.49.2026.12.24.06.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:55 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <sqbeys24ikuyrpziukaag6yyhdybexdg6lravmm4i7kaewz2et@n5tgmmgdy3ta>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX7IryHVz0gYOs
 OkVOpxeIfj2HvCn1pora6S9hbDeBngAx8uuC3uXA1j8hLb89x5XFpgdYjjNz/9pGG1Y5vbMzT8R
 I0ZJGOiLK5z4Jc3raztsNrXQk6CjtBqQpVBnqbIIUukMKfyPxpI6nO1snBs/u+64VHFpU8nC66Q
 R8fg0tFkohnmPYC+WVEMgd3FXP9qKavnmJ+pPGhcRSbyfVnbknVca3+9/sbxSQA1vsPiUET4JCY
 McZeBGdOMXuc7nn3SVoV0JWZ0aozYj6Sb7AIilVzTCKb9Vk9kGISMnmXoIwoV4GLRw3SZrEtnDa
 jtFXlDPktDLbFisyRhuT58EW9vJKTkMqI6kr3h0DvGGnF65LycAAQkeg6ZhhL0fX9a4rBbovvuD
 1KzW+tRh1Pk1k/Pz0vv8CTqUDOq+MswZlqPD5STZkdoS3R/AVako3IyvXUu+SUkixuu7qruut7r
 UsSalTuFKLvLxwb1Lkw==
X-Proofpoint-GUID: DAaK1f3YnyRIzuW1mm9A1Sblkfg1ufHT
X-Proofpoint-ORIG-GUID: DAaK1f3YnyRIzuW1mm9A1Sblkfg1ufHT
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d2779 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX43JLZmlFbvnc
 U5Mw46niLCDT4keIw9G9go6XmUmpmjatG/Qb22sxkRfx3JcfHwD54NmOsQhmqHrM9Kv8gAsjlDR
 fVmSD8mJ6Br/1G9dOvRowkl7q9n/16g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-01 21:01:51, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
