Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319470;
	b=ok1uPDxoVgE33O8oZU1OQcuT1y0HgqG5iDmecxh7SIUzh/Yrna9raiTWsk6SUNyAMxkJ
	 IonOIDZ8LYHwx29HDn5Xxmazi3OYnCl97WxGXC1PlBi0bhJ3Z9Xtbk1vCoInR8uyt0wKI
	 UFR7meUSD2cPDU0fl4LjUqoSml7fkm4jot+eNzx0ERxuAdyNC1tPIXm+3kYVZ+wTTuP2m
	 YhPJNqzgOA7cng6b+55lo9h7ldUlLyksbSJ9f9PRr5kM8aMPqTrQy+ggTfBDl8X3Aixml
	 2m6LsrdpbxkGP2kRc7Iq6Dw0H/d8UwGp4q20ICijAJ9H49KFyKisLr8N/UPW1dzXD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=m0pTSS5X9ap/hQoEwJJPLZoyTTqUjHxDDdcLvw8dhs4=;
	b=3JhO2vdok3+Lv83gPb6awDa0yrmR2Ate2QSFL1dQsVwvet7okxE2E/fktHO2Xdf/3MaP
	 couBCllrr/q6vbTzWo1rgpcKPqr7vyc52UEP1e2EuCmT1gUJZZ9DBJr6dQykjaP6IY8jy
	 g6ggBPMitybab7/zyOxsKp0Oi2cQz8fNZso2fbb6oHYS/XwknSkBEb0KEBSIboQogy0jm
	 9TtYypoGPosbzLkxKPzVrLIDgI62NbqX+9+WPf7HQbez1CEh1hgMAXYsUTbq0ZfWSTc3+
	 cikvTAr3jjvC7WI3E+h3v2RtukRcrZW9eI1oT5s9dWgdlSaHMPExLOu/mbzebJ2I2lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="r/92NmH4";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7CA606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=r/92NmH4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=m0pTSS5X9ap/hQoEwJJPLZoyTTqUjHxDDdcLvw8dhs4=;
  b=r/92NmH4qHxO+amTkNJeVDFrh2Yz3Rh5Q2wDz4nTe4M3xJhgHRQ7SDtl
   jVswt9y6KekiSCpkHP2kjT8FPBcaq9XNDWgC/jlE/Cug9WD5w54+xfEGZ
   CftwMHHEp/dfKtT9apXs5yR3BSIsNhVxDcRkGXsVTt5A6xlX84pOlV8b/
   k=;
X-CSE-ConnectionGUID: hGu2JDFSQu25iXiMhI485g==
X-CSE-MsgGUID: DrT/le7QR1ufZKcMsW908w==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,103,1794870000"; 
   d="scan'208";a="165691506"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:24:26 +0100
Date: Tue, 15 Dec 2026 08:24:26 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infraded.org
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
In-Reply-To: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
Message-ID: <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr>
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:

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
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> ---
> Changes in v2:
> 1. Expanded the function names instead of using regexp. With this
> change, the script completes in ~14 seconds while v1 took ~13 minutes in
> my setup.
> 2. Suffix ":offline" is also accepted when teardown callback is
> available and startup is not available.
>
>  scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
>  1 file changed, 78 insertions(+)
>  create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
>
> diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
> new file mode 100644
> index 000000000000..82d6d4c614d7
> --- /dev/null
> +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> @@ -0,0 +1,78 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Check that CPU hotplug state names match their cpuhp_state phase.
> +//
> +// Confidence: Medium
> +// Options: --no-includes
> +
> +virtual report
> +
> +@r@
> +expression state, label, invoke, startup, teardown, multi;
> +position p;
> +@@
> +(
> +  cpuhp_setup_state@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
> +|
> +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
> +|
> +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
> +|
> +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
> +)
> +
> +@script:python depends on report@
> +state << r.state;
> +label << r.label;
> +startup << r.startup;
> +teardown << r.teardown;
> +p << r.p;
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
> +        su = startup.strip()
> +        td = teardown.strip()
> +        if su == "NULL" and td != "NULL":
> +            expected = (":offline", ":online")
> +        else:
> +            expected = (":online",)
> +
> +    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
> +        coccilib.report.print_report(p[0],
> +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")

Hello,

What is all of the python code doing?  In particular, I wonder why you
need to use python to check for NULL.  And can't you use regexps in the
matching rule to take care of the various endswiths, etc?

Maybe you could provide some examples that illustrate what you are trying
to match and what are the tricky cases?

thanks,
julia
