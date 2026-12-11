Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999451;
	b=Fxj62n2oiZ1OjxNqv3ayDRxhuBUZCoRUYC+6NB4UD8XnngZl+XDXDZclm2LOs7U+Ky5m
	 FRtNlPe1G0PUbes6UMENXmu0434G0r2iqbF13cVvJpH+MSt4xlEbCWXKtDRJ3AzLkLHTK
	 QWFE60j5o36q0fz32HRJyXK4x9ap6feBRLEEwuM9OxtF0eY9HO7GKXeTNEuiRxraGfjy2
	 lueGDG78z1rxJ278bGKBNuUi7phzZRFWQiSzqhxGZ/DevbHO/c7bZv9gksmxuEcAxOtO7
	 tbqwmPFoZANDvUEv+taDVapctNVccRqn6qs9Gsll/2ruMNa7owMm2y+RW0sTiMbLC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=U4YhQrUT0Kdw4j3pXPqDMLmiTEmoGgcEvlAsEVggN7QTDK0o1YURv5FAtNzSb+2evY4p
	 RSrsvZV9oy8VClbIa5Fg/4JrNJfy8j65kMrzEGfy+ZDC3PR2CrHMukxGC3HJla7ZQMYpj
	 cWReNvkq+Q2aHBYFBh3p0yhuq4IRGlXsHoz4znAQXNd5fgK39lwVMMyzYC9rf3CmmwZ8p
	 JB5fwxNOzh3a6jybqsuXlzrhwEPDhz11AUHY0L4RkWMpo/AIw9axyoJ23Gs6lyDP+dlC3
	 XKosxbeCkc+ofvUygAlffIjtN90QcgyA5Op3Wwv1xiKYUDzigQCvcsc6o2XVkhtEWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA50606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA50606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBTl074129
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=SOVqjpxyc01Le+vSO0iFGCDTqaS
	005RlOJT8O+zFHwZ0qZWjP4rq3as4xpAJ/SrquJMmITTP6I3iVgwR+IhKHxOfciD
	x0b8DhyRRCIoZFGfuucwrGnFbSdgYxaF1zIes4Vk7QfbpuiyDMa4SUQfGNChi8xF
	eDIgYvZGgvBtlVNKAFFxDTD5L1uvHnWGi5sNTekWkVIGCI3Y4fPXMD844Q36fc74
	Ut5YxVN7Z64hO7KC8+2e4hjiRnCpRYv7GpFhXKy1IWNV7PiZpMMbWwize1+0LkXw
	cBemDiY8gUf7DSscHq7lYprN0IV20n7nCN/mX8qQQQoz16pGgoxCYcyrxsw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91ntr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so604310a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999449; x=1797604249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=PD09iWL4h2rlqGa5m3IfSMuy8nai9fAFO+zNONwGtuWrdrq5ehgF00vcqqjewbUZoF
         UK8uV7V3FQM3U5P0sy/NILePDphpeyQYHF6BFQhmhx2VJa9AhxX1cUwZdvnC7FgR16Vr
         ZA+IUT3fGhz/1m3AHbFDc6AYHGrQM/mMj+2fASJhqFm28AaU1LAfUAHHdC4yKoRo9N53
         z3YeRZdm/O9WG4vbECHBcpkC+1fL3WxSJYHR+jNNDcwNS1BBVWDNDHJQ8gqNWWCyMmSa
         8ZJKZ+sb2ZClaPFG7ojDvpKnI2J9Fp9wON90uFhE6Qxsw3LwgeOevz8iN1LcFHwnqBRJ
         rh2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999449; x=1797604249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=CdLMmS8oMv/n2RrOvu6u4F+H02K5ujB9d/g2Q6AzFMubUGd4VAHhVxrOxFkoVtHClL
         o1z10YnUrE6cPnzBa/7ViqGOETUJR88t+i5sGdYC25CFAn+RpuTnRaYMUN4e5K1z/7/Y
         0Wshml008Je6WpnwNyYGbYqqZUHLs+gLyp5bK8dVuaSYZ83mtLhK+c8Q5t0I/DpflLwz
         TruJ9sO6hR5puFSApLisiK0+P6gJ6CqpO7LPAhGjVk1+ek5g2pjBpqdNFthcWq+15wew
         3pRqauTqg33L7kzlGC1PxobF8TkCupYKCDYeiAPOORRA9ReR70WQl17KoetTh3nJlmiE
         +PPA==
X-Forwarded-Encrypted: i=1; AL+hErGSYayMrdPnresNQ71yiPPEiM9b5DdRFR33zov7zgrK7u0NKYCBMay/8m4oEzsyErOJqzoZHrbxacc28Gs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BMkH0tCRxYqEtuIT82Zbs9kb00sR7wmyKiBpw3PQKU726f2bu
	xWgKazZmgCjVT1beVWcdvYQ+7t/kuhH+7GMQyg/4taXysLFINdOoK6f8ib7xmuW+Rn38ct4GE0p
	QFcoAkXlmtuBHvXLY8c3VMkdxpWQHJQ2Sdv6H0rwgTT9xXVldm/O/r13lu5mRelohfMo=
X-Gm-Gg: AZFdTZfl5XJBMjB4y04fNWOaosSYS3IHpx6cjgIIcNpZanIVHa1LeFzF7bRE4pNBWY7
	kClhXSI3zsWAWPJYejn8JbfGR/Tuy2TCdcnlRGAaToR+UR+lRtrFpmvh+YxuuA0ELv/308gG+a7
	WQy2Hhj6akYrTD9BNhmAUd/PFqkVUhth/JKlAOLvWFa2QTi74ZxJP0g3a07qtXqAJb0ypeEJ+nk
	o6TWeLrtYzHCfF5BB5wwECIbMGA318oflR/fpyeXP6llodrpdE3BUNPUKz6RJQvunrxcpaeAh+I
	Nuz6pHZ7izY+Bdr21/HXytmIMyBB5FaqiatcPLb0Ifg4aLdjAD3nq+XQPqKFaJe0YHlFrN1cLfe
	UoVyeXAAc//HrJVYSBUdxP6WZsjuA0lfC+oGRLf0VJfwZKkArc3i0ttwllklV5rz1vKh++l9Pbv
	TWdhJPaZ6wpma6EtSPoX901Z5yWX4r2VeeJGUjiXkcq6uQdI+1ABVn0eUb
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093371637.14.1796999449027;
        Fri, 11 Dec 2026 06:30:49 -0800 (PST)
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093333637.14.1796999448534;
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1999f5c65sm1371204a12.2.2026.12.11.06.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca IPCC compatible
Date: Fri, 11 Dec 2026 20:00:43 +0530
Message-ID: <20261211143043.1243144-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
References: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX76/zx/L4+N88
 0ecgxplPHiNziLxsX+o1/0LOJhPoaSRNVazNGx4rUumgH5CMUVm/U3Kr01drKpsc3U2XnaJrEPr
 VlHlyE62/dR5+Bu/oGj7B4ufdQphuSQ=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c091a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: B3lX0tfnSm0SiuoGD3uo9fHeBRtjVH2g
X-Proofpoint-ORIG-GUID: B3lX0tfnSm0SiuoGD3uo9fHeBRtjVH2g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXygYD2/kc428V
 4SzGJTIl25Ne0Gyl7w3hvFpnjMmS7VBx4S85bpNh6Ia07sOCCfCrlq+pZb47gtZl7WrNmMtQ+A2
 2GTEV+qZw+bc4t2Ke6qWn8LUTnefY+uxYV9v6ZWMCv5tqvLVyr1sx4KQUjL7ZyL5mcjk1FeDqlV
 SiX9jvnuYgekjC3nDE+N6hHWaTS1JLsGg8hReF/TCo2Bwg+ZLGLLw16CYj3l4MBKE298a/RBKRX
 tEEAIuptLVcNCqCMAXiCH7ojaM6XDfHL89Wk4wBJ4pisAJZbvIl5TyyqVub3L87A9h6oD+y9KZf
 gtA0nG5QvAQIJP/H6rVB1yrS/+iEINi+/BD0BV++tHza34bLaFBFUYTC47Je25h6fyjAbBt1LRQ
 aeN62fqyiF4PK8Ucz/o0RgRaTPUHqZloU7arOEFX0jFvdsXriFqqPsfqUecQ2Iy/GgJtsUYxSpd
 sVaXQtAiJwD4bI8uFmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
