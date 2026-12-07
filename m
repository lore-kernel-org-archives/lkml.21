Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634248;
	b=3wzWBvrmyFBbqDzIAsBffBMHJNZY62QTMnuBxGpZVN0aIThY0BPQZpNsifB7SMEWAU8N
	 flIOPixoG440oEO5jhfZMB1MMtAw9ZQgXhntiCpBoBs1aVwvyKeMqgJQ4IzXdUVeOMJvp
	 qYkQ2JWve/zCcE5S6zKwNU7h06X1w0XrGT/3m+Q/afr2yhWe48WXXCuS4ek6YZl7Plrr4
	 9Dw5DFhW3q996Ngzi7VsHpkqCCS3HcrvUM9KNYpEczW9NEMbFLb+WvbT0xePeDrhC1CxA
	 XPRehERJyc1faxIi8sFwDDKdGFHSGWaQcZ8hFy+92mLQsHA1hVcwV5A5DCJcX/xtDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
	b=ZHQ0mB19RQRqymAVWCPngGbxNwTg45lb/0Ul487RUbaLd3dTozK9daNGNpgQnRYifXC2
	 3UWrR+Hj0xB1iNomlmyzeEmvZ+ULaQI0RA4LDlnFys90iH26LSdnJ10D14bzaRFGuBl/y
	 nfkQNvcOJWcJP92fJqswMr1WBZloMx+8lrlrG+k5mpjUToMhL8ZTtf5OeutMgAmA8Q4vY
	 ZL2PKaJ5x8XCwtR+ppGoG5HMlUBWfDvUsEQ8kses/Q4CZV+oEAgfwZn7Mq3gwkPFj4BU3
	 7LTWD2meG2Q/0rukJDJFIdbuNXiA1PCVIXzpEZHGQ0QecYNgaQuPDfNCjCa8yDTfz9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JimAC5mv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYluw9eL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639F9606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JimAC5mv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYluw9eL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1XT2373455
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=; b=JimAC5mvZssZBp9I
	YRnr7BwUYY+uDyFS0wB/m5ulvhQfocPCEXjx22lZ4mPXvCAbJao65Yg2RVGfF0vU
	MtqpRfZP8icje9fbacFofjzQ1EhAir3ZyO3LHmBAaJsi9tkh/bs+MUFQxbinJif3
	XPNq1Z+2OntsDh3KxSK4JM8ruD4D5SSHOmGBSMjnV6vzO+MTCmE682J9xHY5mJCA
	JG5EKyYOeya/kQUuvZPkGbCrCqH32L5eR8EICck0GuLuieICPFCBtObO/OFpKhSg
	vHxjfbLZfMWu4K6idJ2bqaBWnReo9FWr3xh5CvBgvojXiaDnPNQ23tn7d2iy+prC
	lggBQw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6mbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:04:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so5559411cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634247; x=1797239047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
        b=hYluw9eLFHzf7VB5/tgUavOr76N6rFfho5lTLY/6HoMK4kzWjCQgzU8R+wi8QHzK88
         f6BdZQpzO+tzc0lqdSJE6e3ZNXSBQ5VKsGaAH49aOGGducHt8R16sFtNmfhq6EOfyOMx
         qEzFiUHhwtnxCy014Ko5Gb/DCxzi6kJNMPNb8xTlrRcUMOOaB3dDuH9cymdGBsP7LTAM
         AzDdas7sBRPpS7853a1VSYJvPEmKCPlNEp/xQdkmBnmBaNAAqmr7PnSoOGaBo909wbiB
         Mz+SqAWX3poLBhSfpGYStMRCATZAc0mUbS8D2SHhjTGxh2OOSHHfYArnwphV8yip8WUX
         QrNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634247; x=1797239047;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4BZ327qa83s6YxXg5GNKsh0vQjxo2CpkAP90Mtshd6E=;
        b=rP69Dki91errD2xq3B9zUrNcATt1TGG80YdejL0aDMN7v22EdHkN4jx0xUaU41O6pU
         lgG0yZmAT6Nw1lMGmptjnfZy7+iEPfSWUP0QbhH17yR3YsJJdCkjOfbHLkEnX/5CwYJ5
         8rroSvkFqWRyXqsMh4sZNqQJlKflPz3FfsZFck2aMr7v2y5iN0u01owQYgFqDyGG0KB4
         Y2km7fTHJ9Q10fbkfA0aw6VTiaqlwFX0tgCIYZZwJA13JFmrrz8V2hWHSMJrnoRB/+Rp
         UH8Eqa8E1CGWm4QZ3aeQYEyBas+XQFoQ9+k9n9u7Krc1oCZPo1zB6nPpwagy2glIsN3k
         BcFQ==
X-Forwarded-Encrypted: i=1; AL+hErGlOnHSsynLoxIJrd8FYNEQ7AD0RD5qVLs6nQK1joot7vQG2RtLWTwdl7G+RvHu5xVfN4LI12E8bN4NebQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uWm3bGIPo6RO35x/bv8JPd6XcrxmToUgAymSsbVbchDK68Yvb
	CtRk4sB3mO6GIl4cLr4NnSpbrIn/nBX2CF6sT4sy2B1CvepbUmawok4oYPyxfdj9WD6x21AtMUR
	8yPGhFnpEELi06pMd6HdEMnxCZflCxDieUVlbugE3QpVZw9Y3ZqviqeeXWXur1eGd6+8=
X-Gm-Gg: AZFdTZcOeNPlfY5kz88KrqWc7UxjwfACpTPn4h6ABEetI+2551CzqgdI0lFXF6EmEIn
	j7qUxJ8EWlKuh6HcyRvhmL4KctPb/ZVKtROLm8rzeT3WJJ5R6UljB57Y6TKXZXFPNFPGNbaepPg
	cPZP0LJPKg3yhOC6SYjfxWvtyJVH3eVl4095qW5gmOEr4tJGl1JOm+g/SWu5SLF8SxBqO8G/zVa
	VTMKHolMuocdpHHZTEDlNav3/6U87XVHFcXH+UoJjJX8Yft4sypDWaGs2GnvYgbaes0BKzOF8tw
	OzWheblDN7AAd4/cEmhzTzBTNbJTYqNgyc70OaIRKGqbAiIlXyMM4prax3AHi7Sr58gcc7O3LQs
	A4aGt0W5zVfyyhb3kDQ+YZ6g7hu1AoxJaW+a3ZYOGg9n0I54uiMXzuMNseBixYhmbQecmvA==
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr115428181cf.5.1796634246549;
        Mon, 07 Dec 2026 01:04:06 -0800 (PST)
X-Received: by 2002:a05:622a:7614:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e46508cdfmr115427971cf.5.1796634246168;
        Mon, 07 Dec 2026 01:04:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm407322366b.75.2026.12.07.01.04.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:04:05 -0800 (PST)
Message-ID: <20b83406-51b6-4c83-b3ea-325c6aca0f81@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:04:02 +0100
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
Subject: Re: [PATCH v4 1/2] drm/msm: Add an helper to trigger recovery
To: Anna Maniscalco <anna.maniscalco2000@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-preemption_aware_hangcheck-v4-0-1df0153b07c2@gmail.com>
 <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-preemption_aware_hangcheck-v4-1-1df0153b07c2@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXwYdkikciJbpi
 z+7PLQNxxpoUDkh0tiTLNUf2ZJntdkam1DTGE2bxoD83vFgztuqScm3kgjmcQ1+vaDhREoN2gjk
 ivr9SPb/dsf0v0n04rI6Rg92dODTkNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX+jHzyunbrZ2q
 Kyzri3ttCrucMPaUvy8uUMveReHPEzyKIAir9+WILZLWKpYTUv7z8mkx/XTyjV01iICmuMjosxB
 1dV/Ki4HfSUKNXUKcPWUVb2E8GOWwLVANjSZbbwtfA8l8yfydzvYQDOEaGpjDZcMQ5uEctOvy3X
 R5ODPW3ub5Kj3lfG6Sag8YIb7SOIgnc6Z99fmNpIE81VlP6t74/yLZJFGDA9BN/PMSQqK8Bsp7n
 am9nkGUbc0TOypWcbssFucmDRcJGlvZrYwiNH54hnO4x/KsfAYtgHPcJen7FQR9T9XFsYuKv3r2
 axbMSO2fKmrUL3xS+HuOZlnyS8lIm6hnReRRSfelzD5AWp1frB7uLv2zDH+zaR1e4GcMKuqll3L
 1U8JMK0t00odCwzJQL/N05a9Y1NoiDM3kl9z5Y11aIazSIvE4o2ALgq3pV6eKidOLOUXt4YH1Pn
 KNfWvONUUexwRgwoRUQ==
X-Proofpoint-ORIG-GUID: xMLbK0GrMCWE31kqoEB6A1JSrN677oy8
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b167687 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=sl4EHQDnAjwbOHLJTqEA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: xMLbK0GrMCWE31kqoEB6A1JSrN677oy8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

On 12/5/26 5:01 PM, Anna Maniscalco wrote:
> Move the code to reset the timer and queue recovery to an helper to make
> a subsequent change cleaner.
> ---

No s-o-b?

Konrad
