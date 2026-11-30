Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040733;
	b=y91E79Q1DKU8vLeoWebD3lIlT7g9rm5skCXjGdK17ACKu5pe3nmHPjLLI02QWpHbxlvS
	 30GP2zttRbh8JSqwDll1LA8Y+SZm8Zl1n+0P1crMhY2sHuTjMJA6CWwkPa7CCxZ2hseNj
	 ATT6Z8QpswbGBDOuluH08l+P2/ywJUrYzwb8XSw/v8PfM6Z1iTTJ9cP2/H016frvrAOFV
	 kYzXLBlTCnV58k4nJglzMWwVz4DkSlC3PIfAPMds2H0eWbL9k4K0p1p1ZrvF9B7X2b+0S
	 +DSBwWvEl7fc+tio2AIQ/+oOdbdKowp2qhuoI/CToOMmSWS33pz8s67zE82N6o0HFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
	b=pCLYO2G7qdAE3XmXJCYfdCQqFwmVxBl7h8Vs+RXLT8RokukLpH4+/5zwObQ+7v6gIW5X
	 b9sUUfoXZySBR7DBbwGbGbQBCNJ5+s5xZoovNRFGIy9+zmbU2xh/vz6ZMm0tx8mKPwoqp
	 zrGbO4HH0WONh+Ndji2Dki6PlQ3eV6r3/0PFamolzqHZeAz5SaWKG1AgevOotvb2+7Rul
	 Qc20bZtXuIwCFiGMswuoX0BclXHNAcHgjCIiCZlyQI1lWeNdEIcOJC3xUFn5o/z1GQ2os
	 AQE1nYUjJms/FIykpNfutEVJ/uLh4b3ZAnQhFnjSIJY7Ee2r3zOBNF7X1tNoiITg5sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859B7606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=grQ+ehkq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhQ54r8W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0cS2004036
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=; b=grQ+ehkqELR62Ef0
	C/asA4oUKI5RTjXFZWyNCefQ5SEoMW0SQ6TNZ+yCtAHbRpK+3anfv1sKsz3eIjO3
	Bi4upynR4CKT3Zav6X6VFizSjUCjyVo4SOgluY489V+eS6QGqq8EW7xje85uNVtp
	VYtUwpNpEeQtqDqqKrPY2jecgqynbAB4Ue4gJnrgOeHLDSsmfPBOgjYWF7Uwqyfc
	T37ifjGKhGYq47oL0OFP90sM5ND77P3X8PoITpUexNAJfXhmaOI+dhpUsAuGipvk
	n7BbpRiOL2WcLfEl70NPDJN2yofLm17d4UwQoLwxX1fh7+kiPTy9KBNVxMuj8AaY
	/I8bDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h8m0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:12:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso10430751cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040731; x=1796645531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=hhQ54r8WMYcvfW1IsGBULo44a1s87Tvd+1P/UqQWO/38rNYPro9dcyCUoPkbV16AVu
         273eXV4zmJwLmOQAyexQtCMl+CUqhQAehtQtRq0pG6rQEU1IkTEhCPHHPXjWVPtv/YfW
         OJDqd4T/NvY5bcTnQWtomT5JtVNaFI0jdvWhnx2AXZ7TAxDbBo6envChLqmOXeGJ5KQJ
         k3xSjmqoZOCPrQe20nQdRL8DydehiRq1ljR98inpUTGptMgVRHi9VL8jbTKnBHGSLB9U
         sh7H8vBo/pEN17CtLaNQwG9QhUUjkzRUOLHCwouP4M33HmLOWyaKWph/xWbN0M4g7TZB
         lH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040731; x=1796645531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ng4Q3bW9T9H+LLHuxaeq6Avfb5IwC3bqQFmXfWzwPwI=;
        b=jNrRiRMINhfQASlUgucTEjOVSkATILsqTRs6r2WyE7w5eu2QvB4OALyfr3w/Pm6AWr
         MlLO0Fyr03g+60Ri+qUDBk3u2/mgZubbrSPrXHCADBj29qhO0X/khiTvCKYnVQL+l3pD
         TmJ6a/CBYdlcZvICWSxEMAhQdzMBNaETMIoh8M7m/37QUP4IBlAJyp+4UyAwHGn8yYDv
         D6nFUDLrIQ3g1wS/K1zPcq9SnfMl/xLPNuMQR7fiw9cMJvJm65W5K2Kf9XmdswbS7bJb
         MFj2buxJC8N/VbXBQd90+HHS5g1EOWfct0lXR2cBYkerZkVNCEjnhxPCvCRyT4qTaGjS
         Vh3w==
X-Forwarded-Encrypted: i=1; AL+hErFRWOirbYPMR06ueF6tYa6X2GkU0//DZiSZFM3wCgqh28Yugc6W3S/xuWmpWckjtP7gxzfUVQXaCCT3IN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kr+PiEhXsCXSl+mcMWFny8VMlvD08gErBeZio/Tynu7NgrSQ+
	Qw36HAb8oGD3QrD4UEEl63QS1A3+/1ydN9fR8lVYZV2jiAa9bRBvuzgCoxEolhXRQUJjUE47y+z
	7z0uHJHil/DPhET5QUW+7pvd/iiyL620+ItCRghGppR0Kbjg0mfjrE1Q4hHMyEioeISA=
X-Gm-Gg: AZFdTZcRvNZ2RkUZ7xnAcpIlkW5Qw4PDPqLek/hww4a2gRRf2YylhtFI087F48z6XX7
	vHuyGWFH7se4kJpnxuE/ROH82sIS2sBzfCeWBJW5RPKv76/zw+SGHLXnmYENqI3JGawqIaRM21W
	u12AtRiEMUo4aX5l0K1GTIe5zCqC1Y9azHYfcEt1DI74Hnrb/1uilNDvEZW9DZ6ERGiybwwXL2n
	fPGo9Qcoa04aYuBruiQlz2kelzSBF4nOW3MJ1YKLotW2/OpF4NXbn2ZBnsJCPatxkBCoXpZg69N
	VsHMrpZm8I8fibHdpCj4mMIGvDAFbMjAp54jlS+W98mSF3bf+kOTOxirp8ZQQFsVcDRr5zCAMYC
	6Bg8U17BPlHKmBzMwVuqYjGGaMj57xR/oykFLxwD8PomgfQbHu2wfpPIZkZcRVxYNKZ9JMz0=
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342214085a.2.1796040730708;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
X-Received: by 2002:a05:620a:a914:b0:949:afe9:5539 with SMTP id af79cd13be357-949ba8e9975mr6342209585a.2.1796040730300;
        Mon, 30 Nov 2026 04:12:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm232129966b.52.2026.11.30.04.12.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:12:09 -0800 (PST)
Message-ID: <5bcf9cfe-b1cb-4296-9174-591c6a5dd20f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:12:07 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2-industrial-mezzanine:
 Disable ASPM for TC9563 switch
To: Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 79sWeAm-Sg_5eiDH_zwasI1HmjxiJeOS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX0RJsBRTPY7r7
 DvrfK7x4zf+V9uT6MUFHKtzhKr081KFCa07nxLv7pJeyxoDVyyxqPi/cGAAApNRLKP3nqLBOkgT
 EtkoX0aM6NoujsX/rixFOnwV9r9nKLE=
X-Proofpoint-GUID: 79sWeAm-Sg_5eiDH_zwasI1HmjxiJeOS
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d681b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=yjaaOI3RpECaTOoKTYUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5NDRF0DAKhNW
 cvmsEw25N/z61ObxrEY4oGe83zjRZx2JMRqawGVGf8Nx53R2b8R7NCoMIWC93Mi5ABmIQCvfcE5
 +ccyPDEH+010f7XCBqgAK6GVMXLj7CGujXHntDYOhIMMWVZ374PjuUQidvXxm1eCZbI8zkssqbr
 yit0AjSQOV5bfm3e0SnhY4H/mNKmlSb1CBSnIM9pCxx9pXigk0rL1q9shme4/qZGUNnkGwiX0+p
 MWvJm7+Pc0lS2sQX7hcjcw7+bCOH9uZxkweeaAnMXSuTAv6vzg3+KEU+0zOQz2QiTelqQKj1nRA
 N6A6Pstfv0t7acfB5HyOAl6ATa3toXiJBLy61fL6NhZb3EXWCajiixpDv7TYV7XY5uHsqlRx7HS
 yGTTGcSV+0zJZupzuQJvi4gznXsGj0a9plaOmHOnNFZ3MQMycxpxEK1LlkOIyYuHHX3Hq5vllDe
 nol9pS6VJ2eGiq6j7RQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/12/26 8:40 AM, Sushrut Shree Trivedi wrote:
> In QCS6490 RB3gen2 Industrial Mezzanine platform, we have single TC9563
> switch on PCIe0 and two TC9563 switches connected in cascade on PCIe1.
> When ASPM L0s and L1 (excluding L1 sub-states) are enabled on this PCIe
> hierarchy, data traffic may require coordinated recovery across more
> than one link and switch. A failure or delay in one link’s transition
> could therefore make the end-to-end path temporarily unavailable
> resulting in software reporting a link-down or failed return to L0.
> 
> To avoid the same, disable ASPM L0s and L1 for this platform via DT for
> every individual PCIe link.

Okay but this is a topology that we have across a number of boards.
Can we please make that coordinated recovery path robust so that
we don't have to carry hacks for each one?

+Mani, does this smell right?

Konrad
