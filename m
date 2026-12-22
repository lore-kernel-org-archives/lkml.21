Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948152;
	b=cnmXKXriMmaLwhYPu/oavIqVT9l5TgVIxoQqmtBRCuHrLKDEwLC17ts/ANYrL/2sK5Ft
	 tgfA8C0Vqi6DsoayUyIuQQZNSfhDGrsBg9LKglgeDhNWdPlLYUU4dfnrOETlUbVh54XLt
	 GdpOwzsNqQnuYtPsnM1Sa3ndj/VxJF76j4XRzgCGfyZ2XeudkcpG8cndVvlLHMWBQIpAY
	 P6x/pSCQGJG4dkYRR0O1a/pwytj0xAjurZoVcPbcAEsGIXd/8wZvRORYdP5cwB3lCa6mz
	 Ekgv4214Z5qwPwhXTR7fSdPhqbLrYoslPZEEQ/wLi2DvjtyfEdakdO6Y2sQzih0gXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948152;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=y97GCYb8APLWAtjBXh/XI0CyvS/wjbet4tqm7ThSsfE=;
	b=SriZrvmDGqRz/lQ0qdktHrQ2CjnNUHKMXhwvJWz2QOf09bypS4H6Cw+vgoSAxk/MeGbt
	 bx5t7JAHkl+Au2dgVMHyz5qLgj/55EH5q0takZSjwGpDWd1y9++WqehG5GV++1OsprScd
	 dLIL4Jq6oZ7D2qvyzLHTA8qItnEVq0GOfmV9K/w2cYsmwmFPTA6rppMTLLaihrcRywgW4
	 yvVXqaRYJmWhxc60m+9XcGFTw0Lmh3b7u4ckCcJpYS7UHMLX+sLNwS9GlWCTazQ6q2+/d
	 lzaLvRJyFffjlOieE+lHhLHuZR6epwb4GnYogSwwViIbnuQl6XhQaX6tTMTFvbDBClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lNOH50c6;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C21CC606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lNOH50c6
Received: from [192.168.1.10] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id ECF5520B7167;
	Tue, 22 Dec 2026 06:02:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com ECF5520B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797948150;
	bh=y97GCYb8APLWAtjBXh/XI0CyvS/wjbet4tqm7ThSsfE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lNOH50c6xJG8h+ju4UoWjpETxAOdfq2VXw7e3aG/OtPV7pmanTkwjL6jatfHk+tjt
	 X/iIZSX/RWwcrpJU+4Fb31uUG7qrxy1h1Ar0ymrpTFhwRMcAdm4Cw47tAU2HBLsphW
	 yUbNWZBT9VLID+gZH/FaoC5khrK0KN0Q+9JnPboY=
Message-ID: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Date: Tue, 22 Dec 2026 19:32:27 +0530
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
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
To: Julia Lawall <julia.lawall@inria.fr>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infraded.org
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15-12-2026 12:54, Julia Lawall wrote:
> 
> 
> On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
> 
>> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
>> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
>> suffixes that do not match the cpuhp_state phase they register under.
>>
>> Add a Coccinelle report-mode script to flag mismatches between the
>> registered enum cpuhp_state and the state name suffix.
>>
>> There are several cpuhp_setup_state*() callers intentionally use
>> descriptive names (such as scs:scs_cache or x86/splitlock) without a
>> :<phase> suffix. Flagging every name that lacks a phase suffix produces
>> false-positive noise in make coccicheck. So restrict the check to names
>> that end with a known phase suffix that conflicts with the registered
>> cpuhp_state.
>>
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>> Changes in v2:
>> 1. Expanded the function names instead of using regexp. With this
>> change, the script completes in ~14 seconds while v1 took ~13 minutes in
>> my setup.
>> 2. Suffix ":offline" is also accepted when teardown callback is
>> available and startup is not available.
>>
>>   scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>>   1 file changed, 78 insertions(+)
>>   create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>
>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> new file mode 100644
>> index 000000000000..82d6d4c614d7
>> --- /dev/null
>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> @@ -0,0 +1,78 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>> +//
>> +// Confidence: Medium
>> +// Options: --no-includes
>> +
>> +virtual report
>> +
>> +@r@
>> +expression state, label, invoke, startup, teardown, multi;
>> +position p;
>> +@@
>> +(
>> +  cpuhp_setup_state@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
>> +|
>> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
>> +|
>> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
>> +|
>> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
>> +)
>> +
>> +@script:python depends on report@
>> +state << r.state;
>> +label << r.label;
>> +startup << r.startup;
>> +teardown << r.teardown;
>> +p << r.p;
>> +@@
>> +PHASE_SUFFIXES = (
>> +    ":prepare",
>> +    ":dead",
>> +    ":starting",
>> +    ":dying",
>> +    ":online",
>> +    ":offline",
>> +    ":predown",
>> +)
>> +
>> +s = state.strip()
>> +n = label.strip()
>> +if n.startswith('"') and n.endswith('"'):
>> +    n = n[1:-1]
>> +    expected = None
>> +    if s.endswith(("_PREPARE", "_PREP")):
>> +        expected = (":prepare",)
>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":dead",)
>> +        elif su != "NULL":
>> +            expected = (":prepare",)
>> +        else:
>> +            expected = (":prepare", ":dead")
>> +    elif s.endswith("_DEAD"):
>> +        expected = (":dead",)
>> +    elif s.endswith("_STARTING"):
>> +        expected = (":starting",)
>> +    elif s.endswith("_DYING"):
>> +        expected = (":dying",)
>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>> +        su = startup.strip()
>> +        td = teardown.strip()
>> +        if su == "NULL" and td != "NULL":
>> +            expected = (":offline", ":online")
>> +        else:
>> +            expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> 
> Hello,
> 
> What is all of the python code doing?  In particular, I wonder why you
> need to use python to check for NULL.  And can't you use regexps in the
> matching rule to take care of the various endswiths, etc?

Thanks for taking the time to look into this, much appreciated.

Python is not required for NULL check, it is used for 
coccilib.report.print_report in report mode. But Python is not strictly 
required.

I used regexps in v1, as Nicolas pointed out it was very slow. Moving 
away from regexps led to 60x reduction in time required for running this 
script.

Is Python usage not preferred for this? If so, I can redo this. I would 
like to understand whether this cocci check is useful.

> Maybe you could provide some examples that illustrate what you are trying
> to match and what are the tricky cases?
> 
> thanks,
> julia

