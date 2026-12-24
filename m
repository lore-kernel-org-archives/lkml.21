Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107061;
	b=mcWrLF10/KsMTN29rdDyBh5FLsewpqMfzxLvUASnaZ5O3cYsE7f0SFRahU3roHvLBVPT
	 ybNtHp340lDlNUTxf/qKq1CZ4QxDgSaS0ijuIyMRIC0qzIAOsTAeOPEsy+CyoQQ7dT988
	 Ny6/8Wryxt6oRHluwt/YpNU8xPRqAGHqaUmaZXcJdfYkdN8dKPDbYI/i5Gju8XEXIeF4k
	 ahQlSxHKQqTS0dKQ+R0FHVndaaxapa8qUFQvFWMEdPGqSFWqNorL6EDc3kHcN7NV6vMF1
	 Q5ZYERj3VP7krlpr3e/urRjCB4sDtrzvjt8fBON/X2psyfkDSGG9oWYNyq06L7VeJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107061;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=t07OT4FecLncZAVDY/08Lzo2/x91iyqJivKH+dahr5o=;
	b=s/o+1yTR/jIgfLxlJ+dX843CobzQ80iUK493Z+lcjPbWtaL5mmnHbYfdRboWpLlT1Hqx
	 NOKKACTuxYdz9bRX+QAT26oBf3LWrXKmB+Y3cG5Eoixm9FzFDYfxiv9OS4b3bcy9llsS+
	 4x/cFdwW9j5fwJLnwhWCEQef65cLWdZXaYVMgdmufbRETUfpz3lJ/uDgG5Ybld6RflY+w
	 /diHz/OUYL8RaqgzJu/YawY7scNln9KuH4L23FwvdUFyNfNm++G9JDTEzPCNDicMC/Ivj
	 698zBj8pbzFPmh8Q0TW2+XbbzwbeqqTXMQiyh2xcHgIQfnovajgU76dZYAonCs/+mTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b="l58/SHkL";
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F9C606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=l58/SHkL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=t07OT4FecLncZAVDY/08Lzo2/x91iyqJivKH+dahr5o=; t=1798107060; x=1798971060; 
	b=l58/SHkLo8Do6QzfAc4gNlLP0m5aa+8cKwhS9QpOxKvQzsNDDbMLu9aauXPR9uvWGUy/AXkYmW1
	S4hrbKQO+5vI4fidfEpOPaqOucfPQCSm+3JVmV/SeUcttcNCNeeIk0kaY0KCWVnhZWY2oFHG0VBbh
	THKjeMl79IyXEjk4Gfl8GHDVx7hZfc7TPwxC4z47a4cFriwZJeVlIce6Uqrjwrf2oXO45wuKwD65Z
	ozi41ixfk0/PYQ6oDd4tZtNmOXr1zNp36QHRw+zU2giRql5Ayw3V2op0pCGB08yz74DiNGnvkVh3E
	Um8RkcivduQ1ke+1PiodTVguY85ZdITV2F+w==;
Received: from [167.220.238.211] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xgfml-0029pl-Km;
	Thu, 24 Dec 2026 05:11:00 -0500
Date: Thu, 24 Dec 2026 15:40:54 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr, tglx@kernel.org, peterz@infraded.org
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
Message-ID: <ayzvrmNSQx1UvjUZ@csail.mit.edu>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215071648.2139421-1-ptsm@linux.microsoft.com>

On Mon, Dec 14, 2026 at 11:16:48PM -0800, Prasanna Kumar T S M wrote:
> CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> suffixes that do not match the cpuhp_state phase they register under.
> 
> Add a Coccinelle report-mode script to flag mismatches between the
> registered enum cpuhp_state and the state name suffix.
> 
> There are several cpuhp_setup_state*() callers intentionally use

nit: callers who intentionally (missing 'who')

> descriptive names (such as scs:scs_cache or x86/splitlock) without a
> :<phase> suffix. Flagging every name that lacks a phase suffix produces
> false-positive noise in make coccicheck. So restrict the check to names
> that end with a known phase suffix that conflicts with the registered
> cpuhp_state.
> 
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

Tested-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Regards,
Srivatsa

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
> -- 
> 2.49.0
> 
