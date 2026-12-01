Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131923;
	b=P2gz1G9Vwinei1FRhKtSdJYozjV44zifyC/6ydMhwILKU4SlrcrDbR56k8XlQM4dr6Ym
	 eO5m34j7P2ayLXW+mqwh/6GiiSYyzcvKoOZG7zizgmXT6WdXLpbF2aQjDk5d/uepaJUTe
	 6Tdd9GWgnXkYLyrmCtDuQTer5onapaoa4mhqCDVK4Cr9Xym/L7md6jCFEiWWU+lAJ+0FJ
	 0ZsTe/CqWMEMyrF4+b2tj3pTV8PU3MjEO86aTUR2zTV49ab4TxIX9MTxJGJnN/FAo1cCZ
	 PUsBQXKCqULnkzbIrqBPHU2eCV7s1xo4hA6mV4MKVp/jYmpZuMDY8hu/aMsfnIwokew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
	b=NsEvsBuxZnEYxqZkMFghaniBc0ppurDWxwbn4VyCqxuSV6Br1A/H004TUUROPwuLH+0Q
	 KAUbX4wGOZdpsw6bGL4g56zokoyGU6irmC4OP18dODNZTo0vhxTddjwrcYYHTwN2Oq05A
	 kIVpPTzgalfdr90YA0DW0Bv79biFPEZZard0cOVpeAiyLum1/IJkg3JMXrUNmFO2xyyhU
	 7A34X77d2q1sSmdSBIkO2PHl8uCyYiFSTaWSa5lig8OF81uAGItCikAfLSQUsmu+aXNuz
	 gzk+9WXsyISz8OR/IbCk8j0Jp5mG2qqU3BqoihZhdZOnp2dtc8e49kqRDTVBzSFFsUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B99606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1QX2799893
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 13:32:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=; b=oqfTF6W22nKuUabR
	I/3/5+PG5oRcd/Wl9zU5/f36Ih6ddReXWUPqAeQTDwEWwBNztgEfszUOwcCQF0jG
	BJDRTM4OJXPVt6imk7ariMJh/nuJF8A/isQ/tCdDGxbFcWmqSzAGFTqL1HKTuXhY
	9U5c6/9mc1SwrxG3uiDa1LlYcxMUTqjNXqs9qDHZeJMES8VbL8MetIoajVkNKKiH
	f3Mpe8whaIsQ8frY8bzP+zcGmJ2tM0K+WiTpyuKS2zrgtHEcoWkKg3nGjLD3oGK9
	XXY16gFbayJ6s9rsP88m4LjnIZbyF0udXg50yn/WSBl0uni72Rq2dQnikyWcGFcO
	8UHAtQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth219q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:32:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4309168a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131921; x=1796736721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=GKgTss2PpbDE8JN4AqWsFqFCAVKO5DPPSJwzwRb2mTuz4r9ZUDozoOqyJSOLh3WDBN
         wWuo1+Q/B0F3gCc0UM/zxpg4h11JU8B9D080LeOzaFooWnXdCRXVBXFqAokyxFG1+ofd
         69FnJkGSJrsZ9isC91jS6l2qD+NmPXxbCK4UTjCZ7WpM+YjEqXNPuEUNHLOb6eX5AmEt
         ey6bWds3he+/JMBeZTbZVa1xme3IQ1bphJwbbvqDIKKRgurMYu3RRdCU9oglijjhjZyS
         exU6h5Ki1Lnat0rMmbVejGeeptKsTalmgYMnHhcdi5xq2VWr3JLKIKKCDY7lb7gMZ3Ll
         vH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131921; x=1796736721;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=b5VtUCk++Y6wLO7WY7r07IYjx8oqAi5SL1Zf9IfFvJ9nVDoKUTpNUs8kDwaL7DFgEy
         6hgNMyfKxZ4Wn727i8O9SPdfcNATAMXu7kxqvJlpWndulrY18F/pRjQNdtK+aAX2moOb
         Hf4t7KacEUgDIlqjBq05pGZ7oi1h61WOKp9ODfbfh6Z3qk2XLGIgvrSiiXoBQ0x3q1g8
         qrQ+C2F8UkS3Skqw3vE38WgnMP4Bg3NZ/N8sAIetwGVqEerm+wwK/XzZpu8CnQDve3kI
         yxUvevWBCIS+cos2tdkfHt7sSL62S2lNhf+HH71bpgp3AzJKDt+Gw+GQdARh94Fxu+Iq
         LXZQ==
X-Forwarded-Encrypted: i=1; AL+hErFS0QntNj/010EClLJeJLL8WZi9zJQTuY2ao789CeaoP4JPJL0wtWSRkLl2eJtrgBe34p5xY514WHlOyDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z842SgXx6ZVAYSue+qGc2EvgeufdT/y5mRlYarBXNMtS4CcVu5t
	AO1r8ZbUEDs0ispr/xKHKvsYvhFW+wdJCxWQ2mc9lZhzpjn7RwYMfTfjzwMCHbjn+0X30F5VpCU
	Behe8F01NCLjMG4i8sRrluXX4SLPOeHrm3W6c//fuuZ8TBLrHbgH4jFujfPy9lum5fkQ=
X-Gm-Gg: AZFdTZf2SRxPC0BJW2EaDCFA0MiRiTkZpoVddx5/ganXkc+4MdA4hWLIl8yF3eenM5T
	DqwvAsMgQiNuCByRy+Hf1TAeKR3NraF/jdhmmIztRONzoFplBvxO6EEVLKN26HHBIzg1fWoV6kd
	edgrfa27O1Jz7tFy1LtIC7y45NiulBsiUWFX1nHNvNamBpVy3V+fF7y2rYw52pNI5n4VBnpC9TY
	2ZWqzp4FUH8a573+ykANrozEHUL4A5hE7JcZvYsu/D+90vjXhLt/6RVSfFoi4IltnXnQ5UlDH+C
	LBs3/4mhH+gqvA6b+IAj+bDR8dNUDMiNwD5gy3DyzTSGbHoKptmEU6qwPuxbE5mMksYMV8VWF05
	HoBtmDwSr5bF7tKHa78Cn91HQHKt9TPbEglKtizjUEVgnanZzBLJgDzKNXEI/dt6mDUiTZukR0L
	L44CCvrpiiVlrklNvyrYFba+Od3vFixQP3ZG3MWr91fswKensEvS5CZAmyE702SmO9
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451218a91.21.1796131920574;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451173a91.21.1796131920002;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm64634742a91.8.2026.12.01.05.31.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:59 -0800 (PST)
Message-ID: <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 19:01:53 +0530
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Prasad Sodagudi <quic_psodagud@quicinc.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com>
 <20261110-modest-significant-ostrich-8dd408@quoll>
 <396403af-1505-44b7-bf21-8c656c64c936@oss.qualcomm.com>
 <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wuzWaGcrIj-yb5zKhPtDKhz_0AVrMh0V
X-Proofpoint-GUID: wuzWaGcrIj-yb5zKhPtDKhz_0AVrMh0V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX0iPnIBPLTrnr
 sb39D0w044c8DRyFDncVwWZHXR650cZS82BrFBFl5Sq2sIvwFQmPPF0m0dxYi7uozx/F18Y3bLR
 Tx6JITvucogUiTGZhzkg3BW1SpSTSjs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX0QUN4yMd0UIp
 0We2RfJ+bvXOd4G+TbMRfBhM4BWWGXZivodfVq2aPgZAQMj6yDaJzcA0Nlvl+EXk13Dx2/DMBuq
 uJ4bya3pSMcADTosPLXv4evyqcZIMD6aJmeAmZbl/v08qXOubUo/uTeqvPessuXvQp8hCNEcLfR
 A50LsBAB6kLIkwCQ2zM9dfvEtR7b4uGspNnQ56GOD6iu17LlEEf7BRz03B6LBDg/CtH+4p1jq0W
 3rK9WqADJuBpKus37oGp1Esx5YFxEmGAXuoArfpfKmjAv/crY2hY6tsek0g5JPZwUOaITlNtfIe
 JZxaUt9wyu+3lj+nNUy2VLFXqzKT50q+37YW2ki6KPEVAMy+8ax+xCl1+V2EsTTc4d/GF1+BewH
 LPNMaalOw84z2d9OTqrkB1IqLjXX46d/m28Nt5RbGsaRR7dZTzUM4wCForXSHEDXz0FKgEaCjeh
 kbHqoIqR5wKuwoXik0w==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ecc51 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NxW8KAUiZOn2nuxzJNcA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010053

On 11/25/2026 8:02 PM, Krzysztof Kozlowski wrote:
> On 25/11/2026 12:35, Pankaj Patil wrote:
>> On 11/10/2026 6:58 PM, Krzysztof Kozlowski wrote:
>>> On Fri, Nov 06, 2026 at 01:29:41PM +0530, Pankaj Patil wrote:
>>>> Add "qcom,remote-owned" boolean flag for egpio capable pins since they can
>>>> be owned by remote island io independently of the selected mux function
>>>> even if function is non-egpio.
>>>>
>>>> Presently egpio is treated as a mux function level decision where as
>>>> hardware programming guide(hpg) specifies it as pin conf level decision
>>>> i.e setting egpio bit is independent of selected mux function, the
>>>> driver/apps claims the ownership of the pin if it's egpio capable in
>>>> case of mux function being specified as anything other than egpio.
>>>
>>> I don't understand this. If the pin is not owned by Linux, then simply
>>> do not list it. What is the point of listing a pin configuration which
>>> should be skipped?
>>>
>>> Best regards,
>>> Krzysztof
>>>
>>
>> The pin is not owned by linux but is still being used and driven by
> 
> If it is not used and driven by Linux, then it also CANNOT be configured

It is being used and configured by linux for the specified pin function
in the dt node, the ownership is not something that's expected to be
exclusive for egpio capable pins. Each gpio has an egpio present bit to
indicate if the pin can have non-exclusive ownership.

> by Linux. Otherwise how do you imagine for example that remote island
> operating on unconfigured pin, before Linux boots?
> 
>> linux for it's intended function specified via function= property, which
>> would mean the required mux config for the function selection has to be
>> executed in Linux
>> This property simply allows a second driver/peripheral to use the same
>> gpio since it's allowed by hardware
> 
> 
> Best regards,
> Krzysztof

