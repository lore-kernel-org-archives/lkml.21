Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254131;
	b=yfnUA5iMSiRLN/fdbKKDYrJNcuLGuUymhIhn2qxHSWNB+sLnJ4t6EaBBghucg6dsICAq
	 BETDOJtK6dxKsDbHcWMrGLj8tBpdkOOZouWaxerZv3EG628knAd68156+5nt0EzzWg1+5
	 eBGTO2jd88ihQ4DO8CdRcx9vnL/ib9OKgwo65B7TRIsakqHV85tyBqieDCHN6ClGmILHb
	 MgXBn9K0EY4JUE83zup7Pyp4lmacmFYVgMGg1l9hwGSFexqzyX7/Ge5G4I5tRD6jfMuhc
	 47IG5Ett75pgp6XsQJ+s50uhBe2vfa0LoXJfFIc7QbmHwS5ahWhj5o0+CuATbL+iydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
	b=EmowDCjUra+M8wG1MYrRdA5gr44CG8HutnzsM8hcEcUbJ/dxqpnNkgsZrLJX2lrar0bM
	 TGI5AijhcSqzgxP49vUtwSCinMtXdAj1Zm7I2eDL/UOJRIsAGaNIOXZ5SsVat+BfGIv5s
	 ZJZlyuqOJuS4CeI8IPFwCn2yZ30tHbW5eiUIfyW/zsan9H5PfBGvIGwnO+mwlft3Ijsjg
	 G+mjihAn6wBLs8EZsTHepntC1EKB7OpBHUUr1qb1+poBIQRjmjqtLlN8XUHr4mEBMfGA0
	 iYknR0yePPAhVEvyXlo8nLb1CdAkhWycj2mLMw7h/rnNriaiIpHq+iDqB5B5nZLkeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m/4NEr5J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuA80z1k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D42606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m/4NEr5J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuA80z1k
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ491995007
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:15:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=; b=m/4NEr5JwrmBXGRc
	hXzVubV3targiTouhp9jZHehd22JGeuAIKzGraQx6gITUJSjB6d36wr6Esq1GVPS
	yR+aeO9lDqVRh4fBVChGkOUxfO/VsdtI7tQF3Yj0cNEeGkjp/6LcaVk8FMMDWEzN
	8TUCTg+sMU+STO64rLHXQpTxCFsC3x+tl2Y2kpuUZmorTnvGGzDh8WZK+1kN8Wda
	mxVjsw1a5pDaYMtLnwNoz2kLAux+opF9MVkG5FZ9b1SlJP6wLJla84hjGh/65f5n
	zLJo8Mkz8H3AAII0FEsbKiwcSrG7auw+p0HR4dZpweia/9DTvfZt2zCvNkm94mf3
	DODF8w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw14fr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:15:29 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso3342455ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254129; x=1797858929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
        b=DuA80z1kzzPLeV58kgs7UjH52IVI9TT78IQksrYlJFfexxvnVx1JS2Jb38ZiqCpILM
         a7cPCLLl3HY0CnOQjDt2fu8LNvDL8tCGuhYfvGTMQ/CdUn8sm0yJXKGXCd091T7+ur/m
         auqxqdzZFTaR3vgmp9XQBuwYCTazwb2HNDBHlEO9STmtEOCiCQcHw/r1erFI0Jn+cLgY
         srllXSQp8WdI/9JJVFFfqWgmS0cIrVtcbr5irva7KlLQDYX33OR2s8ozuNNFd55YSiia
         jUjlnQx3vHMCZpOcg5tzNV9PffW6TFYYV9buU7F7VlZmNxDDLE3iQVKm2Z2yV+pr5ioN
         iGPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254129; x=1797858929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
        b=ZHtUdJ0JnLVXMcUurnW0su3iFkQnEDS+tIIu7jGjq1FzXEvbg6LG+Zi554wVMbTSGe
         PZ+gOyDd213dyiJfWT2+1gJjGKjAe41oB1UdU6Wu8o4lkPsp7jP8c1y1hZUL+XAAHdnh
         yd+E/RlHT9xoIltzW06m1HJQ+2JwzLbR8MGuMfJOdE8g1hWAGhuZ4ePPg3klSNK6qxiJ
         TeAaMMjDi1lnHzgqDONoUtl5c7RX9+pLyyiyszEwlswznud2lEL7iAu4/qfu6S40BtSH
         EQH+i1bnVs5qYC0z9AmvOvCRSx8mkiQ5aPRv0F1nJY2bt1vex3G0seCtEJnpZniZdspZ
         Ambw==
X-Forwarded-Encrypted: i=1; AL+hErEAHVsaghwvhhYrFEdTByzrayBAD6rrCHPxTukdsF4cHDFLHtwfGph8U7T6kc4PZEswqDMdzDYhdA/1aI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9iEN5qC8HTzjEt395qyMuaLl7ffysmbPNG8XtQyJNs0gr/Hkt
	FBv9/OtZeqAaQWvXSasFFgbV9iWsNJj5GMq9iPUi4PWu7WU92fh4kv0PicDlBvHvU+gMnwUz1ed
	jWBy0g18L+GtU3yB5NaEq8IZcL1sLnsbR9Ktfwzboyux+/aa/obqkhmiADZGoJvOJb9g=
X-Gm-Gg: AZFdTZfjjDTNA+ij/tVuCk0oXzmiJqui8sP15VpWspGtZtT4bzFaV0mIjTYkk9PX0WD
	OViPjOT6D9BR8Tw03gFXg916fwEMLa5AbrfQnOlW5SL1RUlNxzYWr55fDvRLAB5cYUxWoHAk2BL
	d6Qe19nm+WHRZlifechzE1EwwFXf6zxvo95mHYZbhEb9ODoZAmefn8u27hINUAq5u2IsB0GG/yB
	NC4xAl6QDFFCSFBwooV7mUPpJtHloeuYCoSmLRq1+uJ+aT3KClAdhLE68mugnevD80pfpw5rfYE
	6BykDrLHMhMz0CHQKHPTrpXB7Zepo6Q938TchuPorfvzK5lS7uLzdQuHyIg3CdW96u+FjU2mEie
	XaZUzShdewVgjnZmUaYTyCYN/g2qe8y0h7DigbKtjw493UaG7/UtrMFnDswmST9wB1ynkn83TEC
	xkgGKfjEAttMjUX6EeQW1TPBhdIICPtJbW8Q9Rl66ElAo=
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr52544265ad.8.1797254128967;
        Mon, 14 Dec 2026 05:15:28 -0800 (PST)
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr52543885ad.8.1797254128411;
        Mon, 14 Dec 2026 05:15:28 -0800 (PST)
Received: from [10.133.33.45] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm44395635ad.20.2026.12.14.05.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:15:27 -0800 (PST)
Message-ID: <700860be-6dea-4339-b6a1-7e1e55ceeb26@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:15:24 +0800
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
Subject: Re: [PATCH v2 0/3] opp: Add multi-clock support for cpufreq-dt
To: chuan.liu@amlogic.com, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rg9Xbjxe3v8RwPyIUgsFhM85e34ZXhol
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1febf1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8 a=rBTWCQOYySf-_O2N5hkA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-ORIG-GUID: rg9Xbjxe3v8RwPyIUgsFhM85e34ZXhol
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX7CmAfhPdAuQC
 nXpXyPwIPiF5e0ynuOYb3M0tRz7918eO4/nZcSzGqFqj+CQab8uJWOBqL6VpjXkWxs8SspR/teX
 zwlpUdTwUSjULFIH5XGl7bAWq1+81/D0UQwhyCRP87uBfRknShNMLAn47lDtLrouoD1pLKEZ8DK
 2xB5wkair01I3IEfLMud38DGLlrf3LzSF+rDeTJkllcFTOWgzFIfSVOfAEWAJ95Egee2jeFiPtO
 gVSSIG7LCj4S3tCTYUPK4e7FbbrQFfA6k6iak8QU245TzluLAPFlYFw3TFrXAxuwU7J2jKrgVOG
 ib3OdsDBM2jD7Q1VHEWNqCWDTSUz6aw4yvGStTXp3ElLFVP2twZLdVQ5KdwAcbkZqkJH6tseReO
 wOBmnL/VWPORBvXHZWIPjRt9TgBv3R393tXVvVpGKRPyPgIrlpT8h0MDyvp+cp1jQ6QdsYrclsy
 a/JpOt40BOi0orCpGsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX2BWlPf/GZXMC
 +dcFrfTdNDc6Afj3wbWp/3Hb8+Qh8kuLRZ90QmfDDJfOfC1iXme+X3TAW9tSn8OWeJKmid7ouq1
 BqIUP/B9lR1Ni2Ly83QzeMFwZu7+/dY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
> This series adds multi-clock OPP support to cpufreq-dt by using the
> first clock in the OPP table as the primary clock for frequency-based
> OPP lookup.
> 
> Although the OPP core already provides indexed lookup APIs for
> multi-clock tables, the existing cpufreq-dt Energy Model registration
> path still calls dev_pm_opp_find_freq_ceil(), which rejects multi-clock
> tables through assert_single_clk(). This series replaces that assertion
> with assert_clk_index() so that this lookup can use the primary clock as
> well. Without this change, multi-clock OPP tables would still fail
> during Energy Model registration:
> 
> cpufreq_register_em_with_opp()
>    -> dev_pm_opp_of_register_em()
>      -> dev_pm_opp_calc_power()
>        -> dev_pm_opp_find_freq_ceil()
>          -> assert_single_clk()
> 
> The changes are intentionally kept narrow, leaving other single-clock
> restrictions unchanged.
> 
> The single-clock and multi-clock tests pass based on cpufreq-dt:
>    - Amlogic C3 (1 cluster, 1 clock)
>    - Amlogic A9 (2 clusters, 2 clocks)
> 
> The corresponding test patches are available here [1].
> 
> [1] https://github.com/chuan-aml/linux/commit/61a0f014f33ca73ec77737c13891f5f451b870ba

Is the Amlogic platform code that sets up the multi-clock table going
to be posted as well? Otherwise this path seems to have no in-tree
user yet.

> 
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
> ---
> Changes in v2:
> - Keep opp_table->clk unset for multi-clock OPP tables.
> - Use the primary clock (index 0) for OPP lookup and current OPP
>    detection.
> - Replace single-clock assertions with assert_clk_index() where needed.
> - Add dev_pm_opp_get_clk_count() to distinguish single-clock and
>    multi-clock OPP tables.
> - Extend cpufreq-dt to use dev_pm_opp_set_opp() for multi-clock OPPs.
> - Preserve the existing single-clock OPP handling.
> - Add testing on Amlogic C3 (single-clock) and A9 (multi-clock)
>    platforms.
> - Link to v1: https://lore.kernel.org/r/20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com
> 
> ---
> Chuan Liu (3):
>        opp: Use the first clock for multi-clock frequency lookup
>        opp: Add dev_pm_opp_get_clk_count() to get the OPP clock count
>        cpufreq: dt: Support multi-clock OPP tables
> 
>   drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
>   drivers/opp/core.c           | 37 ++++++++++++++++++++++++++++++++++---
>   drivers/opp/opp.h            |  3 ++-
>   include/linux/pm_opp.h       |  6 ++++++
>   4 files changed, 67 insertions(+), 6 deletions(-)
> ---
> base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
> change-id: 20261130-opp_core-1011347b946d
> 
> Best regards,


-- 
Thx and BRs,
Zhongqiu Han
