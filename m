Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225237;
	b=WCnxVBDJnvYANXss4eEGZWKUQy63Ti7AWAEMqXdQ2S2VF1ufasDgnvyJ5CV/QD+1NDt1
	 LnIc0hVUsqCfgzwsf6jyweCrkW+cwUz2ZoEga2LUT3CrA7R4FXivJ/jsdMDnhJqIK2fzl
	 kzeey2y5K6VIu85+R4DeqeypbbjIUGaV2sAtaC2XHbqoD2sr77PWJ2VuoAQVCE1Cn3j2G
	 qGaOoyz5hqDD5LbdzbdXsvTvMy4OfOSKs3dnoz3I0EsLczCM8ZGKGty2rSDPEdPtJZAYD
	 bLrh6dvgxiVR3+YMfrRhRp6rUiepJF6xgALFMtoqYdi/FXRjZrC87dOEEZfMHnqBZUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
	b=kk86es7LAhpLuSos6H6FyXpAZgxDzXi/uAB96d7ywP75pBs7X86o/0Xyz9NPdgE26Sh8
	 WrSbvkuEsnsD7xxngEZjzGkiD+CjVOOe57FPmgrCdJ0Z0Nun/2XMLeECGDZaB/nugr/OZ
	 RKvGU9DRA1ejw/vqgUqLRFg2vc3ak/Wm/MhPvdiYvyosjo7ijRxfAtNJ27rFSTmKhxFL7
	 4nc/RIj+ZeLlslwQOq83224GSRYJwyJDZFFjVAonaFVniZyzLEGFXnMOysVXpc9SXxxWD
	 lm90rJrfbGRrSljzn0nkdx2LusKoTpSZuHbHQQ53EcPnDT3vAYCZEXYKy8mjbAas8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEubx6v7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WR0iALNc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFA0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEubx6v7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WR0iALNc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQJIP521888
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=; b=bEubx6v7vIFG8hkU
	+f/HtctCpo9wnFT4G/0srXqOayhSg5yD5lgNSdbUlfjwSJ1bMvtQzhoHtEVg789E
	FhLNfPOWeDqx1Tx/b74FK2As3ItbAupPWNvfWSD95LQXfhMrewplGchK8qSavHaH
	8nSkrNmvS//X8y21t0QXgcjwdAdJFbFKVeFywT2jR+kZXl8hz7fj1IIxDBieEC9+
	8sjWs5rwmmN/DDYfEuZLTgSErSTCV70y7jXXBjavtItcmRX6Ew6OFLSi6/f88oL7
	BL59D5Rl80GtCwCLCrSVPfV+AIS1Pg+YMdMcCdl+MaRhk4bCyX+eIGv4hEzONUqZ
	2ct8Bg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp8bvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:27:16 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d659d9d106so542926137.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225235; x=1796830035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
        b=WR0iALNcRxout2ateC0A8rnl2s5fuSr/yjRzmb0vlZXa1INlGQBtFAd5ceuNq7eZo+
         22rWdfdls37cNrfi2IfaTnN113JzMMYAuLSFk+hKsSPb4FVLKSYJyBMGUT7ktctQLuhM
         P9/rTn1QHMnGUC8Rha4+taK5/tgDycXOR0FsNpHXbj+xQK/UP6LJMzrmg3K1nG5AaWrF
         o4kcU67GVcI2lkVpV7gYSwhKNfBlMBRFHQ9fRpMqXCstmNT6ePXIXqnqIwhN6lFBELph
         /fGKIeKhHSioBZNjD0XSVJ43nieQamqHEvjJzRt1CdSrtA/IN6qqifONI4k3AnE4xfs2
         nEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225235; x=1796830035;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
        b=Fn90+V02deSI5sjBO7nSrCFRT9EVBNE2NIGKanWO05NBe6lyLp5h2hZHQ6n/SW/Zvl
         mYLUYc/eSPwFY9Zu9Tu8UqOrohqiXA9Qy5CwEaz7lul5P9ZVXPPEaZ9zCLitGV/2SwfL
         IhwQP+k1d0k70sdTncdYcuQDrmJcx2sTFqJ0bZXNnwVJZgW1nBEHphlpPr/+S/HLn/Ps
         64ctzDiCoADrVIarh8YUrc7YZjzVJU4rLvav8n2mODIjFKngLrOIDOM0zPaSXETkRFSk
         hQdaSJFaiuwTGf9idzH5WB8VjZ7r699Cen+v1ehWQZeRE7WL1+2cBWJUfkSz7+WxAglG
         3aug==
X-Forwarded-Encrypted: i=1; AL+hErH9ZZZXcgwWVyqf0ljm1cC39kt7/1n1iSl3G7qAfIXSYKdz7bVXtJ6Uf+RmqiRTcOa/tI+HmDPwchWPlQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AfTtDaaWSxfF+Gb/mUXj34s0WaXmWgWlO6vxP6BDMqwh+6/5h
	1YW0VUDeLi5bZYIiY9X3iTp1c/RvmxZNsftcEuIkMvomFCa23zzHfbTbjAoxMKVmAf3euwlqMEC
	Nh/Wu9sS5UDAN0AIEFRG3HgkuRmPxfSqOdPedOoaoLHWmDiLOC2zSp0QVVTFyJ7Ne9Ho=
X-Gm-Gg: AZFdTZcxDWTnCTYnMrkq+Isvyx4mjLJiovCxPCZqUrOChJS4EYRbakAmyij+UorQ569
	MmsinmFnbH8IydqLQXmZg5E/D24WiuvMGDnfCYzbhg+5NpwiEleWwrYt/Lh7m55EqYA5R1if8er
	LwoqPDjMXTlCYyazD48jjCzJwZUYqMmbWF6vzgM63NlgQzIbOldZX4LWVEjFbU3jploYV+ryaZ6
	oMo1J47Pjl3whVWh+/fHMFhc/pzpLRFLfmgLfI8Df2UdZkpzhr1GoP1ldBgiOkDqCUgGX4D/hiZ
	5QuSGAwUSFANmXVu8x0KHjpoNqwAc8UH9A5iX3YLBzoJZ9f3/MmuMjHDKrevLw4oobpaYSboVf3
	4++DJMgoIbizZTX3nHkl/T8MyySInJcuIHFzDqvCeUjSbY44Za3iV5wAxXOPBVce0FPlYng==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr26831929e0c.0.1796225235560;
        Wed, 02 Dec 2026 07:27:15 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr26831885e0c.0.1796225235057;
        Wed, 02 Dec 2026 07:27:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66674sm1363063066b.15.2026.12.02.07.27.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:27:14 -0800 (PST)
Message-ID: <ea2b85e2-5fb5-4fc8-8395-34be9ef2c9fd@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:27:13 +0100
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
To: Alexandre Rapaille <arapaille@atlr-engineering.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
 <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
 <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX6V1WYBu5flwC
 vkMWrf2b9EhpE4zGZkFzeqzqviUjQqJw1hx1gWdj2dzN+oa1rloaN+TT0w1/oQTYD1L4V8IQm7m
 NTkuWC/fZ5cyXDq+MkiUMUwo4t0u1V0=
X-Proofpoint-GUID: 1cjkoLC-0FpnRb-KUaazHU9PMlLRQD-6
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1038d4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=XMSTA4cEnml55mtAk4wA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 1cjkoLC-0FpnRb-KUaazHU9PMlLRQD-6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX0GsJiRMq3Xzn
 Uee7bZGl3bZc3i+oWMFry3pzeggbvKT9ajmTN5sm2K1bOc3ue1FIULl5ZtjXszMn0q4xLLZSNvG
 Zg8NluWR64iIVlFH3WHFb6wUjh4lDjmCiuv2mu3e2HRBo3iRJ8DNfc/JF42wjeGgb7Kiph4CNMW
 LrJK8I8N2gk2ZZkQDf8OT9d90Enu+Jm0RR5smKLQ75WLJv4sFUhVYZpLqom4N0nUsIaT1rYHHiH
 jhRMbIPTfZI65Qs+LlaZEvvphGP94MNLkkntx4cQayOYrK2qaC1Xcn1voGvSrRdERQtIp6pGWgj
 UeCA7dtCl9R7x2KyhWQXWdwdjg37/FN7a5TLLD5tLcj1Uh+d4fRO9Dj004ms7H1cB8weRzKNRsQ
 Sr2SF2essvrA6rMCzB+C5kHmhSKws4TprXgNVmlyDo7pDclKAoKLxUJsow8VVcx35QYSQkEUra/
 WuYXXlPHjMKyvg5Ho8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

On 12/1/26 6:13 PM, Alexandre Rapaille wrote:
>>> +    /* Hosts without a mailbox have a null or no entry: fall back quietly */
>>> +    ret = of_parse_phandle_with_args(smsm->dev->of_node, "mboxes", "#mbox-cells",
>>> +                                     host_id, &args);
>>> +    if (ret)
>>> +            return ret;
>>> +    of_node_put(args.np);
>>>
>>>      host->mbox_chan = mbox_request_channel(&smsm->mbox_client, host_id);
>>
>> Would the above returning -ENOENT not mean the same?
> 
> It does, mbox_request_channel() returns the same -ENOENT. But it calls
> dev_err() before returning, so by the time smsm sees the error the line
> is already in the log:
> 
>         ret = fwnode_property_get_reference_args(fwnode, "mboxes", "#mbox-cells",
>                                                  0, index, &fwspec);
>         if (ret) {
>                 dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
>                 return ERR_PTR(ret);
>         }
> 
> The other option is to make that dev_err() quiet for -ENOENT in the
> mailbox core. That changes it for every client, so I kept the check in
> smsm. I can do it in the core instead if you prefer.

I think something like an _optional variant in the mbox core
would make sense here

Konrad
