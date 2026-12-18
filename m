Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594328;
	b=IfCB+tjPUpJKxMOArlZnBtsaDnfKiczuAcR2aSsr+oxYLgRmYt2hfKW5oQYmXJXE6aXg
	 rLi3nxGsx7Dco2F8DZlKXMn4eKVSYbO2c41F491TBTcC14ObvZcr91oaBSGnJgoD+s6ww
	 5z2qho94YyooRqTGKVzQoqXKO6Y3glKRnxJu0guvqMKTpt9613jqcyw1F+/ZEJorJ9lUj
	 CrRUNnyV7V2KyxgSRKWXL61fq+4LIUSTf50v8x46hWYmV3NIiSPd9Xi99CRSVdEbKX08H
	 Fp4b2X6u4dlzBFF3583tkSk9nBoHsQgAOQtcN75Sk5ffnEVJdPJHQick5CECYH26C/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
	b=njMqOw8ydsrWVGCGUovD5IPcWRZ7GtuMU73cR1hhwxqnWdORZR5T5+knY8du05k71s6G
	 YNvQnvv+ublyDHR2QY0beSV1Yw8G4CoaS5/BiR+m3MpTpKoFUJsSfcEDI+l7eGWqdCiwo
	 XkMTSH8qnqEXBMy/3ScLqGWuxjIe8Aq4QYJsT1CkpYsOIj3tBRn/Qk3HbsiqDmPVn0iRi
	 bCxAdHaGoet56hWmC38g+MJRvOITWsO9Lt7WkmTE+Ux2WBC0eRRO77x6twGNlc5LA3E0f
	 ArmN1sp7JYdEsYjrLTAn0Wl1UmkK9gbjW/yOAPV9Nd0ynBBwQwGIJydC0RukQ9wMbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q1O6oTIJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19541606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19541606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GfnLURZa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q1O6oTIJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdPU471301
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=; b=GfnLURZaOAYdHdLZ
	oaYTMVciUt4JC6xpFzfNZLb6hLJczh5IHf1RoHc+4OWE0tjO44+O5b7/f14zl8l0
	UwH8Dwp0VIe3waraimjeQbrTrQbxjnBJMEEg1lezI0LKqjT+JUlhlF7aickwpDme
	NNDAU3QMMUFWscHV/9skfmRdqvSKsr7Ywx0dvbS6J+KE2bC6xYuPfbkFe5TCIBxQ
	AWhnaty53WcVLOy95pjJf4aSyVSa/FVPfmaRtnYO3n6ShZ1FxAvnKtik9867Z6KJ
	UyGQwGHYuh74BqCILFtnNOkB28wZSIQwTC7HJpyE5ojM17nM72MRZKw5mrJ2Q3Jx
	AzVdDQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9rf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:45:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so4301841cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594327; x=1798199127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=Q1O6oTIJ2CwutDqTUFkmwLIUj+gANDbbW5hcG4O2n23w+gB9iYNutBZED0Qq/pzy5r
         KjaBkreJlyDxA+7Youx5SjsOWw5MKCB9oKifIj/ZlIne1L9lfowgXn35wHtQYmJ23Ptn
         r7eC4Km5S09gNu1ygcoKPcSuR+0sa9ekZnCSu20vV03+Y56IsEBLuyc6D0hurLROE00z
         Xx9C6IAQqBWA2lm87Yntltjl+CqYVqvarQFW65fD0bQTHuYldMyYjQnuD8UnGxBRtsw0
         +3zkj31A8+sUVU7EX3vFpqe/2vgLfNxrNoI8VlpPE3O8m/QW7lSL3lF77FYfg9kQ2Urt
         raDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594327; x=1798199127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+qVUlnOrp2AoGV7qSwVvsLK+Sd9e7obudIaKa0/RKQ=;
        b=NcawVM3N4kKYE0GU8XRlAqeaFAjcsrYuAkWNey9IPCFuhtUm6klTnwgsMz1UQmTS6j
         atjVNpLxtLSxgjEOvFEhq5ca0tondQbICMiHFsoIp7OotX8qcCZZLiTY2p/LPFT05VuN
         EumNIratgUo4AMucmtbqSwXBr1v8vNkzilHYzSTP5TGdXNbdYXWDlcVMFqz1cAnKODuU
         8EZBAYXCivD2M4N41qQ0vJIcctli1FdmDUHP6KXYslHm0WZ+yYBuDaIinA1lGetmmURo
         F/QL42/CYk8jVAM7AmY6IXmt3PIXGOSkPFqambWH1CHLeRR1njN7Npyw8uRRq719Rvrq
         58/w==
X-Forwarded-Encrypted: i=1; AL+hErE5VaYV6FWwbHiWJhyW9xEmsWASUYb6jsFXFIf8nB195kYzzG00Cew+OY10GaleDbxVflsHhyO0jXuCq6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJFEg/LPTwuPoGFpCO6KSDwizQphW5fQfnk8mw+9o3YQb2qeaz
	JxbTfwDPpUbe6w9AZxDsJpCOcV3gsxyHPL3ANLePLTf1QHSu6Hg4+YCW9aoYmifjO0yVVFvyuqj
	4IQ8d1pwFKG1cHw0+DpvAGHBSflrXsAxA7vEMyR0ozipK8ADjdpiV4vZwhnKyzZzaibE=
X-Gm-Gg: AZFdTZd3oezWZyFNR6WyuwH2uoi8FUvNVsIFVXtGx236kv6ipMmquy8UdKN4iMewrnJ
	TiNHFEvzcfEW+gCdw4rgkFx+VpxL4Y8YbvgXJXlhIDD9gszWWDT+xIaIaNif9QpUMePkKretVl7
	ar12WMaN8EzO6w0PEWHMY5XaCaGABp0rC/BWizDU2CwlNO1MkWpMDusbcxC595buG8On1a8GkFI
	UlB++XpFHWMUegBBIkJrw0MuvJsepakRYXBy+2pYIIBy03P7dMx4WBdjrwZWFYCJXuWZGACELcr
	lozfjS9SZUuUisXywhimAcasfgkI+jZuniR8dW6PMsbwPty/Kq+PbruKv4Efp8xPoZlu99Gezj0
	ZQgzKJL1wWoA9Wbdj2rUpC8/HLa/dcncAF/OvufNBBx9i/3Ewt4xxyoN4Cqjf3ZZZDqBgt/Icdt
	bk9YlmOQ==
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90390431cf.3.1797594326021;
        Fri, 18 Dec 2026 03:45:26 -0800 (PST)
X-Received: by 2002:a05:622a:738e:b0:560:48fb:6f4 with SMTP id d75a77b69052e-560508f60aamr90389961cf.3.1797594325451;
        Fri, 18 Dec 2026 03:45:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm260003966b.29.2026.12.18.03.45.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:24 -0800 (PST)
Message-ID: <8a5a222c-2998-460c-a604-0cad2376eee7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:45:21 +0100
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
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/vV4h6zp3ZBB
 Wg5ObtAO1Sr0BR18UzfhyGC20oR1hcZkcWRl3tPKW77/d3rPeeE49cy8QeONmMUVNr25pTd+YA4
 BWTvalqEfrHiArDiddPQaClMfIMmIKY=
X-Proofpoint-GUID: LywoX0IOqOpSMerTfR3N473P6sKDoMO_
X-Proofpoint-ORIG-GUID: LywoX0IOqOpSMerTfR3N473P6sKDoMO_
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251cd7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+REPJgA5mrTM
 k/DmZAFfBjEp4DThrp3oGSZz88SVLFUWvbrYpb80r97KUHwSWJIrrqmfa2pbCCWolaTSbpMqr62
 /JLTuAnEcPNmY/2Fjr6flqsTxyI8GFvI26ECRl/BtvIUMKzKa5Z+hdFpigY+AyASWlKnMLRobSc
 dnMEVFsj86ln22WTP/Mr+qwOGjr9UxEzY4jM82gztHb+Y8+ZJkoyGga4A4jXkff6FpQ1NchZkYg
 k+86LFrG5JvbKQBAWLnfrMRQXWfnxZU/+FcyY/Xv+vz4ZUrP+no6xTCUd6x8k3ykghstRLihOI2
 PPoxGJr9OfuTK9S9TjfruuUJlkhreupLKqnBEbLqJXnk/OwSvT97Cq83xgyQIELZCYjVpG71Ypl
 0Wftj60AXvxQLqEmbQIaQqBH+BWYkMyCSGEUab80oOMgWmn2BFXiAmIEme+UR5opfMriMxGLOBX
 8DYzkFi1lELsQLEiGfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

On 12/2/26 10:59 AM, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
