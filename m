Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438350;
	b=keX0mMSIw7BC4Eq/Dx5mrGWRoUYbcL4YvrAXzbuV0BqfkskUcPJ8JmewU9CKQMScWDZJ
	 MigP7VxKf7aqTig4HBhbe9YDL7gni/AW/xvAcfppoRIQUEQMmvY62+QqFIb6LeesXiqS1
	 Y2Y6CWxhpNSuCIPK8zLefUZlLcxgFiQ4O1rjcRuVFK+8wMeELTA7UrHsBNykOHhV/eSfe
	 rjAea5RZMotqHi6KxDAvqJUU6Z+6RpL/LF2r49SxVnhdsS+jrNbCmZuBbXlH3XDtP8J8N
	 HIu6KkbuWvWj7XibWVxbCTc5H1DKj/N+LPXoVgX4P43OGdPyzAp1IExoKs2JulyijBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
	b=EFyqRxl3BKO2qDFGT5HM+SwibpFX+grHQc7FfE17eYrw9vI3DlvPfh6u8q/5y5naHRxK
	 bi8+1V+n7IO8p2hYWbEBkqzhOv6nqqgLohR8WG2Yi+5nVMz9LrVCtqUk7i/cpLcYUEe4/
	 VeMetXkAB4x9VUbNuedI9NnSzBxPmmqyHSPPt9m4fZB2JsoEHnfTpyU5AzN3GBReyJ2wO
	 Ds1v4Ya5KATMDWM7PPQ3Hg63jG3zu+8M+rGGoXixyC/rfhguBfqhO/VmqNiRB33yvqVRw
	 WCCErwEFboq87rjWCTAxTrk7Hb49HWkNE9+LlyDSGuZnbDel0l/3t3M9dQvd6/Qa8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JKrDHo6e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CNpW/ZQQ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4A8606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JKrDHo6e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNpW/ZQQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpFKe2019241
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=; b=JKrDHo6eKnkSwcfK
	aKJ1BV0Ej1mLFBwpdqsYAD8CoOIcoxCb3lKpnYXAAxjK/GMd2kHEYnO/N49r/CCY
	3tDU8IFo4ANRunDlNaWhukEof7n4ZkPU7znma0jzCIV1vz4Nycketw31rSEzW982
	2TlS+3nV3hAd5za1mfwkFryWwquS/EVS/tvWtJgb4RI4UfGdf07oEbrc//Nm25JB
	qBT71cYG2NZIqqwpBArOTBCG3Ph13KRu8IiuiISjTpkHqC3/uRlmI6RfF3vOKmZQ
	9HD0U2Rdv/jcAcXbrgBxZmoTmcj3aiXo7tL1ADKsrzQ/Id5kOQ+S+hpgeovznL2J
	X8Hplg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71b86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:25:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a18a302385so38941241.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438348; x=1798043148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
        b=CNpW/ZQQ84emZ2Yu5bMtG9JTsNSIvp44WKVCzc3plKvPm+VImLJ1wUKIqQ3fFWp3jn
         3y1/UgruJbsrUlIhbTDAGxJPLYC/i8WKUms8imdYKQKbgsgRrjmDiIwhBvzRTCguCHxf
         HSKwS66WxTnE+xH7CMon+jBf3oJztf6ZqE4NCOXX4RDB4vct5XqfZWc2zSy5mN884gJ4
         kMpjRJNK+IjhYFNJ7xx0YBjrYcYjXHqx2X4/CwJir6ebnz0JYDxzv1HK/aoJOK6p3aRV
         HHX0DpfdetGNya321w6CG7a+VjiKwlD1XBNQgrfCjUvrUYDT9GaolpFHcJEZYXJjrcqL
         Ryqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438348; x=1798043148;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5g4T6g6iSOObxiKpDuiQ2mZYWz+Lrr57W9v48/cbJo=;
        b=DQi43Nd9P6Ci+XIgnd/lmVH2FVKAFHQgndMSqkv3iwU14SXUTvYlMhWIBInfXFtuJG
         gU8kRQ9pI1nyU+paGmTYXcasJ8jT1M7Mbfan0aHrPQUsJmNf8PXe4CbQvQ77iWEKOro0
         T6oTKLXYJ1z0SC8TPqZNmXGbhAAP8XKkV/mViwf7dNQBYv12ZKXDKEVm2SoAu5BPf0A+
         ExQcEW9TT8PqgbwFkCpiqn9v0Kl9nt0XlCVvP/AgO/AA1ms8ZdKXuIkrnUiZiqjF/bOo
         NFiIHfU+d1dUGRf7tW+c+WONLU5+qp518RVFTZL+iL9y19K1s35GaMeM0m5of94Z9fS2
         opUg==
X-Forwarded-Encrypted: i=1; AL+hErEc9yNDr9Z43zTFe1vDM/kley4pVLH0SkUzsl5aYb23fSxs2xD/Ciwr9WC+AhfpDSXCFMlkvCZu+K4PXms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVEmzj50rFf3pG9K8IFlepSLFlooJjrAvXOIiE2sKv8Yl+QKko
	D+mSZB8lkC9BWUnvr+eXvpPsytqf89/01nJMPydQhfImzyGORGkIDNJCzzYgA06hlGf7p5StDAm
	x1zgAHF74ftnbxV/oa8AEI8NHSVmx58nAoYiWp5rJdtQKBeJ7e8ENOlnYhb8HBQJQ8LY=
X-Gm-Gg: AZFdTZfP/v4XIpWANah22qXon+ESdGc6JGr4oOyJl1U6E7jQ1r5Ouz+qPhpOWfRYhhQ
	xC52bMscH9qZBtNYS6eK/4rGm2H8r2ze1flsA93NlXILx7igh3nhsfRrx7rKZRoDN4ZdwmAF0PR
	DuFVbCYv7RLBotAlXR3GoXg6HzgrQjrcdT7/mfOkeWEWAqXGJ7Z7z6b7GVAckGZRegwHNOzXlfd
	mscg8akonyeJf0JtJxWvCdoqzCScr1/aUy4Qe17ACC6QnpiU18kz0cLtTxkDn6CF0w/BeQhKArl
	/cE80hGW6z9n25bC5D5zMEBTNNMAADb/IP29KzwpTu8TBcboyI4jrEqXheFu5aCLAI2HAWT74WY
	0Rq7YsdMyUysDE39oOiein/oe9Xvem2JPl6i15V1jN/GrtTWQrWbTmhroLGVKPJkAMP6oxyQc4F
	lYjhICKA==
X-Received: by 2002:ac5:c842:0:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1ab68089bmr1886519e0c.4.1797438347608;
        Wed, 16 Dec 2026 08:25:47 -0800 (PST)
X-Received: by 2002:ac5:c842:0:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1ab68089bmr1886474e0c.4.1797438347048;
        Wed, 16 Dec 2026 08:25:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm95815266b.14.2026.12.16.08.25.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:25:46 -0800 (PST)
Message-ID: <abacf2f9-cae2-4341-a2c8-51c6e4f626c6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:25:43 +0100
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
Subject: Re: [PATCH v6 3/3] soc: qcom: rpmh-rsc: Output debug information from
 RSC
To: Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        "Raju P.L.S.S.S.N" <quic_rplsssn@quicinc.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
 <20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-3-72c91b569a26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX7khyleRSi8oK
 TpPCuA9uxlL4xEDjZ7fFWPPXv4U7qcBOgnIjwMW5IkXNA3ukhU9m7HBoOEcGEzNYktFj99WeL7m
 aY9Rwe/PXP6Um6fhZBN4jX5GhapqZt0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXxRpMBrrmMxSv
 74ZffKzIAvu5lhfYnkWq3GKCT/IootLfojDfCvbuHEWQZ4SOZVRJ/1IVmJYm9FPHCgYXpIaCCPT
 uSQVLklT/6oniHWoCitAjX3SnZTMAatJ145Y7ZoXgfWgkVr17P0e2tjGExGT8aU/c2Vb9KRbqtH
 JwilSPaITkOl7eOba1gtK344RrwaBXnqnT/u6/a0JY0cchdyyM3vpwkgGGGECpQ7OnYgpnClqct
 S071mGgRwYXN8Li51Soq3e1iWhyznD/ephiMaOb8GQe/XQ919u9zgt5ka8oHsBzGR5IF1gS6wBo
 vsN4mVzuL5ZTZDPnSD2zxH6uBXoA1BkhEOGJnayRq71UYRnmYDEEPa+PrkQQthXf+xWOI1k3GRW
 Rxhm5M+dWX3p+7fk3eWgE2r/7Qzw4Ur7IlAeAHyKxJZcf5aqYRuX8kfxlDTKcdSbAufzSd0xc+z
 Dk/mTTsSYg2D9L11+Uw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22bb8c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=LpQP-O61AAAA:8 a=EUspDBNiAAAA:8 a=e0IqhY31oWvgP6lPKhYA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-ORIG-GUID: lZQRPwF14g9soXpK7PwifjMrfrdnIunG
X-Proofpoint-GUID: lZQRPwF14g9soXpK7PwifjMrfrdnIunG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 11/30/26 7:30 AM, Maulik Shah wrote:
> From: "Raju P.L.S.S.S.N" <rplsssn@codeaurora.org>
> 
> When an RPMh transfer times out there is no visibility into which
> TCS was stuck, what commands it was carrying, or whether the
> completion IRQ was pending at the GIC. Add rpmh_rsc_debug() to
> capture this state at timeout:
> 
> - Iterates all in-use TCSes and dumps per-TCS control register
>   state (controller status, AMC mode, IRQ status) and per-command
>   register state (address, data, message ID, completion status).
>   The accelerator type (ARC/VRM/BCM) is decoded from the address
>   using cmd_db_hw_type_str().
> 
> - Queries the GIC pending state for the RSC IRQ via
>   irq_get_irqchip_state() to distinguish two failure modes:
>   * AOSS firmware did not respond (IRQ never fired)
>   * Linux lockup (IRQ pending at GIC but handler never ran)
> 
> - Reports the completion object state to cross-check with the
>   IRQ status.
> 
> Store the IRQ number in struct rsc_drv to enable the GIC query.
> 
> Wire rpmh_rsc_debug() into the rpmh_write(), rpmh_write_batch(), and
> rpmh_read() timeout paths so that all three blocking RPMh callers
> produce the same structured TCS/GIC diagnostic output on timeout.
> 
> Signed-off-by: Raju P.L.S.S.S.N <rplsssn@codeaurora.org>
> Co-developed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[...]

>  	ret = wait_for_completion_timeout(&compl, RPMH_TIMEOUT_MS);
> -	WARN_ON(!ret);
> +	if (!ret) {
> +		rpmh_rsc_debug(ctrlr_to_drv(ctrlr), &compl);
> +		WARN_ON(1);

FYI you can do:

if (WARN_ON(!ret))
	debug()

Konrad
