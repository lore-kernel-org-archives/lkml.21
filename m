Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647695;
	b=RXYllseKr6YxX9XbxrkO3/0/qnK6+mQzu/YsKEqKEYbzjwpXZjtGRyMovT6KiuIPSoIy
	 6LiIzm8R7q68M19a7AD0W9boiQOZpwBdqdKa5j4fnSrM1cQzLDjm5fiOpXMpSGpBTtyJX
	 XMj5Qxe3IbBxcGFcLlIQ51+xIca+4DdHHjb54NurUDp96mhojJ/RbzBacR0tu7pitDwg9
	 AOqt5MbUTjxRPL2JKiP2hRpHjpJs4R3OfsB1I9oYBWSg2Zr7aWWcSh4UzipC/FdhZJKg2
	 FYvGmRnRNHi6JoYh+U48LGRuKHNUs/p/A3tBMNQyBCRcaEB6bnrHJsTOUoHzqleJuVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
	b=zkhwmBiwzvizIgTM71FSFKe7dMHOtkKvYppuzErOikMVaESykfwaXd9wMTegfVbPMByy
	 Dz9yzeSAAD8RCk7zsCzNDvKDyz6sLbVPIEJuw55HKQ/OP06bztymsviC9GRF01jT8p7lv
	 PsW5dHao84XthAGhe5tFg7tK1OcdSCVGUGzvmQGB4vQmg6MW0pvRGIH/cobwUiYjadhHS
	 h/fiwQyofZtKRntFpC6sv30wxlEw630PrEZGf/EMfpcQ5Sk9+nF2z7xK9eN+AD3LNniM8
	 zt0FHJiirVYUfnNWpgncKtlh8YeHkOgaZOfcf2PXg90RdLh8CRgTltP9MiMm0OBww+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747F0606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747F0606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SIcOg2Ti;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVCNF6uR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjOJL3090591
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=; b=SIcOg2TidJhgrkzT
	Gxhoe21vpVZOc/DKtc4++ix6MXEn9+8JujlS3tTrSB1eCoEPXesEFU6X8xSpTwd4
	7zj4X2j8ML49qP0V/eZfG8TH3tUlmC2GMVqYt+NeEBXu8HA/sjmNsQuLWdaCzL4u
	eCpHqGMMV9A5TXBlP1rD7lS8UZkKkT0UyXod8JXd5yb+DyqEYpYOXLFJksuPCaDl
	xOd8YAroVeFOfGSHPf8phlPiz/4SG9i/u2A3m8aKP6DJsXV4ukBjl7lVWeA7hN3C
	mlMttaubxov95eUn+17pKR16SOFK3ss33int/U2angybFx5kbd/nF5xm38ZpZgOf
	RX1oGQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so6118511cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647694; x=1797252494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=FVCNF6uRtzGWSWax8ek9P3t7xtC8fsb1mZ24tu2hCoDTVVAN+B/wFCPmLVHBItIYIC
         FAspLIin4GsYqt+jsFld65ozk8ojvuYZ0vrFCAT7TEK9fkurRI6vI3+o5DU6b4qXLsJa
         vc4QWenspMYi9vLdlkuBh977poVUNcCV05yRrLcKTaCjYnukLou/xBhQNFvGTKz5hIKC
         ov4N7AM7VhCBe+iNu49jrxohbbZ9KL7I8yLn/u1X+XeqwjgagMdrqsNMgorJn8e6923o
         4Wyr8X8Wg4V7JxWqJO2kQtNsdz+8KF73g5IArNiEQuFW69YveIY7Qmep5913wTUCtpwz
         GT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647694; x=1797252494;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGehWTGIsz5PMn+gsuFw0ANweZbKmXA3UPLHze2x8Po=;
        b=u2SmmL3BGYrabANCkplNUQpGI++pDpK7336LyV+GQ2W4trfg7u4eCk4ycCEWDbc4mH
         dTAsXL7kdzBmupQJ5BnplEQqJGo58W9ueKEEBXTnrVX/4mZZOj8J+qQXk7ENG2ke8NjJ
         HKoWc9h6an2sHfYp/70/AsdDIRIRAo6Gsh9tA2dDhculp99fFWn3hqX3vMghaEhbFSJF
         R+nUUTV4wLKMRzr1I0eRUBIvLgCsvSIxg/TaJW/psm5AcvnMHR3KyefdOonFFRsRRC2A
         4WM5d/N80Y8IGkEi0ChgKBknwudbWztvktbpVBI+hp2PNrdpDoCq/s1LevJtm46ZiuyX
         yPiw==
X-Forwarded-Encrypted: i=1; AL+hErHVXwZaSXoFAchFHALRuZb/VNCXwyz4Rhry7z5haH5j0NSMgOF4J8kMUIn0L1mymxwl3cKkVZJCe4Dd2b0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Vz0XfXnFaQIZOoKcRj26khszaYuYkWX2l1lbzabVij7Nh6Q/3
	0BvRWEjB6+X3692ydXtrwGmB7cRQ4j1HfTnTY0Vgx9frv8BMOq1MuXenfrqk5OhoasWiiHgd9Ui
	CJbdP2HASppnKJeLftkW2mmx32sdgwTWrODzmivj7T8l7P0RsqK6JZojGOaFXMNqxwJY=
X-Gm-Gg: AZFdTZcT+F28z3owJ8uQ9cIeMqjtJojZQWHFP+uZSrQdVXhQieB8vs7CF/fKCAjrZOT
	PbfmnU7U99XXaeTpaQDESr4wo24mzkHXvP9vK3R7e/W0D00l4NNcd+dYQeW7OFi7Eax2GT0a4bJ
	cIBkyYPQ+s+T5B9xBk48PFv2zzTgE1e2kueuxB7ME2JjFTMgWCbXalbPg12oQLHKMCQI4yTz8ax
	2M+DXiVVUC+SEWv2kkXEm+Nrq5nv/1GwuINaPVWkJ6M4nTU/N63pgQ16g6m94yFjNoy3LAh5o4b
	l1ew67d1wN8O2dxNO+lDYunayANWRl70KeFyPqyH/IQ6jT+uBxi13oJUW4adikpPDzXd1phVcUz
	Tupy/Ad9DlmU6gR22qiW9XUyJk2wxW2xIxSsxckFz+s/8JjQNw6FxWpe4la/983tje63n2g==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105142141cf.2.1796647693732;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr105141871cf.2.1796647693322;
        Mon, 07 Dec 2026 04:48:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffac1sm422244866b.52.2026.12.07.04.48.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:48:12 -0800 (PST)
Message-ID: <f8290ddb-3605-4b05-92d8-d76804f5351a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:48:10 +0100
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
Subject: Re: [PATCH v5 05/11] soc: qcom: pd-mapper: Add support for Molokai
To: venkat.yadlapati@yahoo.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128-molokai-soc-v5-5-144801dfad7f@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX97yrHoWcz6Os
 727ah95YeT7J7/vY5MUmZ39hXak8cNWK68/YnzMYNwiZoUhfj1CxE/onnbDPfo1ylwjReHLZyS5
 BWys0Y13XGm3OlbQQYNojitxAIg4ZgE1GJOchnAlgt51u9cAHqFekXM389eizG7fcKf++mNuCMb
 ZAt/i827+NtM/4UdTlHoAv5wfv9JVIdMVezfQdLCPg4PkELcR/IVfl/y4Mm/I2M6JMUvSoLRo/v
 +j38uFz/kKAcPv1M7WtFqhYnMGHsl+/eCRICaYmeHEjxAKXmCvGod069X+tzOQs9AojOOl4yfOa
 p5V/2EPzw5xYyZ/Lt9nJ+r9UynPG6rwJcw3xjepkO3BxFQUyXRgFjX9Usew/0Gmcp8izNnfIGTb
 mTvkA4uAt+vRIHy10eCw2LQuzMGi8VoTPFfufi2XSPb7ar1PGnoUSlt7hjS7g0g3kY0VzIRuYjg
 /HdytJB9KWY9sYWgw0A==
X-Proofpoint-GUID: _mljj0aJnBKe0G5DO7Msyo7HOx0_X0KV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX55OkyllXAKSR
 /qGzb0NWC30/wi/e1hp5DdWTAeyP/m4G9ISRSVXp3rLiAbdIKBdz0klZF5tKelm7keR0/m3d2Si
 WPe2wm6R/RFDHv2G1i7+kxpWlnB+QK0=
X-Proofpoint-ORIG-GUID: _mljj0aJnBKe0G5DO7Msyo7HOx0_X0KV
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab0e cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=JMGseMpq-khxAYLMNQgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 7:39 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Molokai (SM8845) has the same remoteproc protection domains as Kaanapali.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
