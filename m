Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472111;
	b=faYZZfQBoeJCjLAztezoQiSEAc+gGA9NFy9+6PVKfM1xe3huIYP6u3p7vi/PQMlOFUCZ
	 waA0mFXS1MaqyiJ7XjXIlerd/yfPST3yYWEtlrbJdzk6pdGgFVsTnr66tW9p3XivCoRmc
	 xsRacYh9r2ghHYOcBcdomc3Px7DO1vqWxvbXBWVfFqm+cOXELE3fFI6Y157S9kbMiotLj
	 AI/AJu43RPmmJS5gncK67R5f3Di7wkfLVNI0jxp5Jo38qTJS6coUbenE7McDrygHN9irp
	 Yy1hLJNeFL7E3MhkRRmaEc+sDGg2MERczA6NLdUroh9Ns5dJRe+TwlGH11dcY9/N/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
	b=ER3esinlKTdbnrK1VC00ziM+NFyyXYmEzExHmp3lzkQQlI8yZXIcP9EjoMIPXsDRpCzb
	 9pLgusBJHVmFewCli7zFJVPCiKLSxCpmxWgZUGTxhNS//wrbBsZDfx0LEV9X8RJe6JYHd
	 X60TVZREpv5V5J0ZsWgnYL3ESPVGwOWhhyl7qH9IDkgetE1i+hLpQcXi4jhKyLrotmVLW
	 Mr7/KvnqMUoGBJ13w4D2wP/I3dZBot5aZHkakVkIksMlZAaVGPo0qDYZgX3PEug1w1duL
	 uFW6/Hyn05MmtxJ5bgRPar0QrjL+rnj/7wZqAJWnf9963uCVvlnHxnECZsvUkWRzBiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URemRla9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0UZNgZ3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B873606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B873606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URemRla9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y0UZNgZ3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuCgW3099945
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=; b=UR
	emRla9gf94JWayUnegebjdtAHFpwS8N900iw91fCfQC09vqfvJJdeYTfTbH9MMur
	C0UlFRcvGf5HuaRnsyNNAsNhoB2qPkUEvoCu09qtX3k1QtvOIgmu2femytvV203c
	b/Au7DxyodTHu7Eo92Ip8ywux+ssQbUCUM2pgrmwsPWv7i2WmJtsOcl3kvSGnJFJ
	8O4sLmXRNhx24y9XpIKMgBupQTfeh/O0hIBba2K97TCaVIZ1h0MLwhXKTL2yxhnx
	OXgUfm+v9wrYQD+KjbbilBm4EFMejeddZMP49cq/1wHBAgIHIFHUz70nmneTgfJB
	mIHVDtSlFTBG5F9oJnJg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73bsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:48:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so2002375ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797472108; x=1798076908; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=Y0UZNgZ3FAlmQhRq9sl0AhkXxaIVqZPaCqPC3q7bIJyugRUsAvo0AQ+RgkNLtnh8oE
         DeniGYqgsrfWDM7jKpKYPNAZR3JSXZeGoZ2F/VJm79q1s9/aULJ8oq9Eksu+gdeZHh04
         StrftJf8u16FvmUDQnm8VCOgoqeiMCPSodtfD1gR2EHROMsqm9NVy70jEC65ULfWYY0C
         B/jjYU02RT7XA6rSetyU9WR0VTPKgNA0xlaPcLvxS7SEqhs5+7jlzfF3ZhcWJLA/gcWt
         uwhZt7P6tdk+h6TiSeRiBYNF+6MfkW55eeNlGGj4Aoex4MbEtq59wGL8f1S+pjnHKWJ0
         mWAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797472108; x=1798076908;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wxelVMl752CyDEbfTTQP09isWu18Ee2i/fxglo8ixs=;
        b=VOA/8IKFIBB5FcYPSM/ZxUKUOv4BoEiqLutppnBN20tfWjvCOeBvNmqnren7vW8b8C
         0Lm8LU8b81fZpGnDp5nG0sOmTOhvg1FIkIp5Th9X/oLQ8FmhTFl1fqNy0ByxPFTzE9cb
         74sYgESoDePtYF56yyGI9OkXQykdJr5focZGfpwL3XtdArL+NtjBOOjQzHcgzJLIwWUg
         woeXHA4REK5Ln4FuYscCk+NOaeH6FFQ2amoqATzI0KgouS5ylt/4h+22pADw51TDKYyV
         yYZtbFWSX4S/EieJCSf9wjp0f9ZfBTpvzIyosCC8VJL6gzEBuvghYfs8z1NcsRvnL7jc
         S3DA==
X-Forwarded-Encrypted: i=1; AL+hErGVqN+mmU9ySpek3TGmuUKiCSFf4qj5oOQFHVl2ylWMzy2+HAaQJZQxCX02S1ssJRzklThT22Nj8KnpKog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTeQk60mbK9Ut84EfMCbpRmaDOROp26nX1ar7Hoct7knxEIA6T
	pAFDAG1zTUYVckGJKForJrWw6UnFW4Tu0ZNYJy18lCzh8KOwh5ggXJpEx+J5n/ekZkJizWXQRIi
	d7woSYVlDgIofRoUbwbgYQFUN5qBkuEuE4WcuBAoFl86xdyU2osuQk3VXuZRMntbLKBQ=
X-Gm-Gg: AZFdTZdqoT5FPpNpucFr9j2wEZ0ZvkIYeQFAPzDwM3LhTKTSnvPrYAEaaqjBCafztmS
	JPImNbxk2T5gm+8TxL7LcgzN9EAJ/ou/4ciiMFU36C2quk9heNVeM6XddO+XluV2VvR9jSPEe2L
	esfI7kQbu3BGEb+xjmr7EFnDrd4mqNW82fkhrnzaH7igqDAXqsKYV27kmxHg15CnyXz5Sg3CAm8
	aShzHkv/dP2u9m7VNt8OdxYaCt6pr7RFS/6ltWZPD9QVa43MazSgF9IrkXa159vUIiC7qpu5xcs
	4ckwD4QuBMm9y8VfaHvoZop4K9HgxmZ4YBI5/aZRbe7hgghwE3vPzdpYG4tF06jmS5F2TURNL/e
	xPNu3JQmnjLOnAA/9k6e4Gs3XBpYgJ46o4ZnUSY0mPO99lw==
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290645ad.14.1797472108236;
        Wed, 16 Dec 2026 17:48:28 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f548b6bf78mr3290375ad.14.1797472107642;
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm30856645ad.40.2026.12.16.17.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:48:27 -0800 (PST)
Message-ID: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
Date: Wed, 16 Dec 2026 17:48:27 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
References: <06f3c89779ba647d1d2f5e7c3a0e0c74b70a884a.camel@sipsolutions.net>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfX/tteFGtM5YoG
 MPRxpZ2/zdIpuH9PrGLvh9xshZ5d7bB8PKuJohCoYxk0cc5rsT5XVRJXSqb7+arD7p5Xrs/tA8V
 +K+huW+h2+iYjRKABdNhnXrWk8P3WaU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNiBTYWx0ZWRfXwOhOC4ZxU3Qq
 PsAmSc7/bc8qD275JV9E52QVXB9Pvx24OUdrd99cv2kDY+F8vsnoca8UGTQRjZUF82OEqbICihG
 6PnicKtNlbDyv8SLNUYcBgB2iYtzK3lWrZ3FUp3i50PhgZjKUVarvGf2GDCxfCI7Mny0hjrpZDf
 MFChh2IHcsYVQvcHcyxamsy9n84159SFoxdtTzmuP3UOLIapQ3sbW6DlIQF88/6SpHr6/CoYjJB
 A1mPWrI+S/NUi5NJEwWWPoaaUlOcKtOX9/WE2xImqk6P9anfSiGbhRK0J7oVuMQ+iPd8FLtvdJe
 tsXNL2DIF3lKYzE+iCD+QXfuj8bR8+SMaecK9K2xaBvl7o3n1Brwb5DCLV36i3R/dzjg2Ho9+PN
 gmIRTYqcrXnKEfkpHQG/uEyeYd6rwWSm2emhjl/OZd7KM7XVFYtFGbF00jdkoaugiCha+jQUZYU
 37pi6sTn+1XGLLkWIsA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b233f6d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=stkexhm8AAAA:8
 a=-qxZyfxt1s8mqnJsOpQA:9 a=uG9DUKGECoFWVXl0Dc02:22 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-ORIG-GUID: GR6Q38jDoEh3m5TsCmPz4WVu5bieSPR7
X-Proofpoint-GUID: GR6Q38jDoEh3m5TsCmPz4WVu5bieSPR7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170006
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > that advertise radar_detect_widths with num_different_channels > 1,
> > even when a driver intentionally supports multi-channel operation
> > involving DFS (for example, DFS + non-DFS AP). This blocks
> > registration of such valid combinations.
> > 
>
> You make that sound like it should be obviously ("valid combinations")
> but I don't think it is.
>
> Cf ETSI EN 301 893 V2.2.1:
>
> 4.2.6.2.4 In-service monitoring
> 4.2.6.2.4.1 Definition
> In-service monitoring is the process by which an RLAN device monitors
> each operating channel for the presence of
> radar signals.
> 4.2.6.2.4.2 Limits
> In-service monitoring shall be used to monitor each operating channel.
> In-service monitoring shall start immediately after the RLAN device has
> started transmissions on a channel.
> During in-service monitoring, the RLAN device shall be capable of
> detecting any of the radar test signals that fall
> within the ranges given by table D.4 with a level above the radar
> detection threshold defined in table D.2.
> The RLAN device shall conform to the minimum detection probability
> associated with a given radar test signal as
> defined in table D.5.
>
> johannes
Thanks, "valid combinations" was too strong, and I will revise that wording.

The intended configuration has one channel requiring DFS and another
non-DFS channel; this is not intended to relax radar-detection requirements.
Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
channels during the in-service monitoring test, but the applicable
radar-detection requirements still need to be met.

We will share radar-detection performance test results for this concurrent
configuration to address your concern.

