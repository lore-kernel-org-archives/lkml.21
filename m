Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504258;
	b=vYhvjFYBwhGl6bzulO+aTNIBILDTA3z5gDk0JUSxd4pS3aAxqXogkOalA4stt4mzKzbx
	 GXb4gWpKPuDE4Z5cKQqBgXW8zKb/12ssTJ3LMld5qo25I8ZWHa0V0oLVG3/sKvKSsPfnf
	 y+rm8+cHimU4gLrGBgMGHyJD687bdA2jIm67+CMstyZ8gFEIf3b7316UQejysRMYDY60Y
	 2zlpp94o/U9AVTTrhUMcNPgkygDdxop7OmQSNDsqveU7/GeGoSa2HnWeQiUJSYB8W3WKC
	 Q8e0ec9IA9GloSZ804LbI7FdskvG8qftaTEfI5TqqrCycS/8ZV3us4eHEZKp40qGt4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
	b=SMht+MD8kZ9zxwEMaHR4B/maacnHbzKZGSbj5zZBXjIiBsml78u0DU3fuODc2GnyGWlX
	 Wo69UI3DLNLHocfJyYxsJ++TjFXSk0dhfnXgTjn2i4TJPaCFzLd/ErrHfZ6XAQHEo9xMr
	 YWZRzsK+VaxOGswb3lS2js8ZEVBIJSp+MorFkf4iHBeAPk63Qym5pvB/IbjeMzvLEcfh2
	 McR9Y9PNd95gqXIV+JIuW9kbSJqjknkrrAyuwGkgDy7FbP4SZ/Vc7KV4mRxo4kySo3JT5
	 taDYfyOeDTkiot9GG/0MWZcTxWW+nbTVM7Yzx2U7pvYQ9UlrL/tmOFCzQhUQPUoKcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AZFPt/Sc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3041606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3041606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AZFPt/Sc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXuEAw7o
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3hm2772848
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=; b=AZFPt/ScxMaDfuaT
	wgdjfEzbNibIBQtHu0VJUAbLiq7m4oCfpqw7/EqT45dH7jXxhgVmQ+tCBTMCZ7do
	l1q8XbGByUbnviqieQ4sxnduARa6vJa3/O+Gs6sPrgbh2oeYIdXPpV0tsDWkmovF
	2ppeh/+VhlxoonqfSnbMPdMpLAgX4/WYxExQ6HGF6TTJe1PsqUEmBWcKH0Ix7I1f
	SGQw5R5ZNcbw8QtOrl8QNQXwKtDUsZnD8Asvzr47rHS0Ilkvm9oLPbPwtxRXjVz6
	ORqZWFfhjvPt9mDE4fkskpGHPfKFmVN0EgADSoWcRJGVQjbN4h3pa9VHgvE5Mqbv
	ZX9+gw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3hf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so1494501cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504256; x=1798109056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=PXuEAw7oKryjBbBoukjivozW7In9lDHa2JkB65GstsVYwbrTAZhn7uLvR1CvJiv84Y
         cpTgfO/kFkX8Iad/7+hmJEw+9KvxWrm3XrN6X6YGXhxOc3cIFCf/a4Dwsqa/hkT9LPhg
         O+Vj0DCoychwcrcUZzU5gXM8BcU35nTlHhHYgy1KIr7mKCJa9/l5zb3cpd8lCeu8rX7+
         GWvQvd3DvxF23xl4wUTgzUptHBrZKEfWL6yf27gAJXUYenhe+ZAZJF2e3NMIVu/18gNF
         kT30fatFUKNjlNw7zXEt3wZC6JfC47/Sntnfjw7fDA7+DmkA2TfbO34ptNzHJxR2+SSh
         21qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504256; x=1798109056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwmPumR2Z7T+GxdTFNv+jglE0qRYnzPBHJnIwTZ02q4=;
        b=OI5aHBtgpA8yfqehKzUG5xKC0G4TQtamz5LH6rVgwKFauj8IC6Ih6Ga7VkoM4YCOlZ
         yiVjBq+HtYAJriRxj0OWEAyZBQmsR+OlfKTGbOdgEkvHZsqVRH+TlW2sPdn9mQ67AIC5
         U+UZHKZf5Et/3u30GSKIQJnOq0vc5INNgaHOcvEFBmus28qA8ksTI5ELcPA/Ym94T0Ws
         AqeWboLKQ6/S6Bv/qRW/4T36/gvPvUbPjFZhV3YETGNA+pazmP2IMBpWN0V7gGq1x9cJ
         TkcJ/mkOuB1n2F00k1xk+SAwVbljVkEiTNjaKeVETiIxMP4tkQ5jYYKiWJkACoD8tHlZ
         6Vmw==
X-Forwarded-Encrypted: i=1; AL+hErEH5ErjdHjyygH4dM595u8hKZQ++Q4hYym8kwxcaB9BiHem+WzHKWEGNSxs1g0CI94OQ+NaloTXL8jybIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYV252HtMbomW4UL673u0D1HnkaURUmSnRlZCj5gX762CYnwSH
	vkcEz8sipm9l/OiudQPspifYdMurTcVfDBQkB0EpWVKVqR7vFhXgMqTDjmcKD1p5ehf9+1IwPHP
	MZXnbuaUXg7WNTExMpya6IdFQx7F1a9T9G3PcSXGM147ZnuFllzD6RKdYWFa6owaTtn8=
X-Gm-Gg: AZFdTZcIM7SHUmNRHxJU2rMESlEg1SkphIcey+BItPgBFFTV5ReCg02N+9a1Hs8Ztoy
	Ak0kFLbZC6gJeQILPKwj12DDZj6awgQqpgJaJbf2DDcsIPzNqZmaWqA2EuIWq82z0DtOvqf+hjq
	gPxGUjnI0RGXd9QOKfc4WdjdaSHXwXHKtPcdZLLpo7s4+rvptyoAta6QO1x8RKxvPsQtPLtB5bd
	cZwB9mt4j5Hwjg0MbWPp9EhfGp3PihuSnRsuXO1Vzas03RlelJPcgwFtyyFANKN+JwSbX0BKFrQ
	jBLCvoXEDaQs44fjrdV9nGWDPQcVBVk0MRNPD7yF2A13xnEOLeeEQnF6qWi5/qPCKGCEncFYhUD
	OSQkeVqXxqe0yFfFxvzEMHwSSoqF7/qdDi2dLbDe2thPdlevE1FsLa6nNvc6R9w/9XoAOIkZBEV
	zFYOb0uQ==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17737121cf.5.1797504256071;
        Thu, 17 Dec 2026 02:44:16 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr17736851cf.5.1797504255639;
        Thu, 17 Dec 2026 02:44:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm2672313a12.12.2026.12.17.02.44.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:44:14 -0800 (PST)
Message-ID: <c7b8278c-7923-4a9c-a3db-93197838803c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:44:12 +0100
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23bd00 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=JrPdWQzYIH35A3UKWxsA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-GUID: vAVOrZOET9712-TCEz75ofzoGe2h3xhR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX/IQtrCKdxXHM
 fE89qXETFKuf+gGhla/X9LJXHDgrHcsWAxISQh1Tt4qZrqFPPdNPjwfgV972Bgk4QvHflBUZlWB
 rSgeOs7atpDThRKRrMhSYzSiiWf5ECw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6pX35R3ZWI8+
 bolnNkq8oAZS2JzcC2jir0dZwiKxnDavuQzfUCMvz7Nl1tt957/ICSVGdyXTRsIOacQH+EShLs0
 IVPZ7IUcF9volu79lmuqCYBTGe5WeaGG6no9gKYpHuXLPlZH/Hj2JMWwAXd4l3WFX84P4E8i1GQ
 e+leMstayLXz7gJqnBkBSy+IvlcSGqahpCO5wwD165OF2dB92wFjSSadIka8rAg7y6VqfJ41Wk8
 i4n9THlpgrzl0iuAYoIYLZ1nsiabubL5zgnkGxwy3qvQzLol++g69BZ7G2+sbWO5Po8kWtq5/H4
 MXXz1dX1cxY6Ai5by1NfUdEUodHNVDDDziE+KOJ92qAL0S2m7g0a+DdPIuvCZQuEMh89U3yNg+i
 Jou7YfHZrToDq3aAiNvUsaMdjrH2dE29/NzniZ9nJqzabwha+XYRaLOPjD9IWOXtAZZ1HY2yaXZ
 y7YNSaXCZpsZjO9Jmww==
X-Proofpoint-ORIG-GUID: vAVOrZOET9712-TCEz75ofzoGe2h3xhR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 
> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
