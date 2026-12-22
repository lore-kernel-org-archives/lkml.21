Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948346;
	b=Q+xr69K1NzGg+Ub0MeApg9H896qiKtXo9GlDhcagj/PgYH/9xNuA/sLlniiVRyMIOfB4
	 r3tyBsCMuG2lt/RJNdfbfAtqkyUSAukicdnwCTmyADRGYvR3+CPmtBrsfzHx12KdN03fB
	 xMVH/t4pJMK5RDQzMAp5sPPj3X/L7imGPGzLIEuWGWhomhmjYmjPTRxdhOU/NTF3NhNiW
	 iD3IfUpMLuuiXAE3g/0qYngx5MmTw3C1nRGjYC7i1QtxhxuGD1rbaU1P6ZEpEKafA1LYi
	 n3ifZDtj836WuNY0QoUaeJV020/UM4Nr8XKaIy6CMB1sBU8eFQCUbkTIlzB2S6wn/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=/UPGUNSr56AQ/W7cMsAZifxgJ8h/dT4nBlpQSR259Gw=;
	b=y7z8nesoJ6CWs8/aHUxRBTkeQz4Md7IWRP53J/CF1xm+O2C5CKQW5POHS9Jb0Nit3GSH
	 LC/S5tlLbaJffViPLnHXOV0bV5fpM0zlNojfN3d76vtEZzf1q22DVabpnCUFRXH44Vdk9
	 gdKkD74P+pIMO+LCQpfYuiEpQ7IodpxUutJmL4PSM7tBTCSdyAEoDopF57BFTywtwtYrA
	 VbdNUAxDTOPeMxg5oeLQ7Uy2RggH1KZUFoyuFxsUTKMqrza0kBjy+b1U21yulFZ5sL7PZ
	 8p19abIPFe4x3DdWnIInOdgOf+TVnkD1UiWBcANXAebjQQQ/fcGpWaT5ZmDm6cFK+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ZBUGTxds;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79210606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79210606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ZBUGTxds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=/UPGUNSr56AQ/W7cMsAZifxgJ8h/dT4nBlpQSR259Gw=;
  b=ZBUGTxdsGBOigWrn1ZxdNfSbzJTMVgqxTSh9UfP4wbb8lS81XqYUEjMu
   sBOv+BNQwPwe3JD0ZFm2JAX26TZgZ1FPOeNwdUdTqd4H7Sbo9JEyfqBJq
   BqLdvfQqHd7p32lehUzskICt57auJOUM7k5hkGgUHQtkTWKqaabCE6UpT
   8=;
X-CSE-ConnectionGUID: Blwg9X/pTqGEWL+wHcNUNQ==
X-CSE-MsgGUID: 3Sw7Pq7PQnaQ9Elk9A58sw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="311631818"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:05:43 +0100
Date: Tue, 22 Dec 2026 15:05:43 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
cc: linux-kernel@vger.kernel.org, cocci@inria.fr, nicolas.palix@imag.fr, 
    srivatsa@csail.mit.edu, tglx@kernel.org, peterz@infraded.org
Subject: Re: [PATCH v2] scripts/coccinelle: add check for cpuhp state name
 suffixes
In-Reply-To: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Message-ID: <81b6ae38-72bb-dcfa-8577-9dec133550a5@inria.fr>
References: <20261215071648.2139421-1-ptsm@linux.microsoft.com> <b57bd4ae-79c9-a468-9d73-7ce4bf4f1228@inria.fr> <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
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



On Tue, 22 Dec 2026, Prasanna Kumar T S M wrote:

>
>
> On 15-12-2026 12:54, Julia Lawall wrote:
> >
> >
> > On Mon, 14 Dec 2026, Prasanna Kumar T S M wrote:
> >
> > > CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
> > > /sys/devices/system/cpu/hotplug/states. Several callers pass phase
> > > suffixes that do not match the cpuhp_state phase they register under.
> > >
> > > Add a Coccinelle report-mode script to flag mismatches between the
> > > registered enum cpuhp_state and the state name suffix.
> > >
> > > There are several cpuhp_setup_state*() callers intentionally use
> > > descriptive names (such as scs:scs_cache or x86/splitlock) without a
> > > :<phase> suffix. Flagging every name that lacks a phase suffix produces
> > > false-positive noise in make coccicheck. So restrict the check to names
> > > that end with a known phase suffix that conflicts with the registered
> > > cpuhp_state.
> > >
> > > Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> > > ---
> > > Changes in v2:
> > > 1. Expanded the function names instead of using regexp. With this
> > > change, the script completes in ~14 seconds while v1 took ~13 minutes in
> > > my setup.
> > > 2. Suffix ":offline" is also accepted when teardown callback is
> > > available and startup is not available.
> > >
> > >   scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
> > >   1 file changed, 78 insertions(+)
> > >   create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci
> > >
> > > diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci
> > > b/scripts/coccinelle/api/cpuhp_state_name.cocci
> > > new file mode 100644
> > > index 000000000000..82d6d4c614d7
> > > --- /dev/null
> > > +++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
> > > @@ -0,0 +1,78 @@
> > > +// SPDX-License-Identifier: GPL-2.0-only
> > > +/// Check that CPU hotplug state names match their cpuhp_state phase.
> > > +//
> > > +// Confidence: Medium
> > > +// Options: --no-includes
> > > +
> > > +virtual report
> > > +
> > > +@r@
> > > +expression state, label, invoke, startup, teardown, multi;
> > > +position p;
> > > +@@
> > > +(
> > > +  cpuhp_setup_state@p(state, label, startup, teardown)
> > > +|
> > > +  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
> > > +|
> > > +  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
> > > +|
> > > +  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
> > > +|
> > > +  cpuhp_setup_state_multi@p(state, label, startup, teardown)
> > > +|
> > > +  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
> > > +|
> > > +  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup,
> > > teardown, multi)
> > > +)
> > > +
> > > +@script:python depends on report@
> > > +state << r.state;
> > > +label << r.label;
> > > +startup << r.startup;
> > > +teardown << r.teardown;
> > > +p << r.p;
> > > +@@
> > > +PHASE_SUFFIXES = (
> > > +    ":prepare",
> > > +    ":dead",
> > > +    ":starting",
> > > +    ":dying",
> > > +    ":online",
> > > +    ":offline",
> > > +    ":predown",
> > > +)
> > > +
> > > +s = state.strip()
> > > +n = label.strip()
> > > +if n.startswith('"') and n.endswith('"'):
> > > +    n = n[1:-1]
> > > +    expected = None
> > > +    if s.endswith(("_PREPARE", "_PREP")):
> > > +        expected = (":prepare",)
> > > +    elif s == "CPUHP_BP_PREPARE_DYN":
> > > +        su = startup.strip()
> > > +        td = teardown.strip()
> > > +        if su == "NULL" and td != "NULL":
> > > +            expected = (":dead",)
> > > +        elif su != "NULL":
> > > +            expected = (":prepare",)
> > > +        else:
> > > +            expected = (":prepare", ":dead")
> > > +    elif s.endswith("_DEAD"):
> > > +        expected = (":dead",)
> > > +    elif s.endswith("_STARTING"):
> > > +        expected = (":starting",)
> > > +    elif s.endswith("_DYING"):
> > > +        expected = (":dying",)
> > > +    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
> > > +        su = startup.strip()
> > > +        td = teardown.strip()
> > > +        if su == "NULL" and td != "NULL":
> > > +            expected = (":offline", ":online")
> > > +        else:
> > > +            expected = (":online",)
> > > +
> > > +    if expected and n.endswith(PHASE_SUFFIXES) and not
> > > n.endswith(expected):
> > > +        coccilib.report.print_report(p[0],
> > > +            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix
> > > {expected})")
> >
> > Hello,
> >
> > What is all of the python code doing?  In particular, I wonder why you
> > need to use python to check for NULL.  And can't you use regexps in the
> > matching rule to take care of the various endswiths, etc?
>
> Thanks for taking the time to look into this, much appreciated.
>
> Python is not required for NULL check, it is used for
> coccilib.report.print_report in report mode. But Python is not strictly
> required.
>
> I used regexps in v1, as Nicolas pointed out it was very slow. Moving away
> from regexps led to 60x reduction in time required for running this script.
>
> Is Python usage not preferred for this? If so, I can redo this. I would like
> to understand whether this cocci check is useful.

It's not really in the spirit of Coccinelle to match code as strings using
python.  But you have a lot of relationships between different things and
special cases.  I think that doing anything different than what you have
done would lead to a lot of rules and a lot of redundant endswith calls.
I think that overall, what you have is probably the best one can do.

thanks,
julia

>
> > Maybe you could provide some examples that illustrate what you are trying
> > to match and what are the tricky cases?
> >
> > thanks,
> > julia
>
>
