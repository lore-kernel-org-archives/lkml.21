Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795716;
	b=jnjRz+i943K4LU1yclMi5u//sONGlMLZgACJ4hGU8j5X8uD4+auPEosQo2lOWi0IRJ9O
	 Ct45W+m++C2QY/2zmQ7lOLomaoTd0TrvY1rmC18cDuFtXxB0k5xH6f6MXmb+27PPX9uFm
	 FP2Lw1jdXgx92arw9V6jDqNH+WQ8fi/ePGUY4vqgco+i0SqU2mk2ql5jmcbUBOPJDiukw
	 rb8x9GuqMqyqi1C29cFyEsVocIdiemnRnyyGy2x1Qsa6nkqNbBBMben3anLVyk6E73LQR
	 TqohE0q9MxTctzxzPuMWuOAn4+IyRdRVbPffTL860XCbgW/VMq45yCp9buccu3RZYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
	b=EEVKnD2S7A/hOqxJDJyzLxqCWhwJRcMcOSfkzaSSpvg2/kD2gvE+7j8NVLYXRIGsydJo
	 kajUH2vDjBb7/Mn/KgWKGz0EAeNyiwDKaNojF0Qcq+mwyx3TdclW3wY5qORMIUr0+f36M
	 /vz0TmGX7Gz5Fr9zMMbLkbiPJsiBmiVHw8cFMfyEajJSU+H6drC07GHZXygFZxV3xqXm7
	 /RzFt8ba8tPbxYjByUyFqkx3Z63ab3/GjeL+ZjYJBEn4utx1j+LEZSE1I1e7RH9LptIXl
	 utYbHzlHgLIUcOrKlCaGmyfOMdfLejJ6FRXWR9ykX+VAl7IepKLi9GyHwGiqn1yCr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/PZeC9y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJo6kmsO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08EF606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/PZeC9y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJo6kmsO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94IAbx3324650
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 05:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=; b=M/PZeC9y0IfB8Gg8
	Mv8fzO5gp88Veqce5WeCj9Kx3wYf7QfqBXe11ABwtyvdfiXQI0CqtQ1UF/1UOfnV
	QIiWIQoGBvltolv3V0HJD6OI2F9kLzqib2uumae3xJqcksG3a2/IeSsi1c7j1liD
	5xe3zKb4XkLxpdQRcMxbETMgecCpersUE9z112x3sXSZG2WKwagI8F2rZdyPdwXj
	YL7RnabPihKhtKs/uEc2AO/9DKvUtXFo9lgUNY3ipqIzdhfU18sFfidz8UmAdEob
	D2f0tPWwilKFvaUXboqfVt6pESkKbQzRA6frjruIufHuJF0NRdci4Np4crnTWU/N
	Z1jXKQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh1w3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:55:14 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so594961a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795713; x=1797400513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
        b=ZJo6kmsOeAls9tIEBojJO/eibvA1acdaTqTrohI8kL7K5azRISjLMvgTOFLJJuLLua
         6b0ztr4QctK1DfRmMpHAk88/5bubDqhMIW/ZTilH9UOr34RcPUlTCxMG5wsduFvQ6OkW
         uaEgcU5vaNWJYJIphwIGc+8q1U0YPbqvcBN/PL1C3+hJ39VaXsS6rRVl9D82hrgYn7kZ
         nORrZVYYkSC34ZOrG6a0W+P4YM1LQ2JH2Vdqcjl77xXEZPJCR9wM9Us7UH9XDSztHNRc
         OLkJ5ndtwKJvi8DQw0lSGwmcppoN141d/iRzW6sz/sS0ij0P2ndc9/5c2guZeAZSJ/+7
         iZgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795713; x=1797400513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pluYuPpPbUK3A7/9MLXlokK3BDl8kUU5yPRhd0W5VvM=;
        b=ut7LLBCFyo3iYGZnLb0NkD4zHDpOA72/S2ShrmEhvdJE7XT6iBNq7ReV0teOtyS3UI
         15JKqW+doMYavnod4fdX2ctwIWOOPPFxkemAK5urTe0O0AZKGZBw9oLFOBqGmClq0bJL
         WB0o5I7RNCfLsMn9LgOvgYLGwOXjGRJPo1Ue5ZSF+dHbX3bXkuFsdo8dR3iglyXtAcJS
         UQUYotTErujr3KL8VLkCzEvC/dMw+q35p5xYCtqCkLEmnRQ0FWhzomx1UeJN1gaUUvWE
         7nWSeJUGw502E+WqICiCChJHhjcgQ3TZVzTz7RVo8Vo8UCIsMK8k57Hy7Cp4S4pM2fHD
         TJrQ==
X-Forwarded-Encrypted: i=1; AL+hErGiIK4a4+8na0fLnv0ZfowGVbjR4mb3lUM8CvhA7TuUpRZuYb6Wi2FmSJrRlLSbOlVm7bEPRSvwImpeA1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBxHIjUm17zE2Tju/2i1VRtL2D0PLKqsYnY61wkH4IHrwYA8dw
	nj3FmWgnCsSGWMGe2KiC2WziWkXSjjJAzcYIEm5HDG+T0HNdM087i8u7K5CHcxitNiGjZSdENpW
	ObrqJg+vGntHKTmDzwzrglaK1wI3KoSmfkOGgdLdLwsqeQVSKT3lTxM910naKelMB19E=
X-Gm-Gg: AZFdTZcOHp/Z0BaXXGV+nQZjikzSCUXLziOu/CANq35JH3BBkqmhMv3GcpAAvE1PGVP
	3Av6wm8QJObL1AXfsJ+PzXGUI5rHElQfoNdDxCrNPG2Z4tmpLRcq/Rs4Qhaa17XNubirZnix+X2
	J+d07XSdsY+nMrivAvCBcL5qd/YXEn0EpVqhOf0SmNgrdK8Wa3ydu1vnljPk1ovC/rcfCGG75Ks
	ZhIkT13ha+UW6iRy266litthATTiXd9R6k3E0/8rgxU7O/1V8UtEg/iusZGWcJigVYoe4Eftu62
	T0Ng6PO16z+s/SBDPFkMyQGb9YdGBh465UTrSUmbMRIAxVATuE0Dl443CHm+AVkM98ils2R5xMU
	HvKyekqAIVyBtUHNBEdbCVYDA1ViWyKVxWeWGJn7F7GmyOjZlEyJPqRnSK/N2/WHif5fmmbOHKK
	JD429o8EMkK5brFLOmH8rNCGmTD6ETYLxySttLL83vGDzXCwu+pJH4RbFCFh62YmIps1cg48yjy
	1U=
X-Received: by 2002:a17:90b:3944:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b86f536014mr2138873a91.49.1796795713258;
        Tue, 08 Dec 2026 21:55:13 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b86f536014mr2138860a91.49.1796795712795;
        Tue, 08 Dec 2026 21:55:12 -0800 (PST)
Received: from [10.149.108.218] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm805974a91.3.2026.12.08.21.55.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:55:12 -0800 (PST)
Message-ID: <9fe943ae-40da-47c9-bb5a-65ccadebc241@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:08 +0530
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
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface Laptop
 8th Edition compatible
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        platform-driver-x86@vger.kernel.org,
        LKML <linux-kernel@vger.kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
 <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
 <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX5VKSNGbS1W1e
 VifdiRuOGoqoA1FCRmPWj6r0CQwJPbt7gOv/21u8iohhkOCo85sd6zEPUd+PGGqnBAIy0IQl79U
 Zcu43s0PDRO5RkZMTcB5a43LzBFtFHatZfH3PUayXXQ+ZApENWf6pEd3q2XA3bOrX+oPGeHpc/i
 vA6r5YIMVAg/Wk1y369NHT73oogSoLxm9yP5aCA42Tc54OXVK0YAbtupbt0nfFJPUXzv11FatPD
 woBDp7Oj6khjN7LEjH5T3pKThOY5Ieqiee/N/QGYGXNkfstECISxLfFBqw4ebLUCbH7pMqJZgcv
 ZnPQFfbmJBRIH732uCUY/cgvg12BX54TSzS2UthdVkub6PuuWC2ODHop0kFx0zapKvHdqG2SZxQ
 qGZJF75OROHRCVP4PPWUxJiDlEw7VBfYGCxbHHTQ4iimwWlTqbH+Gjno930XFb/nmdW2UkeJweQ
 QHHzp2wm7eGwYmgQ7nA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX8UmSNO+HUube
 0DoisxWCpsjEjTNK5AP5SdpLBhVsFZn65Dx7Be9uhdAIOiZjBLQ7Hdu1Ih38r+qtwa04i0BSQVy
 RWo8D2Zc1EGHGRbgaGEMakR0SdTkRNs=
X-Proofpoint-GUID: hBRy6otKmWn5sponsD_QDUG8tC_jLwiJ
X-Proofpoint-ORIG-GUID: hBRy6otKmWn5sponsD_QDUG8tC_jLwiJ
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18ed42 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=02_O6ZE6Zc55mnGxJlsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020



On 12/4/2026 11:18 PM, Ilpo Järvinen wrote:
> On Mon, 30 Nov 2026, Gopikrishna Garmidi wrote:
> 
>>
[...]
> 
> I've not forgotten this, just haven't acted yet as nobody has acked this.
> 
> So this is now the right form?
> 
> I'm sorry about the mess with the initial version. I think I only
> quickly looked that the 4 patches that looked so trivial I didn't expect
> any problem with them and missed the replies (and Konrad's warning mail
> too went unnoticed). It might be useful to mark a patch RFC if you know
> when sending it might not be fine as is (but admittedly, I should have
> paid more attention to thread so this is not meant to assign blame on
> you).
> 

Hi Ilpo,

No worries, thanks for looking.

Yes, this is the right form. e93536b1fcf7 is already in your tree with
the old compatible, so this is a plain fix on top. It only changes the
string to microsoft,surface-laptop-8-13p8, which is the name the board
ended up with during the DT review.

Konrad has given his Reviewed-by. Let me know if you want me to
resend with it added.

Also, sorry, I forgot to mark the first version as RFC. I'll do that
next time when I'm not sure a patch is ready.

Thanks,
Gopikrishna
