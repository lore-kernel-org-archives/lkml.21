Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600968;
	b=VVyFWHaQ++pwQ0WnSQ45M1gRsQrbBt/mzQwI6/pRUERvbTMYQPR8vLZanH0MtKKLdRD1
	 npP4hybZT8p28afhBkWMAcBVGlKP+3aUYeA5gUI/IS2LIJRH4lH2LhMYCkxf+0UjDeE47
	 q3EB3nhmXgxVQPnPqeDH8F0d7gT5dN77mcuN2e956y0saHNnw2KQ0qOIl1XOqC/FWdn7i
	 j3+iCE3HlerMKeSL+BHlLLjSlq0Pvg0rutOE7ili25t7qtEUHyZOVhRU4jJBrdPjV6qOC
	 jmPnpyMmKxfLPlAaT1xZkGa8x3Ycfejw72aszDy5GPlGlN74LsBSZnhInmgYZbdfkyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
	b=YQMiWLywhFLzfeZmHmQ3koNxHreU8B2Avjl+lvpoe6rN6DZlPmlFhFFOF3Cv5WT6ApRw
	 Ydf+h3o0InRcbV4+qPp+Am9pGfd37Oy65DaA+CfYvc9KImrKygMWLSkmNhkhpUyXc9aiI
	 BMVG+6ZHNTJcbnK9oK4sCbdVY9ln+OZ30c7wkCGLxNqAgbaw455agDdW/x+ikuDWgkTQj
	 tLkQRP0qBxhkcgLanoKMeNw+kCaI0q7l9cv8n5wZPXyJ0ZQpi63kgFwhrW1MpEdzQoL9O
	 AyDkTQFRjSI+OPXmGvEmIEN/Dx9E9VASPPr13WW/zhcWZNe5XO+gcY+/J9U8Kh1HC2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNir+sUf;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FD3606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNir+sUf
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so3452979eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600967; x=1797205767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
        b=qNir+sUfepqsaRamgaDGrIoAQs791z18K3q6ZBCyIo7Un/AuhKVE1oV6TdsmYAY4Ax
         6D84TgjBKWdeW0J2QBcX4ezJX/V/PelOQr2jrPQ8SB+k/7fAx4bvsTvmTXJiFJNtNBeP
         IMmwoMMKzWTueBqK9J11t8+MqO6SICE9hS1hkZ1DYA/gWlEx2fWLpwrFuM1nWt4dK69U
         2RJZi4hqs1PYKCN1LnuCDj0V0ppbz9HDtwOQV9+JBWssoWt54y0BOsSZg1Vize+a+XOI
         cOzzI+euql63XYEQvYCU1bkXFQfOBE4u13KWM5eWWNfFqGGCARrqK1NUdyVRD10Ayjwf
         4gXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600967; x=1797205767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVIhoPv+ESrwt/SzPS79g+gtwFN0ktYgAJGzbTqUCDw=;
        b=XR9O7bH0/xRmf2H73q1Kn9kbrVRVQys0F3WxkpZhbMtOFSC/ivTyQsePg56ZyTXWV4
         /oa9/bg6KaJqAjiTz9LeqLLdKx6VDjU6CoWVwUjOeltyRGZDJabeNuveWJHLjuhFanCv
         lKiSSf7Sp8qBh5wXaHobbl4kh5B/N9MrKLxVOjOrnngPHnUMJMsjZrr69mSUjjNw1A0H
         d9ScyJznre0h5hzffT/A/ko2vsdRIVF/N61KvoBSnQuj20ORd5jplVhtudrCU3nbIZs/
         wxKd1M5GVbDwcLS6yt7BlB6GLdMjWS7PtuGTjH5ft1Q46dOAQFq/q/aLXLYCD19OZyBC
         LMgg==
X-Forwarded-Encrypted: i=1; AL+hErGagfIFTZYNY5hI9nLXsTfCMVCcmM9Zb+zSE42lYBeXvv9zgVYbcqtZrpWUZZjDN1tCo2thgSAvM8YuhTg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyovZ2oRptYk1HiiclA4lVC491IlBfJc23QbnGX11NVI5f62Q8
	a7vy4SV6YwO5HHCq+jxTfr6JCfI8vRQDa4XiPyxuA1sw+OGks8DyVz8P
X-Gm-Gg: AZFdTZf/1OzswebRm0laZjDwZlUGEMb4B0HnAIQ8dEMEAnUAh92WPCbYD9Qk1KLTsEN
	SGKTl+8Xv7quwl0chz7ZuQigF+BoI48uWgk8X4tlkBZ/8cyenSolMJcnWP1wMeuk6zhkxAjPxr1
	YJUojkgrDdO6eS2OpBdhfs013j6tW8wR2FuugAiQPXypmR0TVNi8ehWMbh3xQGd8hF7TsVus/mo
	xdqV6IJsJgiu9BabLHf0te+MGq6yIxlLZLBlyvZOEyXA19m1qICj31UawCOKpaEKSuxoNt/2Rgt
	EVNrQewQlO5m+qBOMWc+erk/oBM/5gVRu/6ShJfVNgCLmT0SjefHeoAg50/oy1p6EtiGx+1Te80
	WftFS4tu7OyxnE1lTl5bZ2ACR1POazBs4KDVhGPhRecDvNksc3uABXfjXT8Qe78rcVD/ieQXTG5
	RDATT71tYURyoFizC+xRwoGfHjmKQxcsQpQUAgNo9zlg4aCpggdU5ab/nCK8GzlWSt/AxEtVXB/
	O8EqWU5gYCThfZpK1SmlpV1CElU9gDUVWzbPD1SUoJoMZsYlqmO4dIMo21O0HK3I1zX++JqWCyD
	Ofva4qP+Q/xTVdm28KgxGRekSFqiZDt2hMhDNmsdXGAvuHHLgioXKD3U3VIpVUZ5GfmRkDjRali
	IqCGOuKUARe0=
X-Received: by 2002:a05:7301:53c3:b0:387:7179:2219 with SMTP id 5a478bee46e88-387717922fbmr4420610eec.33.1796600967255;
        Sun, 06 Dec 2026 15:49:27 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:1b1b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm59007046eec.18.2026.12.06.15.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:49:26 -0800 (PST)
Message-ID: <accf6890-b826-4d82-862f-d6740efae1ff@gmail.com>
Date: Sun, 6 Dec 2026 15:49:26 -0800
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
Subject: Re: [PATCH net-next 06/11] selftests: drv-net: tc_flower_police: Test
 police parameters
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204000521.3396802-7-mohsin.bashr@gmail.com>
 <179642973128.3146.7181971439969789325@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179642973128.3146.7181971439969789325@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 4:15 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] selftests: drv-net: police_params() uses _add_filter() which
>    skips on error
> - [Low] The authorship and Signed-off-by chain in the commit "selftests:
>    drv-net: tc_flower_police: Test police parameters" contradict each…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test police parameters
> 
> This commit adds a police_params test case to tc_flower_police.py. It
> checks the pipe exceed action, peak rate, overhead and packet rate
> options of act_police. If the device rejects an option, the test checks
> that a plain police rule still limits traffic and then skips.
> 
>> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> [Severity: Low]
> This isn't a bug, but the Signed-off-by chain and the authorship don't
> seem to agree.
> 
> The Author is Mohsin Bashir. Jakub Kicinski's Signed-off-by comes before
> the author's, and there is no Co-developed-by tag.
> 
> Documentation/process/submitting-patches.rst allows two readings of a
> Signed-off-by that comes before the author's:
> 
>    - Jakub wrote the patch and passed it on. In that case the From: line
>      should name Jakub.
> 
>    - Jakub co-wrote the patch. In that case a
>      "Co-developed-by: Jakub Kicinski <kuba@kernel.org>" line should come
>      right before his Signed-off-by.
> 
> Should the From: line be changed, or should a Co-developed-by tag be
> added? The same pattern may also be on other patches in the series, but
> only this commit's trailer was checked.
> 
> [ ... ]
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> @@ -330,6 +337,46 @@ def police_dst_prefix(cfg):
>>           ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
>>   
>>   
>> +@ksft_variants([
>> +    KsftNamedVariant("exceed_pipe",
>> +                     f"{_police(RATE_MBIT, exceed='pipe')} "
>> +                     f"{_police(RATE_MBIT // 2)}",
>> +                     RATE_MBIT + RATE_MBIT // 2),
>> +    KsftNamedVariant("peakrate",
>> +                     _police(OFFERED_MBIT * 2,
>> +                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
>> +                     RATE_MBIT),
>> +    KsftNamedVariant("overhead",
>> +                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
>> +                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
>> +    KsftNamedVariant("pkts_rate",
>> +                     "action police pkts_rate 1000 pkts_burst 100 "
>> +                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
>> +])
>> +def police_params(cfg, action, expect):
>> +    """
>> +    Check police parameters beyond the rate and burst. A device that
>> +    offloads the rule must limit the traffic as configured. A device may
>> +    reject it, and a plain police rule must then still limit the traffic,
>> +    after which the case is skipped.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule, dst = _dst_ip_rule(cfg)
>> +
>> +    _check_baseline_rate(cfg)
>> +    added, err = _try_filter(cfg, rule, action, pref=10)
>> +    if added:
>> +        got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +        _check_rate(got, expect, "policed flow")
>> +        return
>> +
>> +    if _filter_info(cfg, 10) is not None:
>> +        raise KsftFailEx(f"Rejected filter left behind: {err}")
>> +    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
>> +    reason = err.partition("\n")[0]
>> +    raise KsftSkipEx(f"Not offloaded: {reason}")
>> +
>> +
>>   def main() -> None:
>>       """Ksft boilerplate main."""
>>       with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
> 
> [Severity: Medium]
> Does this fallback check actually fail when the plain rule can't be
> reinstalled?
> 

Actually, thinking more about this, we don't need this baseline check 
since we are already testing it in police_rate. We only need to check 
that a rejectd rule is not left behind. Will update this in v2.

> The commit message and the docstring say that after a rejection the
> test checks that a plain police rule still works. This goes through
> _add_filter(), though, and _add_filter() raises
> KsftSkipEx("Rule not offloaded: ...") whenever _try_filter() fails.
> 
> Consider a driver that rejects, say, peakrate but does not unwind its
> own state on that error path, for example by leaking a flow entry or a
> policer slot for the same dst_ip. The plain _police(RATE_MBIT) rule at
> pref 10 would then fail to install.
> 
> The _filter_info(cfg, 10) check won't catch this, because tc core has
> already dropped its software copy of the rejected filter. The failure
> is reported as a SKIP from _add_filter(), and ksft_run() counts it the
> same as a clean rejection.
> 
> So the regression this path seems meant to catch is reported as a
> skip. Only the case where the plain rule installs but does not limit
> the rate becomes a KsftFailEx.
> 
> Would it work to check plain police offload first? For example,
> install and remove _police(RATE_MBIT) before trying the parameterized
> action, or cache that result on cfg the way the baseline rate is
> cached. Then a failure to add the plain rule after the rejection could
> raise KsftFailEx, while devices that don't offload act_police at all
> would still skip.
> 

