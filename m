Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=NtU1qeazqn0NuwRq5Uw5ixT2LpYsatQm+3ZWOVxI822/ko7kKN8d0orcHhp4mXuv7s73
	 RAUHxzq3e5PsmgI27n0gSXWYMwzQr42k1YnQs21AsdoLn1S0ovWfV2AEYt2O+Ti5Up+11
	 5NTXLF2AkL5NHmdB/oSPQNGoe0yelNy1xJunCixScmZbfU2PcAPgqplMFLhjb8m4i/5Hv
	 3/tdS+euHu78V+yHWp6Zd7X88dzvieInzGh5mnyuFub5JS6myblvaoB9uyXQsp7FBXkKG
	 VK59Kuy/+1Kv0MsrcrwIm02E97UpzFshZlaLMoS8ddIg4HheLqorX0B2Yym0Qx68thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=Mtqk5ablu5KWq6Ay7gTZHhn+XBUL1jzLDe5J3RYtuv9p2IOb5UuCdfLup7LmpfAF+Vxb
	 8rI+pKN3+n8lHsiVEbizOWR5XteGlwk6xkEXG+BpNiMlDFCLI0WItjBb39whIxURQs7Im
	 rxNDgQ5sMqgqS6zdGtiL+1lshdqcwasiO8fKwElA7stShk9Kn/PtgD2BpgkZd0HjRdwT/
	 0M7vGqeyRUJMiDHJBewUrszhIICqM31wQWUMjgc82oo4e+e9MRQgQWptyM5oHr6307K0z
	 DEStFVQ45LiZygC/c53FvlgTLDSDmFEbwoDWP9ccpO78IxJqdN2nr9M8yNYE05WTv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E731606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E731606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98dvB2932572
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51cwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1286261cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VykhzHntdCzgBeQUDFkj5zWh/86Yj+aCQn+L0OJdPHJiYdFIo5A+akl3q13zVeBEda
         l1XQ8GA0tn3A1LKy5J9x1G0kNcPTiw8yYV07TPBcTXUyf5s01exi777tbJ57Q8QrEdhp
         FGYGS7iMvQiDN6AFigdTsQXg0u7jd+jsySK0uFETtT0XQ8kV4459+gMwTMueTqU3V7VT
         puwOeZMsL8eB6j457oMMGqnwR2LKPLSCy4fHUUXBLCM5/pxEwHJQcRmKCA9zWsfU2Xva
         eXJIfIaFls7fy4/qNgCWpf0pPwgsMy+joHeldXxay2U2+KvYiz51ztATVdi02heeH1fq
         C/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=GRdU8AdH4pPFyFwT3pzBOXIC2H5s32WKJZXa33HLkzhEWuJ0j0PLE9peXz5QKFlKPA
         Bdpj+/EVWLQI3LvpFjHuFNTytcEmPGKy5GEmN0r2ToaUjV6NZUkwLceCKoQLvAmnS8pg
         LDCBWoxmgWxolPBx02EEQ7Fe6KOweJPG5dmK6EfbZlnjd8FKF1IyG6lxHwiMYBK/pIY4
         cAMw9O5IT6klNCPOXEqSk5pxEoQ8v1RSk7l+X1PSN3IciCTDQUT+q83CUek0I2XYdZvN
         L24l/eRM5uM7NYAwVBNJZEszCs0MIj6gMsHSGI9Vl+k2m3RkDwSEe///DDdVx+hDXp/Z
         YvVg==
X-Forwarded-Encrypted: i=1; AL+hErHenjDc8lhDmeOyu6PJTGFg5n+ulVQVIQISGM22/wyLW5aOk8KmYry2cNm2kb6MmP7vbimPW22cv9gAzCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XDRlJFrSOKxrcnfNDkOVHXbg9mmIUUC2hJGkIp4M0POM6/SWM
	tC+E8n1P+neAoMi6BwAFcwXiAwIgUmiTIvRShqgpXm/anZKkQp7uagtBgNFMF+f/zLksiIazPmK
	3eVP840KYjtEK/GSYWBAE6dQ3HAN6/1a6mWD15RCe2iJqgydZevBwP/l9AvHQLD5r+KU=
X-Gm-Gg: AZFdTZcQrABFcRXg/wtf3QratYH7NoYtsbgneQPhA8SkqwIIBTtsX8QB1PRCk3ejRWX
	6Xd5F1QDpCNoOg4Uf2OMglqslVfEDXqqUQY1IXYlQFX6kzNLCEDJZ0EAbtUft5NgeBktlATTDnK
	XaI4HIGg/UKf6YZ+17sMwShF+D6/pUtc3ZyGFtslk70uBbxKGZo3+wZtWkB57bbWxAAOcnbycvS
	NeYwMytyIaQCPWP1D7rbTwuCtLG1xHG7wRcWVZ+31Ch7yOKsgWWwbUKre+QUoaOBLcvId5m+4SX
	6fEKosB47ZBnkrJMXy46ciLcpF51VdFU7aL4d+abJNQ/+/8iqMGW0FmAkt3tkiy5U452+GPY6sg
	28c3WfY7b0WVVj2Px+a8dITBfGOoPtpd8mBWJJmxS8qKze/Aon3IRAbgrXtQl9Jnjw5K9+rc=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895411cf.4.1797326775629;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXyeMYbycXBasf
 /zUbHyTIfL//mSeV2a8o+uJQ5GJTv3QF6ohRtFWkMaHP3nj1xOomP9/hXj4p/13oD2XnQAyM87p
 zM5fMsm4LN5/Qz6SkEWCMAG3Zh18tQ8MvSghMvEMGPziF22b9hrTxuM6tbeZWJ42Y5aAlIS82hr
 SUyXc62D4Nfu7g8/1DHFcqzgjy4P48NzAjbt6xHLN6UcPw3eWJowm79zUHdlzz9uYsC2FHblPd7
 tYakgl+yJqPfkcCxWUsVLBf51PsJ05ZbmzDFxsBIC0RQSbE0pKEmZKbTtvMrhXDlsk4QSgpK0Ej
 GWw6ypHxqg5+mOwYHi4Tvzxra2mkpTcJzgNGcuWPkKOEb39Nzc0vzIH+sxncdng9fVVe8wqFwUY
 aiMOfKcnCix9VR43uXUG0XIRa2AD5Rqmh862W+ZbS9cTqGq0nrQz01MPwuzThnGYpiO4nNYhONZ
 odDIJUi3UnJb4W0Y6Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4D5KAJkDpcis
 7caQF7sSDFBoo+av2252WBGtmJW972ubBqADqM+fHw8GCOzK9E3cs+n65G5LGO31NuoALRX++TQ
 +Q9aw2+yOZLBsF/2n0T+WFZS4amRJ4s=
X-Proofpoint-ORIG-GUID: VH9ZwV1iNjP6SRSdq4ehPPX15FWnNmxA
X-Proofpoint-GUID: VH9ZwV1iNjP6SRSdq4ehPPX15FWnNmxA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
