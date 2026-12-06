Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600686;
	b=oQJtI5G9F7/u7UCRVbAEwnDbTokZqSXiqjIeNd1D5n3/yNTC76pf4fO9zMB3huoESDTH
	 yuSYm+L+DOajDuQtGL5IUgH6nvFGm41E7SlStAcQvlJJXHeGz6yQY5N3hcyoKbA5eXKxY
	 Cpwg813tmPQamRQIhggqw4ZBPzdAA9jH/mR7c2+GiwwIbnG2600cLDc3ULBU9DVB1Nh8p
	 IRiCC6E4fT//2TitqJ2snN9CBhOfGlqFUlmDlcY5N+a0034EEvl0b05MEJqmo05g5P/57
	 rv+bEbDRB8w/EJEcXXfnBo29nmzUjNBXqpMQ6TZupcYDwb4VNySboaxzYYv8uNcC4jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NP8EH1FU9YtUMdCa3LGWsUFpSl0nyqWDCF/VzYKmIEQ=;
	b=GIuVHQYcrwfoSug5MKk8LOtHNifKSxHGJfSZtLLVRHiBmSRPNlCGa699ds3m9lq/eWAI
	 M8nvCFU6d0NTlbmqO0Zg19C3DgtsSW27xMlLf2mmCmIJOsN/79QTu9CXwmAOEiRIg5FqM
	 MyOxUrO9MWtfAmoBDIYxSM6Qaf6PPxUiqy9G3yzUbPgcAIosXyDY+MQegEzRfNYur2PQ4
	 QTOlpWwfYtWAEvHqxmCW+jTwQlaJjubl4JBMA6aGlCOXbrtEuEOY/y1tmyUFUOLKjuSWP
	 ujMhYhl3Om2BfeSn1Tz7+1DZ9rsFppvaBLWAYwgrjAnDb3zSpDhQkgD1Vt4AHG0/zEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJf1DK3P;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28035606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28035606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJf1DK3P
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso4649405eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600684; x=1797205484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NP8EH1FU9YtUMdCa3LGWsUFpSl0nyqWDCF/VzYKmIEQ=;
        b=IJf1DK3PZUtxgoba2HclNQFUDdfEbwoKRkHxUf64Ax1gxebhP6HcEh9oxgSX0tSQmV
         Hccc1Vcph9Gw1ni2jKHeCoqEPAye2nCCH8PvIoloRLbY8J7KSPshjwTF/u53FeKZH9W9
         k+YSq9jTYyXw+y7fHIjYk2yeETdYi+bHdIoOqCrMJO0KF/ENpTBjikyfXKtE3hpudKFW
         Aa60WCLWi79oKrnL9Vlio+Zd7n0J6dWFdJuk8+rv3XO5xfTDrEQn9fQzj9ooOa9qTm5F
         e+qSPQvjL8Z3ECTZnyF+nEDCRX+NHx1snuYkK80O4i6YWckxFE/PmMQeoXVi2/9LnJux
         9sxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600684; x=1797205484;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NP8EH1FU9YtUMdCa3LGWsUFpSl0nyqWDCF/VzYKmIEQ=;
        b=WKKctcsKyimxMjpwjAsxdbXfrdD0hAlOBUeMUxoXVTOhf1YKz/jbRqamI0X3DSlAqv
         PXiW7FnJojvbhskCQP5Z+/9a0kq7NQc3+XfDE/G0lQ6+SWL27a7cH0kcP9fHuf+tl6Kp
         4SCmhfEDKbdZXqYNsLcoWdhRb7F8GPztMd5VNcYoKBqBmgGpLgZnnWO3uXxSt++Cec3O
         SFtQt/kTEpv6plnJNxheZx2A9znpbaZrDKEN4IxvfzOd5n/qCVREB4Q8CFr6IRWmKGTW
         Ln/xUuLDOCuZcjmBISXdKfzOsuHcAJhREBnJufOxXKXU+Dm52hwCclnOCyW7Z7Z8O6lb
         DDwA==
X-Forwarded-Encrypted: i=1; AL+hErFXEd6CheB5DxLZ9SXXA3LvO18gvS/s24ELaQfLktK+G3zaqU00edECHso5+daIIpZpN5IMGRlDk0q8HjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfYbhvsPUAkzcIzagr2W4V02+zr6eJvFHDWuenbEcuuUkU2Ot2
	XRKGZ6/0hiZZTZrMzA8M2naPEWWV5TOTPFYMSoQbci+ziCknogOuXRsN
X-Gm-Gg: AZFdTZdluOne/It6ckMZuUdRfAoqE0pKJGvzYgVKiJrtDvgBTxQ65H3wnDVG2y4A9oa
	I283sQb1GMUvKaR/he9FOIiqDXVm1I9/9uM7bOLnu4rh+0tgvHk8/ooL/XDFIgXMpI1zOnO2VwM
	8YVXArO2OIFcAkZ9IPjbbviIsD3xIj/f+b+k9BxSJZEL2iUgy4R/7f94kCSxr2ILwEOiCV2VBgM
	b8tBjWeYb061AKDkt1TyeZHwiyR/STXGvg7YBrrMVmRarKPyhK+qS+2OZHmDwkTpgr4I4rPrFbL
	Vhk7lUXzw/hrwGyL1vZUCSCmSbOvhEca84OSbKwZ48ENtcFDseJiGvc6uNWP2Vce4r3eggc3XrM
	wsf4MB/+RaAgdrzWJVRGu/mDFLEo9m3eY47QLsqJvELwRIU2xQxPseqwIGiudqMuG1sMAkLJY3j
	IQHdMq0kbtLP26Sr7JaYQxgG/Qr9ZR6sNIHdFgjJIVDTSVX6HBYKbLZR6kGqh1MllZAjrpRKXja
	fykuvvJ4FWCdmgcD9rT07oK2q/dxP1SSIX67DePRYCce+KW72kiwEEDWRfgL27riEarTKxxF8Wh
	VS1FbvhWwUYbREHF53Yn3YNB8RZUypFKrdfwrikwQ7TQ6yZfBeSnymP8W5qFjKExdw==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr12784411eec.2.1796600684014;
        Sun, 06 Dec 2026 15:44:44 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:1b1b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm35370251eec.20.2026.12.06.15.44.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:44:43 -0800 (PST)
Message-ID: <ff123176-1d4a-482a-9d67-8f3c7f13b8af@gmail.com>
Date: Sun, 6 Dec 2026 15:44:42 -0800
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
Subject: Re: [PATCH net-next 07/11] selftests: drv-net: tc_flower_police: Test
 multiple policers
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204000521.3396802-8-mohsin.bashr@gmail.com>
 <179642973256.3146.13809553627644999013@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179642973256.3146.13809553627644999013@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 4:15 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] selftests/drv-net: police_shared_action() allows a dropping
>    rule to pass
> - [Low] The authorship tags contradict the From: line.
> - [Low] selftests/drv-net: police_shared_action() index exceeds HW
>    policer table size
> - [Low] selftests/drv-net: _iperf3_flows() does not reap child or close
>    pipes on kill
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test multiple policers
> 
> This commit adds three tests to tc_flower_police.py: police_independent,
> police_shared_action and police_priority. Together they check that a
> device keeps separate policers apart, shares a police action across
> rules when asked to, and applies overlapping rules in priority order.
> Both flows run at the same time through a new _iperf3_flows() helper.
> 
>> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> [Severity: Low]
> This isn't a bug, but do these trailers match the From: line?
> 
> The author is Mohsin Bashir, but the first Signed-off-by is Jakub
> Kicinski's, and there is no Co-developed-by tag.
> 
> Documentation/process/submitting-patches.rst says the first SoB entry
> signals primary authorship. It also says that when a patch has more than
> one author, each co-author needs a Co-developed-by tag immediately
> followed by their Signed-off-by.
> 
> If Jakub co-developed the patch, should the block look like this?
> 
>      Co-developed-by: Jakub Kicinski <kuba@kernel.org>
>      Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>      Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> If Jakub is the sole author, should the From: line carry his name
> instead?
> 
> Every patch in the series has the same trailer, from "selftests:
> drv-net: Iperf3Runner: Support UDP and server side results" through
> "selftests: drv-net: tc_flower_police: Test policing with RSS contexts",
> so the same change would apply to all of them.
> 
> [ ... ]
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> @@ -377,6 +378,108 @@ def police_params(cfg, action, expect):
>>       raise KsftSkipEx(f"Not offloaded: {reason}")
>>   
>>   
>> +def _iperf3_flows(cfg, dsts, bw_mbit):
>> +    runners = [Iperf3Runner(cfg, port=port, server_ip=dst)
>> +               for dst, port in zip(dsts, rand_ports(len(dsts)))]
>> +    servers, clients = [], []
>> +    try:
>> +        for runner in runners:
>> +            servers.append(runner.start_server(json=True))
>> +        for runner in runners:
>> +            clients.append(runner.start_client(background=True,
>> +                                               duration=MEASURE_SEC, omit=1,
>> +                                               udp_mbit=_payload_mbit(bw_mbit),
>> +                                               length=UDP_PAYLOAD))
>> +        for proc in clients:
>> +            proc.process(terminate=False, timeout=MEASURE_SEC + 15)
>> +        for proc in servers:
>> +            proc.process(terminate=False, fail=False, timeout=5)
>> +    except CmdExitFailure as ex:
>> +        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
>> +        raise KsftFailEx(f"iperf3 failed: {out}") from ex
>> +    finally:
>> +        for proc in clients + servers:
>> +            if proc.ret is None:
>> +                try:
>> +                    proc.process(terminate=True, fail=False, timeout=5)
>> +                except subprocess.TimeoutExpired:
>> +                    proc.proc.kill()
>> +    return [_rx_mbit(server.stdout) for server in servers]
>> +
>> +
>> +def police_independent(cfg):
>> +    """
>> +    Check that two rules with their own police actions each enforce their
>> +    own rate.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule1, dst1 = _dst_ip_rule(cfg)
>> +    rule2, dst2 = _dst_ip_rule(cfg)
>> +
>> +    _check_baseline_rate(cfg)
>> +    _add_filter(cfg, rule1, _police(RATE_MBIT // 4), pref=10)
>> +    _add_filter(cfg, rule2, _police(RATE_MBIT // 2), pref=11)
>> +
>> +    got1, got2 = _iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2)
>> +    _check_rate(got1, RATE_MBIT // 4, "first filter")
>> +    _check_rate(got2, RATE_MBIT // 2, "second filter")
>> +
>> +
>> +def _skip_rejected(cfg, err, pref, what):
>> +    if _filter_info(cfg, pref) is not None:
>> +        raise KsftFailEx(f"Rejected {what} left behind")
>> +    ksft_pr(err)
>> +    raise KsftSkipEx(f"{what} not offloaded")
>> +
>> +
>> +def police_shared_action(cfg):
>> +    """
>> +    Check that two rules sharing a police action index are limited together
>> +    to a single rate.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule1, dst1 = _dst_ip_rule(cfg)
>> +    rule2, dst2 = _dst_ip_rule(cfg)
>> +    while True:
>> +        index = random.randint(1000, 60000)
> 
> [Severity: Low]
> Does this leave the killed process behind?
> 
> proc.process(terminate=True, ...) ends up in cmd._process_terminate().
> That function calls self.proc.communicate(timeout=timeout) before it
> closes self.proc.stdout and self.proc.stderr and sets self.ret. When
> communicate() raises subprocess.TimeoutExpired, none of that happens.
> proc.proc.kill() then only sends SIGKILL.
> 
> Nothing waits for the child afterwards. It stays a zombie, and its
> pipes stay open until the objects are garbage collected. The deferred
> teardown of the test addresses and the clsact qdisc can then race with
> the dying iperf3 process. Later test cases in the same run also keep
> the leaked descriptors.
> 
> Would it be better to follow the kill with proc.proc.wait(), or with
> another proc.process(terminate=False, fail=False) call? The kperf
> helpers in drivers/net/lib/py already handle their kill path that way.
> 
> [Severity: Low]
> Will this index work on devices that map the police action index
> straight onto a hardware policer slot?
> 
> The kernel hands act->tcfa_index to drivers as
> flow_action_entry.hw_index, and some in-tree drivers use it directly.
> ocelot_flower_parse_action() computes pol_ix from a->hw_index plus
> vcap_pol.base, and returns -EINVAL once that reaches vcap_pol.max,
> which is 191 on VSC7514. enetc_psfp_parse_clsflower() uses
> entryp->hw_index as the flow meter index.
> 
> random.randint(1000, 60000) never picks anything below 1000. On such
> hardware the first _add_filter() in police_shared_action() would be
> rejected, and the test would bail out before the shared rule is even
> tried. That can happen even if the device supports shared policers
> just fine.
> 
> Could the first rule be installed without an explicit index, and the
> index the kernel assigned be read back for the second rule? For
> example, _filter_info() on pref 10 could provide it, if it exposes the
> action index. Or would probing for a free index starting from a low
> value be simpler?
> 
>> +        if cmd(f"tc actions get action police index {index}",
>> +               fail=False).ret:
>> +            break
>> +
>> +    _check_baseline_rate(cfg)
>> +    _add_filter(cfg, rule1, _police(RATE_MBIT, extra=f"index {index}"),
>> +                pref=10)
>> +    added, err = _try_filter(cfg, rule2, f"action police index {index}",
>> +                             pref=11)
>> +    if not added:
>> +        _skip_rejected(cfg, err, 11, "Shared police action")
>> +
>> +    total = sum(_iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2))
>> +    _check_rate(total, RATE_MBIT, "aggregate of shared action")
>> +
>> +
>> +@ksft_variants([
>> +    KsftNamedVariant("slow_first", 10, 20, RATE_MBIT // 2),
>> +    KsftNamedVariant("fast_first", 20, 10, RATE_MBIT),
>> +])
>> +def police_priority(cfg, slow_pref, fast_pref, expect):
>> +    """
>> +    Check that of two rules with the same match, the one with the lower
>> +    priority value decides, whichever of them is installed first.
>> +    """
>> +    _setup_clsact(cfg)
>> +    rule, dst = _dst_ip_rule(cfg)
>> +    _check_baseline_rate(cfg)
>> +
>> +    _add_filter(cfg, rule, _police(RATE_MBIT // 2), pref=slow_pref)
>> +    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=fast_pref)
>> +    if not added:
>> +        _skip_rejected(cfg, err, fast_pref, "Second rule with the same match")
>> +
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, expect, "rule with the lower pref")
>> +
>> +
>>   def main() -> None:
>>       """Ksft boilerplate main."""
>>       with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
> 
> [Severity: Medium]
> Can this check pass when one of the two rules is not forwarding
> anything?
> 
> _iperf3_flows() is called with OFFERED_MBIT // 2, so each flow offers
> 100 Mbit/s. That is already the full RATE_MBIT of the shared policer.
> Only the sum of the two measured rates is compared against RATE_MBIT.
> 
> Suppose the device mis-programs the second rule, the one created with
> "action police index N", and drops all of its traffic. The first flow
> alone then delivers about 100 Mbit/s, and _check_rate() is satisfied.
> The same holds the other way round.
> 
> That looks like exactly the kind of breakage a shared-action test
> should catch. Would it make sense to also check that each value
> returned by _iperf3_flows() carries a meaningful share of the rate?
> 
> Alternatively, each flow could offer less than
> RATE_MBIT * (1 - TOLERANCE). The policer is still oversubscribed in
> aggregate, but a single flow can no longer reach the limit on its own.
> 

That's a fair point. Each flow offers the full shared rate, so a dead 
rule can go unnoticed. That said, a shared policer does not guarantee a 
fair share between the flows, so we can't expect half the rate on each. 
I'll update this in v2 such that the test will also check that both 
flows are active and each gets at least a quarter of the total.

