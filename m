Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032217;
	b=do0HOdb/xR40s0yDx176jvxM0cA3Qla79RmF4RUhET2qH3kA4QSPYZ0TbemleSSowsMc
	 QrXFubnP0PeYb0vAKl5sue2TCb/gS3RgnYa6oUOQkOn3KHYrItDScfONkpAOniTgwFclX
	 Obg7uDK9Rfw7vFHs/su1P5bVgwaBoMFKpRHQkcUOXWcekx0kh6i/lZJjgelfNzZHNZGLq
	 47DQgDWYdxqcyE+YkKj2DNpHiNkL97D73ygY4QUvUtqYp5RIhusxBgSLYOYcaACANsD/2
	 DblO45SKzZCbDv5hYHGOHGVY1MPK9fDW1t3rcrL4wRTELzjWJDVtsecHsd+hHkcaWOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
	b=tg2BOazoLmdLg7PzpLYB6lp32ZmCUSvxASHQ9kOqXPpqTzMqmqq+SohPSIxKZQj5aV1g
	 FiTJSTxDbDnwcXDMHfyLLLQ9X1a0eLSv7rD7pRTJYJSseEywx6iyXmQtlu9MAKbSsP2Hs
	 9mtIWqArMEXb6DlH2WScp0X3ao1A0IMVNRaFAV8J0Fv3OWpWVOcg34a/j/IRHIQqzmm9M
	 HLFu2Mnnf4kvvwVnM7syTK7VC8yrHGXHIk/nDcSZz8aSkA5P9N6RfgVlWawugRtuuG+re
	 sbxQc/p6IpAL+3EhjDiILrGmHra5M0G8csz1um3CVb2Sp79u7cl8FApKNDylwOdzJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41FB606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41FB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CL+AJn3+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Usnf1721304
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=Q4R8wtGIt1qYrtZd
	IUw1BXcWLZXz9XixFaLeNoXZQCjq68171H8wZD0hTyoEYywAgKFWKVshd1s5J/+J
	3vZD4JJhAF4phIAuqJU4HnsocgNqeloA5uNWorbqzHld3BPCtf66dUkJFRof57Ap
	xG5BSQ4KTZjpT1LW7jxesCJ/KFb5miMC01LX06T4KMpNH41002ilbW0D0YdbuW4C
	llL+boznebQ0j8P1MC2s6xhzC1wgL31SlGFi4xNm2Z/+oviunGgUS3w7ZWgrC3Ti
	WHjkn4CZ6qAvme6HLdsN8uqiNRDFoMgE2W+sr3ZjMqe5CDzZKeJyg2+DkPDP5ROj
	DUiPOg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrj70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:50:16 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91f2e2c3482so11090486d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032215; x=1796637015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=CL+AJn3++6SwYpXhwuzOE/wpv0UtRFhr4GVQ08CvXDMDvIt0jSCXfDjhjF4aHYRyC5
         KCkjzhKpi7QFXMF4uiRdiEy2AID6IFRsLEEKUR1X6yAko/jvEasY/SyloMMJusbuc0eP
         agOA9yLZhk+ExOXxwUsyCQuv2oWiHTTB10e48LtaGJ5zRG2gcHOIbovybloHh+EgRKic
         jfVEpFHCGpI2S12l+3GuqmA1EFqttcbEr+N1c1k0NqA2TgPpNivBx3Y56J/ywvipEi/D
         9I3mjFXSH/PA/YwOWUaBbTCg18y8CxoP7El4RyxT+Y71Fx8bNY3G45402jQhJMjvWAk8
         voEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032215; x=1796637015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=OWErD8PYFhoXBAP5SPavGVXLXwxAMEsx8tW8Z0J1I22C1wXcTZeGU3DfA5vr8NVpZR
         ez+8Nec5RY0pbZgaaIIICFu73aBqKXR7O/BL+1iswbn9LKUX+xaBGaQ/5GkOX6hiuokC
         adJx1Q6oywsfQkzon3fPGuVtQmmpKcIMP5Nvhew0yEEI0uyZCzAL86w1KpMq6qJMkV8M
         U0yep/uJ65jBFyhzYRUVIwuCEb5QfsAbqUSU2vgwhU+mK4SuHwncdy1H91rRrdld60wY
         nxpaaSViQ3QVYj3gmAaU1m6vhD4wMwqs4T3gcpTeWWlJQjlDNuExGJ2ewFYLT3PTw1CI
         6iuA==
X-Forwarded-Encrypted: i=1; AL+hErHW3aqGqwSDIhNp1UUqbVoFy/m47cdjLqEsM7VNvBE9hwDEktW8Qmp7VOQ4inaSMhDNNvy0G0bnB5ceUyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EydDOgP2WdrqmN2TQ37S17KrS3/1tIfgUUNS0JwzUktYP5Tgk
	JLcAYcAq5a8GWhBm+CbFXlCTwIBGln4k0c+Zj8SJpRak3L9s68gm8vGwEHB2MWy/IZrVWLXLtIq
	KkJTawRj9fM3Qto3jHuReZee8mnZ6FTslu1DnAQJ/WELy8VHFCZJNp7oqfahp+QyZlmE=
X-Gm-Gg: AZFdTZfmGp84PHmXh45yXvifArA+bHTHO9jrcgMNJvQHnXWUutqjK6p3R7bYNCzDhvg
	/Vk88koz3JTQY2Gtx7e3UNwHpRcLQWdu7AsgSftEmuXECMOEyEPVrvUoN4tZIZPfCn06GHrw6Dr
	KslAQ5oH0EZYNq/1Rbdk5SXjqooqr4bUoLTTPRI5OZ2A6QcN5gyfUhS0uuiox/fPKGpuuFXK5fy
	bSnCC0dsOzw/CCxp0J73JyUW4CnN8AIUGkeqYzeC8dvJtZk7J2K9HGBY/Wb6RKyyoQcp9a15SL7
	mkDtCyVomMcm+xA1HypxJfwyFqhuc1ohENCesHrCB6gPf9JsjkURQxnLrYkZZmGwT+89/arJb1I
	Bkx7fjqzLJjBvZoWSYPIOP62UeKwWMeR6jbFKujoTe1I75Z1OZTdml4BqznUmdl1KDnsz2EE=
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986756d6.5.1796032215021;
        Mon, 30 Nov 2026 01:50:15 -0800 (PST)
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986346d6.5.1796032214589;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:13 -0800 (PST)
Message-ID: <7cc58e6b-4628-48c4-a72d-845bbb272f18@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:11 +0100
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
Subject: Re: [PATCH RESEND v4 12/20] arm64: dts: qcom: sm8450: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX2I2hxjbdJPM3
 BTzMssrPwMyA0ZL0NhWrx20/jDOxY5PYPLqEe/z5UQrXCHsaR6ePWhfqaiTiViU8zhLlYTKQqRp
 fbGXmfUNfenWlIOZw111D2O4sblyhLg=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d46d8 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tqgAClBdF32E8GTgv3IA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: iCPvEjzpvnrr8sco7hqO24VDeG7ixt4i
X-Proofpoint-GUID: iCPvEjzpvnrr8sco7hqO24VDeG7ixt4i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX5hSZLC9YIIut
 l4cmUcRJ7BGeGy3amsRWodM0qHiLnaZZFfWmJYt0U30jFgmUtkowJC7UUqTRHFdCPpapf/asNVG
 AmSEfZwNgXSjBM4Rco+cOGRl3g0xT3gXbh8W47zH4MCKjZ6u86y55sBBt1mpzJDTJ/DlX4ZZjOC
 HRJ60LXIXjqR2TthyuORPofjI1XmZ4KjInWGUlKz+/KpgG1ILoj9pHiZPP+MIJkaBdVb2uwaorv
 rJilYKyfVBCntNE0h8U6tBt18kMi6Q2I8vD2vw51tHYsWRs6UO8u1wiml5z34noDnEvp55CXevx
 Q8QXQJA21btTogYNjSntyggw7jbR4UoX72R5WjmA9ahzv2H8K9xcEYtYaUJCVdjFqPSeXDj4W84
 4W2Qy7JhnT7hzCHkfsHEI8KwS61IbiQS0I5TMgsnWbSPcwgFYpHrgVJcqn6TgoVJppjZ9NYceqR
 Vt+StK4qKNENguBAn8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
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
