Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533805;
	b=fAkAL/XO6ZVv56qCetTfcEHNGUoVAJiJFJWYcOvgvEfk/udBGVbvZrxBc9TurQr4eFWC
	 jhXaPcgHxx0wRoQ7z+DunxwfOgORM9EuCQlHhk292s7wuqJUtM9dCLwIHs3VlK072dm1S
	 AZKrRrj3E4o1oLbp0BfwjaAd+O+Wsaboknu4GnAoASSNRUZ5fevXGB4D/339Jnobkf7ku
	 Z1BPqVHCOdiA/r1iHXS647MlGY07ybyiI6QFUMiMqinNwzz+dhVpl26VFDA1DGVLTxWb9
	 TImXcSLPStGvJXi3eSom6JEvvUWhb/mI91evfTMFC82X+1NRSkj8revBM4XPOaqOcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
	b=J1kFv/Dw07EchbZJoREqtC8FyxeF3iDbEdf+JcIOHq2d9x5ZiYsHIa9JjZZivPU6cwiU
	 Ta7eNIHSgiQv9euQ2Oo+HgiNrM93BinaV+QuMzBUiZO2ux/VpIlq580LvUwnjvs6Q6EzO
	 AVokyv18OFuZitBR3IL7naTVyEBOlBVO9mmnRh1g+YKm72IfOHuxbnPkXz5V+vsKJU0II
	 wGDXU9uDHqhIMdT1XacdkvVOI6zlSIZqV3ZKMqnCaU8cY+hlH9p/KqTasXEJs+rhekPtw
	 d+gmra9vbIShevtScmOQlJ6qRvwVP2BAIsfGW8mSB0Bo2FxY3egDpYYPjO2c9EsbUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyYGqhg9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6610A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6610A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyYGqhg9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1672356eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533805; x=1798138605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
        b=UyYGqhg91EQOoyG7Yk9TCDsZF374tTVPFeq9vhrH1eYQgU8gTZWDnc0LzELjkA2gCh
         2qCRuS/5e+4FrOWhr7b/YCS+bPqjw2hpHWOdqVCQY7GeG7oMM3jSQByjIlqF7cJyp2WN
         nGlaNUmT33xV8vZZo3Io8+LdzwzMdROueJH6mQHad/h+clJ33FkW0E8BCtfO+aRibvAG
         OlfQoGie04TkifqUzKu/wQ36dyUyT/MCeFTJeNfw90WVsvuTumJBlcUmpcyW6FXAqfWR
         3i0PJUvjvFuov70sAnHpUirWBjOBLpLsKPvYqZkzhyjswCOmQHe+0S4U57hv2kIPHuQT
         44+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533805; x=1798138605;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGWhnEL0FYnGdFIfG+gtUKgnReHQV5MJObR8FflBAIg=;
        b=DLnfIUIwHltI9VH9tbdgpjXfnoKkyDI1rClSIaphghtJRx3oV3YgCa6bF2bE/DLe2Y
         Y4ctqbK3/RcAl5ZSuONginafLX/6/PoXCqN3fRBEoz2djxzuJqlt8Esf4uNdJy0qrBDA
         j6Vec1fB7tMeMoy6Od8I3+15JtxbnEJWFY3rqCQbHeM42yhe/ZdqdvZeXnWbXf65wlTr
         OdXHTOz6ZbqQM7jLUuIUh0TGanrHEHCruHUyo+3dtr9OI/xneDwCjZT7UPt671bjdIji
         NF8dz7SBio1vMHKLHSmYNQSh51guAwzal2pZ70nLalLXcOWwHhxiPdJxzzTJgV9aJKp9
         wWWw==
X-Forwarded-Encrypted: i=1; AL+hErHa/KsPS8feshrpZrHLgLEogFDwyl+R/yjgKe079chk1vKFjKZl9WuwQJZqZZGuO5fix0KXZhvI1IFOwWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYR6EeDymWsIbZKw74zInUIBNmIV1L21yWwOeNiF1Gx7BuuKYt
	r68afX2Wsredhtrr3NEBViCyqttgl84O9LVLisOcDLbHg0R1l1IqLkRI
X-Gm-Gg: AZFdTZeOurH0R9gmcCeXMOz6oEYDycQltLrYqRl6q4WtVo4pwIqoaMihPeuZNqVwUmZ
	+Ch08eBcwCig+pZ1+GSeCub1TdFDM8yplb5XO/3jzi6xGU/nA7koiR85NKTJiGU691oGWMYF5o5
	dLbNNNT7t5qo5Z1u2PtjEh8O4q8bP8Q8ZYwzhKfkFwZVqxpUi8LREBlBmBMfJZUVRuMvqi4zP0b
	NULIDpF9Zki50Ri1+ffCK2vnbIcYp9MPqNJtDjXC6l3b5v9DEEugASN7D1O9h0XUw9NuC/h+Tsk
	Xn+KrglJlOj/lrqHAHmxhroqtIe6uJ5LgBWvP0fN2TMsDrVS+Vb8rSQHG3vC1HHO94ipDtGzqB5
	1NXHFgJiG9jjqKYD8fmNd/ZkmNPJw7RTGnys8aiaRtpZYNHa64Ydnay7khwD8o78LIe72ksV5rL
	mgeZ8KEF3GNmcdHmIlgcPh27zBO2Dlhz9DEETGyxecyBeXgT0biPnMwbyPpZQjxrkjKMJUGObki
	S4VFIqPXPwAuEhAThVJMVRxUpp5A8+rtLV+f/5V0BiTaWaNhmtfXLXc+RS7UPQg+Is+mFfn097m
	YbWRZJ7Rmo4ji4IEcPWsLXhWUpJieW5ZF8yfwmlQcVPoD4uvmDfJGze0TdgE63ylyWGb7AY/oJ3
	82MwljMVVYhlAi08hH9TJpcYVF2kXQ2AyO/l5xtURTd0=
X-Received: by 2002:a05:7300:6d06:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a72595bc4mr3843515eec.9.1797533804270;
        Thu, 17 Dec 2026 10:56:44 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm24124277eec.8.2026.12.17.10.56.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:56:43 -0800 (PST)
Message-ID: <75bafd45-ad23-40fd-9543-9ae072217d40@gmail.com>
Date: Thu, 17 Dec 2026 10:56:43 -0800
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
Subject: Re: [PATCH net-next v3 07/11] selftests: drv-net: tc_flower_police:
 Test multiple policers
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-8-mohsin.bashr@gmail.com>
 <179751861128.3147.1161313515664534011@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751861128.3147.1161313515664534011@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_shared_action() in
>    tools/testing/selftests/drivers/net/hw/tc_flower_police.py checks the…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test multiple policers
> 
> This commit adds three tests to tc_flower_police.py: police_independent,
> police_shared_action and police_priority. They check that a device keeps
> separate policers apart, shares a policer when rules use the same action
> index, and applies overlapping rules in priority order. A new helper,
> _iperf3_flows(), runs two iperf3 UDP flows at the same time.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 95f99bf0e1991..0940a25c29f3c 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> @@ -381,6 +382,99 @@ def police_params(cfg, action, expect):
>>       _check_rate(got, expect, "policed flow")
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
> 
> [ ... ]
> 
>> +    return [_rx_mbit(server.stdout) for server in servers]
> 
> [ ... ]
> 
>> +def police_shared_action(cfg):
> 
> [ ... ]
> 
>> +    total = sum(_iperf3_flows(cfg, [dst1, dst2], RATE_MBIT * 4 // 5))
>> +    _check_rate(total, RATE_MBIT, "aggregate of shared action")
> 
> [Severity: Medium]
> Can this check fail on a device that shares the policer correctly?
> 
> Each value that _iperf3_flows() returns is a _rx_mbit() average taken over
> that server's own non-omitted intervals. The two clients are started one
> after the other with background=True. On a remote host each one gets its
> own ssh Popen and its own iperf3 control handshake, so nothing limits the
> start gap d between them.
> 
> Once the first flow stops, the later flow runs alone for about |d| seconds
> at its full 80 Mbit/s offered rate. That is below the 100 Mbit/s policer,
> so none of it is dropped, and all of it falls inside that flow's measured
> window. The sum then comes out at roughly:
> 
>      100 + |d| * (80 - s_late) / MEASURE_SEC
> 
> Here s_late is the later flow's share of the policer while both flows are
> running.
> 
> The commit message says:
> 
>      The second flow starts slightly later, so with a shared
>      action the sum reads a few percent high, within the 10% tolerance.
> 
> That seems to hold only when d is small and the split is roughly fair.
> The docstring itself notes that a shared policer does not guarantee a fair
> share.
> 
> With s_late = 50, the 110 Mbit/s upper bound is crossed once |d| is above
> about 1.67s. With s_late = 20, it is crossed once |d| is above about
> 0.83s. If |d| is above 1s, the earlier flow also runs alone for part of
> its own window, which adds to the bias.
> 
> Would it be more robust to measure both flows over a common time window,
> for example by trimming the intervals to the overlap, or to synchronize
> the client starts?
> 

Right. The thing is clients are started back to back in the background, 
and the gap is only the difference between the two ssh connects and 
iperf3 handshakes which I expect to be a few ms maybe?. Even at 100 ms 
that adds about 1 Mbit/s to the sum, which is well within the tolerance.

In my testing on mlx5 over ssh, the sum was measured 99.6–99.7 Mbit/s.
