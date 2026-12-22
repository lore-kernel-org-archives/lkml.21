Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953558;
	b=Plp5cRLp0vSrKpszee/IjZXqGosxd+aaZuXAVtSTQ0v/FlrVRhU3qnwnfJW8nVfxveab
	 Op0I2EgUXoJawwMyzzEEnFgkRiNlA26ZIVHxVNBHYaGf9wX9z+3lU/0oM5/z9rgiVO153
	 hohrOTchIl+WtzDNx1K43/Q7nKngAFGRpszG8FBkZePbakKNJ9D8GmCDYqvwUoSYQ7k+Y
	 no6TObGzOvB/kzJbYvJJwnguZPhQ72R96IM6G82yEscaSsuwOlAWgckDgm9+5H+ySQ/hJ
	 TD/E5MvYGjeF6FyzWtqEGeTVLlew3/7uXmkH5FmKB2lmqn42VQQj/+45T+Q9t8t5ytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953558;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=f8ScppRaL/MOJ5O8PCyO2PXzPk/b/fil/FhpJS081/0=;
	b=jUC4mbeyFcuma9jrPcVWV/QhxQtXCNcqgMC0xckKRo/4ORZ4IBx84XhrZ3jW8kb1g3Rx
	 3qlLA1Uu1DJF0yskv+6XOk8Y/fGYy7WQsmDTljvjfo2Ij6z6nuJwDqOGfxLvEhyIt18he
	 VFDcU3d9rfiAqjVuv3filWnKl8gHv/+voFc4eIwrwSL4coSbAznkcOn5yuEuhd4CQLlhS
	 sqdjaTUxRLKX3bv8Tx4aICd5QjVrjI1lDWS+AEiqJ/oLDBdON2h4EfF13DsOmgRMlqZx0
	 /+b3QsDMKqGVs35LBiD6pPzAP2LtrGENZIdT2HXOTqYnJPQvStCLl0LO0VUhSMCjoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZVq3jOGy;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D780606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D780606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZVq3jOGy
Received: from [192.168.1.10] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 372ED20B7169;
	Tue, 22 Dec 2026 07:32:35 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 372ED20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797953556;
	bh=f8ScppRaL/MOJ5O8PCyO2PXzPk/b/fil/FhpJS081/0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZVq3jOGyz/e8ODGMFSYE+y3ZTw0Xo53mvFxyA/jGqKrlJ09uPkHO6+flTcLKSA+Tv
	 3nDxZYzVCioW4fLl7Ad0+9IXH5g8jejOaV//V7ZgUc3mU6ywHngedyX4TMpjHljv+b
	 /oKdfVTd4/IRhmTlzOFD2SwzOg9Pn4iZYAzLdLgI=
Message-ID: <1c6620e0-f7c4-4dea-9532-79c44e6a29a7@linux.microsoft.com>
Date: Tue, 22 Dec 2026 21:02:33 +0530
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
 srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infradead.org
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
 <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
 <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
 <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22-12-2026 19:35, Julia Lawall wrote:
> 
> 
> On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:
> 
>>
>>
>> On 15-12-2026 12:54, Julia Lawall wrote:
>>>
>>>
>>> On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
>>>
>>>> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
>>>> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
>>>> suffixes that do not match the cpuhp_state phase they register under.
>>>>
>>>> Add a Coccinelle report-mode script to flag mismatches between the
>>>> registered enum cpuhp_state and the state name suffix.
>>>>
>>>> There are several cpuhp_setup_state*() callers intentionally use
>>>> descriptive names (such as scs:scs_cache or x86/splitlock) without a
>>>> :<phase> suffix. Flagging every name that lacks a phase suffix produces
>>>> false-positive noise in make coccicheck. So restrict the check to names
>>>> that end with a known phase suffix that conflicts with the registered
>>>> cpuhp_state.
>>>>
>>>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>>>> ---
>>>> Changes in v2:
>>>> 1. Expanded the function names instead of using regexp. With this
>>>> change, the script completes in ~14 seconds while v1 took ~13 minutes in
>>>> my setup.
>>>> 2. Suffix ":offline" is also accepted when teardown callback is
>>>> available and startup is not available.
>>>>
>>>>    scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>>>>    1 file changed, 78 insertions(+)
>>>>    create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>>>
>>>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> b/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> new file mode 100644
>>>> index 000000000000..82d6d4c614d7
>>>> --- /dev/null
>>>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>>>> @@ -0,0 +1,78 @@
>>>> +// SPDX-License-Identifier: GPL-2.0-only
>>>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>>>> +//
>>>> +// Confidence: Medium
>>>> +// Options: --no-includes
>>>> +
>>>> +virtual report
>>>> +
>>>> +@r@
>>>> +expression state, label, invoke, startup, teardown, multi;
>>>> +position p;
>>>> +@@
>>>> +(
>>>> +  cpuhp_setup_state@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
>>>> +|
>>>> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
>>>> +|
>>>> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
>>>> +|
>>>> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup,
>>>> teardown, multi)
>>>> +)
>>>> +
>>>> +@script:python depends on report@
>>>> +state << r.state;
>>>> +label << r.label;
>>>> +startup << r.startup;
>>>> +teardown << r.teardown;
>>>> +p << r.p;
>>>> +@@
>>>> +PHASE_SUFFIXES = (
>>>> +    ":prepare",
>>>> +    ":dead",
>>>> +    ":starting",
>>>> +    ":dying",
>>>> +    ":online",
>>>> +    ":offline",
>>>> +    ":predown",
>>>> +)
>>>> +
>>>> +s = state.strip()
>>>> +n = label.strip()
>>>> +if n.startswith('"') and n.endswith('"'):
>>>> +    n = n[1:-1]
>>>> +    expected = None
>>>> +    if s.endswith(("_PREPARE", "_PREP")):
>>>> +        expected = (":prepare",)
>>>> +    elif s == "CPUHP_BP_PREPARE_DYN":
>>>> +        su = startup.strip()
>>>> +        td = teardown.strip()
>>>> +        if su == "NULL" and td != "NULL":
>>>> +            expected = (":dead",)
>>>> +        elif su != "NULL":
>>>> +            expected = (":prepare",)
>>>> +        else:
>>>> +            expected = (":prepare", ":dead")
>>>> +    elif s.endswith("_DEAD"):
>>>> +        expected = (":dead",)
>>>> +    elif s.endswith("_STARTING"):
>>>> +        expected = (":starting",)
>>>> +    elif s.endswith("_DYING"):
>>>> +        expected = (":dying",)
>>>> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
>>>> +        su = startup.strip()
>>>> +        td = teardown.strip()
>>>> +        if su == "NULL" and td != "NULL":
>>>> +            expected = (":offline", ":online")
>>>> +        else:
>>>> +            expected = (":online",)
>>>> +
>>>> +    if expected and n.endswith(PHASE_SUFFIXES) and not
>>>> n.endswith(expected):
>>>> +        coccilib.report.print_report(p[0],
>>>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix
>>>> {expected})")
>>>
>>> Hello,
>>>
>>> What is all of the python code doing?  In particular, I wonder why you
>>> need to use python to check for NULL.  And can't you use regexps in the
>>> matching rule to take care of the various endswiths, etc?
>>
>> Thanks for taking the time to look into this, much appreciated.
>>
>> Python is not required for NULL check, it is used for
>> coccilib.report.print_report in report mode. But Python is not strictly
>> required.
>>
>> I used regexps in v1, as Nicolas pointed out it was very slow. Moving away
>> from regexps led to 60x reduction in time required for running this script.
>>
>> Is Python usage not preferred for this? If so, I can redo this. I would like
>> to understand whether this cocci check is useful.
> 
> It's not really in the spirit of Coccinelle to match code as strings using
> python.  But you have a lot of relationships between different things and
> special cases.  I think that doing anything different than what you have
> done would lead to a lot of rules and a lot of redundant endswith calls.
> I think that overall, what you have is probably the best one can do.

Thanks.

> thanks,
> julia
> 
>>
>>> Maybe you could provide some examples that illustrate what you are trying
>>> to match and what are the tricky cases?
>>>
>>> thanks,
>>> julia
>>
>>

