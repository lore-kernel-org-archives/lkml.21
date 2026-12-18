Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600310;
	b=mzdAgOoZEzv7tdI9EUfO0uw0iecA+lXfa76N9ahbDuDVIykKUfDPk/W25GqMh4PB52gT
	 ZJ8sbCHn+tEpCnZKvt7DmV16SJ8UVTs7SjofjgY0uShBZp+ToD84NEFOXtEorcD/U5j5E
	 fpVHsD2AoV7yW/OQlN2OmGlRwliuuQix3/YjmFDO/+ov+sH2Qjdknlela24rvWWxEuL5w
	 FwLPetXUm+vIPU+fQa7As9GmB0l+3j+80D72YwnAvI8cPnUrKhrcmuxViwK3K7AMhXRxW
	 GbIHCmirzaLF/YZ28UQyH3fyyrhAP5CZHq2VAr0J3CHY53eBGFkcfxc5nABIi9jFG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=Leoc/nGeL/p7gmWFWJIamIQuOn6LPxCOFlw9+dCArPgZIVgMrJSP7/GeACGsqtTyNMpF
	 JUD+h/HvLOZFHbdLFQOa9Mh5BsHUJQpEVtzrASEWD2j5LULSgVaMY3JH3HPc+aMOH+W8L
	 75NxpvSgBDeGWP3ivSfxfwp4vAN7kevReZFT2Bun1tJxlYwWO/SNYzky1JVIeEqHoT7so
	 1HtisbnBU7SMSeur6xbt2i+Vlccp6kNKSeNdCv4AaFSO78JT2nMn9Ka14rM4wyD1SLZ3/
	 euLDBO7oL4KvrCmp4M/LdVadaBrhcGzNe/MMT6alUWY9gGK2u059fPWmAypl3FqGMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F6D606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbQdL304060
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e05ut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd835c9fc4so12452137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600308; x=1798205108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=TPPjKe6Rg4tuX8G+B+lXtaOsdYcoTU1eVzT1yWR+AhOndNSPZOuv/VrVZq1g6dYsRj
         u67p78vdSyxPVXt+gtEEg/m3Wt3D9OCmiZWbjWNl2XM6km38hjPRMq1xSpi2XURHZsAe
         3PqDBiHNMw1Eko+kbjQo7LkAp+f3qXIMSSchsd7mYefNo4MEruen/nbh3nxaw/flthb5
         ciGJQJ6BnBe+sl7VE2I784+eLOav1nV5ldBABizk5OoBgbZonSdLITxQl8FdwHP5LJNM
         sFTApQi+bJRzm9AZS6AFktndSHv9KZgWZIia/gUiDp5uLg5aRpy/EX3AUPeqgto84bN7
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600308; x=1798205108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=hW7FkUjf4G3p2uE7ZsCvWvzhWOfnFXDKHXs4YRooEfmrfi3mxrpbyo9+rpW6DlmA3r
         voJJ/tgaJFj0q0WH7wpaTgSFb3cgDoxiVFVXA1XWeuYBkYpAhHHHDebrc9VjInhgjxAd
         4O1kJTcK33pYTWSnQjQiHaJ6TrFJeSISaQzx1mL+/E6bI7O4fpmgakMb4GqFrhgkLuh0
         blEHkkchjrPu0IzbF/VkWppEt9RkgtYo0Klm24nE3xiBzKOKMAHAqxVs05PQfBtPPr3m
         CqQgpFBbyMkeDnuE0eK5lzIPAMkKBoPPDwzowlFeRzDcup+FYK/f496XTK2aWRRbN7iS
         gqGw==
X-Forwarded-Encrypted: i=1; AL+hErHVON2JPQo6RDh1smkkF1X+rvGF6bcH7su2ciynt/D5G8j8r3y+4USBEBB+FMKxk50pAD3QpuCA9ZhBnOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW16iaOObf4xPJAjev/NzFGIlPzF+1Y8mIYwflrktZmrvqIfm1
	mROw6LDcNE70dFXasLBMW+hJIqWQMXTauYNj/IeYXzQ0icG0gYZCaqzXqkMtl6S/YR/WWhLtS7s
	78IFt5rMteY3flFWx5dsrIJz1JREMP+AmciFvJUrv2AV/wv/63usRrBjCqLnlLyNnRmA=
X-Gm-Gg: AZFdTZctVKcRwNT7yk29HTkiCW/LtXZiDa/u5CvFhZZWgw7cHGSB4mIRGWMj/jmG5Fl
	hBIl9jN+23uXo/VJBottqpsDLMYuRfAkH3m+0Bv/yY6mZNLCctdSxJ5q2ejFVdfZSrJ9fHOCjIM
	577j06T0CDaDuvKbs0mxMkGsAUOl2Kefz+MIs+6EZz7PGWSNHxi8QAm0gIcGcSJgG8Z9Pyp+DHy
	HWEsSZgHIaif98fz6i35AtHxB8KRXhg5z7uZPdsemH4ywWYuIwEr/B57HK6U4XPDdXzQwW0J9EK
	sf5ikBWVhVyAvAYJ4LxtbEgvuoPkIxjppA6XtAYZiZGMRSxmBuAgS8MnINVpHyJ52uzvAZXRF+q
	FdbyuN3qRXYCiwrZOiBjUDlpCk/C2LcKYnen/9FHPV0pfNczUrQsTl7e2Lx5qrzRDaAg4XXMC+J
	POA5GA7w==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809718137.0.1797600307795;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253434 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: An4thYzr25JPAoMzEt5p0e88vqmt3tlP
X-Proofpoint-ORIG-GUID: An4thYzr25JPAoMzEt5p0e88vqmt3tlP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX76TLtH9LIHtZ
 aCuyq2tU+t4vxCU9xv/AkudCxsILCsPf8unSzhJENteEEBf6EJGTKAY5qD3edMQR2hmrZ6dMkRK
 duWhoeMKTVaYuM5HAeFqgWfX+sfp6YQ8rIZrcQZlvbB+8gr1Mj2KyDcOu8HUY1Rl/10IPuoi+ri
 MTthEwVouOZ/Q6jg2f39mEMPTarJtglv7MY5by1dddiYfruAQ8GpzbRWYufuVJxH1Y3NbI9X/Ly
 8PFpFE36tLi5/syCnG+Albz2O9td8AFEE7Or3hVz3zJW0t7I2B47F7uKg7V+X/jIk8xoolqtbkh
 aHfLgTHp4flSUuw83Id0w4JlImYjdPhQ+Hn4R3Ydd297w2ogawO59sqyYGXgYC+5JSddWSIipvt
 z4QMtxfg7yHsR7DzJIUo3DrgTrS2ebNOsdyGs63hOhjAqWSfWJ/x2cHbjEqsQU3GJRKm/N9b9DS
 R7z/foM5b91OvN67kKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX2FSR2fPquHmm
 SiAvYRXPjVmw+uM1MTuRdJVWDHqmZGl+BQQZHCGRT73A+Zo68uMYDPNvBkBHm+3pUrc6ElPmxmU
 lCqVfE9wspCSFg6aS5m0Ams/f28Wh98=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
