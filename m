Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799721;
	b=LhlkSGDNw5YdbF3RULXOakSHInp5I+PxGQvqMMy4wB8V+hEzNYr+6Yk+t3RRYmdSvS5D
	 Tb+qu3v8y8xxuZcVbdM3dwBqDUzZNOyP5fSTyiQWtWDtow89ZhAXJAasV7RMUKalcHDqP
	 9Q17eF72Pu0JgB667j9E1hxO87PYDvk9NvgoLVhw9ewiKtTJAkSID8GVtINmpSGRfzu+0
	 OjoV/rMIfsntNEcYP51OJIriAveL4i3XYEao2bjpzc6QC6OmNWiKYt6ksNpNWryFSk/pu
	 cnmRNXEUCDC1IViBh6zquQjsQIuME4IQ9J1GVlUtWqJ7M6fbEAGwBx2NbE05/D61f0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
	b=VPh6Zf2qEhRqsV38LpJ9urbWY9vIUXI1LMMoINTb8ijWwMAjcgFff54R56meInKRzhsf
	 tL5m+prgkFN7pIxtRCFJieUQFRoQ7t/+TwchCopgfKE9fteKSKk76UGEJzN0lx+Us2Rim
	 exCq/1wViMQfgP79Fffwbf+jvXnYXBye6H6yhu2DFmKqPLKpiBk0YleQ1c+5plMJvtjkR
	 iq4FuNHi0eb7TPHC6Uf2sGptcnG+Q5d2AMGU9hW5MZmIP4N9SA12PaAvhhXc/5qvmCVcf
	 UMJPXXXK+THfwrYv5Vv432WRH8SxjZ6uxIK+8lRqxo4ixIBNCMv/8R+5SU3BJwnltmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48F0606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94MwT71909505
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 07:02:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=; b=YBQBbCwYrLLWgMtV
	qn8BafYO4ehVlUdF/KmXdKKblXi2AXbZvFXvNxGtZwOffJ5qjLnAI9DQ0TjuhL4J
	qWgSFXvGXD+S0pTB8b9dsFApitp1GUKJvyhaXnux7Y+Vt/DvSlT76uxLti3ZTllC
	+acBSk+dpJuemagZ5usYoC3kXZnCJwKcDTAUryEU+zJt+zjnYnZANkPML4zYyvBO
	46p0QPIlzoJA3Gu/Qty5TxRQPRHswzBWBuJNNl7KRI+7kIW7q4dnvD2+QiYJy/Dd
	tbMTf+spLLElAWJl+c3/2jqMeIT+3ImCi3EWQ8pI05X7W9cjsVk8aKdcWfJhNXq6
	FfZ+4A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf223mb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:01:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso6566925ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799719; x=1797404519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=YTxClfdj7bt9EyAfN6kJqGjoxcCE7MtHBnXbyz2EMru8c2aO0L6CIMQNDczRTTF80j
         gAQVqor5BXbRRxlzlDNa9pmR/KbnWnVT0rtIwHlH7mGzUU800iENVTawLvA+mi3qDMhX
         6K6/QZ04goW3o/RNmIpxRVQb9qJ6sqYoZHe6OhHHGlYeKoBvKfPxCcuM0KmPxuhkVPRr
         C+8wr4y7oJtArUm69aTwlt5D53CM/7+hYC29TS1rXcKa5Yy1BOinZnu7jKyIrnwGWN2f
         OsuhuOsQY7dgRYmngRBYu8/ly7mmcd3aTco1+fggEfko92xda7bk+RaQ2DkUzsvPC7N2
         F5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799719; x=1797404519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=OIHaOj8T3ytrmgHbnSa5ao5AnDZpfAd29PJdOOibLo5pbX6M+oE2B6IMPgPNMoW1s2
         9Q/KAfNMTvy4E/kDQF0qNYPcbM+gL0vmVqlaRt+JDh8PN4pX9e18aRJxP9zeEdvkwRwl
         8sBzWY6C1jLYd3o7WO/P7yXW1EtnUtZm5wnPsH9U6Hls3HLjEoZMQFSrqtuYPBqXEyyi
         ZLPDLACiQEh87l1OPe5+3vTyMMIiM4SNhfYAIhqDbOBrNPtJ9lkmoQjlnN6EMTdeCUiZ
         hxUYZjx6f1Innhl4erRZ8N17yYVOGGSMj6iaCSSXFj3clf5e1iIZQWb5buyxJCXhmcxS
         wE4Q==
X-Forwarded-Encrypted: i=1; AL+hErEXXa0xqvQeOPKgXUUAD5FSrfdZDoQcg2BDw8lV0k1zwHbCGFdLhSuqsupiIrLIEa6cro8Mb1FRa5WD0sM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEULUuusdsj8awNrLNgv+IrLfODaTZa9NW1TooGw2y8TZnQ/wPo
	UNu1dEHqoA2ipaBg3habBxEyBxsc1NRO7Q2WesZJHMNdyDGOcTM9tBi5EBdnleQBvym78N36hCT
	+F/k27lPV8kWdk8c5+453b9syL7kvwVrFWfRjmmDRA4OG1Jn61e/Be5nMrHtGdhBj+s4=
X-Gm-Gg: AZFdTZehoX98MHw61NKv7wm81dz5NfuKrICcE99bPVC14F4P1kIKn+iAWPfLLmK4EFJ
	l5QDIKWT49Dfby1c9dUK+Q0YUUJZEn834PziXR0t1mCzs8MO0jUM04JwYo6x/2DKHq/FEh+zx6r
	EPNOay0U46WrLW60z3uE1Rk5aIm/jC/deg3daXC1VbadElkoi20/iMTNnOsBaiZwzzXGWLQWL+0
	CvuhGPNlcWrtLae9mjPrJ/LUPbLCtjoGuC/rQ5XrApnK15cHZgL5wqfNkNn6k99Ysgobuqr5Y9M
	nMVR4ETjH+P+WEOTgcvcmZzpULcUz1wr2/qBLDGapKr0he0LjUquX+goETjaInlQligU6IAtnef
	cOUHkqjIdZ2S02z/PweVSq8/eL+XVOiigih2gvak4x66ZB/cpJhS50ZvNJnGHMLYKnJYaISbeiS
	Bi
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790625ad.24.1796799718996;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790195ad.24.1796799718477;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Received: from [192.168.1.113] ([70.95.17.228])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm9721345ad.4.2026.12.08.23.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Message-ID: <729f979d-668f-4a50-9794-cfcc8301e6a7@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 23:01:55 -0800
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
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new
 csiphy_stream_on()
To: geocausa@gmail.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        bod@kernel.org, vladimir.zapolskiy@linaro.org,
        loic.poulain@oss.qualcomm.com, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        jigarkumar.zala@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        bryan.odonoghue@linaro.org, linux-media@vger.kernel.org,
        krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org,
        konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com>
 <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
 <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Language: en-US
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
In-Reply-To: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1q6_SBF6uauO_LUdQBd_RU4mHzJrxhn2
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18fce7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=7xfVe4b1fJH0z6AxzcO0TA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=q8_Xy4whjInirc0r5gQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 1q6_SBF6uauO_LUdQBd_RU4mHzJrxhn2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6Jw/wvvjhsO6
 AtL+V5wtExYT3Q0aEsBOOVpibmTLjD6bZxa42V4crJ8u7N2/TbOh8RBTGL3qs6S6gvrwOcAoMCK
 jPZJiPNnzVLjaEIzkyueCAMIYgyka1fwsfL2Ht1FGttgfzAHcgM+XBiUlFoc6vCKTEUNABK9B1d
 Ot/7WzkF7gKM+P64/KqrL5c5++LdjEOQhuG2KbSnYUIxUVQfwC865ZvGbC3b6xkbNfH1+jG4Zbq
 dwPFPQm8a2xe4bP242TkqZssoiz0z1EogjpVpF4OPmzzfBFvmOcmWZlecisBt5xM362jMEfaW1R
 FdkUCLMssx+YAAYSwHyc6DaNonJxozbmfv61XJg+ILAgpcjXH2bXNWaC94oDFwWo3EU1xa6OlH7
 PR+nAiMiov4D/hBGl2iq9I7DIe0A4C4gxbPR76/LRj5kVt7i0yC/qg91CfDuMr7rsKf2Dn1sYdk
 VJjpDOYLqF6Dz48HxXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX/cpSExzBCcOR
 W1SNKaxr46udLpVPUdSOR4lLl50kO3jxN5U76DIdbZaM+gJw6mz6HUMkU+1gsLJE/5tDD4A3gCp
 TttPHaC8UsWigEM0CO//LpTWyzAWTAs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Hi George,

The next version of the patch will be uploaded soon.
We are awaiting reviews for architectural changes.

Best Regards,
Anusha

On 12/8/2026 1:28 PM, geocausa@gmail.com wrote:
> Hi Anusha,
> 
> Thanks for taking a look at the C-PHY fixes in October. Is there a
> current revision of the series you'd like me to test on the Snapdragon
> Surface Pro 11 (X1E80100)?
> 
> In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
> CSID-680 selected C-PHY, and the rear OV13858 still captured over
> D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
> to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
> live register trace agreed on that rate, and capture worked with
> those values on Linux.
> 
> If you point me at the revision and its base, I can retest the front
> camera and check that rear capture still works.
> 
> Thanks,
> George
> 
> On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
> <anusha.nandi@oss.qualcomm.com> wrote:
>> Hi George,
>>
>> Thank you for bringing this up. This will be rectified in the next series.
>> Overlooked this.
>>
>> Regards,
>> Anusha
>>
>> On 10/17/2026 3:48 AM, George Neacsu wrote:
>>> Hi Anusha,
>>>
>>> One units issue showed up while testing this on X1E80100.
>>>
>>> camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
>>> frequency. The media documentation defines link frequency as the bus
>>> frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
>>> also has the factor of two that makes the C-PHY symbol rate twice the
>>> V4L2 link frequency.
>>>
>>> For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
>>> for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
>>> mode programming was also observed live under KD on this machine.
>>> camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
>>> frequency.
>>>
>>> phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
>>> rate, so passing link_freq directly here fills hs_clk_rate with
>>> 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
>>>
>>>     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
>>>                                                 num_lanes, cphy_cfg);
>>>
>>> I instrumented that path on X1E and get link=1200000000 Hz and
>>> symbol=2400000000 sym/s. Capture succeeds with those values.
>>>
>>> The qcom provider then needs to keep those units distinct too; I have a
>>> separate comment on that patch.
>>>
>>> Thanks,
>>> George

