Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989993;
	b=gDyRhbtq/OYvKBmo1blaqb/gi31sHEdVZ7WGM2tGQhfQWyFqq/BAdwNlzJBLATtKLyXk
	 guSivP+2gbMEuRQMhjsk7AnSDyBU5FT4fzixtSFF7nqtcAXCmGIWEMy5PbVQJfhlzWKL1
	 6vL0rszDqM0MINSvrE7dY/d7FHFzkw+t1owOzlUI6i+uXybEnqnNvmHOwt0rj5PNf6WEc
	 SbIUCFUn4BpKJ1/9Fg0FT1ZuEOSt5AAUeU7BPeQpeZIMmoy3ES7iUkr2h19VU7DOQ/ZM1
	 FwksMw5iPzCHFG+h2kXhQkV3vkc58Y8tGgFm1ZcsUDvdR0vmulvONTDnTf7I6xT2ceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
	b=dOAQ+wqhsVq6bVV0izi94gKI3wTQa8n4+bFXLQjAYanWlgrjrxlF2U3JmALGssPYIpZt
	 tt+NQgxsColFRJknDNd0OiGHRkjzcQNfLKZVacRaurqqYged+4UyXJ7dSmgpe/a2jGTWC
	 gzfHSgl7L2bzvW4rJmQKcEH/jdmy7363EV/67gCTT7Ylh4GkrzWWK9n/v9/LaPtLUfB/I
	 AsI0FxajByuedNfGMN9JGIu46UjBDwglAcYTYD2IGdtfaOWGPtZrOzqYRyJP+bjtgRLaS
	 Grv6AT4GhPY3lrUC7TvTxL6oJANE6rsNzTE0Lj9nrjRR8RWLVGOHXncb2sHeRK5Dq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D673606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D673606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5ZY1473690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=; b=ispdp4GkcjU+VBJ1
	GeO+VKa6YTpgd0+4NO2ztVabbKOLAZmMwV/dH8cqydEB6yMj5Ip7SicD7zNEYL37
	cfx44egn5kR1MLf6WZ+pbr1ahrwHgvjTZst9hvhi3rlSPrvN91u3UR1KHZB6snoB
	W8kLc5VHrvmbTRxi9h9CLOsEwdXlf/XoGcYJJme4Sq9U7CDo+7Ehe59Fww9oBHbJ
	7pLJDONN7cCBvWQq+VttBA+jEUCGDtI98FB7xE65TUpNT41U43zuB+oPjL4EgZCC
	mneM98wF9qJkqoM/d6QU+EXzl3jACpYFbytOqHs2EVEW1A45fzL04a4Q6aGduadc
	LtM8yw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf14mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923d08a0c21so1083756d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989991; x=1797594791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=ZEGWejNwNp9LieGPi+ISBpnPtps2DdVmNCy7Q1THzmzhmFVdpc+HLoFp4msRbAvNoO
         lJ570pBiq/qZEA7WHDaSUtTMki6NWsTUok6n2RnAEjlksadtdAdaZJqgTNU9k6N/lgy/
         1KA210Sb4wx4iCsWIlexsoLlaSRlnQ0cKk1ons6wcYjO/N7tfp6yccShfIDHGP+zwz1u
         Kn9h4/TULxAPX0pcZ/AtV+/r52peDo//rYyw1lt6O4XqGcTlWLc8sLzVhfDWl+3uis81
         Uy45ERn9p+Flyj7tbjExuXdNpb31julLB5DulCsf0VbYD7L6c+CIQ23aaJ1/AGtI7RCn
         l78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989991; x=1797594791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=VFZdv8q51WvdlXvIJp+1gAzt/IMyJzxcI454uy4UJg9CyTfqEWBN8dWfqI7UD6IaPR
         PvsHeUzXq7YOmhP2mxz9R1qxb01OJJfvpfph+GEVXP3Rs1cQ0ejPYKpsVGwoMhgDGNnq
         okBG9/BfA7LiBJocYP96hMTcDtw8WljG3hXqEcsRj/FW1nLkBSWqMp/SWVeru3bdOtc5
         GVhkqldAu2XNxAlUPey25NsEecQ9UQZlKo0+TIVdeEZutQEj0VKGzJv3nuru6mwTacNW
         pf+84HOPXVnY8aEDFwExbPB3RNbrFUjLyUHxVrE4via5PGr1mE7gpYx32NW0dXl1kOVI
         O08g==
X-Forwarded-Encrypted: i=1; AL+hErHK4C1ARyGWhLKeN93t/9AL4ceFsxyai1JsMCXl3S4d/1oL/jG6b8BEg+lRdh1bgPD3KlKBbafJcyoVcTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG7eNo0Q3G5sm5mRYblaEl9q/ZIgNPOUqF2oodPVLDR5I+qlXg
	FW+E3dENwLWz4Tb/A7M50+jncC73mICyVoPcC9KN3G1ST3U8ojIHF7343Y/WQxuGonkDeqaHqtX
	tgAbiQ1kaJ6u1iJ+JL7S3uneBp0pYXBUeKpkleGDoV+pQiP7tTjB3/BdIRrJCf+hRt7E=
X-Gm-Gg: AZFdTZd181YEapXDBKi+WeAep2WzuEjMlUxLpw8WJk5R+S3rLjIAXac0/jRzaeW9Mqw
	nO/v6sj0Fohw7eORbJZHMM0IjE8A2/M/Whq0sxyRtALo1EnyfI0pVnK7TxsfVpXwzeniuA267vi
	EPxo8u0HVBV3QhO7vYY310gETg0UNSVdVDXedbxN3hRTalkT9/E5Lzy6XQiscvOw6uGticJjmh7
	KsBq7t7MMt4hXWcIYKZWLOJ4BsVuWU7V7ciyhYGVQsYqcsPfRoz98RIVN2nLMf3tgmhmMOJiMsF
	jmHWe1tFMiTjEGtmSWmksAeF1Ijt9WWjHO1WvRdLWC2LqTMjJE2DuA2Dg0vWBtM2I2Mb4Ig8ZPs
	s1jRpZYkMWcLc0QpYeyD1vYZehvyh1cQ3BCCX90E3Hl91u1brfcwMt+K+EyDloWeW3HgNMLc=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46170466d6.0.1796989990648;
        Fri, 11 Dec 2026 03:53:10 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46169826d6.0.1796989989929;
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aafa55sm76157566b.58.2026.12.11.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Message-ID: <5bac2bef-d412-49d7-9d41-1b81b465630b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:06 +0100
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
Subject: Re: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+8EXcufQ9ssr
 4h73C7WCEzVtqADwvIaf6gDcd1uG+l1h8yI48fzcsKMPU/a7L1UnKhgV6CO1Ojbmg68/YcZmRV0
 nOhbQSxN/pVEO8P3l5IUN/FDeSqc/t0=
X-Proofpoint-ORIG-GUID: m3qkiF-gfhyC65q9m5U5XzD5tv3WrGpQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXybeRli0pL+c5
 Q5qqqxtKGuDBX91vsuqcOBKgI/tpwiRITv9h1394VjjQ1S3ifJgPqwetcRDI3ofvaGY4+8RBB2D
 bB2r9mRKm7zRFjdbImuekvM4KNjSSkkV6psxiWZp6sHasR4ozSS3ld1JgNdoJsoikEyEhqEDu9b
 RmtU/bfW3vCSHvthfTSH3+umPItAr1wP+tOxlCyJeUOfQ2Tlhclxthw4yrOvpum/ZvY/HHFZfOs
 tE9jitlsRUfUdjgRDkMULdArbgqWIyPa9vPnhojjzexqlbgcmxRbz1Zo+6RZUFPKe9pwbtZbH1W
 8Y/Ocfd1C0GdiS62jwDAM243aSXtrujhWROy/otwKC4obAtDbGcX67B2HUI13W+3nkIvqNkVtO5
 a5awB5UZAX05cVxeu/NOsyLDsV7BsxuO7TivuoTZHALqn4/QwGgnn0cmAAB04oiDbmc33idBXJj
 DJeSZTjMtUXU+r7MmoQ==
X-Proofpoint-GUID: m3qkiF-gfhyC65q9m5U5XzD5tv3WrGpQ
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1be428 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sxZLbOfgB03FKy39VwoA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Guard mutex lock at the top of lpg_pwm_get_state(), to make the
> register read atomic against the register write in LED callbacks.
> 
> Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
