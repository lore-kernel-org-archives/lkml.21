Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892482;
	b=ZQtmZSeLGciH6m7oTqauFF6dCa89myzGtpyCNB8k0FGHa//5fc1EVYioVC0pqeLs+0cA
	 3lEtkh4NOa1PqL+yZ+FcXRVaAPY2PwYahcUImbiZw4qgDOnAc+6Mnt8ytzpz7ITwd29mv
	 VWuMCpYzQsJTaVFE8NPryri3FKUmyPVHlAaP8fx22R9gXtPi9wrnJaHN1+USkzMFORV4R
	 Fkv2j1uBfF/si5b5dZShzd3Mvwrxjq7ah+U9FO2K2Pwv4u8whdSHZGGV9M3LWqa/zhqOJ
	 iSB5kLdJn5NeJBAE0NS97NTEAmHXGHpWvcoPTAdl+jWG2qCF2dvEqin51Qc5xed7fVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892482;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=j0L8bgP7AKRsfxbtNdFTyyJ5TdPvO07dJthCTZrl5iI=;
	b=m0W30BlVtfxglIAQjq40Q0oEFuzHCgZ37VK7vwe0p2ndfUlMpt+vlYme067UrFpxzvvU
	 bVaGiTLG+z9qLrqVmRQIjfJ4ED+awoIXYgXrcajxjU8zqbtIS9yYshsoTokTncFWlKpp+
	 aOchUv43hi8zKn/RRCVAHODOBimw9pJdueIgq4lt5AHwhK47i/J63+FUzEBWnayzGHo5Y
	 ngapaEtvA3qXaYdb2YqsQ1aDlmjiLxch7x+xJJVaIvtZC+8yIWRfZJEDSojvPxv2E2+mV
	 bu8JZrdor2YGPlySrEtKM66soszUYOXCZaKpSphfKhLClY2vHoNem+IADK6QoBIcDVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=fabRlf+S;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2460C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2460C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=fabRlf+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=j0L8bgP7AKRsfxbtNdFTyyJ5TdPvO07dJthCTZrl5iI=; t=1796892481; x=1797756481; 
	b=fabRlf+SFre/3gbkzTykfeO1rLZ6wysEhE3m6wVXwEmXBQeajuisRRxNSSixSv6kfSywXDknnZy
	Wm3R16avrzalA4eDsLgwWcbE/VaRk2pRWxd+tPL8bTJJI1DZiHCu7nX9hQ+U8aiHjeF8ShGm0/S9a
	943sL31tQ6sGxlD9vbAyrt5pbtohiwdhDtadYKqNxLTb6yts8jbXbaAsa6CUmMirU3lJDVaX6C2HY
	wRxLteylysJsVP+orp+bCe+7x9LglHxhTuac1BxYsGfDMpZrqCFZQ9Vf+6YMJlkl8UDPJqnEI6TR5
	cFApCYZNhodwSERmHKodYzOcREBMDgc+xW0w==;
Received: from [167.220.238.85] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xbZog-00FP1T-4E;
	Thu, 10 Dec 2026 03:47:54 -0500
Date: Thu, 10 Dec 2026 14:17:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infradead.org
Subject: Re: [PATCH] scripts/coccinelle: add check for cpuhp state name
 suffixes
Message-ID: <axpnMVvGE_n6NGlV@csail.mit.edu>
References: <20261207092913.538214-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207092913.538214-1-ptsm@linux.microsoft.com>

Hi Prasanna,

On Mon, Dec 07, 2026 at 01:29:13AM -0800, Prasanna Kumar T S M wrote:
> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> suffixes that do not match the cpuhp_state phase they register under.
> 
> Add a Coccinelle report-mode script to flag mismatches between the
> registered enum cpuhp_state and the state name suffix.
> 
> There are several cpuhp_setup_state*() callers intentionally use
> descriptive names (such as scs:scs_cache or x86/splitlock) without a
> :<phase> suffix. Flagging every name that lacks a phase suffix produces
> false-positive noise in make coccicheck. So restrict the check to names
> that end with a known phase suffix that conflicts with the registered
> cpuhp_state.
> 

Can you please share what was the output from running this script on mainline?
In my setup, it didn't flag anything:

$ make coccicheck MODE=report COCCI=scripts/coccinelle/api/cpuhp_state_name.cocci J=8

Please check for false positives in the output before submitting a patch.
When using "patch" mode, carefully review the patch before submitting it.

You have not explicitly specified the debug file to use.
Using default "/dev/null" as debug file.
Debug logs will be printed to stdout.
You can specify the debug file with "make coccicheck DEBUG_FILE=<debug_file>"

/usr/bin/spatch -D report --no-show-diff --very-quiet --cocci-file
scripts/coccinelle/api/cpuhp_state_name.cocci --no-includes --include-headers
--dir . -I ./arch/x86/include -I ./arch/x86/include/generated -I ./include -I
./include -I ./arch/x86/include/uapi -I ./arch/x86/include/generated/uapi -I
./include/uapi -I ./include/generated/uapi --include
./include/linux/compiler-version.h --include ./include/linux/kconfig.h --jobs 8
--chunksize 1
$

Then I made the following fix on top of your patch, and that ended up showing
results:


diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
index 26c2bd3f16ee..182ce79cdc02 100644
--- a/scripts/coccinelle/api/cpuhp_state_name.cocci
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -7,14 +7,14 @@
 virtual report
 
 @r1@
-identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
+identifier fn =~ "^cpuhp_setup_state\(_nocalls\)?\(_cpuslocked\|_multi\)?$";
 expression state, label, startup, teardown;
 position p;
 @@
 fn@p(state, label, startup, teardown)
 
 @r2@
-identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
+identifier fn =~ "^__cpuhp_setup_state\(_cpuslocked\)?$";
 expression state, label, invoke, startup, teardown, multi;
 position p;
 @@


With this fix, I got 19 mismatches flagged. So, I applied my cpuhp state rename
patch series [1] on top, and re-ran the coccinelle scripts to see what was left
out, and the following mismatches were reported:


./arch/arm/common/bL_switcher.c:779:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "arm/bl:predown" (expected suffix (':online',))
./drivers/hwtracing/coresight/coresight-core.c:2041:7-32: WARNING: cpuhp state CPUHP_AP_ARM_CORESIGHT_ONLINE uses name "arm/coresight-core:offline" (expected suffix (':online',))
./kernel/time/tick-sched.c:692:7-32: WARNING: cpuhp state CPUHP_AP_ONLINE_DYN uses name "kernel/nohz:predown" (expected suffix (':online',))


Of these, I think the coresight one is a false-positive. That subsystem only
registers a teardown callback, and therefore the :offline suffix is actually
appropriate. For the other two related to predown, we can probably rename those
callsites, but I'm not sure if they were named as predown intentionally to
suggest the CPU down-prepare phase (which is a remnant of the earlier design of
CPU hotplug phases).

[1]. https://lore.kernel.org/all/20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu/

Regards,
Srivatsa

> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> ---
>  scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
>  1 file changed, 113 insertions(+)
>  create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
> 
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> new file mode 100644
> index 000000000000..26c2bd3f16ee
> --- /dev/null
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,113 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Check that CPU hotplug state names match their cpuhp_state phase.
> +//
> +// Confidence: Medium
> +// Options: --no-includes --include-headers
> +
> +virtual report
> +
> +@r1@
> +identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
> +expression state, label, startup, teardown;
> +position p;
> +@@
> +fn@p(state, label, startup, teardown)
> +
> +@r2@
> +identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
> +expression state, label, invoke, startup, teardown, multi;
> +position p;
> +@@
> +fn@p(state, label, invoke, startup, teardown, multi)
> +
> +@script:python depends on report@
> +state << r1.state;
> +label << r1.label;
> +startup << r1.startup;
> +teardown << r1.teardown;
> +p << r1.p;
> +@@
> +PHASE_SUFFIXES = (
> +    ":prepare",
> +    ":dead",
> +    ":starting",
> +    ":dying",
> +    ":online",
> +    ":offline",
> +    ":predown",
> +)
> +
> +s = state.strip()
> +n = label.strip()
> +if n.startswith('"') and n.endswith('"'):
> +    n = n[1:-1]
> +    expected = None
> +    if s.endswith(("_PREPARE", "_PREP")):
> +        expected = (":prepare",)
> +    elif s == "CPUHP_BP_PREPARE_DYN":
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":dead",)
> +        elif su != "NULL":
> +            expected = (":prepare",)
> +        else:
> +            expected = (":prepare", ":dead")
> +    elif s.endswith("_DEAD"):
> +        expected = (":dead",)
> +    elif s.endswith("_STARTING"):
> +        expected = (":starting",)
> +    elif s.endswith("_DYING"):
> +        expected = (":dying",)
> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
> +        expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> +
> +@script:python depends on report@
> +state << r2.state;
> +label << r2.label;
> +startup << r2.startup;
> +teardown << r2.teardown;
> +p << r2.p;
> +@@
> +PHASE_SUFFIXES = (
> +    ":prepare",
> +    ":dead",
> +    ":starting",
> +    ":dying",
> +    ":online",
> +    ":offline",
> +    ":predown",
> +)
> +
> +s = state.strip()
> +n = label.strip()
> +if n.startswith('"') and n.endswith('"'):
> +    n = n[1:-1]
> +    expected = None
> +    if s.endswith(("_PREPARE", "_PREP")):
> +        expected = (":prepare",)
> +    elif s == "CPUHP_BP_PREPARE_DYN":
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":dead",)
> +        elif su != "NULL":
> +            expected = (":prepare",)
> +        else:
> +            expected = (":prepare", ":dead")
> +    elif s.endswith("_DEAD"):
> +        expected = (":dead",)
> +    elif s.endswith("_STARTING"):
> +        expected = (":starting",)
> +    elif s.endswith("_DYING"):
> +        expected = (":dying",)
> +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
> +        expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
> -- 
> 2.49.0
> 
