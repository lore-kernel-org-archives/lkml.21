Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297858;
	b=CBmdwDA2/KykFoARdznLnBir++/DqQxi1DinBG1LQSFhTWWQhwl3e9q0cvF8ygb+xrk3
	 JwlA2TK6m2R/kIEfBW3sqFcWFYE72WTJbEJkFaCUrPsXbysByxNYbpWh3ultm8VTdjlsa
	 Sp/16S8mQip5mXuvUQfPnMzEWyLztkg43xODg/OEP3FkMw/FHAa29xv5jZaqpDQybMFzc
	 IxO2WWn0xWdl4GwgiyVbAKZCKsPTcruoJpbsP4shVKnv1qZpv2cJaQEmJi74QNqaa0s6O
	 rjdTk//kBUGKWEjI3cwUyj3cgNllyMRlzfw7BH09R9kfj4LVyfFLW96D7jT55EOE1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
	b=jmwUgFdEYYy9Fp/OF+vRCRit3QACrWXA7FkaY+ihZR2lsjQtpTUgFW8VL3gX7iIbF4/5
	 Z78XO7Xf+x4ik89z2lwdqtzi2wfoL0jKwDKU7Ot1FhI/pcIQ9wNANVlmePG5WqEo0HtS1
	 sNAFSN3+wcA55JhbBcwA4dHzDBafVrp0HE/IoOKS/wXkHpTYJUY7ew7rSxptGOh0sGfaz
	 k1YUk8aag2uhUIWVa/yjimM5tBmCd5YxjKAJBsuFH0QP3Usqv+2GOvBbTBGFlHTvH0HOU
	 kJc704A7tpxWST7ywJ0DKMceFJHVP8ypPxJLQ/AUs88Ll5sMNYk9nH4bdiGrDtegHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc5pSkpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTenVuOj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E727606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E727606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc5pSkpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTenVuOj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVbB192082
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=; b=Tc5pSkpNkFxjZNeo
	KxObxBiMVVUxIqoS/unPI3Q20unlSy/j1nKDvTQmKQUYilqr2Rc7Xl+jIArBE8Ce
	xnMQZRYqFaaw3pnQEYIWPxL7N0EULeKylL9HPBr1jizQbUQOExkJMsrOej0ElA4y
	HYdccDvNQ5MlxFRGN8ontM1gOXObX7HvGaOBAL6461XojvqAwACvjn06SOutxsQo
	dW61oNdk9/MvclDPzrebJceEOzgIKPFz7Zqm0lIKWTh361s1AinfCuQFJtgNya3j
	XAYSfc66bhzHTS9jtTzzt/ZzvAmVr7YaivAko9ySjkwO3SofNdKwzWMTfJx1OP4S
	RxPw8A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrd5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:37:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so29677631cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796297856; x=1796902656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
        b=PTenVuOjCITnzpB3eFDWSbAwcP6mTWLUFMaPRft8OX+MU0NfH41c1VDwWDRiW6yqCf
         x+Dekh9oW8k2YI4ZI1eY8bVUZkdc6ZKGPGPnmG5E2HWlzW17vJo4rq0n39kik4G+Mnf9
         zzMF79Y5hFuhh0nQ8bujLcu2rwMhBMHAnjaDs1mOmSI2F5jngltyLroNGyTdAolyDU9m
         O+0O8lkab8VXAwXZtDPOS4VhaJTZYXAxex0JiQcwGIC4n1eggZX6v0L06jd2Psc8zd4B
         QtCYRk1OXNy+JrRgwHgSCqH4qmw4IpSIPaxkdKCWMbSKqBycUEvrr2k+mTrOWPXFDkLm
         48uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297857; x=1796902657;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mut2/09RnXhWJwbgkfpUARx4DOSnM5T9jOhg/amhs3E=;
        b=23T2F1zex9QZ/bUnS/OFIR6TQ2EffNe6TJ1wK/+BAGzWqdKi+sr4Dlg0KYEPSOx1Mu
         1NCvHnrRaGcRWm+rIp+Uyh6isbanwFQAHl0z7NSrv9auGua8PlnU+Ej0Y/t2Uc/ywgcn
         LS38MiXI4GuVNGXIlDIbvQJ22EWYp8hKAfCM3crQmjqZ4dvUNFP79ckbK8XWWcq25hQ9
         VNK0FbrgFfQGIGEtCI8blM3kTwYxnUOjqMU16slqEX7dSIjfffsqyAvEer/ux+FLL+oq
         e5N5xgOziAPAStpA4djSQIv1GoK62y9dR8hqjHmROO+El5Z79QdD45kY+QtGzPw0W10i
         cUmA==
X-Forwarded-Encrypted: i=1; AL+hErH0AAycI3y28UmsHaf+cD7mY55jJFUNx5VFeIqtv6SDDIHGWV+J8dpZzFc9PHOVP1wP+Pq8aCbaPH456tM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H865ALRugcwVUA9vmFUKk/oMXIYd5CCzZpnNFKctwC8cKRLzG
	eMFFvCjHDrdlk2BIfW+ViQXw1o53TabxDchxy1sp+MTJ9gZgHeFSVSmTrkopdswLB75jhLdMXAI
	npxRrCztPSTJT03ljFsIi7DOpGSTUoWsnqK2COY5BSLOP43XI27G/nzNgALtd0rgw/V8=
X-Gm-Gg: AZFdTZcyw+72QFGJhOJm/XOVmPgwIFPYA9mYJSgJLmjxpOMw8KTis+oJtLxC0r6qf4e
	vjU02RoVnnA/z/TxcIGcTgZ6TNpj0U4J/5JOMzMICHXXolV3lejYYY3HPBtEMaxAf/i8SDh1pTw
	FAFEs93ZAW9a8vB6KhMnnt2xTYlTYFDCFMjtIjSroN9LDfa4XjzoLsiVOA0SkuvQyxHdWStadXH
	Mmc8v4BFJhcCr0BnMbPB9KpjQw8R42jtlmxAe60sEeJRgPicRKIRgxFlkUz/Z0f/R71eJUAl90k
	hMzAS1NO2KljilaODMI9dIwIiooCEnIHQx05aum9WN5wz2JA63zkI/lAItsnIAqzstfirNUetio
	GEcJfY37jvYqLZvDDZoKl4UWmRGnN7wrkoUvi2wyooAiL4p/X0E9S3azEEKe2cJT/dcgYVw==
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr18160701cf.1.1796297856594;
        Thu, 03 Dec 2026 03:37:36 -0800 (PST)
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr18160551cf.1.1796297856203;
        Thu, 03 Dec 2026 03:37:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc6192392fsm1687398a12.15.2026.12.03.03.37.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:37:35 -0800 (PST)
Message-ID: <4872de51-e4dd-4024-8abb-1aef7694d88d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:37:33 +0100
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
Subject: Re: [PATCH v2 1/2] mailbox: Add mbox_request_channel_optional()
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com>
 <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: yy0jowj009G0LFJzJmvmQUvp5qmmnec3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX59Y+YvYMhqe1
 UT8poFJPIM7+97Ut3Y1vmin2jTkCmRqXcWj493cq5saZrUJWc8rtuu7ABf4mUm41QgCD/bSWlt7
 fQkU1BnhqODL/iHz1I5dH7NU35u11fg=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115481 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=0SVXWF1qVezZXycbBAoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfXzCQM4n3OxNpr
 kT279XYT/Wf0gauN4182MmIDhIniVGW1eWfs96S4+HkRPB6tWtLO1cXjW4kOUMNxemJs6JfEAEw
 QQAQnRd4Np4ZRTB+RYnfjKvr0MhYLGoXfu9S2v+C8OujbFtdQih3GV3rSxAOay6fx2WuhJKmWh+
 Cs26eo9J7gisbU0jyQpbHMeic8i4ExCeUyKn0Jrky7P5wfK6sQ0xcCphdhlzEdorDBcHSo+M/aE
 E4t4+qEDKIxeN0UnF0GX71dpOQqNsoDpjlLH84jfYYRttApgIiX7X9kzO9ZOOr8CAloY+61cU7v
 QZk66e2TqD0aMbs2Zq6QXKzaQ/7oTbxVo/j1HivE72gwzQZASPYbjrjOftPwYMsgqPrxeiRq+Pw
 /AobgEltUhF49EG2iXgYWIoH6E8TaLbIa9xsxoluXfDgbnHcOERI5K5OIpRJe7xww/oN0siByBH
 T0MibIS+7NGm4vynVlQ==
X-Proofpoint-GUID: yy0jowj009G0LFJzJmvmQUvp5qmmnec3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046

On 12/3/26 11:57 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> Some clients have mailboxes for only some of their 'mboxes' indexes and
> fall back to another doorbell for the rest. mbox_request_channel() logs
> an error for each missing or empty entry before the client can fall back.
> 
> Add an _optional variant that returns NULL for such an entry, like the
> other *_get_optional() helpers.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
