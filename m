Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986795;
	b=BWWuSr4t53AJ6mnwUMw2VNK5wNAtCylsnPyCjgzEFwzyIrJqvOUvKkpkBql7ssjRvEdI
	 V6rNcAxs3kp2VUMSq1eoF9qHSiSvwsIurrir815Cb+57rZtLR6e9GSz3PlGqeYxfIOqan
	 XH9pfvzsKVVdSaGyoOHtyWYSIhAMuayiuE5xrBhk9KsvzH6uhn543XtPCE1ehu2ghZq/q
	 DzNOOFccyBG65tag6DwdJIdD7x26jdr6EY1qWUCUhSGRGHoVw4bkb8tv1ap4sVnezR9ao
	 5HeAcGkXvTtouPohuXn11eeUQB3i2I3cpfn0wzOyAQqWhmzw3JnG+XNUB2UMtC2j1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
	b=YmIWY4cC7LbDW4mpuUb5aX/ElPQDgBdj5yuMSsJXDV8YTZz+fOiQ7k3jMc1+XNMjnuPI
	 9qlWP4LRlnSo7Fg4s4WWKtqSt57/N6ARtq3tNuzAkQuqPWJZMeVsMWal5EkCvV+2icpLz
	 owTbq9RMtpzjsdiIyJnzAg1DuSf3dTxFRfqXqGTazH//sF/FB6w7jdzciwbCOvxn+Q3e/
	 wzZDW+z0p8Y3o2iBT8RjdBZSssdVoAVFwsuN/OVmUEr6XMczqz5AvlN2R1fjJGQebBiYV
	 g67uSXtaGjIWeG1QL4b5zbZ0T2uPnOo9gUOIYbZ3t5hAFmxjOjEywoCUdXINcbCnNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61AF606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61AF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bxEZ1iNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjmAtKwy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCXJ074229
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=; b=bxEZ1iNSGi4XmFVC
	nEyvcufsSS6M5JZ6MgQVMO2sBCzjPWlywZbysR5SeYaHIPV/NrHK9ZfkKzc70tbb
	Nd0ewtlI71dl5Snx9aWwuBy2xj/n85cADBrEmYzfv6LQrSgmTQBrTepUugbF5Yf7
	HyHnJnlA/PelhzplsmfBpxtkPndX3F/gbkxcfulL+t2imJNQidn6cRVmBlD081xh
	01IQ6igH5rUHXr4IKLy3WdKAzVZoxDehJ0t2LsU51mvyLckk028cygPyiXCiQK90
	7+UvFmGbBVXWSF4jwhxYJ69LfTQAFPx1Ce5t02svsRTG4Dsm8zB0AtSa4o8B8AfR
	WtvrHg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt910nv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:59:53 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2466761cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986793; x=1797591593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=LjmAtKwy6dIYHqh8qpVytIUhMMfRC3Znq4Vnw3ZSjNt1x7pUYcJ7LDz+z/aa9x42RB
         7JXsAOMuAQLyv7rUQ8ZFeYDAAeY+fjNOMdM1yKW3p3nVAauqBIzv/F1yy2DD+ZriIK1z
         OOaLbmtKodgu92TS5ueqKlQDuu3XXRbpA1BtdqSeL9qsUtlorjWXQndfj8HeZ7qcOcJ9
         LlyFOPtHBSC+btlV7pl88qs3S6MDIclwOn8aEsYunVPvmPlqfWQx7DU9Xi5oQfEbBaI7
         gu5cG3KRx7OjXavaKee/ksXh+62T2nd6FSCkTttknn3dEUphqyzBv+QlAucFKOgBPXQF
         eN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986793; x=1797591593;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07Y9UYA/cDoBZifJA3VGKlEk7yVseD+kyRmKwfB5TTY=;
        b=czLMaHgMQSrM0eBGWusyv6uecXmnatarlGEAilogu34qGgLUHI95Ai/rzL2G3mSyhe
         xjZSOYBvsmxnV2Q51eWkN+h0YhjV9W27lRPqt5ZkfNqrL3X6ELeqhI5T46lcwta7g3+A
         Aca0HpavDzWccnk9U4HJJxwcQLPRJT8kkg5TmQXzjsot4QENmB7tnph6Xy0t/KIFq2YA
         RizSadv4HCGaalwXTTSwSdsu0lS1gGMnfwt4H4oreIdOnjVCP96Kkm1nFhnJ/A6DdbN6
         te1f8vWQxeJVCd7kGqRUCVRPJeFlLP12mzOGJ1CYfCT9NVN0vvXaBVygJcsMyw3rZ4eE
         BB4A==
X-Forwarded-Encrypted: i=1; AL+hErEeJqBm1w5rpU/68mF583xSaRy2WCIRCKvW5/6+b1vx1STSuOHIAkX5o5zLJ7+Cvd/AaAt4abMjwuONy08=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vqZzm+W2xICJofWIWC+yQ6lroVPr7SpPLIgcDc946Y/Ulz68x
	wFUznLx61bem1robJG4Ch1e5GKtnpQIxQ+i36jSbFt7qcCKa8euss7izR1Jk7G4CA2HvgicWw6y
	Qg+Cu6r3D7qTZatdyyKz+c4Zuuzg/VprJ4hyzFwRqDQG7BwfQcT28q91pH2Ns9zTqSB4=
X-Gm-Gg: AZFdTZfPmd8av24PSr/XVOJVK4Feok416nLoeOkuYNCUF5/G1KfOd+EJJQ/WQW6dgIF
	GEJ3fhFY/OSsz7YnoozYvgbXzJR2kcwCzo2vZ7J4KI5QKXkmNtvSSQ5VcGyilSIBojGPN9VYvvv
	vskH/8Pky4iUsy6aViTxpJxjde8EAox2LsVWImZi76Vxx0Aw6/xYM13yLI+juD5IDnJx0qgJ08G
	W+Ch3WJ2AJIEMp2P5nb2EuHroFwHxxMAzlMVeM35XH/NucJUWqkngyx8w1Jvx1Ynz5mhyEpepFy
	j2u2vNAtP9xEvV20VEEZ8DPTdrc8wqxhu3yMFHHGAXUN13kLISHilrD1rOXuRzubOtf1Rfgr1W+
	ydxAsprvQh4xTOWj4KRnUaAw1B1VAv++0b++zPSjzW8yLS8/9PUY9n37RWtcuQtEwIt8YdWI=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049591cf.0.1796986793138;
        Fri, 11 Dec 2026 02:59:53 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr12049071cf.0.1796986792453;
        Fri, 11 Dec 2026 02:59:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm68237066b.48.2026.12.11.02.59.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:59:51 -0800 (PST)
Message-ID: <650a7ad1-6540-49fd-adf1-5880351b66f0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:59:49 +0100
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
Subject: Re: [PATCH 4/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Correct the
 sleep clock frequency
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-4-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX2Cmem/JQoBvy
 QB30bGSI0vDSwWv/u172NJdKLqng/agu2bMWdetUPAmkQK8VYG2byZZPJyZgGPlQwvpICZgsiLT
 UiAWvFeFTPWcawno+hVWmWuScAosU3Q=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd7a9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=cZc3kA9R-qXKObxrICkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: sP1O6SodSlCODb-ij-vU79xs_V4_yuB-
X-Proofpoint-ORIG-GUID: sP1O6SodSlCODb-ij-vU79xs_V4_yuB-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+eNvOHF9J4gq
 b7TLbXSe0R/hj1AatkMgcEIwcWMcGv+NfqJFSd3LyyXSYXkGN6elrn+zLVaVkrh12l++g4qyQKD
 lh5ZtudjMsCAX9XbpBqXhJvN6I5d5X81un8e8FO6/qlYxwzPj5SluJ/7zmH/iFLKBNDeMkBt0AE
 mRvYuMpByjEKbkKY7Ao4vk1hGHQXr5m/LCoREyOHxsXSoJ1jbvl0lk6MrCggPScKlwCbL/5c85c
 MpfxPJKeVUVvATcd5UOhRthtaTowsXIXOmweXFD3AFRr9FfCtLjJKWtb9ICiRsSlSGkPh21e2y2
 5aS4F/NP78m+Z6fHcE1EVUbemp8q50T35f+jlz3HY9Gto/98jMGu0zFxEcvulDkDcNq8J2RMWUd
 hhZqW9gNQZAW3n1xiTUlp4Kw9e4txQ3EraKHAYcjTC51XgRYlKEecfBpr8tyKMzAdexyLx0cv4s
 rZRGxhyp6X7Njs3FRQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The sleep clock on SM8550 runs at 32.764 kHz, as corrected for the
> other SM8550 boards in commit e59334a088c3 ("arm64: dts: qcom: sm8550:
> correct sleep clock frequency"). Use the same value here.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
