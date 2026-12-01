Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126405;
	b=gvH+haNDhka/oRAodvNWAsnxroCGn+6g1Ssvlbjj+ajvN4uLTrt3R70fqkMwQAwosgQy
	 hcqESDp8Eu6AAZ4se4+6aYa7NGnlw4PP4eNBVNKbak2GT8NDRg+VmCEU88rwJcTWrHSu6
	 l7GcdICEKYuT9uurRDf0yQtp5/t1S/0nlCjczyn+mkjfZIzQ3lOinquXuNd0gcO0GYhEI
	 slILE1Lj3qSH0OqaHINSXRNcK2KEaOwI0C1mqXP1Z5C9sgiY6ety96IZupek9Z6EYTQiW
	 3bpkvQf3kVzJKSjTf6XASgNh3yceZj8cC2A6UDCRuGjsUQbcXptRL8GquixwN5Ddt7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
	b=w8mRnPKtzIXSijYNd/40Z0s8oRykSnLa7ShYJYSu26VIgzhSMi0P5nGwvXzHLRwg059t
	 r/z8T4EwZkszcFpwkecFVzOUY2jepxH1Os4s4EFylAIchJhDb9Ow6qoBBzlOsnIYA1kzC
	 V+YVXZcEllryq0x0x0MWXup9HCVYfNfZ9THcYQQ2MvAlFBhYLsjWY8STbvXZt0988RtQc
	 0Gf3GKaAwFFLHvy2ka2kjA+sJgpEpE7Nm8XXmdoT7vP01AhEj333RU9LjjoEg4n6QnoA1
	 IUx41CP518hKgoUiX6knFpdu/kPnOmghKgbmInZbUc1spd73IXhgdgcRJGdKZwFHx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLEdgvt3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjZ3Zw5R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53565606A333
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53565606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLEdgvt3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SjZ3Zw5R
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7DZ1099027
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=; b=kLEdgvt3cNEp/Xl9
	WtuYISMUtuzJvTjWv/9fBn/IySQiq4tt2oVUpESuP2ZzW+ZEvojabr1h4sP1Qx6h
	zYNNgzt7/0NVyRVUqR3I+Tht+CSF5Cq36NcyOoPB4YNOOfOc6WEjR7sdy5pKVN38
	D/U7MLZxmTvI2TfqpdGYch88LxcAO4gIMUPBNTSJVLPpvhKzKOlc4aAE0eR9Oem2
	t9O4miqiq3MjRNelHjz0F+9+k1JTYKCCkcybze26iTy3A52/bparogrWNj30dLle
	DoXTErHdQ2mAy02kQPZu5ntn+wOZx9rNXg8W0vHjRbDq7rWYLZp+ftgivH5ru6f+
	DzXmAA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg8u1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:00:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so108110285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126402; x=1796731202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
        b=SjZ3Zw5Rthue3xzsWi686CeqVxptcOdK1OJp/g5bdZAAInlbfu7/YFSZIh1OmmFpmp
         6p/kEUA0lX+Vm6pbd4moJtmuQDo+0B4SlHHG4IYYgCiNwZGlLV13e6wuchP7OG/DLLkS
         28UJu6r6/hHcrZkdONlXSpNVBDGIVHmPPZTXypUF8HYq0Cv24xC3d5YWfwIOT28BCubc
         GMZ9RxJBcxQZi+KImOjXOJoKu2TTMQ+A9DPuhi31rpNDCfMuGvb1xXAQ76FsFQ4k9Pwt
         o5OhWb1WNrv98r2C7EhFoH+RF5+aLTbBmYAc9WupApz0Td36N24Lqp45VW32H4B4T5bK
         Lcbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126402; x=1796731202;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPIBKlGAn2cVR2tszmwrqDIzgF9o6FDxaiQ1bhayLn0=;
        b=tMmH0Kff6DV6XXheBNsNw9hXYmCmQNNmbTiPzY88LxOIUTtXoKjDp5rIMB3ZjBiojV
         HCQvIzd3ABImGvZhQrA3lDRQ6r2mtiJ0jJePWFi4Xkq5+IgwpBP8q7OD90T77uVqumQk
         QMQzHGaLQrBiJfASkV0qJJTBaD5fNzCQEGn3TkrfUnhJ1CFbergh7vIcMWKqB7s0niEH
         8GeKhwUpcKJXxNOSsX3TI6sANP0RzrjG5aM/lIgM9AAjqLYXwQiz65LPFrmzhCKNFPhL
         WVFMSvI9KzmJPKBC8CwkeBN2CMQV3nr8I/BBCXocc79hxsTMvX4xn1z1nh6MYrXInS0N
         L8Hg==
X-Forwarded-Encrypted: i=1; AL+hErEqSnOPP9mJ+Wc0bx33+hToNN5sjF6sE4uiIGgNf0MS7ov0g+yKqOyYXgugWd1BBZvkIM9mclmgClodM9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OyIgbfmi87iH+IqVA5GZ2qdjS8qZP9MBtQlMDpNx6w8xzQg7g
	/5rRYq5Y48pmp3y8ImEVRYvZSxD0jBYhi+JYjcm8JN+jOTTBYXmWUqyiur5KgXZ7mCT3HrWjY7L
	tqgpI+cd0E9liQhGtJmNKackSLihPEz1tN05Zwc/iDC2BsiroZcZVFAcWGKxo0sbanp0=
X-Gm-Gg: AZFdTZdoqKjAUzt+hEDRBHT0xJ7ITJaFq+eQuQTcpyx4DttEPEITLLukQDfGGusS17f
	exmln5Qt0aUmZvZlpBWcfjQHTqwCden9tUZBfH8qAVG5p2cXhOUqlSBeEZqVLqlXtkgnYBsNWDP
	RrGEFaprS1OUCVucHi9XqNK8s6UlHGRP1jWKt9KEKkgPAOPWwm59b6WzSCBjcYQG+DQX4yK5IV5
	vA2rxJSGjrwYLAq8rA1RAhvBIfbV9vGv6djNj89pdKmoIbLBA9B1YL2c3xs1aqXADL3TLQKrc4S
	oJa1R42/6GsdE/cpkskPFBdEtUD7ch7erU7Ul1e8VU+aHKTiv/w4Yjqt4BIZJh99rfzMO+prhz3
	81/Eb8Z0xxW1dHfgx2cFDWqNB4Lho1y6QLCucYGZNeNncpTi+bVMp369kenDyl1pYyi/wXA==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6691651485a.4.1796126402438;
        Tue, 01 Dec 2026 04:00:02 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr6691644485a.4.1796126401893;
        Tue, 01 Dec 2026 04:00:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00232sm1282307166b.12.2026.12.01.04.00.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:00:01 -0800 (PST)
Message-ID: <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:59:59 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8ZUn-zlSakkORL9CZRIJGsYswwXGy__K
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eb6c3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Knk3v0qlAAAA:8 a=U0qAKkxXjY0eRmV3rt4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX9V07hhCW8C+/
 aNzpRQ8+AP70KOZlqsFuzlFvDMiNKr/YF5ZrJ8IjCDosuro1TRpGliOYOQMPV+yR0MfOAoaENnJ
 3/bwMiefxF4ZCoVEAxuyucM59/cciyqtCKKnodiFfthBHQQuKNpC3eq/zzSCPCbaem1knHDPQo6
 JIQIQmNjybxO7UZiKscVWYE0Z9z1fgGs9BqJoIVRO9bN68lsxHphy0U9dkxtWbolGR4S2IH4tGo
 U4MmNJXq51JbpcnnzTz3SSym9FHzxFKSxUuRKSC8UxLKtYkxyh6NnSR2wfBZ3Tcmpg6QAOF1dSP
 Pe3AFY6g+OSH9tDROM3q33aYx1S/Si8BeDkk+QMLEfnXycnJP9H4MjXLeo0Kv8alhCTvVRRhP6V
 YGnI+7mGJ9AVzL6mNSrE6gHok9/8hzkcx63FPhvl7/X8T02BUgMclI+pVFGwTIUG+/RAiwb/cg+
 NEaCXheRB2H51bNj80A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfXzEHlMKtisIrI
 eHg2/1eXWZc5nfeemUCJbeHsPnuG9+CXUhPbzyqATj0AiMhOF47JWYOMe29C3yvwOQfoP9EEP/N
 1JIGgrrvsYRGlUm7P+dc9A+WuwDzesY=
X-Proofpoint-GUID: 8ZUn-zlSakkORL9CZRIJGsYswwXGy__K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010047

On 11/26/26 2:45 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> smsm_parse_mbox() calls mbox_request_channel() for every host, so the
> mailbox core logs an error for each host that has no mailbox before smsm
> falls back to qcom,ipc. On msm8974 SMEM reports 5 hosts while mboxes has
> 4 entries, the first a null placeholder for the local host, so every
> boot prints twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Check the entry first and fall back quietly when it is null or missing.
> 
> Tested on a Fairphone 2: both lines are gone, hosts 1-3 still use their
> mailboxes, and the modem comes back after forced restarts.
> 
> Fixes: 75287992f58a ("soc: qcom: smsm: Support using mailbox interface")
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

[...]

> +	/* Hosts without a mailbox have a null or no entry: fall back quietly */
> +	ret = of_parse_phandle_with_args(smsm->dev->of_node, "mboxes", "#mbox-cells",
> +					 host_id, &args);
> +	if (ret)
> +		return ret;
> +	of_node_put(args.np);
>  
>  	host->mbox_chan = mbox_request_channel(&smsm->mbox_client, host_id);

Would the above returning -ENOENT not mean the same?

Konrad
