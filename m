Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145440;
	b=cEwDSTJxbEU3ZqmL/9RMjz86Sjs2vvSZwe646XWcr/sP6nvN25hxz+vr76XxWrrLfVIn
	 YQMZhIOz61e0D44SVhPYYvwtLzvoNpUxGpk0NT+27AcXYqjNUJmYJvzCCn1Y/KuWJOHu5
	 TLzWjQXdquckZ2mXHDWIZIIparcPaQecNF9U/W9z3P6GRow0hYrsM1MSNid+QdrilERZr
	 tXDv22KviqCp0A/87A30gC+RLmbjdPBXI/kbCl/8aRJwCASsLqEIxDbg//M5G0juOEeZA
	 3H+9vWp9+HfS7Zo1Mft49daZn2/NS2UXz4cRZARtDlbmE3b009ZgNJYywxYrSeQiKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
	b=zlP3dowZuhz87kkLOp9iPmCaAYyzzKwA/3tA+wTW+3V2L+Lx+7YGVB5gYe5n2NbqTePM
	 +Aac3SVU6tYWRpyvxdQDug1I+UVVvdxFC8D7Okrb52ZQY6J7DPik+yqjscIytyo5LPkFW
	 7RD5hSr9gIbGW2FDoksSR2fWC08y5KiHzlYa/JvFsV8CTq89jK3q158F6OFcdUItenQ+s
	 2/Ucx3f3AsnRRNGWaf17V+/MwPg7IJTHOWE4qUEZdnBOtG/BH/yAGqbQAtWX9KKGP7y9D
	 Ng/vuoZAobjogE3UO4JlSZf9CrLLJcyQmsoP6TuZStVH4M5WxUs1RShxfy8Z2d4wgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58F5606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58F5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Zak283951
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 17:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=; b=RTC4wW6WeaEXkRe2
	kecxInsHLT1QKLScswoawofzA/GDcXw3gf7b6m3Y5Kv3GQ10c2NOV+9HMtJoZtLi
	Xvcy8WnZohdTdEOWvBXNxHdXj2qh8sXr406WWq8QXyvedA7Ji3tXF0+BThKxbjbJ
	18jVDTsrcKOnMrMoWjKm8nsmstZ66sznFT/Twg/T4naOrdVdAZ5wKjoqoPfiPogk
	xv3jLWrSjIaXGC4HwZuMm333GpmmyLfyf2ONJ+UfMyPHul/z6XWj95UlWhfk0IBi
	ItRBb6GovGLbolS58/DemzVgr2esPV/4wCWDFsGNmNzo8BWI47OQDPTzk/AY24yX
	z+adKA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2bt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:17:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587ffea77so3570410c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145438; x=1796750238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=CbEDq+sHFfXKttFAK1Z1i7NoITO3bvdFf1sv07b7AJZ81dutKfXgTsB5JJK8YDbHsp
         xu/DSfz8oGNMiFf76MVBba1V500VwR6DLsvFHPP8z68kFmOaNr35DdBWfs3Sf0XhWEPz
         GhQ5p3bn+ufqGRN8dnPXzRxuJb5Sn6j1pH5YFT0/mkJkShJngiSPtKJA1xM+CAj6ywXk
         /TMCg25c9vcM9EZW6NfAmlcIWEB5SF2xA8N7ZSCWxsaA4fXBfa5vMOAtKZpuofHmLpuR
         Btvqg7Jkfp1uppmKtED9kZjtTvioZSULpO1FG5qxH64hVpNuxZCpbvlY/YgaOp+gabI/
         7XPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145438; x=1796750238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=cyxYkUKhADpKjrrz1yyxnzRB5ilIHEsSittgHpFyOpqODozDB9yqgmpCse2yVPcBN2
         aRS2pRaKFbBmOZQUMYodJMZ3A5eYu2zRG5zmzB1J3fq7dOhW6mOdsPtK5wSS565dKAM/
         cYZU/myB2CoSUoySIdXh/vS1TicBb2Iwr075a5MVnGd/gtWm9v0/77zcxSPVh/KZ8VgR
         M9Q84dHecqdflFoTXn7WLhqA0NRPurbOCzUEonADm/tmU6qKAe88VBETt2+1/gdzoojY
         GV1AQZ/8z6iFJeGykdPjdoPxzgFa95h0zV3Jg72eRWm5bc/16hekY5UQ9Yt9r4dt4DpT
         6kFw==
X-Forwarded-Encrypted: i=1; AL+hErHLmNPlBW+FZAiZUqcYyxO+xYU0dCEYeR9XmXQheE89WTuG2wy+grnLGOzudqg2Z26bFp1ELag5wLQEZEU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nh5qiafa5RmtJ8slV7htq2f4bJSJ6MJK/GgWfWIlnMmj8VqQU
	UFrPi/f3Z0Cs/YwdPCj5oKrdHFRvbUdY3j2LB3YuBdWoZHKZulexs9mozzB3+89GSWtLTwrdimp
	2mEpcio54zGIrlco/YHqNfewsdeEvi1jIVxkT7eFQrPmamzKeHE4NnBjpZMW0gaHTjjM=
X-Gm-Gg: AZFdTZfXTihGGy4xI2NBrwlwl+AwhMz6DA8f+7cNvfC06StTCT+e5+M2EynkEkwwpcG
	eGD5q3shrYetVSIXICsDhRWRE/bOQgJZgS+T22NkSsmG291L1PYKFdL40fk3BsxWDiRAu5bfqJk
	bJdlG3WU1fg+mBDyRZM0zCI+2RuVKJ2/dK0iHn+52bB6BUjd3iO0LGcFl2DfybfQ0mFfZLj3YBB
	TnuBv2G0MRw+LnAO7tabqSL8N3A0A+qN553LjSnwHnFSZzTZa7+jqNY12ujk+RuFIwl5CXEqz/+
	/soXB6jpHAuXXxuUtsDaR7W+c9QSzk2tRxmiHgxsUGPQYy+6JK2qanrvU6VmchmeROMWYbm39Sz
	llR/AKpOUG1mmeM2YGN9gLyZTq5FiB39pkCQ+wD3HCfIuJVbMPZ3+mhyF3/SBAXQIjr9rcIIN9Z
	ddGY+yPsDh
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894641c88.7.1796145438169;
        Tue, 01 Dec 2026 09:17:18 -0800 (PST)
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894618c88.7.1796145437628;
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm135578820c88.14.2026.12.01.09.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Message-ID: <74513207-f095-456b-80be-60be62f6477c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:47:10 +0530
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: f-4ogdOyJVbCUrH6X8bbl8GNQ1dm08Re
X-Proofpoint-GUID: f-4ogdOyJVbCUrH6X8bbl8GNQ1dm08Re
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfXzjh86x3rONhI
 wrnHR40koDHwiVWMGPvoNA76g2E7+tkW4SSySZdOti2UDJcEeXMj8oimxnAmj4+fRMwVypfPPIW
 Z0P2G4tqn5vw6cRCL927DqoHOnNLh8CmyLr0rY4d5yZYxcmrOAnigURJr9gLAFyqAnQMO8PX5WX
 bx/Yd2RgOLAY2jSkoO5rVOuAfpi5Dqa74ruo4hkQkiX5hRcoUEg+vMPLtyP+KksqWG3Rv28FnDP
 y8AxMeLxNmqVXK/2q+pcDTVfG3CzqmtEm8kLFMih1GBerJfblmXPIS4lqJ1Qg8aZKrOI5XVMHFm
 +v+DtpzUQcWaclbwnZZHJUJn05lHi54sdrW3aKpGn0OOMkUbNm3mNeFepaEU88CHINlEWzcyJFr
 OH0oF+0O7M9NA0Kd1ixFy7HPGhEjVYNQqjfL5NpgQItCup1C8FVWL6hUgdj6aktoK2mLD+dtYwh
 8hoG3aLhn4HIZqTsQlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX0rq6kDJgyLmh
 1Iie2xd8bijbuU1grTw12RSWaPjmW1rWoIPTLO0oIPP1L0s9wm1RTWIe+e+LhcSMewgx+WWHduF
 972wTA4QObCs1qArqnIcLMFKtI23uwU=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f011e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3hkW7dRwJiOPY5t7F6UA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
>
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
>
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
>
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---


Tested on Hawi/Maili platforms for WCD headset Playback Usecase.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Tested-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad


