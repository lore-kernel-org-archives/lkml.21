Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029198;
	b=JBzcuUtRpNW8bXD42UkSPXzyZTmeOjkSzj2YxPiHG5kPNj/n+FEvSSNIME97VGCEi5cs
	 xYvUwCQAeXY/1/P+DuOep5kyagwZXe1/vKjiH+MkIXWHRAgLFThK+yqJln8QPIohp5G9/
	 0JdSDu/OaXTdQvMUV95Zn7vVA53X3mE+m5+8x2wI+pFRGh83gZ1xKLsjcNyJF6/j9sRFN
	 fcdzmeLIT5LNHjkECGY4NXcatPZ0/n2j+FkWJBv4MO+cnYyBch470IULCVVWfRSCStc37
	 yh06DsDFV1+tATtR1ODGV/PCGMuGH8O6Ez/2/WAAlv09SMdTWf8xPxzSCFgsPLyKYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
	b=vJbZ9+LNhobEfa5j8myQZKotXQ/5m8nZhWEXLD6DSBKbZhmF8n8bwGbCiMGk2gUZ/y0p
	 It+sC709VzUhv/hkIdHCf+K7PIB5Cr6C5NoDcOmqdOiVWgt4lX2FK1cC5TsIWJPEryEVL
	 CcY0mnQj8EOEd6aVML+bee8WBhhoHDC1GYAjCOgnyTkaGkGUxuGgeEllBIs+gS9ERud9U
	 7QAgOL89wLqxoQN961A4o75pfrNuYZNN0FziXSQCypl4qu9s22Vc0r7goQyeYow2uUDBm
	 EeishrgGVCJ7zMkuc/IpoUyacelczTmqOltpAZnoef+JxfxaSXmgGF12vbtuWk7wYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788C6606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ENtwppQ+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGUbrRhf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HMxm3367656
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=; b=ENtwppQ+w8KbSaVk
	qpbo3umMrI+w/BKmBPCrwRlSgJemg3Y2wye4+P7YdvjwFl0W2VNOJSSMuZro+BrA
	Qx79E0Sfpq8VI/Qkf5M2GuXJWOT8mBaBy/hYES9ESjDkCgW92W7m1N0BKmX7Sib0
	1bx0NTF3erLQjkVsB8CB0hLHx0JGICbj8k/6FHbE5SRdH2M2sJBMb99NjPCi0/Mp
	5oFOJV1B5cWAVrHaVedhD6zZyO3IrHKktzsVNoZBQ5m1FF5esZ5Slwz6fFC/BUwK
	lkxd/qmnb0zuQ84wrZmponNLZyA0gwBoa7gEXCfW5BOMCkcH0dJom0Iq7bqyMqgG
	+mFhRA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhys3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:59:56 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-14373747468so9810799c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029195; x=1796633995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=bGUbrRhfAyI7pE2Jbkz8Qh9nZka5Ek5bsVtpny4pQrxaQsXeLgqAlCTNntJZICiii6
         ThEU/PTaDDyP6CAQvA4Qvk3ArZkRSNCjIC4zm75easHDkn2m1YsqksYn5zA7vZU92IvH
         vWqH/MHE6JhmRDC1A9egVEAPlyvz/2xiVZ6CBturh2VDIwUnMdPFUH01Mr1/Tmah37nO
         n560G0kgypa3xGQW2v1T0nHjXan6jLPHUGYR0s8Xynq0L60YgyPuj2jbrBoX6sRxxQUw
         0lbFU/PmN5iJxkTbOdSEluw617fvzhgt1FW2ViDHBvxNAKRBSWq1iLU5onQS0AooKhSy
         IItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029195; x=1796633995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzbBLJTF2/FrHqpnMdLYz5gg7G5cSs9VBWRugFskQ3I=;
        b=ObJzivgm/4IUh8pyLdQOGNTXqbGPVxw4M19y0XQHm4zcjnGwXaFD8MaOyN5WRsQjwv
         i2Y1Yz7jCIaetLlF41qdII6OyubZwqpN0sLLohcPwEOdhBqbFFgSocrngLv9SQEc1ODN
         z3hltt85mA8PqsJAUbYEBtSq70/I8Z+rnxAz0Y6ipSsYJMY9Xx+ljatQ87uw+W6vZoT5
         tVpp827mP7hFQ1l+MmAs2N7xbwExSwkoIr2yFKTiVpt5j71UQII90EebGJTctDSEBlRs
         cVMHcvSZkKMnRPsz2csYmGIKtETFh0aLDLvDxhS2Q+etcQ4AupZJPfM+IpfAiNGzqlOo
         nJnw==
X-Forwarded-Encrypted: i=1; AL+hErH0Nqslxb3KOXiG1q/CXf+PDd8o21UH9ma6kJUnJbYQYbJhPdPFwLr2UNX12dPUVqgfAe8DfkM9X6/ZyMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FTCS/09hMDh4aQywA/guRDEzQ+7A0c/qKVjuEIpTf4uG6OnCf
	poFaLUqGXNfJzwwaroRhtOcr3AcTL+1xosYdS+lanF2wTUhyc0kec+dujp2bPsWEy8ce5PDJxnz
	h+JCYbjjkowpVjZU2X+DdWv4GIy4UxoPOD2qOeauIYM5pK1M0ikxYzqv4K/QGiRSg2EkHZ1/7Sp
	I=
X-Gm-Gg: AZFdTZd+XjsPX54Aur9v+jeAMTG5hb6tVF5vLraSc100cjch9Iv30SIiKIrcfROLUIb
	fXiwLZHyDclJX52h3F84LWkHq+F2x93Eiv+b1SP9yXaA9YcPBbMu/erSTu690Vl2A2ZWS6VIKMe
	y6jC4acoCb2zUHrt91agsqIqnReg/bZb+HgoW5sFrDgzdjBFrWCy0dQvXk6GQ6JldYVJBkeFQts
	IK+nN/xTy6rGMoaEhGaPQB8CQn1TqCftG/gEEP0GRiPP5+ngTqLgd35/+0p9VrlLLL2im9sqXt1
	OLIMe9F1G/ghOH42uOUJsXvd3mRbS4BK9VzECYV3AySevy1DuiA3cUUU75CA2HdVx0FuPA80zeu
	/aIK3L7BkM56gGT/XYBjFpUqrSdAv8y/jJZ29s8qv19+HHA1LZ//GUFWoZH6Q10riTdmms76YcZ
	wh5Eo=
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611141c88.40.1796029195362;
        Mon, 30 Nov 2026 00:59:55 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr31611108c88.40.1796029194890;
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm71084366c88.4.2026.11.30.00.59.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:59:54 -0800 (PST)
Message-ID: <25559f87-6523-418d-8eae-a268f9f59dfe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:29:46 +0530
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
Subject: Re: [PATCH v4 2/2] arm64: dts: qcom: shikra: Add CPU idle states
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-2-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXyZy1Repx5G4N
 374Z8jkGXw78CI8FYxKEIfCKZF/mdSzkIl/m+vBdVhEDlY8E89R2D/cpqtTjbInBZ3bSkh51+EV
 /zy6qjAr2shYX+BK9IMXakr4M/gTEAh4Q/Y+Ogyy60rtJ4FPDARvmfP2PXVYoCIVxx31epwRFR9
 suGYHv5UJpOvPog+t0CL4xlfkbDCTjHwJcB/BJqR6q5zMimk9lbik3aPv9tRtLlmpN15ZHeWF8k
 MfilfEStAKf5GsH52q20X/4htVr8Xdi5d39hQm6Tbx/+DqfjV1/f/LuIkKeysY95cbtlf/MAIWp
 DHmX9U3utux4vYIc7HYVTuuk6RQNcy3c2K01ZK1zB9aDxjH8IrByrJxtXq+WC4czZt2esmCwp75
 LVtOPSUcICQOjv/5aUvKkwBmvFG4j/mbPKlXbYjatus+TMi8qApvQStL0RYhXThb0DIrT+pzTAq
 EL88BNWUp2LU/o8WNdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX0S1JVODOMx8l
 lytgXRp424Qvx9tiKYBI648U55MQVDl6SA0YqVhy0qdfNb4jIqirSoIvyyG6uI8hNPqerIgFmnw
 GL93+NGZmI6MnQP/DnwJ2M6kxQPB7gI=
X-Proofpoint-ORIG-GUID: 0olOzzQM3nBVZqnOgBJ5I4AuTx8c18NW
X-Proofpoint-GUID: 0olOzzQM3nBVZqnOgBJ5I4AuTx8c18NW
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d3b0c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Xy0OMOTbuvyND8trdNEA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035



On 18-11-2026 11:36, Sneh Mankad wrote:
> Add idle states for the CPUs as well as the whole cluster. This enables
> deeper-than-WFI cpuidle.
>
> Remove #power-domain-cells from MPM device so that the driver follows the
> cpu_pm notifications path to handle RPM notification. This avoids other
> probe dependencies that arise due to MPM being a power domain provider.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik
