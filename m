Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771276;
	b=fzPJZu3gh2EObMcpo/1XuIqBi8IJKQP4gPEHxQLgpUBo5vBp+ZgR8SsbbvucahflySb/
	 UsPUot5UkHcEso8fe5/8N9OoNKsPkSEze+xlxQX65W0eiZ2D2d2YR9bjMjMTMBSe3CmZe
	 CgVl/WLc36RcyOn2dHUH8Prh5CgoDku/IAbtzp5QZXvz4hdET9mZN5HpQ1mELuW30beDV
	 SRHiplVwiyM3s7a64sA3JyMfmnc1h0qr/bAFjYswRc7wdkaC52D60cFMXvZ2zckJWX4jQ
	 4rUShzxkytEPiZqJxu2r5xYgt/ooSVDkBjTpgBOTd562C9BkSzEALYs+RRaXIEBw0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
	b=E6T+yvrp+B16sNlpCcbDBH3GCaXJ/rVViCC6E7nSGYmGuxzHzZJ6VYJcU+jOcSZSkgrS
	 pt9LE6hOM1vGKf+6GLAp0cDHHseztLTT2QlmlJT4kmhqXZd+t1CT0QWgU7zkSseV8yOJe
	 G4AAXptcq3gFtYSeLl5XZIE+7vhEZhLpgckO4OVLaOoIwvtDfIEEbxU9rcgraxEgvq393
	 hU5wG3qmXeDbcXepYIG+qCUQ7dXJIYac6YjkPWx+9WQ+MKZSSWhmJI0JtJCkluGWHmTnU
	 +tTXRKpA7XZ9AX8H5AZbvkTwvUoxanzLSUqVGQSju2wRlnxXZHmupGyY22Bo+qT9Tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2955606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2955606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKBs1KW2436021
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=; b=UlqJ65oUqLexLeqB
	rKMpPqV7Js9ERFUNE8WLaFg4aRHa4DaLGbCOEesAZo8NpavXNSsBwJxpnU2LRs14
	lWXczJyea/lGnjtIG5Crg54DMgh0aZIxTgwq8i+48t9w7zu1GN9jt9Hf74gm0w7D
	tfv9SdUx+Entvk6Fm41D29aLfsKibCVhTDPfIu1Qa8N7jd90FQ8nvbVAdcV91912
	UGlyOMNO+6CiUY0rWhuhM+9LmfTH6jkEbUUehQLRLgNz7zEpxiksCawsCnSPLw/L
	Bq37Bs242dKo+YGGnYAKU36P4yF8dM84KbRRT+Rx6+gE1ogSp9ugKFyyd4hH3Xo+
	V/Udjg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79twgf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:54:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so8679a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797771274; x=1798376074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=S8gXea4CKT43/TXG4BZMd4GYjEUua7T59gBHL9fuPH9q1jNuejTX/Th8Zp3wRyy273
         8NStYb5UE/+I4DMvUACUtskf7BzojI13vBAbH39Ms7BWRzEnQPEFqJXpQUAu6+K153F0
         cO4qa8Efdgv7Trg3JmyI5piA1SH20aS7PQ4x11fCAApfUhUW6FNx4D50E6oe3MxrAQsT
         hBk+fiACptBFfN0VUUE4+2spePg+n4wc+TaOoGSjbTO/YAyGDPHSuI9MvPviTR/Po4Rw
         JsXUSntU5DYuLyxytl3vEP/IVF9MbnxqICoMlNjT1AHPlaS/ICH05caAcV5EqayBy9xr
         +G7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771274; x=1798376074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=2Tcg6hiO6J2wu0D9elEkhj8PJy33oJTdKa2UnlMsQRU/PHd5Ptfj/gkHK3ww/5YkOn
         kRrR6kJDzV6Sr+197zxJZlYwPm2xhvvFrjOtKwIjAuOAW55r7LGFu1XH4XdZ6T5qM4u8
         Q8KbdfEz32Xv/ZMc3IPXjN8EQwxMzjkpwNmVQYONa2F23nSe+tpwTqcYJknZ4j0qopvb
         a7KNRsxd3VLkR3XPO5d+zk72MDs6RPtL/jSeORuTE0m4hLSWFSswKQeGVME/cTZiCTFL
         yBQHGmEQFPtu519i2LB7/EA7EFzmZsvAwelx+DqdFNyTQ39YntNbh/9hQConZsXj+t1O
         fhRA==
X-Forwarded-Encrypted: i=1; AL+hErEKwp1KDsPHq9qWbT3/evXOe6fL8dtpY+PaZF6Rtik4OJLH/XjZx1+s+5F1wu9zw0UOZWPX40XEZtY0FRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Lld6IB/bJTVWq/75BbpMsRSktQrtKaXtEkwmZMjgeEbrT5qk
	5L7lQPds36PtvPNl04EOelR35ghcdVu5cvvfZEZ7SMCihOiGAohZKuw6s4yZKPI3UIMCZ4QGPum
	USElUffQSfXTr87TVaQW87x4Ty8cGJ9ypQNBjHi0AdJP1Uury5evky2Jl4nceV0llMZw=
X-Gm-Gg: AZFdTZfW0DeVEAuhOJNKMoYi1dS/GKZ95E5Fiq98ggaeBngRLBiaoSMGmVO8qM/QRvW
	BUHq4XbbrW4OPqC1EHROnbLNOsXgUXaNx1GSTO6CjFiya+0c7SRCHGwRCV22KYrPL3fBJGQewu5
	YNX+zYOP6onAOLKNHimwwBky3SMGDj+8bmcXkqdRBACGMMsNqEdsZF5DDAaSRNoNy1Vc6y0O46h
	F225L0Zs0njfGMGjq7eL+eJK8zyaD97X6COD+Mwh110ORNVk4ABdDkQ395IpePbjn7w8uMtebFG
	Lj96s2KwmZRQv98Qqif5Bafw22RJZOoXMKjAeW5bVAgTER8JA/ddqYs5brOU+RA47yMOzlFY5tq
	Mw9Opz9D2UEcCfImAM3dDmmUrjciAdRy44eravkRQ8s9jjQo4DFF+g64sOk9CUSYrSloNBIgd9D
	Xn1ez/mQ+0ob4AQ0b4vSqMHnq/UI8vo/vWYPvBgRnCe4ttTW15R9JO/rw=
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517846a91.9.1797771273966;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517839a91.9.1797771273469;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
Received: from [10.133.33.178] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm7741949a91.16.2026.12.20.04.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:54:32 -0800 (PST)
Message-ID: <ae31bf4e-72a2-4503-a444-0b6152c75c9d@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 20:54:29 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: Use static property names for
 supply lookup
To: peder.bergan@gmail.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfX2/YI+I7ERYH/
 /+RHrioIiJLeiHXWN0PGqwFHWo0SdJMJ6EfN7krvRNM4eH2snQ3/+IWHzWlNe9PS69Vl9YUk1ED
 qPYWRdFhVRS/E3v+Ewgpnfr2CSZ13e0=
X-Proofpoint-GUID: byLzfkk1nWzO2bn3ZyCx4ewF2hzmCrHP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfX6/dqukvYLP/s
 eSP0MJILaNGnjXq+WQVFtL3NksP29c2tkAWU+8NAHDPl6aWVtjuQvQRUCo4N/ygbfJxhomNKynM
 2Hfhnr5FzQxIv+xT+2U02Q9eazwEuYOsCHUpBFUhaWQbqhQQ/KLBbPoQ7n7CufqxFv3CcFRVGi2
 skwJbpQs52C6w8wAgmFyWJP7fY73Yz5ntBhFMdeGZWJAaBjyA3BIf0yCIj4spWlLoqQgdpEZf5v
 tzd9mhLJF/GJu+OqMc6FfjNgX6fmj3WAj6ZT8JxCK0sM0RNDsPCVCZMUH+QusAyGbsDVqbCg83a
 iXKfWvIZS0Wr1DKl/l6mmPCtsRVmMsvEOSyi74kW19BpnVthnP0sfcUpnLmEdGsyF62q8d1k38I
 aoHnmk7/sT/ig8JGUMeoMx1sZrGoq58UPeXTrhVLzFvcL7EIbQXTGs4SuqVIVR1BIhWQmhcdP6g
 zr8aPyBBm/sFR8CP7xQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b27d00a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=ZCu-70qlRdXlGlnStJkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: byLzfkk1nWzO2bn3ZyCx4ewF2hzmCrHP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200038

On 12/19/2026 4:29 PM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> The driver only looks for "cpu0-supply" and "cpu-supply". Formatting
> each property name into a CString requires a temporary allocation
> even when the property is absent. CPU0 can try both names during
> policy initialization.
> 
> Pass C string literals directly to property_present() and copy the
> matching supply name into the CString required by the OPP API.
> Keep the copy inside each lookup so that a failed "cpu0" allocation
> still falls back to "cpu".

This keeps turning ENOMEM into "no supply", so init() can silently
continue without a regulator (since 06149d8f2216). With literal names,
how about selecting one without allocating, as cpufreq-dt.c does, and
propagating allocation errors from init()? That would make it a fix.


> 
> This saves one temporary allocation per property checked, up to two
> during CPU0 policy initialization. Copying the matching name also
> avoids formatting it and scanning it for embedded NUL bytes.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> OpenAI Codex assisted with coding and testing.
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 22 +++++++++++-----------
>   1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 656bc960f5418f..7a0df179cefcd8 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -22,22 +22,22 @@
>       sync::Arc,
>   };
>   
> -/// Finds exact supply name from the OF node.
> -fn find_supply_name_exact(dev: &Device, name: &str) -> Option<CString> {
> -    let prop_name = CString::try_from_fmt(fmt!("{name}-supply")).ok()?;
> -    dev.fwnode()?
> -        .property_present(&prop_name)
> -        .then(|| CString::try_from_fmt(fmt!("{name}")).ok())
> -        .flatten()
> -}
> -
>   /// Finds supply name for the CPU from DT.
>   fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
> +    let node = dev.fwnode()?;
> +    let find = |prop: &CStr, name: &CStr| {
> +        if node.property_present(prop) {
> +            CString::try_from(name).ok()
> +        } else {
> +            None
> +        }
> +    };
> +
>       // Try "cpu0" for older DTs, fallback to "cpu".
>       (cpu.as_u32() == 0)
> -        .then(|| find_supply_name_exact(dev, "cpu0"))
> +        .then(|| find(c"cpu0-supply", c"cpu0"))
>           .flatten()
> -        .or_else(|| find_supply_name_exact(dev, "cpu"))
> +        .or_else(|| find(c"cpu-supply", c"cpu"))
>           .and_then(|name| kernel::kvec![name].ok())
>   }
>   
> 
> ---
> base-commit: 579ff0cb0937741c6cc2202f0bd5372ec4389865
> change-id: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>
> 
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
