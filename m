Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986692;
	b=yTxCbyH+d7c/vv5weciDQPqcbR6es8Wk4SKNbQl43wNNdtwTkFSunTMnnVrMT8qkuSGJ
	 mRd/EZEXjxgLJardL7cOV6vDng9QfaLuIeGJ8RRj16t1jcfvuQyFs64VC4Kit9ra8Y48n
	 OrVV3MtTWeXUFx/GCNoGcNSSW1yCghr3kv92ajbxEnGUxoivb30W55jzp915lectNvLmE
	 TPurEbgQ5UbIY2gO14tyeOW0UDiE+pLBg022Um9DY2Vk3/jAKQd6igBPWnyu+QYhs9J5L
	 chukEpoGUcReX2EcFZv6R6Xx6iO4gfNXkp5FVP/F8vaiposTQhX6OSHBUlIgKpIFCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
	b=B+UFnCRluDnHfpK9T19586WBnBblOft3aDJLM7ctN6FlsdWWQxPdt6W3yS2pkKhAw2Mm
	 xfwlWxxPpRArn1M4KEZ0eVLqaxjbT6mN3Hwd+8jf8IZE94/smRL/XcQThyATdoy2JeZLg
	 pZFOzvMxsg32ptXzA7Jo0cgz/4NV67uSBrLU0eCQgxytMtLI+xEGVPpQcVGnyT9NYFR7U
	 iF3VQ3NIQdmXrenQIWx4IGWFcmVZTDaDkoavpQXSbz8jcLHBpNkeeeU3kP0Ba9Kpah1m0
	 fdc/ZKp0tFXdZ7jiDZH/0yU/KZh7i3L50/2i72D2bQW1cv5dWX0OU0bxYYuniojWT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kEr6F2k/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E2D606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E2D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kUnXkfqp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEr6F2k/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWOw2956625
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=; b=kUnXkfqpdh29MfcT
	POrPfTkyjId9ZuI/B+esKtYgDqG/i6QxnQZ2RRaOOrGVUNdF9EhqQCg2xzJuds8w
	7U82eWZIxlvkZOLuezHrPQxTcx5vEiFfGQy93vivFiGeJ/Cb6i98YZ3AGasUUKoB
	NEKoRjgX5IUEK+69evArwxUTdJy5ElKsy7KDmN4jTJZAk3P8IxPJK8z5TnSl6nDc
	GKT/Jv2KxSRoJPMXxxbET1GcnsOG3XqMkQh7Y5MdltFu3vOtZvl1JFYwKgtbv4pk
	9B77najUZtaMElFp+KVjQ5tXJvUkm/HZXXUjeQ9cNnbHSpB8jYHs+w6g4dEPhMTY
	7EGVqQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2p79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so19384085a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986690; x=1797591490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=kEr6F2k/OyhE5D5654S/frhHNDkprasd0o+lPkfP3PCJTlBb7M0cIcuU3ME5wu6v55
         AowFGal/HOnU35JbhDD77KNRkk8B29MqD0qbroniR30QjOeznz0hpEVPwj4AzsvHSf5k
         2ScjY1F6v5Z8FxcWc4IeGss4DG4xrL/v+sWB9tKpNkQJONetOvGGF5ymTcN6DrCiY77Y
         soewszW+hhcSJXx8aCAGeRCDLB6DVzSpGLmelZ9cQhlpyCX0rKrLrm+wJzBdoUWlFu/p
         cpNdzDYE36HKlN83GVPnuE9Me1pXQ4yv98EpHriYzC2UxXS4w6vP10AaIc+4KSAgfRmz
         0WSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986690; x=1797591490;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya7cbgX2Z5wKQwPlCjz35aPXTJUJKhmt6WwaDaxhRKI=;
        b=MyzCCZ8TxK9Ibys8rLa+z2BgBodhpvGJ0/RmSXKn2fXqKT9XMDDgGfnjC5DmjEpGhh
         3APMcyDlatQAU9eh9rfw3xZEUnC2MwaWD3vY8fCRrZsBb7O3mImxtbZvvGkcf/F0cCSr
         laNcythh9aeOSICAzDwqzAoN54KCkpXysU0j1Nas+2qbuMIamS9Uqy1MkT9gse19+cYd
         +lD+KumBAMmVJYcB/po+8hkii57X0wtx2eEUpZ5Zr3+ROPA/ttK6cB/CaXPcSoC4Lke6
         KwkTTPjPHL/s5RiuynfUcW/R9o7Dbb4BAYN4TyXhTzQrp/b/YIgQ04t1n8btzclL9lDk
         WDOQ==
X-Forwarded-Encrypted: i=1; AL+hErGnqfwzIqrA71Io2MuwZTUUSp6LsMc3NuJpO16mKWtnkh/kZwg4SQx5lw+VRoc1wbQg64rV4g2APDWyxw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Hfuo9ek+U/8uw4PWGvvx+5GkZwRMtnCgaXtHFzS3+4aTBR0t
	FvjM6KutcS4mCRTswWjwsO5kN8XRls84kGfg240CZuKzR+oAY3ISiK9owIgMjae6Y5A8ZUjsuwP
	gkSn615Hli/RGfHCekXLGeC4MQ6Oo3KqLli2hKO1v820tLIXmzs5xSX7jEC2vCMujZQY=
X-Gm-Gg: AZFdTZcXAWgeYw/tZXRMns0pXStNYGWx/lH9a7WDXYrj0f1eSUBhKJluCFCPTcYBVcn
	rzdfqyuiDf8NFuNsiqYOKI3z7jSmIxk4cOWPtXVsW/QAoA3oEtSc1VjBXmOJQOTnoD51sR9Rc8N
	znP5vKnFScyyYU1y7EXDYL6vQoHMFqGsEFAckxYYceKAA0VVE9C5lMM6appGf3poajDfH+cndmW
	tboWmGJ1Up93KFNiAZ4jZxbHg+j+K8U/O2ojP6UzwK2iTDSoG8Iaq9uUP9prr4AQCT47yxylXK+
	33Shwt9M6UzMOXFRCexCq8eLs5hrPElCe3OSEOHwfoUp+pG1Z3e4edhhpFEFPbPiAcMjlOrkHDT
	hr6ip8pV8Cl/S0BqZxdNS7iVkVINglvqyp/2PozkDHSFC/jhsdTLQFCJTaEIsZiFJwCU+JP8=
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302896d6.4.1796986689988;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:922:f0e7:5e5e with SMTP id 6a1803df08f44-923e56f22demr42302546d6.4.1796986689343;
        Fri, 11 Dec 2026 02:58:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm67506966b.63.2026.12.11.02.58.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:08 -0800 (PST)
Message-ID: <b592d187-4495-47d9-aa24-151ff12415de@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:06 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Drop the
 overlapping AOP image region
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-1-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6V4uEvbDyNsb
 Nnm3gs2k4le2Maz3s7B2XkSYTYPySI10eRHvrMDNrCTMQ+N4Df/cf/6ITplzir6RINBw8d1kJHZ
 qCh5lT0ypV20mxnp3wykpW2+XRxmQys7hZmeqfNHhqIh5dMtpUNrl9aprZbkDQH3FWM/ydKQzvr
 ShRW5i3wOWz2pvuj/Kk3SdG4dwWRBpQLGxbo6g5q4N1/Lbmgd9qoI0dXGWNN33dzgDkwL4clSOk
 U7G+JLlp0fdIBIx2wT2tC9TxKePl1E1GZqTHpvhoidJeNCt3GPmIGBJq5K+tfiPvMQJLPwlrXnl
 tEBsFx54HelSUYL/Zc4hXb6NCNQtYkC6rW4MM7owiFs8k6zixioLxODo+BmLE5UJzLG3KlzfrGo
 j2PmY6zizpoI3k16tDGEnSuj5B9znpnowuWAsz4Y5Y+j5PT2L9R5Kp6KS4vrh5jaey+ZhZEGOd1
 7hAhTprnjhzZy+g5w+A==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd742 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xOfRrLWsdAW57gVit7sA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 36JSQvMtVv0_2joxFkZ6COF3gFXee-Xd
X-Proofpoint-GUID: 36JSQvMtVv0_2joxFkZ6COF3gFXee-Xd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9rqBx4sW620u
 VNzuleLpySFbnJ4cDIzEPHH0h0Jb9UtOfW2OQGiQpCvf/DhR5vlQwQJndV2I7uvj2WZT4u2mQBb
 AMWOR8NUGqyKyHbsTgWUxBQFgDcdhL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The AOP image carveout at 0x81c00000 lies inside the xbl-dt-log-merged
> region (0x81a00000-0x81c60000) that sm8550.dtsi already reserves, and
> the kernel reports "OF: reserved mem: OVERLAP DETECTED!" at every boot.
> Drop the duplicate; the memory stays reserved.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5

This tag is deprecated, checkpatch warns about it

> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
