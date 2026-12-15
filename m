Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309513;
	b=qjc3AjQJV1ll7MI+oEMmfaBcRevgXjG55wZ40Lt7Jj+f+9fzpaBPnaCpk6mvyLXv3DCO
	 prleXlLVHy4xw86m2dAp+MhPGH302JB2D3GQfw9N9OfCAskAX6WCR2Z1ZwxKDEjSlW352
	 E0OczCe/OYqzS7Hh+vzPnNB+ZjNB6OnLDApKXZ83QEJJxWbkOvF4xkRI5COtLZu76MyUv
	 W46e7N0uS/0bvfiZCdA51yUgBpwwwb/E09aB1YZH2ET6/ydyfPANnnDsjFCKpcDhAwm0l
	 p+TSUGu305DZGUhEwYOzYLh6hhEsnEIAsoyZAWKK3LkAvDYYJd0j5SvsGvT+xuUJj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
	b=jmNfeK5F6SzvfBSwWBPY4aHlT1H9mDgkNpeCDoqUnSRB8rAhIalnP2sbK51WKcFnPSDd
	 pWSmYTaUEr491v7TFh/2u3TBKNtmCq2AAIh37N+aS/I+ULYEtuSmSHZ6POirkkMiPX5ER
	 82WkDxYy4Xz2Z+RPjK7tfflwSK6fLGd/nQWVSYY8n7zMDpCYc6r1iy07694btD2c9zE7/
	 WVjKWNdOI2GfZ/9kaqg3RWIgW4IiE6/LEcB8NnGzYpfQyExylmsFW4hXpTWMYmUEAH6Y/
	 quLRcdfiZhZHWECHgwJTtg3u9WwGZuZuiH6Qd1KmCvvju7l8wCoeeFjPxRBaOhpyxwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B96606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0QSDUOw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GCKB3726669
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=; b=X1X4w38RIZb06arq
	v5AtXcv4vTsNsBdqfRfH6+TeFouVjKhYVvzHRayajbILJeTYk8+CWFUYXBbF+X/z
	OcHhjEpr4+nSlatIGTxRZvOS8IfPt+5PK7aVg1iZAN6VS6f72cZNylhi6VPyxA4y
	KaYRWoOu40vFSlggF6UY2PJSw0+/18UT0pWFaXIJ6072S1rDgjBOTcqz2TjIwJsh
	FRn1CXEv55d08nVZCiq5XbE2dVGC30mRyfzqy5YT4a+offzV6QiLfwVWnx2rXr1M
	RkkiK7hwFtN71SpH0xedV0NTDd5URCIsgzpXchg1IgGZ3hs6ShgToN+GTKB+X3l3
	obwwYQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98c0th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:38:31 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f052777c7cso5615965ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309511; x=1797914311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=E0QSDUOw5vE8dZCgpwtorbwWoqrPq2riVyQQuSwjRCKjox4zLfP+ke1bH4xAR6ueiC
         C3vmUnGksEhdWl3nHGKhqVnlT/hxkSL6qyqKfcD4bJ14EOTdan7wA0m/UkU4UWFPn1Eu
         VHT6hYXeokbs0WYqzVE5/AHZRxs44fzbQAIsGKqfHqnkHyPLGKdHRoPgBlREV/2TvS5y
         4tAHI7sPsLU4LcG1IfyapZCvgufwdI0ZiklyGdHpjzqAGmRDycCEA8zXzjiXi3nHj1uq
         Rx0UPAYv8/JsZ/2vLFY1al++D/RaT0eSkedpystQclDwoWfhoPo6H2/1L8LaHlc/FqFV
         6aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309511; x=1797914311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=f6hwQwDrWq87Jt3O1jWTLwuymO5WbLMfhPhH6PUvu12Kr7ie0YO7ptHAYjSL3schKt
         9gcz3xW4hCRDE4aUOSdjQMZEr9Vv71WtvSJUxmRaFLBX6mHpCCCIfs2vMG1dR2Mw3dCb
         IC2z0A/GN8Rc5oVNjzCEN+djiEbIAcSEvh/k7Jt7CxqbAgxgVFvO5t3gJ8x63cNp1Vcb
         a9xNPVHI4xdGKcAqqeJZB/CxHRGkrg4/7pxvgyi0YnmmuxIIaBRRqu2eNYPE33z8ilFg
         BlttCb5SKypGVkO5A48n57YNyt4CyNuGwpEjXG5uhQ0fu9IGKINxNPzFCzA3p5hEdC9z
         sxuw==
X-Forwarded-Encrypted: i=1; AL+hErEWDppuQZSmR5YygzUqh1g4CBX0ZVxw/jHqER0be5gI280Af6NCiFHyRaJR88HOcheg32OQZEajSoWfumg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LwFZcqZjKFOUDTK8hlIG+T0nP+mJ/ajvpg8gL+7AJWJFKkL0H
	CRioWkmeYQT+FTbpKgM2e6D+Kmd7yapxjDpJfMFkg+nL+yfQwpCMZs84Mh6HY4/i5OfZs5u2mnD
	1X6g5Cj7Vb6wCNa+9v0+ZJhKadcbGSxxMIsHkPwMEZemqXmvQztSl8iap3VckGeEu7EU=
X-Gm-Gg: AZFdTZfJnNdj/d3TKswokM0aulMC63EeenoFiYcIpQp0nq0UQXdhNpxZx2K3kBonAzH
	6JDGE3TSCakZDw2p7G8BkiXCs55WAka7RueYF6WxTcprCbKlbXPoIafG6bbzOArlvGrS0lgNc90
	SYPwgH0CIn063evVm2ePiP8+AZL9xqc6j2CCfHzAE3H32tXdKPXOcrGtXK+7fbFHnu9Y5RY4P64
	LO99t86xUvbvbjgYRx70deQeKaSDPfb1BBJF/8C7AyGLRcKTBwd6oxI/5Yz0qrD0PFlI28s/YQ1
	8gM5Xd2t2/trTpgntFz7MuLIwcOjgsaML4ib+oJvaDLku0mX4xVcSeHHS+p6YtdFrBDQ4HLVYUt
	B9Ze/KCPeGa/vvk4A6KPE3QyeM/QmU2Arm6BPhIT/qp+GUInP31XlAOgQH4nO+9zN8ZJdXk9cvC
	7dKVTKA1PMDXnlyYJa9dRBEH5jAgY+Nb0V
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614495ad.48.1797309511055;
        Mon, 14 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614345ad.48.1797309510566;
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm5016505ad.10.2026.12.14.20.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Message-ID: <b25cf49a-ce0b-4bef-979f-8fb7bbb818a7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:25 +0530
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
Subject: Re: [PATCH ath-current] wifi: ath12k: fix lost 5 GHz range by
 tracking reg ranges per radio
To: Ahmed Essam <mrmrmidoessam@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Baochen Qiang
 <baochen.qiang@oss.qualcomm.com>,
        Shenghan Gao <gsh20040816@gmail.com>,
        Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <bbd65b93-816b-427b-8abe-1d1fd1cf4e70@oss.qualcomm.com>
 <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20c447 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JLF8xD7Yat_ry6Ihdo8A:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: uKvQGTPHZ8MEBb8Oj1A1kMVU5K345xpd
X-Proofpoint-ORIG-GUID: uKvQGTPHZ8MEBb8Oj1A1kMVU5K345xpd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX/B4Jd9vyAB8S
 fVWF101/NC6yhlfjTWGnvD+V4pCyflNtwh/F/51U22ztI2qOvwhWNUns3UPBbo3r7WKoV6505pQ
 K2gjlTsVumvx2hD4BZQQCJawtFhfnc5xxBkecnuVADbZdwdM4Q+7hW4+6LwbHa+tk2rsYiZsqsJ
 ytF8gPCEYNzjDEf+a5cmqQK30SgF2vb3DPcjM/E5v7lny0p419GfT14ZGnnNDl0LHmn7yO44F1T
 pIr3j/qo3u6ydMfr/PGE7jeg146U82ycyzyWc5m4XP8IjCrJTTCjv9yd7BoJeRmBG9Wq/7GmjLh
 QZSHNqZUuo1QWgzFIgw+Fd5grEmx7VrtzVz2nGpanHBaZSWvkzpSZ38cSFfGKXPFOs0vFfAsYE2
 U1Yy0e0FV3V+oL5C1B+vcgTwmoJI0cfjNECRFyJ7XyklmnAqdfAWzPH9n7oReoXPfqa5GkrrAss
 oBK/Yz10Rft9lnNhG+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfXynEXApw8Vyma
 L9NfIx1mPb7UnFLkMMJmuRnJFwTGmW7Ewwqh0CjkweMCtARwGpSOEwP6BweKX0RAVvfG3fUNpq8
 Fhwi9rhyIVtGQYuD0W0WVM8HxJUW68E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150018



On 27-10-2026 07:29, Ahmed Essam wrote:
> ath12k_reg_build_regd() records the frequency span covered by the
> received reg rules in ab->reg_freq_{2,5,6}ghz. Those fields live in
> struct ath12k_base, but firmware sends WMI_REG_CHAN_LIST_CC_EXT per
> radio, and ath12k_regd_update() uses them to compute the frequency
> range of a single radio (ar->freq_range). This causes two problems.
> 
> First, ath12k_regd_update() cannot tell which bands a radio received
> rules for, so it uses ar->supports_6ghz as a proxy: the 5 GHz range is
> skipped for any radio that supports 6 GHz. That is only valid for
> split-pdev devices. On single-pdev devices such as WCN7850 one radio
> covers 2 GHz, 5 GHz and 6 GHz. When firmware switches to a country
> without 6 GHz rules, for example after an 11d update to CN or EG,
> ar->freq_range collapses to 2402-2482 MHz and
> ath12k_reg_update_chan_list() drops every 5 GHz channel from the list
> sent to firmware. From then on firmware no longer scans 5 GHz, a
> 5 GHz-only scan request fails ("received scan start failure event"),
> and 5 GHz networks disappear from scan results, typically shortly after
> boot. They stay gone until the driver is reloaded or firmware moves to
> a country that has 6 GHz rules.
> 
> Second, by code inspection, build_regd() resets all three per-device
> ranges on every event, so on multi-radio devices an event for one radio
> can wipe the range of another radio whose regd_update_work has not run
> yet, silently dropping a band.
> 
> Move reg_freq_{2,5,6}ghz into struct ath12k_pdev and fill them for the
> radio identified by reg_info->phy_id. In ath12k_regd_update(), include
> a band only if this radio registered that band and received reg rules
> for it, instead of guessing from ar->supports_6ghz. Checking the
> registered band is needed because a radio can receive rules for bands
> it does not operate on, e.g. the 6 GHz radio of a split-pdev device.
> 
> Also fix the reg_cap lookup for single-pdev devices: pdev->cap.band[]
> is indexed by enum nl80211_band, but was indexed with the
> WMI_HOST_WLAN_*_CAP bit flags, so the 2 GHz lookup used the 5 GHz
> entry and the 5 GHz lookup used the unset 60 GHz entry. Refresh
> reg_cap for the 6 GHz band as well, as is done for 2 GHz and 5 GHz.
> 
> With ATH12K_DBG_MAC enabled on WCN7850 and the firmware switching to
> EG, the range before this change is:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
> 
> and after it:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
>    mac pdev 0 freq limit updated. New range 2402->5330 MHz
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 657b0c72c4ad ("wifi: ath12k: Fix frequency range in driver")
> Fixes: 13324cecbb2c ("wifi: ath12k: Update frequency range if reg rules changes")
> Fixes: 0d777aa2ca77 ("wifi: ath12k: fix mac pdev frequency range update")
> Cc: stable@vger.kernel.org
> Reported-by: Shenghan Gao <gsh20040816@gmail.com>
> Closes: https://lore.kernel.org/all/20260715065218.41232-1-gsh20040816@gmail.com/
> Suggested-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5 sparse
> Signed-off-by: Ahmed Essam <mrmrmidoessam@gmail.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
