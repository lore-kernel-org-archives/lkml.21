Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675603;
	b=emhc27UTuT8Rg1b/bKpI9F11WXnuusqk7tYMropgO0M/8LkxF32nUy7MC4TsQ0ZX0xQ/
	 VkBV+GylAA1retXTuMsTOaWGNux8xWN2tfHoiGXrcoA4Zx17z1phd615/zUsNSQz7eHwH
	 Dxwe2Ld3xAHAMtb12oA82+8KQgoZ+nEuKOoEoZoEG1nr3j2YW4oBDJJy4n0p1KNk3XIp6
	 HuoSpjMFm8LnHjQT209EYlBzThI5QHjtqkGAOCP1IKZdjQW8/T0oln6rMzW2QZhPknlS+
	 cc9q5PC2v9rxNAGj6WgyHYeab8ntW31Fi0pAzr6MbSkCdOLn/UFzQDByy3TNMfrVCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
	b=b/I8OAqH7JzTtZtF4o+6LQJlW+pL2DF8KyQtGmqsWVHImpMy5Q2CTCnry9usi0e0uH8x
	 gCfG8JregCjTADUsfs7rMmkj2UEeD1vtWD47bR9yVw2lpQRu2EqroBGFMoz2hjzEUr7Yd
	 7XVNV/tusfh1C/JHQ5cpLqxhEyEJrkaYRxkWrojYhzz5kxLWVZUikcvBaDk0hf4D+z33B
	 velx9P93+uimJORu4P9saMfQTEPzz7IJPDgYCdmmawCi2bsC0BrttTOmPR5iPMJCu7Xv6
	 uUFXuuS/nA8mXErdWU/tft9l9qkfZR4OZ5m9UBfBklsZRw62Enjct/UgQsQwqzoFxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB48606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB48606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ufcb776262
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=; b=eJ0VYTshZAmLa/dB
	jiu8K76JabQRgnu9HSPGLzDyoJngNxjRUJJbZSHugAEf0GeEMHrUiOGVO5BXaL73
	7AGcorB5vEd9lfVxqXuMyRmpku+h6R5QwoDX9g9Vv08fKAnlhvCCRffjdP3VKcDX
	LnpF6UneJMU2iTUQTkfZnuzWJwMbRa/JDAqE2m2gzc5Y2QOVC9CDDLHz3a7KqpV2
	efLdZ7HriUfhWkMUmbGMkrBzndgfaNqoALxN4gEYSh0xTre30zsHfnb/fHBLOyfZ
	LlpqCtCASoOsExrGIHi9LVSjiuE1QdRLIIysVGeKHYFcVDK+6a8XadhCUJT0MNmW
	2W3TDw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes2e8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e38b1d393so72684085a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797675600; x=1798280400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=DARVIsog2yzh2BOicEg+IaY/YkJ7cQO7vjXStirLhtnSxOZTsTmO1eZm9Be1IaH5+m
         mmLOY2A/qx4OkRAkqrhVmzRR3B34GeO8uEal095FPkxGn+t0Ndpn/2QvipNEFwY8v1BY
         Z+0n48CyKJJrL9qUh6hNnk3TMPc4f5yxACDYdJeaXbd6VCDqO/eg/rZQLgb36LtwzyWx
         xuM3NvoW1ChtkwsNHda53X8aEw8ou211btuANw9OETzx8mqfpXkLFq+BgSPjizfzE9t3
         a6wGfX6SF9aqry4xErDqB36zBkPRVHBrmJivMiWJ7iOGcOiL2hJbtU17xgGbcLzD59pj
         ywxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675600; x=1798280400;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=qjUWDnJf6p4NNPLaPsqZ8Rf2xICaK7zSXJaM9AhYWHrri5NkD9fJy3vjY9dY2xjerh
         L+0haC4dxBDxN0+kNmQlLxau0prhLOcCFCMX0s1kqxdd0tvqq1CFiZ23rJLT80F5L2UM
         FOUqy7U6NKHv/wdxtiPmTZLzzFXfyyppqC0+HeoOetYSuLPUCNvtjYv9Aysg7iEdkN0R
         1vwq0FDKGjhWBJjUHIx3SeLHy4MBCBWUcXwg35Q61sVW7VTxzAQnEBJwIGqgRNbsB2+y
         ce8tntIts/cNipCYr5iIFdwSYprXEcKljIIBtupaSJVRkC3GCeFMafKY8QLILVHTmR90
         Sisg==
X-Forwarded-Encrypted: i=1; AL+hErEH8aM9TBPwgIg1TJT1YjrdPT3IQYhZUf4USjtpJk46beWNZB2/laWhQM9AfAUXiufn99dBWI0owWbdARI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs0ps73CBQt6WiYt5OHcA4kINwJltXDPZ76UwNFVY50Ai+uf04
	I3ejcwxi28Y5IWqN2FgCF7FpVipXoAbXNoHrAao6RLvxRIbQ08ccLeFii1H8IPembyPbqeqjVnm
	IivwpVa5Ivd1dlGayZFuEHKwigCVFt+QIy1UWKjhlMHuYNU0IoPNPIFgapRP+j06npCk=
X-Gm-Gg: AZFdTZdbYSM36SsUOAU6JxeoL4WXy/63ussrUQq/uH4z32jXew1plUocECbjkwbAuwW
	IcLSJ9TxaPhe1sJ1LYDJn4+QLGrTuJ/7b1n3j2zq4P2uTCq4z8QLOz/vi5dUH47twRUZLjIL8to
	/70zb7bmFe05zD4Y2lYhAIVOu264/Bg6lucA77vPy+mpggEphpG8AsiKqrK5iQdONEVjW1IBGQc
	ByYRVmicT64oBbCzNS0m+ze/wzxjyHFEWfCHigwCx4YpM5f0IEE/IukMx5MnE8ll3tOyUxTC3HD
	Nr73ERdwYd4r2Dco1LpYa2cIZAkGgk8aLiYV+ztkn9XDCnd473C2PbmEUIQHUkpxaQJv1HgieZp
	2eJnc8+lC7r54vXLLGKWWPfIxINslNoUiTu3593RWg8Q6cltI7niBmOW5c1O0yPx1JZaCfPok++
	zwdnuq8g==
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23718081cf.3.1797675600233;
        Sat, 19 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23717851cf.3.1797675599766;
        Sat, 19 Dec 2026 02:19:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm30310166b.44.2026.12.19.02.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:19:58 -0800 (PST)
Message-ID: <30202df9-7a00-4ae0-bc1f-08a4907d24c4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:19:54 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6u2N1F-QBKlXAJErYkrqcbCpgEdapKc8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfX9hQ9v1rz7xDO
 hTV/WsFQa90ol6z1CiZid4G4SpZvs00QZ8vZyILf9YIQOuA5A0KwYbd0rUKZoRgO3IYfTlVAZX9
 D8ui2/B+WPx7NjnN7lh3pnbjmOfgq1r//WPWv7SCvt9Znw1yuc3wjzQ6K/QcrfehmrY9MOEYa/1
 HBn5z+46kW3ZU6847Z1MY0F9w5eXrAzaKZFA9Lb2nElilv7XhR2wHULBvdwlQ8G1TW5nbk9BK4j
 BSEN6elveoEaMNZgangfrsjnpfv063YLbXIYjXEz6FVaj8F17FRwHFAsx5rejSOUL2NG/sp64zc
 vARkrAM+gYMuTmDHD4iNmPjZxQL4b1+8ehWlVAKFBXYgaLQRnwe4P/5vpBwvVAQGOSLBwp3e3QF
 KrYzl/SdPXkUgD1ThW+ZS5OfrUGHoHM7MVH9YMmwJGnzUzRv3gxKsX+T3oITxZfzGl63rrKsbwJ
 tTrg2i5Wpq6Bmht3+aQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b265a51 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oY3gIKAgedOVLBA5agQA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 6u2N1F-QBKlXAJErYkrqcbCpgEdapKc8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfX94IO44SoADtE
 fv1DC2aWo2lQ8PLoh6NfI8s/Tqi4JSrP7fqG5HyGxUlxoYBulzElVeYAFIUBwBgFImMw2ufSlKh
 33dloqg/Ifkb0vWQZLLUF/p15zkAqDQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190040

On 12/19/26 2:13 AM, Tyler Baker wrote:
> The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, as on SM8550 and later, but the driver does not
> describe it, so "bias-pull-up = <2200>" silently falls back to the
> normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
> i2c9 bus too weak for its firmware bursts.
> 
> Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
> clears it instead of keeping what the boot firmware set.
> 
> Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
