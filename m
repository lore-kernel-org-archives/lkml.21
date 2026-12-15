Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316383;
	b=HIZMC+BeUYCa0QL2OYR/uqUdUvKuQBfocYvRv37IsywUioCQW7QjOS+NW3ig3xO6iCuE
	 xqcl1uyTcE86ZZsTDXqFI7JsNILIVxst8ngmSm3TzXhWHZ1B7yfrEFIpBOi+LmPswnMAO
	 TEnn9JBGL460PaVr0oJdB7p+LIDgaTwNf4cdTld/PA9Kx9iH6JzIF6dPu0iSpcVeHb+rq
	 tLh1jW+JFJARe7I3qIrE6aZYWvhG3CrLOKzd2+2BKmC1pNw6vspBXMEszEuj7nHlh8l2O
	 IpsvlBG+0xSbxvF1NGSagbBnlxJzsv0mMaVsXW07gI4n/aZmkxNwVngudnbfg3RK+7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316383;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=SzGoBzrAbPlDwNYv/OyMMMH56TWHREmRTeSYDT2j9ko=;
	b=UhMp1ZlT6eeOaBpsu2Kh6Bfe+X1SBJ9F/J1pbRXp/ybmB7hQURKor/RNySvjv8ZeCndm
	 LkV0hTXxmfx01oQSfeq+Q/XnRqrIfHlaXl7esX0Jr2YD5SFdYMhIq8je+wjLOt92UQHni
	 NqkkQbSXPa3SuF/fGlz+RiR8RIO6n2UBMVc/NaaHH/yMrny1ecNeb692JkS+1PFTi+Acr
	 Frw9WsQmO/laf6M4BPvMfNq/JpbjMZUKLE8r4I2IwIysF++aQUXgBZNaoAjeaXEbuLqu4
	 I2peGDMm7HUT2zHFkvp3LMPiO1OuJuLwC7zi3sMDMYVeLg8AUphEhkuVbQCyBSDdDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pGc1Fm0P;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB80A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB80A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pGc1Fm0P
Received: from [192.168.1.10] (unknown [52.172.102.253])
	by linux.microsoft.com (Postfix) with ESMTPSA id DBED420B716B;
	Mon, 14 Dec 2026 22:32:53 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DBED420B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797316375;
	bh=SzGoBzrAbPlDwNYv/OyMMMH56TWHREmRTeSYDT2j9ko=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=pGc1Fm0P/pS86ASqTljEjIOLod0lEf0PvCukWmQYTswXb1oXsO/boFtMuMmudh1hN
	 LS6p2b90GAs2pEJYdl8hX7HLFKX27CJV/kNpJazipYf9RlikbYvjdldoeJ4Y7JAwd6
	 PwMnwUl0XmvefTxmduaXIAZh8PdQm6Szi6HWWenw=
Message-ID: <a5553fdf-a737-4ea7-a6a9-1a8c029bb329@linux.microsoft.com>
Date: Tue, 15 Dec 2026 12:02:57 +0530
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
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
To: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
 Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
 <axpnMVvGE_n6NGlV@csail.mit.edu>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <axpnMVvGE_n6NGlV@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10-12-2026 14:17, Srivatsa S. Bhat wrote:
> Hi Prasanna,
> 
> On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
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
> 
> Can you please share what was the output from running this script on mainline?
> In my setup, it didn't flag anything:
> 
> $ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8
> 
> Please check for false positives in the output before submitting a patch.
> When using "patch" mode, carefully review the patch before submitting it.
> 
> You have not explicitly specified the debug file to use.
> Using default "/dev/null" as debug file.
> Debug logs will be printed to stdout.
> You can specify the debug file with "make coccicheck DEBUG_FILE=<debug_file>"
> 
> /usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
> scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
> --dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
> ./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
> ./include/uapi -I ./include/generated/uapi --include
> ./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
> --chunksize 1
> $
> 

I am seeing the below output:

$ make coccicheck COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci 
MODE=report J=1

Please check for false positives in the output before submitting a patch.
When using "patch" mode, carefully review the patch before submitting it.

You have not explicitly specified the debug file to use.
Using default "/dev/null" as debug file.
Debug logs will be printed to stdout.
You can specify the debug file with "make coccicheck 
DEBUG_FILE=<debug_file>"

/usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file 
scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --dir . -I 
./arch/x86/include -I ./arch/x86/include/generated -I ./include -I 
./include -I ./arch/x86/include/uapi -I 
./arch/x86/include/generated/uapi -I ./include/uapi -I 
./include/generated/uapi --include ./include/linux/compiler-version.h 
--include ./include/linux/kconfig.h
./arch/riscv/kernel/cpu.c:224:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "riscv/cpuinfo:starting" (expected suffix 
(':online',))
./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix 
(':online',))
./kernel/time/tick-sched.c:698:7-32: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix 
(':online',))
./lib/debugobjects.c:1581:1-26: WARNING: cpuhp state 
CPUHP_DEBUG_OBJ_DEAD uses name "object:offline" (expected suffix (':dead',))
./drivers/tee/optee/smc_abi.c:1156:6-23: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "optee/pcpu-notif:starting" (expected 
suffix (':online',))
./drivers/firmware/arm_ffa/driver.c:2051:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "ffa/pcpu-irq:starting" (expected suffix 
(':online',))
./drivers/powercap/dtpm_cpu.c:295:7-24: WARNING: cpuhp state 
CPUHP_AP_DTPM_CPU_DEAD uses name "dtpm_cpu:offline" (expected suffix 
(':dead',))
./drivers/soc/xilinx/xlnx_event_manager.c:663:1-18: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "soc/event:starting" (expected suffix 
(':online',))
./drivers/leds/trigger/ledtrig-cpu.c:166:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "leds/trigger:starting" (expected suffix 
(':online',))
./drivers/mailbox/zynqmp-ipi-mailbox.c:866:1-18: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "mailbox/sgi:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-nxp-stm.c:470:8-25: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "STM timer:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-rtl-otto.c:288:8-25: WARNING: cpuhp state 
CPUHP_AP_REALTEK_TIMER_STARTING uses name "timer/realtek:online" 
(expected suffix (':starting',))
./drivers/clocksource/timer-econet-en751221.c:161:1-18: WARNING: cpuhp 
state CPUHP_AP_ONLINE_DYN uses name "clockevents/econet/timer:starting" 
(expected suffix (':online',))
./drivers/clocksource/timer-nxp-pit.c:329:8-25: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "PIT timer:starting" (expected suffix 
(':online',))
./drivers/clocksource/timer-rzn1.c:368:7-24: WARNING: cpuhp state 
CPUHP_AP_ONLINE_DYN uses name "clockevents/rzn1/global_timer:starting" 
(expected suffix (':online',))
./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp 
state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:dying" 
(expected suffix (':online',))
./drivers/irqchip/irq-riscv-aplic-direct.c:316:3-20: WARNING: cpuhp 
state CPUHP_AP_ONLINE_DYN uses name "irqchip/riscv/aplic:starting" 
(expected suffix (':online',))
./drivers/cpuidle/cpuidle-psci.c:210:7-32: WARNING: cpuhp state 
CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/psci:online" (expected 
suffix (':starting',))
./drivers/cpuidle/cpuidle-riscv-sbi.c:177:7-32: WARNING: cpuhp state 
CPUHP_AP_CPU_PM_STARTING uses name "cpuidle/sbi:online" (expected suffix 
(':starting',))

I am not sure whether environment difference is playing a role here.

$ spatch --version
spatch version 1.1.1 compiled with OCaml version 4.13.1
Flags passed to the configure script: --prefix=/usr --sysconfdir=/etc 
--libdir=/usr/lib --enable-ocaml --enable-python --enable-opt
OCaml scripting support: yes
Python scripting support: yes
Syntax of regular expressions: PCRE

> Then I made the following fix on top of your patch, and that ended up showing
> results:
> 
> 
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> index 26c2bd3f16ee..182ce79cdc02 100644
> --- a/scripts/coccinelle/api/cpuhp_state_name.cocci
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -7,14 +7,14 @@
>   virtual report
>   
>   @r1@
> -identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
> +identifier fn =~ "^cpuhp_setup_state\(_nocalls\)?\(_cpuslocked\|_multi\)?$";
>   expression state, label, startup, teardown;
>   position p;
>   @@
>   fn@p(state, label, startup, teardown)
>   
>   @r2@
> -identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
> +identifier fn =~ "^__cpuhp_setup_state\(_cpuslocked\)?$";
>   expression state, label, invoke, startup, teardown, multi;
>   position p;
>   @@
> 
> 
> With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
> patch series [1] on top, and re-ran the coccinelle scripts to see what was left
> out, and the following mismatches were reported:
> 
> 
> ./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
> ./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
> ./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))
> 
> 
> Of these, I think the coresight one is a false-positive. That subsystem only
> registers a teardown callback, and therefore the :offline suffix is actually
> appropriate. For the other two related to predown, we can probably rename those
> callsites, but I'm not sure if they were named as predown intentionally to
> suggest the CPU down-prepare phase (which is a remnant of the earlier design of
> CPU hotplug phases).

Agreed, I will update and send v2 for the :offline.

> 
> [1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/
> 
> Regards,
> Srivatsa
> 
>> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
>> ---
>>   scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
>>   1 file changed, 113 insertions(+)
>>   create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>>
>> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> new file mode 100644
>> index 000000000000..26c2bd3f16ee
>> --- /dev/null
>> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
>> @@ -0,0 +1,113 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/// Check that CPU hotplug state names match their cpuhp_state phase.
>> +//
>> +// Confidence: Medium
>> +// Options: --no-includes --include-headers
>> +
>> +virtual report
>> +
>> +@r1@
>> +identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
>> +expression state, label, startup, teardown;
>> +position p;
>> +@@
>> +fn@p(state, label, startup, teardown)
>> +
>> +@r2@
>> +identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
>> +expression state, label, invoke, startup, teardown, multi;
>> +position p;
>> +@@
>> +fn@p(state, label, invoke, startup, teardown, multi)
>> +
>> +@script:python depends on report@
>> +state << r1.state;
>> +label << r1.label;
>> +startup << r1.startup;
>> +teardown << r1.teardown;
>> +p << r1.p;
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
>> +        expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
>> +
>> +@script:python depends on report@
>> +state << r2.state;
>> +label << r2.label;
>> +startup << r2.startup;
>> +teardown << r2.teardown;
>> +p << r2.p;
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
>> +        expected = (":online",)
>> +
>> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
>> +        coccilib.report.print_report(p[0],
>> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
>> -- 
>> 2.49.0
>>

