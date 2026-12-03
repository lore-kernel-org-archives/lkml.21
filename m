Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300533;
	b=1CtnSzLUtXt668RTec0xMiVpKN3NAaFO2eH1MmnJlKNS6L7MGWwGbbQrGGaLCRpcO3rC
	 fUmXKDcNV1lU0vk2qyjQJGZUZ1621j5cqqn6gCx9PirmoShdm04Sz4sM+fPcJh8niC8y6
	 wfvCg9OQjcDkt5IiTNFRnJZu75P0K4INvsKXqRXdQfw7nkUoTqLDCdzcqz+p3fQa9Lslc
	 s33kIkf5S90dRq5xDEfNXBMTZZZOIbVucNI4Dr5Hs9K4JJEsvoKyDVghJJuSS0YtQIRkU
	 3PSndAVxN9lc39Mb8rlNjISxlCLL29wC88y3t/QruHfBpXiq8K/J5HgAb5owPVyvxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
	b=OZ9W1glIl+DcDP1rZ6aXa5XP1BoiSFEnUno2pZvcpLHLDr7yFgP7rHDCifhXJR4zieyL
	 dU64ubVlqZJRtXkf6Y641HZ/WAiBDDwqCMa+c1+fqnO9cyCjojQ5AvOepcWvcQOfpUdsG
	 fZLAgN0SNyN1mwKyYG/r/twa7HKdt0Cxgq2lvPtsKEBosYyUOpRPmTp5Ia1uqzJueFOw8
	 BGEXOJjejFs73l8LI1kAmyFYA8LAuN/B+CzHzA8gg2tydwq34PvT0dq61umcuoTzLy6GH
	 FpxJ2VSg+Hsv+j8p5dYauILUkWn2dJgCcHtXQ8NKCDRhYO55NtHnB9P4HjNeoH5CKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFD9606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFD9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z23HgXv3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YLt7XBRX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRh33073040
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=; b=Z23HgXv3jozj6AnP
	n26Ka+Ola2EGrlnfzSdF9eZvY49UOE+MyXt8d+DtWIjMnq9gUM1M5QAbqV8g0D3e
	9r3dkY/ZUPkwWfoUnsSJwMxrAYuI5CcQ72JIhXRSqZuTz0y5P2JiodgrZH1UiMCc
	FtZzti7zSnoXWJco+nKlmNJTR65CoP3n5HPBh/JVMfr685uZxhbEwmni/qQt5bYT
	uF0ivc3S/PXnmO3selovYu+jKPnmNt+5fAYe0JuGzR6gBAb0xNFo0IVf5pEN7DPI
	nS7k1NKTX/VfQy9ogjnRY80Y5MWz6vgZ9EjGVuWN+iYtR+Wl9Y1B8GAp7IBoPkdt
	JjP2ew==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41dys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a4540f2so111942185a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300531; x=1796905331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=YLt7XBRXHKhVFOXqkFBSIyDhUGRWJx2qWwrb5HPJtKgY9PlANHws52zcG8/Z1+Urgo
         UhEvnS+8eb8b7k81OB7SHbmQyD1vmqcUR/dvqqqtN4g/rSzyxhxitC55wRqH1Uv9O+qb
         aynR+BoV/GLpKhPJGVnXOBfQ0M8NJO5qiyRHdGoU94rR3HehpcSPoP07jjr4QXSDfVjw
         +YgLsWzi/yZLGlp5TCMe+Iky0NPA3VowRcualOenBGxVDP3WaCnIeIB8ctduv7SHyJnO
         2zGqOWjvQ/R3G1Ejr8EdEnk/CPWfQahA+ham/5xkATYina0TxgtT6lLYZ5XrKbLQ42P+
         Yyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300531; x=1796905331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnyJNNIxLjMffirRYfd/t/HcqzP4UPvUPs/mOguAtCQ=;
        b=OQM9o8uBgMdwvp+ln7W3oD6XbbhKY0Him3t66Ub8thUBCdAz8tvQiAYCwFNBtjKdMh
         yAFXVjBEMyTsCWrQaVvK24SytFOnF4PtuSZY9j3A89w9649TKlBF74EwYxKWdXU5oBJi
         MlL7EHD/CUy4lkr9aVMl+R3xpHAitqDuPZ//xBKXZevHGai4xwHkCJobsGWrpKLQp7Zi
         uhHecJIdYIAWffS4BwI2QAbo9s96/PAQuG8s/lj9zImvMplytfSC05JWBaW8TN1p8MBV
         SesLM45XN/IxWXFmSNEycPZzkaRWRaCrxQZkuHBp2iSX1b8/AHSJSy0NWNwTozRDFw89
         PZ0A==
X-Gm-Message-State: APuU4Z97brrvzrmVWK5XOCWaw7cZn73ZBQpuAbF6tWt768CbRh2Sf2jg
	vzpPUchhQ0symuGZo9lKDFHsC858QQWs4UmZDumDSuEbZSxs0oIHdXMGsfUmtoWnZ8rlvJIoI4d
	qJjbs9p4g6LJlKcnh76asPW9rrZ8Z32cgk3+7Ru2aT1eesdLBJKhUBa6QF5TP2uxTo2M=
X-Gm-Gg: AZFdTZeIqraq9TT6e9WhdO8MKlODcUeIwjY7WKe9ZqDJXMvora6TxBAjfiYtzIs+cyx
	DNrTXrNpWJgXFiampdWPz05WQHSzHFCpNR2nksCY7EwGrGRcpyxuoe3+6o7/LruYh77QvrD2LXR
	pfqFPndNVXih8g5Xra+OHtZSXBD6SUlF8BZZiP514dMlNDbNeJ0plvih+qdPs9drVHlTa67fKQl
	iVAKjxkySiVnt9C/ZLAAVSHhTgv4T8c5Arb+IO5OINryDbYKj8Gt6ibowD+AW5C+zzOltDZGumQ
	Yi9WmWbSa0SON8kLhFa9jxrjtgxeZWP9G+zTBUVklaA1Q1+WrXWpG8w1WeD7+/w0dLlBJsQdFWQ
	pTvLvwsrMEI6eA21z2xYmDVe48q4051Lnu6eIgMEnL3Wh9B5C9uW9KZhxoN6uv/blEWhrrg==
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240493385a.1.1796300530624;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a05:620a:6126:b0:94a:5788:e842 with SMTP id af79cd13be357-94a7455c1e1mr240486985a.1.1796300530082;
        Thu, 03 Dec 2026 04:22:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm16346323a12.13.2026.12.03.04.22.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:22:09 -0800 (PST)
Message-ID: <a180b505-4af0-4dd0-95b9-959266e0d8f9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:22:06 +0100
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
Subject: Re: [PATCH v5 2/2] arm64: dts: qcom: shikra-iqs-evk: Add CC
 orientation-gpios for usb1 port
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261126104201.1613183-1-akash.kumar@oss.qualcomm.com>
 <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126104201.1613183-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115ef3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_FkR5APwJVU4maYg3-wA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX9XFvRUJQFT8s
 j4ruWQx4DdDuC6zzzb05JcyGN1+NDb8Xo4QjqNdiHAvf0ixAWH+tQzvyQ0O7pq3wzj1pAGQcRQ4
 W1FX25X5DiOZA0laYVyvKVqzbcGLVssE/dUfs7R/x+PIfSmUhf84yJOcq+SPchNkianbZsALLQ7
 TQOpeKcAMBF6eyIiqJEv5CDYMFi+GR7x12oXxpJybHX8PlHNe9BXFBhXXpkyQkuOkyUvopX+pXT
 TaqvvpdBCyVdmd2reBlMVEk97YOUlwbaBhyEWR1mSyKRPo/xxzS/w2NQd/m6ryoNYeS35HYS8iG
 B9naFPrsPz7dAKmMS4QcjDZ8uNNF1NzrzzF+nZWMSJ+sL9sr540kPUk8mTdAjB06mj1bGvU46Ul
 MLhfsJoAOQYWcRonlE7HvYxvEymwnDifyl5xbA36pYSbOafrE67HzCsytHumHZX2HaHzGSQi1+0
 fZuaybeNeWSWweLkIDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3r0BCCGAb78h
 xsuJLpx7bd+EaC15nU1flOCIiTUPpcNgGS4moqJnPF6FRbyrXjTxKR4EdsYkw+AVHDHuX6l1k0V
 gc/5a0Dd1WKZEbfXZVoFBb5/Lx9Rk9Y=
X-Proofpoint-GUID: M11S0K3PwIkW2Kj2-MO7Djx8OXnJicu9
X-Proofpoint-ORIG-GUID: M11S0K3PwIkW2Kj2-MO7Djx8OXnJicu9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On 11/26/26 11:42 AM, Akash Kumar wrote:
> The CYPD6229 PD controller has no HPI register exposing CC polarity,
> so the usb1 (usb_1/QMP-SS-connected) Type-C port on IQS has no way to
> report orientation through typec_set_orientation() from UCSI status
> alone. Since this is the SuperSpeed-capable port, correct orientation
> reporting matters for lane polarity, so IQS wires a board-level
> CC-sense line for it to TLMM GPIO90.
> 
> CQM and CQS get CC orientation from their TPMS instead, so they don't
> need this property.
> 
> Add orientation-gpios to the typec@40 node, using the ucsi_ccg
> CC-orientation-sensing support added by:
> https://lore.kernel.org/all/20261124-ucsi-ccg-cc-orientation-v3-0-73cd114e5393@oss.qualcomm.com/
> 
> typec@40 has two connectors on IQS; the orientation-gpios list is
> ordered by connector reg, so the entry for connector@0 (usb0,
> HS-only) is left as <0> since that port has no sense line wired.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

You shouldn't be immediately fixing a preceding patch

Konrad
