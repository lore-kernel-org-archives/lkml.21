Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032315;
	b=YsDzt5O1YMZVONpdRuKsnil+/DVeJkhQJZlKiFEcnFXr8ww79C2p/tHNNCqvGWIajwDt
	 b2MNDo2Ry2lJs99C69nI331NVfHiKy1o6sIRCMf9xIjLuKQupJ+S+SszE5b+deVrAaIBp
	 pIztPUg2WdIMd5j86P93PhLIMlwmeiLK9CMt8XpDbRefnGuEOttAKFvu53TnmVdWarEhn
	 haRmvSTbQK5r1uzNJaZdclkjoLlDX0M8RkQ34yU5aozP2zbcISiZ2TqQ52v9CENEaExYg
	 zAuIdQZ6LwpZreZ/pfRGX4W/e8vRm5X94gMqxG2tRsRCYORD26zp+yhOUYrpZkdfncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
	b=tQhoFtCW+rqyO1c++go1aGyU3LpQxG0W69r6mOQmLFQewzZIofShyj+1LavtTCuK4AGn
	 WG8MPt9xjvcV2t63YQzG63VciQDWdY2MH0zhcbrrUdyVKirjrOOPs+4YWZcrXqHaw/9i9
	 3EHBwJB4NimJIu5YBJiIglr/k9Dn7SLllmNpljVDWBpUyRgAKEACEvwUDl+dZSlr33bul
	 LKnju+fc1ImGUEkwxgOMZgNC/84X9R29IoTqBkbCAevPLbeC9CVTGqKduy5Tv0GemP936
	 vCmywKtnWle26yJZNV+YSGqV8ixHzx64+VQVJSqkYax3oDd9Kr/gpZkanybyANxg2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXbkHWZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFF1606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFF1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXbkHWZr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Pd3018028
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=; b=hNQAPTO60Yz076sM
	qPu4Vx6SROkb2eWFNBM7cEK92y01vZsy+YiWi+lCyxl9EQUVWYy7B0XUMi9lKA4O
	gYZRUJbF9rA4ITgaKUAflSaO+GlctQWT/VAgNab4smVkeuuUWi3dKXOzoI864gWW
	nkTXvbu2ynEmCDB3hbog9Ucmoq4Rd5ddYVwW2+Uyzisp/Gee1O4zkclhRpF2QKZi
	ChugSj4FxnOfo5qWj+GkONSsJONmOWiRNrtnKIMskDe6KjeTd51QaYSoCnL7ey4p
	Tkjxdyh9JJgP5LenPyJt/2AaODOQSEpd5UQCL1BJuychK0EGa2+CzDkg0Xp0FxyE
	/PGKsQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph24y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:53 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so91908185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032313; x=1796637113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=DXbkHWZr+L1XsTRB4MzjxlwwgyMrxHqfvd4apV3i6qHgjCcH1/o9MUidUpkifyo3Me
         ebsAMacGxbt//GlWa6PDc/cKWG5qsJQ/eYbn/EAofjJXOajeqyJ9xjDl4xORaEd7qu+a
         ugJPUcmOpXAubKIfp2bkcsV1+dpZLrh4KVQ80h5mOD13QZA2dDJbZYdXu+OxlpaG3ktk
         GQqaS+OWa3dYG/eDYoTKA86/BSrzGxnyu8rxpfGAgcCpfcHVpe+9t16lGctHrJUFA8DO
         V3f1EYN4nF4sfe2EzA5dLkS4AW3ACdBqE/70fALIgnsS1Nvt7ILLo0cDygEBZ6KKlagW
         PeZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032313; x=1796637113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=Z7U0xVIzz3K/7diYNIQCAWO2Vp8UYk97ao7D05A9C2XoBOXSEIHFLL03Xa0tRO/Xef
         bxs7cBHg6rNtTGP8pl40NpXgEfChMNQZOq62a1BmqCPQS8Mqy2oNHprRuxZfRPEDYSf/
         C74I9YbxB0p3jz7wvLDCtWuSG0O8hyYgteFbFZFApDdkj9lJBisO+jSvo9ZsCxo4krjt
         E8GWUcVP2v/0cON4sW2tZ7ltJnmyFoxfplpGmzKI6KR2FriTCDyWIwUhNo8WzZSodbaZ
         7sEqBSRi92pIiVCv8dRhxonasW6fGZbvoXqvkw+XPESEBQ0+JV7J6/9ypkDvXGOTYwOU
         SEHg==
X-Forwarded-Encrypted: i=1; AL+hErF0++f6Ogrt2BRr4jUVCeH0cSomaChRTiehCGRgsp5GPQkED/Q361XIhSdYZPc04uO37yLcQknIPYaiePo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ilip+TeMXfrB2UsDkBfmwMObVtfa1vnVS9lcmDrx6aekHzvgx
	FQZY9VzutoTaNi9DM9uNIQjDUAo6PgOPSeujAqYzrWDEGZKqbMHbbp4J12qf4bVgnD2iWgiJmK4
	TnqDVSA1yIm7LqjDK6snqteB+PCy3I9ceBbPUs45HYBRXStZBtmX58zR3YXTpuuYw6OU=
X-Gm-Gg: AZFdTZewhPOlbF5H70fJjHAFbs/hBL6dKfyxoyWRPa+PC8CMVC7QNHZ+eBm/dGOvvFM
	HM7MxRwihzbFhG+6tnAL0KUPbqLUNZ+/H4MKmBJJRHunMqHK5fidtXRz36+xez38j2mN8WpyqEY
	W0vM+DyI+85p3LNbxZqhtFgaQxCwiT9b6Koa7BEad2B/z7+rirTc96vCeI4OQjRGJ1xl+Oltl5f
	qhNNg5ucVoc7lIUXunEFUHNGRuqqvdDb3ycLfwPO+1JdWfjw1O4q1IAGWZoogo+DRemhX3HnfbK
	8o2bBu5v3mwtFNXdZv8+GMwZkoi+M8QP9qhpvC924x/FF9mOqutgN49t0H+i3FhPHpe8td8G+kV
	F/5wzCp1LBnJLQq4tva9bZ4yJ0auud6TeIhdrNVVRE3EvfOyfJYOWAMfEPd00J7Zsha+8dYE=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537380785a.0.1796032313008;
        Mon, 30 Nov 2026 01:51:53 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537378785a.0.1796032312534;
        Mon, 30 Nov 2026 01:51:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:51 -0800 (PST)
Message-ID: <52964fbf-74de-4f5f-9ba7-8eafee698458@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:49 +0100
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
Subject: Re: [PATCH RESEND v4 20/20] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Del6DbxzJmDosoo96RiJ4eKt8iVw0SEH
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4739 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DAYPQi5bmq9KOONtfhAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9X5QImJaqU8C
 0XwW/zC2Bo0uXh6xVz3R6OMFHlyb1e8C7nh7XuuUkM4vri7SB/yW7JE+yaHSZyr8LjNVOdlbquN
 CXbbgrp5ReBcwhtdxYJh7vIDqhG/ndo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX90fx5xm21Xxl
 cpDgWyEEfTsf3XRR04JXdbiHEsDiv6Rwl150MequmCIK/I2pKROt4aZ9kM8qILGeOKd5Wl9ApJh
 HxUcnWY3pC7HDurSJl/PjuEo0dWzL6avl7wZet8zRlGgLM8GaJmSagsPxDtssMkp2Z97A7cbiVE
 bf8YTalK1mZJ+SRJwPeHbYx0K2L8yTcULE7zEC+Ey1yGcz6fmgg7QCM0MW/pmRKhEX9IVbQrbt3
 i8EecDZrHt97WQTZvx4qeujrLj32HmRLvhckcfeaIjZ6xJGZcL1kMHpjrAUABrcDDqswqJFSFbx
 Xb7MVee/EgthopLlx4/MItzsp3ez4jy8OWstJUI0YjypuCPzks0rQ15GSNLYInq1m+LJA/GMaC0
 UilaLt+9frja7UBpCMKMt5++9JPgMToOBcakCK+xMl5geE1fDylyGeaEn/6lxwShpEjqxsjNb4Z
 DBTWA2dP0/7DVOBw2ZA==
X-Proofpoint-GUID: Del6DbxzJmDosoo96RiJ4eKt8iVw0SEH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
