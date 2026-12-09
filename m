Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803900;
	b=K9RTHo1Pwt9aOZVr1TGIDidGdDf2yYVpSX6jSzPwMyGsgsvxWCCwyaD4fjvbXcnDTw9/
	 4oA2Mjch79N6cMAJ9sbxjQj6DpXPpVNUPMdaUCtwgqpUNjX48I9gq5ZwxRsEu97Dmrwls
	 YMkIo17USwB05YbgEBMakoTs9YvUTMO7rVaY/vw14wLexjmdWAoplGiol62/7m5P2TYK1
	 7tBIkFwpPvtgKT+C5haC6YYGW+Ob0MpU8qsLBrIeu2uSVPmf7uX63HpYcyeYqMRb1a5lP
	 IM1hmy+ScOwjUeJfxvHIWOx/iFHdWoWgOmsGae53QEvgG5fSkUMBtV+eHTIaofA1YBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
	b=IEKIZNQxWywJ1U4XDP9LR3LtrCQHW/9NkQrxbZVmiKHNXO5htPc+t7V5SmAo8gbBfbnj
	 GtFVGEgkoc7LxHfshy++mGLHPGiAcUgwq9LpiWwrty2Fp5lxa2vvxWtZPYOizLZtDU2c1
	 TwZVMIaxf5d4BCrvoPS5BOrag2NJKoIgXbUYkFb4sVXFnarAaky2W9EWjclcOXwrJpboK
	 qbaH6VMuSrrXSXfc2a3KzJVyzRnG/URLPkxW4Rp83AzZOXVyqZydWD71EWUYTYqBAJ37j
	 I/KjSSYmLqvoYKhBBAwk6DdcJDG9V9VX/j6uHKUIDvdQhbeFrwUj0xoOuKof6CiVzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4u7IEqF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Db+BGPzc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10284606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10284606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n4u7IEqF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Db+BGPzc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9WU502616
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 08:11:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=; b=n4u7IEqFi968QSDl
	9qeXVV/BQdyHCMB2JRGk1TWf2sat9+V5vWPNV69FALX/700BQr+LSp0Q/vefcqu1
	Am0UR7TXTN+zpiZZWUGo+R0N0NiESysSRd2mvBvzFfOdHQCmbPiUB0Mm6t+8sCQg
	Cz9azmc+N44lOj1YwRbYdOLY+OPDqPsuESwWnIf82KWaqqGx9owhImLZiisrXG05
	rWQfbTA8ZXy1s7xHYii++c3v0qBwS8YTnVbjYaTB67gA8gLcp3v9JrBA91k9I4B1
	9PhhCRjFfFWjhzyTNBOOD5bM6C8vRg8LmkELljwn0OYVCYm8eALG7ajjGHeoq6MQ
	7JJrPg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtms6uh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:11:39 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1308281cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803898; x=1797408698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
        b=Db+BGPzcz8cHwtZOFhhiKviBBk0Sosx8Y7Xb2rOmFIAJMpBTtPTniVD12Ap0+6Tnxj
         z5cgnXSu8DNvzM342q/W9S2mhERIA/VmTyk2Kw4z3NVZSgiuXUDAizXrwB9WqZh4lvs4
         ZSzW6tfJ9k0qDgKytj8gP55jMr0b7Bs2o3+WGiOG0l0t91otblXoT7Tt/A/93GgPQe7f
         qi1EK6hEjgZweGRjoGOGc2R6LnAQjQLCzjjr0BQegNk7+8X4e20IQs29rjl3Rq7hhzRZ
         Fm5WIPjLfIU/U/8I4YEBq1iWUbT/IOr53x3z3z5kgjz2Sc/A6UvYqIj4CM1jAYtaawjr
         T88A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803898; x=1797408698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DVjcG17SojzeQegADGZCL87GNynx7y4JxRvuYjsvPs=;
        b=EbLiW5eM+7kQaE0tPDsgyndMc3/eOMH8RJlfhL92tzqz6AblErICLexdc4gNCTUQOz
         DTo+/0Z6H207Ctlx2Lnih19jU95ypO4nmcvftY11A91q8+Q4Ihw1jV82lb0ccw0uO166
         XzGZYW4ahWTP3nR/pPa2ruaTsLpJpTeNz48V6BP0DB1JuxtDjUR4gf6Gch14+I3k7KTX
         efQOCVPFBuR4ZjAn49FyA4igJ6w4aAGmw6h3eClDYYhQIF6h3uLgQTWOxYSXXODYUNBK
         0Y4JYboN8CJgLj2OOgf3VMaKrgfQ7mSCvJgNHwPYVVgSp9swrSHGe5qNPVWhRHJlUcCX
         HopQ==
X-Forwarded-Encrypted: i=1; AL+hErG0W7s2Momo1odvWN9Dq2rDbqo5irgSraApqoLI6HpZW3Xj9+nxxxe15o9rtYT33mMdvd5Wdovs0xOgcys=@vger.kernel.org
X-Gm-Message-State: APuU4Z88ScTr39VY6txJ+fO3PcUUxVDPSbwbJgbqQmlt5SVA31MnLnU8
	gSoFO9ch4JTAmzScVMzuJapCgJkPG++qJxCHDmScG5WpkOYNxKtaIgB4nW3nfQYLWe7U74S98O0
	GQbQc+A5De1yDrKJibYmF4pzFowhNXTJdU9/MQDNd0MquzEy7NXuZBNMJk45PS0nt1Iw=
X-Gm-Gg: AZFdTZfRGE61gYMGYnfIRI/av1Fhlq6onsSttk02brCoPFK7btwmskaTqpE379DUCz7
	1xkPJATRMX04I/HVRX2MpQ4lqJiFrISPxPrJ/htZSvEoeWP2y3yLjz30JvTcWx4/6UHhdMuEgD5
	toXq60vrpvm7cEw0AmA2leokAU5Unjwr2m2AzFmEhYUZvHK55NL0aVzSk9jBgr3FpSyvJvA+6iv
	hf/DvBi1MJGKazvVNnvsP3nhZ7Bc/euZVcuRMaxDEfkzqFqKVRPbV03VA4d1ESU1TsXO5dHflE2
	5Bga4o4zRErNHDk3R8sSOddKbAMR/YQ00z1MTcAaV0U7sbZU9F6WYNlvTFDE5N4/bCcEuE6ZvHF
	rb3jHIrbPweOf3nvmtUgHxr/WTM9bTestAbqwkhFV6ENFNNfXzEu2Rm1Sd54q+LVzuG/RmA==
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr5272061cf.1.1796803898014;
        Wed, 09 Dec 2026 00:11:38 -0800 (PST)
X-Received: by 2002:a05:622b:298:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e84fa7380mr5271831cf.1.1796803897484;
        Wed, 09 Dec 2026 00:11:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58427566b.45.2026.12.09.00.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:11:36 -0800 (PST)
Message-ID: <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:11:35 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from
 smsm_parse_mbox()
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b190d3b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=kVJvMqmyPfe_a6O7PsUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: mjmHMt-CqM31XYJqTSElrAILBNKUpaZx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX92m6Rp9tTYML
 df99FrVEkHGkWA4zwlOW10dd6/uhJgKB7sUYbeU29AcToIT+oVIhnSl7nweh1+BQdAkx7Vq1FrC
 k9vig0LDFRC1lVmh/c+3F8ZTeSsTS+c=
X-Proofpoint-GUID: mjmHMt-CqM31XYJqTSElrAILBNKUpaZx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX7X913Qnai6cI
 XQfEQKRRU8bDllxEp0Eb4XD5+0RthvmrZl5ldwiiDW/mEKl0VCl3X3NJInejQZfNa//9xLUK7Bd
 yqtMm1xDzdoFrexc8SH0Y2EDWYbDVAB2jOmYPaB2OmPYya+dR7GrgUiFFaxFWCcMTybA6sdjhNV
 box7Q2dCr4WH58vTSGS/h2ULV+GagyOM2qhJHYFmN4gzbC08/LgLh3ac9FWvq+8+VpOTGUfMSDR
 Ofl+/pl8MCTWy1VVgcF+G+gjF9qx66k2RBFb+2brbvrEcoVlUM2LxDFu+2dpuKyUqzi5x1Tzy3/
 X6FpjtGJWsujYZ1u78+nuM9lS+j04bRdSZQh+LDsaA+jmJF4EP0DoPGU2ybIFGk6XKVouu8AAoZ
 K3dgz4NVa2HVC/WtgMw22i3qj2uJRUjFEGVVqFHnp5BoPiDeoXblATfOZudv/vsmJSpOFxNetAE
 yL/AjZFyikuQ0N+/JCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 8:27 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> When an smsm DT node specifies a sparse mboxes list containing a mix of
> empty phandles and valid mailbox cells (for example,
> mboxes = <0>, <&apcs1 13>, <0>, <&apcs1 19>), fw_devlink skips creating
> a supplier link for the mailbox controller. qcom-smsm can therefore
> probe before the mailbox controller is ready, causing smsm_parse_mbox()
> to return -EPROBE_DEFER.
> 
> Because qcom_smsm_probe() only checks for !ret and unconditionally falls
> back to smsm_parse_ipc(), which returns 0 when no qcom,ipc-%d property
> exists, -EPROBE_DEFER is silently ignored and hosts[id].mbox_chan stays
> NULL. Propagate -EPROBE_DEFER to the driver core so qcom-smsm reprobes
> once the mailbox controller has bound.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com/

Konrad
