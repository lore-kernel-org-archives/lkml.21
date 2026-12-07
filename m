Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637192;
	b=R5O5tBGm5qNc9qn+LkhbCQxCZOK2THyionKzR7oiDmuqbsYf5DLuHvR8e5pbFLWFvxtP
	 clqTMOthimLCSnsyW5yoJBLS3mJvbJuKZdBWHIcaDGX+0yhKKMlmM7S2JXeIBk/eEPEFY
	 V7BkQDLnKePmtYndoEbrhbRAF6gfKqkAAYeQ58Idoeie6tXS+MQWzdSooVZfa+KPG10Ny
	 nLKMSugC2qcWpcEDHje4k/GhdwgJ8Sq7qnQTIFZt6mosBw7uyfnWUv3dypAmoWa/0ndqT
	 3pV4S4hZS5ExxVp4qjgcVeQbg1I1rjF6oo4CAAp2nvKl04+AP+cN8k9K88sAQOhkPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:In-Reply-To:Message-ID:
	 References:MIME-Version:Content-Type;
	bh=puGjpmFG3lKJSyV4eX1drD9gcSxSR5DVoSDs+MwxPNs=;
	b=rab4Hr8CRoxPwPfteZ0BddyGU+u3T7FbheKDMBHMNGDPq0TDXFkc2vtDvRcc6ao9pHAD
	 dQryYW+zWsUcEmP2GqhHCJ1M5dtqS6j6GnCcPUjzd/eTAsxIAvoftFOwZRJJMPuj2/APm
	 en/+YKnfTJ4/CqUWjrl6aZA4Or7zRNdAHQ1PwQhs/TuCIi2x0NDL9gBpaYsxMjCu5a5ic
	 LAsOXxcpzcVGbCm7U2T4lcyhHOrVvoLvfPoG+m38EQrhwS8yld5UtmjnfaD47q22uKDNk
	 6NkCtqsiY03C5BN8noLZltm45+OlklxTo5gLcX82JBmgQM+MGRSQzWAD7DQIvkFh1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MGIcU8ZA;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9441F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9441F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=MGIcU8ZA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=puGjpmFG3lKJSyV4eX1drD9gcSxSR5DVoSDs+MwxPNs=;
  b=MGIcU8ZAQO2F/Vgr2ud1MfhURf+ZmGdUlQoP5aj6cCYUoLOl/lA/YY/y
   yyYic/xf5BaEERaxe2YzbTuXn4ydwp8DRLa0IKefYMCgiurhc3qVA5V2E
   kl8HOY2dncNVvy4Zbq16k9CRhPg+ZMgz8FNMQBJua1mzcqUfgtJOX4M0T
   w=;
X-CSE-ConnectionGUID: VMa+tztwQECvyoBFPEb+7w==
X-CSE-MsgGUID: UPFlsN8bSwyimTCRaV9MnQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="164941334"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:53:03 +0100
Date: Mon, 7 Dec 2026 10:53:01 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Marco Elver <elver@google.com>
cc: Julia Lawall <Julia.Lawall@inria.fr>, 
    Nicolas Palix <nicolas.palix@imag.fr>, linux-kernel@vger.kernel.org, 
    cocci@inria.fr, kasan-dev@googlegroups.com, 
    Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3] coccinelle: locks: Add must_hold.cocci
In-Reply-To: <20261123104616.226112-1-elver@google.com>
Message-ID: <c6721824-67ab-629b-8530-4d11adf3af4@inria.fr>
References: <20261123104616.226112-1-elver@google.com>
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



On Mon, 23 Nov 2026, Marco Elver wrote:

> Clang's context analysis treats lockdep_assert_held*() as an assumption
> that the lock is held. A function that asserts instead of being
> annotated with __must_hold() therefore passes the analysis, but its
> callers are never checked.
>
> Add a script that reports functions which assert on all paths that a
> lock is held, where the lock can be named in a function attribute, and
> which are not annotated with __must_hold*(), __releases*(),
> __cond_releases*(), __context_unsafe() or __no_context_analysis. A lock
> can be named if all identifiers in the lock expression are parameters or
> member names, or if it is a global of the form &name or &name.member.
> Functions that mention the lock before asserting it, e.g. to acquire it,
> are skipped.
>
> lockdep_assert_held() passes for any mode, so for it the script cannot
> tell __must_hold() from __must_hold_shared() and reports both.
>
> For example, on v7.4-rc2:
>
>   kernel/locking/rwsem.c:396:1-20: rwsem_del_waiter() asserts &sem->wait_lock is held but lacks __must_hold(&sem->wait_lock) or __must_hold_shared(&sem->wait_lock)
>   kernel/futex/pi.c:919:1-20: fixup_pi_state_owner() asserts q->lock_ptr is held but lacks __must_hold(q->lock_ptr) or __must_hold_shared(q->lock_ptr)
>   drivers/nvme/host/fabrics.c:650:1-20: nvmf_lookup_transport() asserts &nvmf_transports_rwsem is held but lacks __must_hold(&nvmf_transports_rwsem) or __must_hold_shared(&nvmf_transports_rwsem)
>
> Limitations:
>
>  - Annotations on a prototype in another file are not seen; non-static
>    functions are reported with "check prototype".
>  - Annotations are detected textually and are not matched against the
>    asserted lock.
>  - Functions that require a lock without asserting it are not found.
>  - Only lockdep_assert_held{,_write,_read,_once}() and
>    assert_{raw_,}spin_locked() are matched; wrappers such as
>    lockdep_assert_wiphy() are not.
>  - Functions that test the lock expression before the assertion, e.g.
>    __futex_unqueue(), are skipped along with those that acquire it.
>  - &name.member is assumed to be a global.
>  - Lock expressions that contain a cast are skipped.
>  - spatch 1.3 fails to parse functions annotated with __cond_acquires*()
>    or __cond_releases*(), so these are not checked unless a macro file
>    defines these as MACROANNOTATION.
>
> Cc: Bart Van Assche <bvanassche@acm.org>
> Link: https://lore.kernel.org/all/CANpmjNNM=qBJMvBkRu-WbhKA0hnkb_Bk8fyF9DTTsVmENDvZuQ@mail.gmail.com/
> Signed-off-by: Marco Elver <elver@google.com>

Acked-by: Julia Lawall <Julia.Lawall@inria.fr>

Marco, you can take it.

julia

> ---
> v3:
> * Also skip functions annotated with __cond_releases*() (Bart).
> * Keep whitespace between words in the lock expression (Bart).
> * Read each file once, and only record parameters of functions that
>   contain an assertion (Bart).
> * Document that casts and __cond_*() annotated functions are not handled.
>
> v2:
> * Report both __must_hold() and __must_hold_shared() for
>   lockdep_assert_held() (Bart).
> * Fix detection of annotations on prototypes in the same file (Bart).
> * Make "forall" explicit (Bart).
> * Skip functions that mention the lock before asserting it (Bart).
> * Require all identifiers in the lock expression to be parameters or
>   member names; accept &name.member as a global (Bart).
> * Match parameter names and "static" in SmPL instead of with regular
>   expressions (Bart).
> * Also match lockdep_assert_held_once() and assert_{raw_,}spin_locked()
>   (Bart).
> * Document skipped attributes and further limitations.
> ---
>  scripts/coccinelle/locks/must_hold.cocci | 149 +++++++++++++++++++++++
>  1 file changed, 149 insertions(+)
>  create mode 100644 scripts/coccinelle/locks/must_hold.cocci
>
> diff --git a/scripts/coccinelle/locks/must_hold.cocci b/scripts/coccinelle/locks/must_hold.cocci
> new file mode 100644
> index 000000000000..a393d229d2bf
> --- /dev/null
> +++ b/scripts/coccinelle/locks/must_hold.cocci
> @@ -0,0 +1,149 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Find functions that unconditionally assert that a lock is held, but lack
> +/// the corresponding __must_hold() annotation. The compiler's context
> +/// analysis does not check the callers of such functions.
> +///
> +/// Only locks that can be named in a function attribute are reported: either
> +/// all identifiers in the lock expression are parameters or member names, or
> +/// the lock is a global of the form &name or &name.member. Functions that
> +/// mention the lock before asserting it (e.g. to acquire it) are skipped, as
> +/// are functions annotated with __must_hold*(), __releases*(),
> +/// __cond_releases*(), __context_unsafe() or __no_context_analysis.
> +//
> +// Confidence: Moderate
> +// Comments: Annotations on a prototype in another file are not seen; such
> +//	     functions are reported with "check prototype". Annotations are
> +//	     detected textually and are not matched against the asserted lock.
> +//	     Wrappers like lockdep_assert_wiphy() are not handled, nor are
> +//	     lock expressions that contain a cast. Functions annotated with
> +//	     __cond_acquires*() or __cond_releases*() are not parsed unless a
> +//	     macro file defines these as MACROANNOTATION.
> +// Options: --no-includes --include-headers
> +
> +virtual report
> +virtual org
> +
> +@initialize:python@
> +@@
> +
> +import re
> +
> +# All of these imply that the lock is held on entry, or disable the analysis.
> +ATTRS = re.compile(r'__(must_hold|must_hold_shared|releases|releases_shared|'
> +		   r'cond_releases|cond_releases_shared|'
> +		   r'context_unsafe|no_context_analysis)\b')
> +
> +# Parameters and linkage of the functions matched by rule r.
> +params = {}
> +static = set()
> +# The most recently read file: (name, text, lines).
> +src = (None, None, None)
> +
> +def key(pf):
> +	return (pf[0].file, pf[0].line)
> +
> +def missing_must_hold(f, a, E, pf, p):
> +	global src
> +	k = key(pf)
> +	# Drop whitespace, except where it separates two words.
> +	e = re.sub(r'\s+(?=\W)|(?<=\W)\s+', '', E)
> +
> +	# Identifiers that are neither member names nor called functions.
> +	free = re.findall(r'(?<![\w.>])[A-Za-z_]\w*(?!\w*\()', e)
> +	if not (all(i in params.get(k, ()) for i in free) or
> +		re.fullmatch(r'&\w+(\.\w+)*', e)):
> +		return None	# Cannot be named in an attribute.
> +
> +	if src[0] != k[0]:
> +		with open(k[0], errors='replace') as fp:
> +			text = fp.read()
> +		src = (k[0], text, text.splitlines(True))
> +
> +	# Attributes on the definition, or on a prototype in the same file.
> +	hdr = ''
> +	for l in src[2][int(k[1]) - 1:]:
> +		hdr += l
> +		if '{' in l:
> +			break
> +	if ATTRS.search(hdr.split('{')[0]):
> +		return None
> +	for d in re.finditer(r'\b%s\s*\([^;{}]*;' % re.escape(f), src[1]):
> +		if ATTRS.search(d.group(0)):
> +			return None
> +
> +	if a == 'lockdep_assert_held_read':
> +		want = "__must_hold_shared(%s)" % e
> +	elif a == 'lockdep_assert_held':
> +		want = "__must_hold(%s) or __must_hold_shared(%s)" % (e, e)
> +	else:
> +		want = "__must_hold(%s)" % e
> +	return "%s() asserts %s is held but lacks %s%s" % (
> +		f, e, want, "" if k in static else "; check prototype")
> +
> +@r forall@
> +identifier f;
> +identifier a = {lockdep_assert_held, lockdep_assert_held_write,
> +		lockdep_assert_held_read, lockdep_assert_held_once,
> +		assert_spin_locked, assert_raw_spin_locked};
> +expression E;
> +position pf, p;
> +@@
> +
> +f@pf(...)
> +{
> +	... when != E
> +	a@p(E);
> +	...
> +}
> +
> +@prm@
> +identifier f, x;
> +type T;
> +position r.pf;
> +@@
> +
> +f@pf(..., T x, ...) { ... }
> +
> +@script:python@
> +x << prm.x;
> +pf << r.pf;
> +@@
> +
> +params.setdefault(key(pf), set()).add(x)
> +
> +@st@
> +identifier f;
> +position r.pf, ps;
> +@@
> +
> +static f@pf@ps(...) { ... }
> +
> +@script:python@
> +ps << st.ps;
> +@@
> +
> +static.add(key(ps))
> +
> +@script:python depends on report@
> +f << r.f;
> +a << r.a;
> +E << r.E;
> +pf << r.pf;
> +p << r.p;
> +@@
> +
> +msg = missing_must_hold(f, a, E, pf, p)
> +if msg:
> +	coccilib.report.print_report(p[0], msg)
> +
> +@script:python depends on org@
> +f << r.f;
> +a << r.a;
> +E << r.E;
> +pf << r.pf;
> +p << r.p;
> +@@
> +
> +msg = missing_must_hold(f, a, E, pf, p)
> +if msg:
> +	coccilib.org.print_todo(p[0], msg)
> --
> 2.56.1.750.gf70dc682cf-goog
>
>
