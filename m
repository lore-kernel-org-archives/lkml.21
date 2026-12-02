Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202754;
	b=McVi+XyrxgKr8VstgggVORnBrlGbVPOWor28pZEFXnFAk5HLqKR0g9TwAFk6rQb9Cfu5
	 m5E9Zz8tSgIao4QyIHvmEU1Dqm9vVF2CGsdpEyyexxgiIhAuBPTFySMS91fkP0YZzYGtE
	 pJGapTOgWWrFixFoylgY9Cm7NQ4nQtNULYYFhgZiGH1C3gAJnYmx2IFjhhaGOgHLKP7eJ
	 7PrL738kEA6W/zKTb9puA26quHvd7DaulB64nvdjg+PcQgJ2OGQvtRjeu/FD19X95SzaJ
	 /gmx6WtM/Jeddcc3MEsqnsrYppdIrtbFaQRTZFwpXwVVWIoxmBT9HtAkOQ7IDAEQgIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
	b=4rOoLlnMD81LQupx0H3+EodTbTbftWlXVQcr/hDouPf40TUeace8UXjzudXpm//oH17A
	 mbWcoNEHjZbl2mlGme87Njo5tcGm1+3LEr8GEWQwnTq32ec7uH8/MwyKrXJrhNsEWw/vT
	 AZTjvnEOVNTlBzeUCbZ+8Pc5HekuDJvba4ckBvj6tPYy7+vZIVnZdn92e1OhxYiEu+n7M
	 zgGI+YAD1qQmBIevRTcF+G/egC51Gj7cKcszUSNQaB3qC0G+7xz49vv9kp6nvl3xqkJAF
	 7rDT5hFjHOxtiu+8516CPRnDZnn342nz6245bKxzFeN0taAMuh8NyQKX4gQanODI6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dU9AUwz2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="d5/eONrJ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60FD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dU9AUwz2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5/eONrJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pB683684826
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=; b=dU9AUwz2lBUCnTAf
	roLZh8MMYM3mf1YjEQ8bjB3zgI/fsx9CACi8Apy5A55e1irGMQhe2pcju4ocktPK
	VL8Y6gVgwn4N7Uavl2XDR4jXtW1LObu63fDhHDcFazMbOWnh3ziE1nhl4Aem+j/u
	IF1rGDxcAIvX0k4pYjbr++0VY3T6xGOcBnH1B6dEcFFt05mY0SI6KbLK/Dlfyz1B
	qkrfZ2FDXGT+Xw0H+dk+xkU1aaWoalj/HissKcf5FB7t46C6C0Gtsl654U0xbrFU
	jtGT5IlaKeKiu7r9JZPe6lz6pu1YriKwXUoXtqBao8YCYfirlSPIjpwe3Yj0hvog
	cqfXoQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1as36-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:12:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949d87937d8so73531785a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202752; x=1796807552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
        b=d5/eONrJA4rbrm7CDCdmyC3qViYQZ/ZJDkBl44oGnzTPB5Z/Wlyv/St/95WNC44Ijr
         lMGkV/9ST4CfVexmYpwpmopg86FpqMXUpsCCkkB6AcZpO4I8bvWdoZQAMupSUrlTAenH
         /PJ+pvPT2NY/9KiwODfXTcTU34NXR5ybRHLNigrS3bHS3U33C92WySk/bfalYMSdwLb9
         TjGSyhKK+T7TrVtzeDPdwFZMmq7xmLzKkoey7yP0jxTw3VzTmD8E/pLCcJsTTQ9hXDfV
         mrBWFAAdQ139JtTE8aOZKKbuQS4dxotS+K6qITdJ3Tqq3RCgn7KJ7ktbjF689aWRp+1S
         89pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202752; x=1796807552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e59z/MPLQtuZr42MwkQLvjvI6oco4eGigoBgORt6Tk4=;
        b=LlSeUNI+0SKrJz/wfCtxUVDoNBdyBD39moWn4Z/mvafvwtxLltQpFodfVIOZMLMb6m
         rR2WOmIVGZL4Uyri5I6sbDCGAJz6y8zXLwTHh03DRgoiFcs6/tNx+svQcdahGH/WRQyj
         AIBiCfBGgxKg2AtHIMd2f6UB+0vjHWswHKuX2A4RcpIPErNeUdFFZjlXF/L7qiiwRFFY
         dskNG/2gnZkQCGtTyd1WdxIH7nStaXESPK7RkPUZVTV+3XF2ty+Wmm4D8Jop6P0cmDWJ
         JXRVizcTBCfmzquhu3yeb5GHnUbgm4NJy8seOg4vf2vxLY0wjjU3b0iWu/TIE46Mbm2r
         EroA==
X-Gm-Message-State: APuU4Z9w1KHJwM0eV5foJR35PPx/EddbseGvYS2jJ9boX1l2JcpBw3ly
	9VECTrWlqPYWaYYFVwpp0580972zI5FQrlq3AsQYYNXdaIUQuRp6QUfoqJJXm47Kc6Wj1C5JX62
	3Fy86+JTjPDDRGKAtE7ssTQT4gnnbilOMbDlXpzE4I5dZfrsZRUDoo81vtbst9crpxgo=
X-Gm-Gg: AZFdTZfhnIWXsTP84IRs+VCDHtkgYzVh5suFVUcRUIYerS57hhtMJFrfH36Pwv3Xqh9
	dLyBCINPlo4QR89CmbPGi/oy2Vdzr4jFluE3Mk15YLBBrMO+V4aKk2xHhSq2fJ7jLF6u4Bx/2ka
	jovnXQg18KRpl4HlBdCsgxw09CIH+nMI7xPFmgVpBDMw+k5qgBTM/FKezOAQoxnky1EOr0xG4Lx
	Ds8J7SXtGa4qEGePJ5k2IlYm0uzkZKqCqCfTHW/8G+ZZjUjr5FM4o4/WLXylDW5jHb6d2qTNNpl
	iAsfHrrKPnwof9HN/r4EIdyQHYBeYH39fNWfwbOKW9F/oRoLiLXcOFLytNkZNq/TczFel1FBqyc
	DmY88LSjp7CmwuQVz4LVdPskGrzLKD8CSGV1R7XQxvUTgtIVjwLFRyyGcXskQdK6rTFuOOg==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7246834585a.4.1796202751913;
        Wed, 02 Dec 2026 01:12:31 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7246831685a.4.1796202751452;
        Wed, 02 Dec 2026 01:12:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm340430766b.32.2026.12.02.01.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:12:30 -0800 (PST)
Message-ID: <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:12:28 +0100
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
Subject: Re: [PATCH RFC 2/2] firmware: qcom: Add legacy QSEE secure log
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -PUjp457aTfpuuwJn1uISJ6DnAnd6yv7
X-Proofpoint-ORIG-GUID: -PUjp457aTfpuuwJn1uISJ6DnAnd6yv7
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fe100 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Q64SjOJFQPYYhJSO6HcA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX+DG7J4Oac0rv
 3RrpIG5fnjPMgeISw5fi+HGZ7xGczN4wcxRBkSDv63in5BuyMWaMc8GBFsGz4YCHykN7nG+LZJE
 u0QLmNXoAzp/9mwHThFF1qXy8CJCxXF4oGVRnHXKZ/vPGYEITmgaXBxboYNY+kcWkF3Bqr25y8o
 kuA/aiF1QZmKTzCRz7bGoxur6oY1DZGZfHc+iVWoIeHvKEy1gGlewVBBP5Y/jqKNOvKhzCC6Uwm
 BaXMQws8tMasGmQaeEPXe86Xv2pS9PJE0zLZeFwP6y0lYU2706fdaEOVZ/EmHYynWvSRRSuXmAk
 Tt/CQWJ1/bJ4RjVWi8aMV8O1fb0bIETASA8sBAP21oHmcM961TMcrNH273quqi73iykRlqBM++m
 ZExEKkxlLAAaZI3y0UR7hlkLfrvj3FmN34duaTG1AmSTiDjB5LEa426ZKoKVosUMiu8Yk7MffzW
 U9MdwAB03cp3yE6m91Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfXxwCrLRRtBme1
 jm2LNmkgF8gcgCn/YKMKYealUsx/cmf2z1lkJE0UzLXAiQjopI/WcCKSv9x3jbBjNo0TuHQc+8O
 xaMBgHPaMVY05TUul8a6g4XVHwfkj/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020036

On 12/1/26 11:33 PM, Kuldeep Singh wrote:
> QSee log(or TA log buffer) is owned by kernel and QTEE doesn't own of
> it's own. Implement new scm call to register this buffer with QTEE where
> QTEE maps buffer as RW and RO for kernel by imposing access restriction.
> 
> The qsee log read mechanism is somewhat similar to reading TZ diag logs
> and be done in userspace.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]

> -static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
> -{
> -	struct qcom_secure_log *log = container_of(file->private_data,
> -						  struct qcom_secure_log,
> -						  miscdev);

Please massage patch 1 to more closely reflect the final state of
this file (renames, placement etc.) so that this diff ends up being
smaller

[...]

> -MODULE_DESCRIPTION("Qualcomm TZ diagnostic log");
> +MODULE_DESCRIPTION("Qualcomm secure-world log interface");

This is also something p1 should get right

Konrad
