Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136214;
	b=aGc1QlcuGH7IZeQLgCy2gJnvfk8DMLNhhgeOOQNq7KFjeoGlUR+87r0anj9Ew6x0UyR7
	 1BGHICHeNlIqHfVZr/q3nd1hIo+4OtcGTCD9whVhOY1nrqThjrHoSZzglCL9rtR0aFR93
	 6wiseirNGPBdsX5sucJXfuYlsJYupUlm8SOR39w8ddr48eNHrWMUxC/bjW0h4NtxKaiZh
	 x8ZcP1YV7h4wHD6SzpaviJyzcgszffHNV8Wxz7EDItuYh2dAABS76hnQbEJpEA8yfeUY4
	 Dc2VVnnACQTLBmd/orzMNTGi4eKqb286nIoFpxRhCWnkmrpIzXXEft0waUN43v3UJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
	b=k/5DfvhIsQdn3/O7EwmErttYM39JYdBC6E0Vi8X1zNoLS9wVkjK6SPEg5dKG7OuqSdE7
	 AulPJ3nO2N4/6nh9k6O3aly98pz4knfSDLwMoEY61h+p5qhncyvSQ7rAn+ynkQ+Xu1X5F
	 qH8Q9cnHI/Qu+Hcig6tJ5p9LgQStBt6k9/3qltERoZOuOKahr6rGnjUQ/pk3psFxwxdwx
	 vRGlTptwff/B9rOQpuPVpCaBuS8qDhY3uLedIX2r0zHPTAZF4AdIIgtyKkEuS4oNq3Dhr
	 zRKuxAlTxYNz+yilkWaGkdQPvMRdsxpJNMdkuM5kklDVWtytKRbANavbMRfPXaMIBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaLPAGK2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB2B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB2B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gaLPAGK2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1hei1722773
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=; b=YdvHPF6v0kDMote3
	qkqZA+Vaf+aaEmTpPQyQ6nFYbApiquXZBEwxQHcNshJ6ctAkoa1kdg5cc//1AETY
	neDrUtJxbk+SVR37Um4KpFPajmgA2RissyNliIcvA/xZy01vLZQlVPoASpyFYdGH
	0o2wlpadi8SJeJ+PSvRVZ8F06SEJ1tsiP01+DmpG+cqiHSnWmwUrfm50u3hcSRWc
	6wP0XdbQzcFh3WpEttsCABUOI7Pax8YT6RCkb4zK6C7GgRqPbMiNDqG8A1sgvAKZ
	RnG2rlhwKcfa2/bSlaYfF70JSAJe4znkUVonERmheElauDlIxgPBpeGo9+moXQPI
	WElGSA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbksgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:43:33 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so562364e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136213; x=1796741013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=gaLPAGK2Elci2SwlraHcUfJIjyOb0ZweMAEPAAIlsEL9dNQZhW7x/uxqSDd1rBShKX
         fx6nlQr3wvoCY7NcT3TN2vCGy25O/XXzQ542Ch0mOZfl49XymmxyVRxVL4O3D1USoB9K
         vNouoTBwtotvqwBMou5LeDZHGsf5Ln3tkFze/KoqpX5dqdu7UmIDZb22pY4UuOukYzVj
         fMsGUS1v9H+sREIrrgYLQ7U8gB6Do6pJ3nZH/vR0eEqkq2Ie6pcANJHzpRlPOghQxmf5
         w2j7ibUrOuPH1TOPnHuCdn79VnY9fTe8j1qw3sswYbJTHRc9yGKGfgJz79HL7rSYcFCn
         kYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136213; x=1796741013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=Opp5BGeQIFSNDKu6X5wJGi34ybbZLxDJLdjgyYYM11HK/hbZn90Att+bqFRwndUeg2
         0tXI0F9oo3kZ7yUJMrkQLU3kRwgILt0vV44l+Rp4Go42r9OeBpZYB+buyYPwjNpeILaS
         xT9/XdXxfSe1Fj/pfpHb/zGkmO1SCo1V2hQjsurC2Kl5jLXmwAqfs2Tz4082NZ+oCPJB
         zrPQTt/PTMRfTcxNWidSSfYaIpdeBXv3EBaLUdrQUdltFBS8B4dJNl3ioTuABrkkEnJ/
         S87J6knxmejIwekXADmxFTiumUgsnjzvkpKttlKnXEzJWmyUEjvtgZSLMTan9C9WcKPs
         sYYA==
X-Forwarded-Encrypted: i=1; AL+hErHTdeXmWDrz6n0WKEND59bUG2YkWWZW0P+qvpWNJqOUjIMDuqNC4024Vkjjfo00a/R5rCC/jZ3u9qUc2Ek=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CgbYdKWELScT70YjEX4DVh8zhUH6FVEsJRptTJtjWA3tNLXFw
	fjJ2pwpjrW8asAcUfesKgR/5MgLaF9/D1/auayaU2/A05bGvAKms8LG20OwFauBxRABaEuCSIHX
	oz6TGRQgs40Tr6P5/Lae2CFYfMPLGNTZwzi9ut6//GlMLWMUbQ39QZjKfqmUqBwsS6Wk=
X-Gm-Gg: AZFdTZdTBn5vGfBi0TubyZPFXeczLVLCT/BGd5Ia13RrPORSMgLJ/Sr+JcCGwlTeJ5c
	TMzGbCM/fVGzxQUJ8hsS92dfX7oXt/YCnTgM2mvWCS7KCYHRc2M0QvIEJuA92dL/Qz9vejxrk7w
	8oMMkEMSBqRwmudHClkq1H3h7UxSEQfHdjAYXGLX9OdiIZyAHfFZUV+8uK2ComlUex5KIv5CfKv
	HIL6iVP8JpIZyc5pW1GHj2Bd4q+SO1LdDJMSmJkfk48tXHhbCyKkDgRehWXcS91oWnOJ2dIV0GW
	esO0aEcJn/+Un7UpQ0iSznFiGAm+DVAgz7jnqaCvN9wG0GFofq9KkOQyHHFfRcwbFWEUigPgmnC
	hbJhYHJnvIShh6rkElSL2oBq1HaGpZw2nwN9UFRLlTdZSWA+8n1DmJ0aqT/sCjwksZ96ltA==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871793e0c.2.1796136212506;
        Tue, 01 Dec 2026 06:43:32 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871730e0c.2.1796136211929;
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1249515366b.67.2026.12.01.06.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Message-ID: <05a05a89-64d4-42b8-bfa7-d0e98730f20a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:29 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: x1e80100-romulus: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0edd15 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=TZQb4TzLhJ-SbijLUaYA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXzbQVKZtEuSWx
 bO0frNTwXmhtqDkDqxnpFElCwAvPCMpzbFjZORO5RzY38Gnv26DibyGPq/y56+NyxhFIc++gZGv
 /bYRzcCRuTDOnszDVtWjQCcYF398LLs=
X-Proofpoint-GUID: g_86WbnQgLACbWbE1eCcpZ9xuW_qGydb
X-Proofpoint-ORIG-GUID: g_86WbnQgLACbWbE1eCcpZ9xuW_qGydb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX6e1BRyivV8At
 rBbf3tg6f0GqCV+jYIbO+rTqWdebv7wX3eClw9HSreSmg+hGD7xMyLJVULFYuyjAQf2XHB5czK8
 g9Vu2Kr3+4iJ+DZZADxO7hGQzkARe2K2bMfaIZZ9tbyr8SNEcsj9Sr0lHiiStf7fohLxGh8ZdoN
 0D0+yhFX09T2c+VRrQba3XwoUBFv6UpWI7qi80GJGsTrRjSZL0JxCUoELf+PeIkiJ2ZDFTCxhaa
 OzmWKiHpkCfxmeNCAwW9PgLJQw6XjiB9oGyzFZm98grG2OHmVgGpcEqVA6E6nC7oiiEDbbe2R5w
 AVjspx8LK54uqHDOi0zQxjYCtTLGvJd0dXh/diypN43jF68MJ1JSRYpqqkxHR+IeruCqPNKDlJr
 wji1J1pyvlG5e0i8HmLjY38/JwhWe4mEBT0OJkrR4//tD+CEScjgd7XtevHfaqsw0n+AouflApS
 R0oqjuRFf+O7ZYMin0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Surface Laptop 7 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-Romulus-tplg.bin, is built from the T14s's
> and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
