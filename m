Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359762;
	b=cDD4gKVH7dS/zpU1zyeDaUwWGq+QsRE0h71h6WA3qApqwJbjZ8wGnDNwXSZjRPufgpon
	 yVocHJHHb5UUBl90W487ttPFln1/aurOaRcU0Ah6VjopSP9l0b4HoMU+9x9YiLeYCMba3
	 xbW6q/cabRyovo0gX16sR9SYTEDR+c6jk5oeiYZrfQgR5NcYxA5UDx0dMIOeQQri8fRqW
	 cSQn3i04fQbtpSbH/Lkljut4HcZnu+uP3bNlBAh6FQakoqN1w2YIn9WYnzEc7VpJ9Pk8z
	 M3RMiypoTuBjxBAWNs2ojnPnjvZ26pslt67wSuK6c8AkNV0kjNRyGSWOqSkiggrpAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
	b=KserT0IF+17scC5K0ew0kKu1m2ALwi+ao8Sm2R2yjqVKdiyvfIlqQr43JP3d4jSSQQQc
	 gPX0F+mAYUnOf0u+kJPu/B1uTLmicbTAtajtDNzkgfKNQ4YzEPMeIrA+QXGtOVGhX8oYn
	 u4bDNl/6XE4TMDOn3yOgGHroOuekcKRdmNVySFTY3hA6rChRPSs2Lr7bQYgoIFQuICypD
	 QuHcE/5bSZhkvRSp7AG+zN5n3Tp/8+/yAbLZooF8nnfRu7RvwfCngyGmJpY8T2D2YO/09
	 8i2KynJa9/8cSQU3lz5JaDuDujedkYqxcSckC2l7IxlacPrnk+8jXO1Uls2ys5fzBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F92606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F92606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QktTJfuF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YkRQFji9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqv33144590
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=; b=QktTJfuFkE0AHW9S
	xpwJk0bKVQriI+3SsX/wZNvZUn24RhdqtRWQ6Uwo3y78ukXkeXjkfeNGDXQP/s6P
	/nu5ZMMKRAEl6M6onvzvNiI+gYCYHywixf8RN/+n1PNZGTyvqf73XiDhRVupuW7p
	kXP6/1tHUUq7NGB+1nYIs1/2tZsg4rAM3i+rjYD9/vr5m9qnd4ESB3WWFT/1wkvI
	atgOTkFl/e/BRw92t/0XK1EqaLjvA/n38dPSRi8DVL8jSFHe+EbeeS5thBbDj38D
	wODcf41gRrkOiSJBs3n4+Snvn/ZVUMgoPVKMYqvpBIYrK2YHLc+vD5BkyznU0587
	omO4NA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma33hw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:35:59 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso235579241.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359759; x=1797964559; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=YkRQFji9iKTtOA09AbWwWoz4HyWfLOGdMXdqTdDAaEbNKYvrjWCFNuVzCpUKd3AdQb
         n1FhH0SS8vo8J+zXDPjcq1V4UVp2luxnIvrsuNzJyugWALeXrT2Gu/bShVBs/UaZVzcv
         znvcT9kL0kE/hTMjHhdZfHgKHiKazVSrc4oXNkr/97rNk6J7OZ0NYmwNPkQUVw7XWgiC
         FhhQO96aqXEIDlH+iquQEjXXy9Dro+Sc712dDSFy9LpuRcpYHk8grQcnwUjboZv8J2In
         fHN4T/vbJpm8lFrbTSrKARBqzsKyoB+JWCr1oXki1QLr8OqVjxGQqqEBOst3I8oNQatX
         AyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359759; x=1797964559;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MYz/SbZwzlPQrsPnckLXYZzXEXeY1x6xtQNhZ5KAWLk=;
        b=CwNp6eJKnje31kTnIq3qJfu3S14EB2mgzrjlGHha2YlkEj+z6PQCyRR5Ow+gxlhR6a
         fR2nDTmrZfWbHUaATEMo3qfiGN/0r3tFRXNCVSEsnoowpB1khQF522QvqMbLJS0PFlqy
         NnmGA6xWOzWT8fWefHdjdRi5Uh5n1v0LoGYLyEwzySWv3eATkCMoZ7Rtksvu9qWsixP5
         Zlbdu+Y/kbWdw9MgY3RxigBrjPOvT0pecVb5SjKzVfU8ntlG9rFG7nyPnNfrOoCd/Q+m
         kh3RMYKg1xMifrIpa0j7LHZdY1/s2Sw8vlW94+mz2fdzRLY0rPWbEz3AlJV83Xv/9VbS
         DMeA==
X-Forwarded-Encrypted: i=1; AL+hErHT9Si7OK+QvpOHrTpeviGgrjejM3OfVfyflsAjBA840OivlsDJAXLHoOWa9d4TqvFVngQAjzjsu82YEVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxwrYh3GJE3CHowA9I/5YwK0NtgU9Bci36n8/zx8MaF8Xixp1/
	/6DDI/UpLcx+vXy4lECSev/CSMo1mGYnPPOVe+Q1bV5XmZAmgblrOrLD0XclbIyjTh3AT8hJJAr
	O/3PIlFGFdVBugiNKt/Ux0bsMXRFaq+Xt7aPk4mWi82PdvNVi2bacYk2gRD4ePNNvmaw=
X-Gm-Gg: AZFdTZdqjYWnoTGOl0z3+tP+2Nzop94Pz2Y6tREoz6L4hJYZ2FzAfJpXvr1JF+lBa5U
	qqVes7nZ7wS1aypWtGskWkrn053iyRp4XVodAsnrE+CbagnPC5lI0jDk5Ph0WFQpcrWF19QslMv
	YgpCRVFjjHC+Eeg2C5xp6prw0nCs7MyYjVNcR61bIZbat483XIFFFlnd6Yz4ZRZNcAUIKCz1GR7
	mXX7s/pRHOXF30KAd6WF0oDURr6iyp5SCOezZgxptJlMw0GHlEhKZ+/c1rW/0PgxyyauyZ2mMPb
	OQnQ6ImmD3rpXwaqkkAiWu8qu3VvbbYc4KcQM8r6wJgdRwlnNvYDjl0ooOnSKJsRI07WcuxmJBu
	uZL5hjR+63/Wa1EkOe5JoLu7B204b8ADx/z1t3Av+WIJ/djvL+QgR21GsNTcsyy4MWStQit6VcQ
	==
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307133137.19.1797359758698;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
X-Received: by 2002:a05:6102:4bc8:b0:7cc:118e:7bfe with SMTP id ada2fe7eead31-7dbd021cd8emr307109137.19.1797359758005;
        Tue, 15 Dec 2026 10:35:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b994ad4sm173975f8f.12.2026.12.15.10.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:35:57 -0800 (PST)
Date: Tue, 15 Dec 2026 20:35:55 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
Subject: Re: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
Message-ID: <5e6dgs4tdhd5d2f6aaoletawdknwqadxpmvrwsrs23aw5osuuf@eol3j3kew6ky>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX+CxeMcn4qSLg
 v+XOkMhKgOcNamVRt4te8aCeFKSSb330Z9Qo6lDicVr1QtroWDdy956tYl448f+RyLB/3cJi3I4
 pF/ntuySLZThfAyCTslKw1B4gwXQ9bU=
X-Proofpoint-GUID: _vhU7sRzNu_9VQrWIr4eW7-wv5XDjme3
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b21888f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX+6h+vkkFX2by
 3exo+GZDzh0cvJ6vz1kxLGZkmsnJsBOznhWE4kfz3T7g4FB5Yctk0/ous/rZihzEVuHAdSf/uty
 1K/3ctDqahbP/VSqiunMPkxX7ESxXJaBND1bMKE417CMDYrAdrrCjrvdfkqQ9DtFjLROmeDGmSD
 L4Rvt1sI4V6b97zXa2RfZM1988h7Lui8JONrtPpTlfPm5VUW9hi+sbYJuGGTnwkkQGOF6OyeA8e
 +iIsvBIyf6M7msRJPeCkT5fcoaZhvnCku+X6O/v/9sUYmVdmsNzBGbHaW/zVqyPKIAZvaElosmK
 9TjF6Qg/sWQ3VW6swtelGAoJyOrHopTGVKOA95NxaCwq7kE2nz24DF54zNQHZUk6V9/SIVlO396
 SAuqL/i5LRtDXr8hMyLHwFynjxbakC0mzhYbvPk6bQLsCinh8rbz8UfEa/bxyiZBt6Gx5hX30Kq
 a2vged27PpPQsu3nIMA==
X-Proofpoint-ORIG-GUID: _vhU7sRzNu_9VQrWIr4eW7-wv5XDjme3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150073

On 26-12-15 19:00:41, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
