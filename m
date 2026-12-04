Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361108;
	b=Y8hf+wSgEZ/6kAkxmfRcX5naZZMZHJXBfke6N6NdFFGRwWIQ85p+pvpeXi/g25npyVqH
	 ZPaxYruhxASqZVs5doFoVd6qtOxan+/7vBG+E7+HHrTTAmgb1XHB4SZMNTvrllStU0wCF
	 XDU0ziBi8iV0UNVU+HbcsgilJK1Dt2lJSylvo/ABPu0iuKXQufYYSOLkjbx8swZH+RRWz
	 w+3Gtx8lBPB6OnAMG7x/Su26MdzqHhDpbrfG/zAXuB3sS/j2jqADUcQD0r34wNYpLLp85
	 K0Y5ggL1A9pUx22qaduG2JpjIJXQZ3Pi6Kbv8Bf0DG6oSAx9BHZueLlW9j5ig860aSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361108;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=qIq28ub+MTMHYLzUSp4fOBoKbHMU2zHCqTqw7eyk0Ts=;
	b=Iii6rMOedcq92q7/92Usa19cziNQGEXwzVgkmKdC6g15d2QQh4CTfDWfLhzkKP+/zkWy
	 4Acv4RiRMND95O5CdFOt0BtwcCQiualyRPC8pG1iQiatUlO57wjlMQb7hYoIMNDaYZ1gj
	 q8Q55oeApHR6zDspf+z3mTn/CgYYMekmQPTA8gNXL29QdvB5GiJjqgANB3RYgTjkmlyXE
	 nET4OWHW8/TxHKLCPnqoGkTsdn6gmTtumdd244/NIGlrp9LrtHhN5CN4NuTuuZf4Y2BZK
	 n2FUORpfHfcIAJoZlw28DkZr4ZuvcDJ7MJf7IWhmodyhsEnshT4cSeaTJBt29fXrVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfHIJbWG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EDE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfHIJbWG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E331F00897;
	Fri,  4 Dec 2026 05:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361108;
	bh=qIq28ub+MTMHYLzUSp4fOBoKbHMU2zHCqTqw7eyk0Ts=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=IfHIJbWGHB3SmUvVnQzvh4x0jy1fryyLIbBeIfHwjlG9OxV5OuRV9WIlwX3Fn0XDK
	 ZJ5WCWU8HNxX/qjR+TWZccZJk/Hfx1osZS4AdVUEnhoVVlrASWv8YXTPmXfcw0ADjd
	 kW5KWdEAcaeKT7FILm8OpZCjP+AS84wx5ftUWgqsJXBAtiSrtYlV5KnSdRYuWel6G7
	 WY5a51WgXtDz7ydGMxDIZac/GaIN9qh57AUpViN59sBEDJolGjlyP0BuoypAJDGDAG
	 C8loJlEl2Yctx5LYTM3G4EHg29uqLbekca6KIiAFc1UzRt1dh72OfEgFZIIFlWUgXI
	 UmxHrEo9FuWoQ==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id 25495F40067;
	Fri,  4 Dec 2026 00:11:45 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 00:11:45 -0500
X-ME-Sender: <xms:kUsSa2kZ0wqRSdB7fhvg7ZV_VY3egqxFbgDePmt8kg2qqbwF3mkV_Q>
    <xme:kUsSa4r7EJtXYqbMm4p_9ybrNrRmS1nVF2s9qZ3Cy3z-iuo5Qxhq4gG_P9n-q-2LZ
    V0k7cy-rv6e_EV0nc1A4iJvRKE5gpzK-YbnEfpyQ7dN1ZnRaU-TbbZK>
X-ME-Proxy-Cause: dmFkZTFaIIxBbIh032DnhUxWAl16iXVhc2WhqFHkAvXrKIcN1wuPuN4eufPwKeLJgfp1oz
    gJbed1bpYTEgLH86CMIHU0TY7U2VBnEnHpx7dpHns7+eOmnoR6SOgE1ZMg7RnjJPVEtZQ3
    ALE3kh99ofUMkkQXVRkBRj0gMLJFdtTqn1xhLKdoxEY1ocYZgcgtYmryaBB6SSdNX3K5b9
    HF41Gjr7M/IVskBwnH/urulL1vB1VSRPKlG0yqhSWrZnixFVtKO3aN2TYbhFcIgv0jF1dy
    9qv5rrk1X1UeUJgK3TuKWLJX0sUjvjvDmUSK0MbvIXLBPAdZcqM0S/Mj/K2mG3NhoeWsCL
    VEE4p7JOfy8hCE5893MNO2XFL9ZxzsKDjQ3fJaLMEEDKrlSX8y5dr/l1tdvBbULaPjnpQY
    VyHZ4l7Rd6gv+9+ney9CVsXpWNJWQQQ15X4qdZs8z1h7Tq7ZKcjwefCrhIcvbtpF08XdA3
    Dln6KPij0Kpu7+4qgkl0+x3gRMRMhsQBOctui/6Eo3D0PHfQG9MarUGaxJhNyx5SoFpNaw
    K9JfhdZB3gE6X83tSKUAwFRtEFPjaHeGwWwIhAzOJ3FYdRvcyBUXEigxGakuGIl0r8tEE4
    JZVLWcShtg+5fING3xkszxbBSm5bLKu/fcK7oQxJ4ybJ973srtC7dBU3CuwQ
X-ME-Proxy: <xmx:kUsSayiW5183yyrwdMgXDKlv2PCHcxam8QJpHwXOEKUHrvCQLX9GTQ>
    <xmx:kUsSa8H01CheJHx0-RNf0nIwRdZ13IgHhgKYlWlQTPblxJzYWsWswg>
    <xmx:kUsSa9CyHql5nfBh1mlpINyztxrW73I8q6zIe1hCnZo0uvnknlAo-Q>
    <xmx:kUsSa4USJzHbxKxvp7iVYk5AEfJ7WnjVy0PEniksYJMn1U-eWq314Q>
    <xmx:kUsSa8zliznoGoei0XhmiR4iRAs_f09C_79SOg9TqG-PSRc9dKCn8A65>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E3578700065; Fri,  4 Dec 2026 00:11:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 03 Dec 2026 21:11:24 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Valentin Schneider" <vschneid@redhat.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mel Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>,
 "Linus Torvalds" <torvalds@linuxfoundation.org>
Message-Id: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
In-Reply-To: <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
Subject: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

[long email here...]

On Wed, Dec 2, 2026, at 9:08 AM, Andy Lutomirski wrote:

>
> I think this entire sequence [EQS enter + exit] will be cheap enough that we should 
> seriously consider enabling it unconditionally.  Or *maybe* do it 
> heuristically where we only quiesce in the first place if we think it 
> makes sense, but I think it should at least be compiled into the kernel 
> unconditionally.
>
> If, on the other hand, we don't unify it with RCU, then we're starting 
> to multiply the cost by a factor of at least two, and maybe we want it 
> to stay conditional. Yuck.
>
> FWIW, this code can (I think) be fully shared with the RCU idle EQS 
> code, so long as we can make the same promises about vmap in the idle 
> path as we would in the userspace path.  That should be possible too 
> unless we have truly stupid driver code, and that's where objtool would 
> come in, I think.
>

I dug in some more.

Let's start this with a big warning, which I should have remembered earlier since the last time we screwed this up, I was the one who did it!

WE CANNOT DEFER IPIS WHEN FREEING A PAGETABLE.  It's not a code problem -- it's a fundamental architectural issue and it is incorrect for us to make this optimization:

https://lore.kernel.org/all/CA+55aFwfOavB9EEnhoXh95wRfCd3uC0SX_Th6s_38jZxQLKDLg@mail.gmail.com/

And let's keep in mind that we used to have a mechanism for queueing deferred work to be done on EQS exit:

https://lore.kernel.org/lkml/CALCETrWNPOOdTrFabTDd=H7+wc6xJ9rJceg6OL1S0rTV5pfSsA@mail.gmail.com/

But we also do keep track of whether we're freeing a pagetable, and we already flushes when not freeing pagetables for idle CPUs, except that we haven't actually wired it up for kernel flushes:

commit 145f573b89a62bf53cfc0144fa9b1c56b0f70b45
Author: Rik van Riel <riel@surriel.com>
Date:   Tue Sep 25 23:58:44 2018 -0400

    x86/mm/tlb: Make lazy TLB mode lazier

So all this discussion of whether it's safe to run, say, the idle code while we may have stale TLB entries is 8 years out of date.  We already do!


As for EQS, everyone seems to think that EQS is expensive, and we use it in idle where latency doesn't matter so much, and we don't use it for usermode except in NOHZ_FULL.  And little speedups to idle entry/exit won't show up in benchmarks (and no one really cares that much anyway), and NOHZ_FULL is only used by users who don't care about user->kernel->user latency.  So there's a chicken and egg problem here.

And there has been discussion of making EQS faster by weakening the ordering requirements:

https://lore.kernel.org/all/20210728173715.GA9416@paulmck-ThinkPad-P17-Gen-1/

Sadly that never went anywhere.


I think we can go farther than that weakening proposal I linked above, but only if we go all in.  So here's what I think we should do.

 We introduce a new mode, selected at compile time (probably as an arch opt-in thing) called EXACT_CONTEXT_TRACKING.  In this mode:

1. The API becomes ct_enter_eqs() and ct_exit_eqs().  Callers are responsible for never entering EQS when already in EQS and never exiting EQS when not in EQS.  Running noinstr code in EQS is illegal.

2. We make a rule: when a CPU is not in EQS, neither remote CPUs nor NMI may modify context_tracking.state.  When a CPU is in EQS, neither remote CPUs nor NMI may cause that cpu to stop being in an EQS (except that NMI may exit and reenter EQS).  (MCE counts as NMI for this purpose.)  As a partial exception, remote CPUs may modify context_tracking.state if the target CPU is somehow locked (e.g. hotplug).

3. The rules above imply that NMI must do, effectively:

bool was_eqs = ct_in_eqs();
if (was_eqs)
  ct_exit_eqs();

do actual work;

if (was_eqs)
  ct_enter_eqs();

4. The nesting and nmi_nesting fields go away.  Nothing needs then in EXACT_CONTEXT_TRACKING mode.  (This interferes with rcu_is_cpu_rrupt_from_idle().  Maybe we can just remove that, but maybe we can keep track of whether we interrupted an EQS and tell RCU about it.)

5. We do the weakening thing.  ct_enter_eqs() becomes a plain read followed by a store-release.  Note that, because of the rule 2, nothing else will modify context_tracking.state and thus cause a malfunction.

6. We change ordinary exit to usermode to enter EQS, unconditionally.  We consider making it conditional only if it ends up being a performance problem.  (It would be a performance problem if entering EQS always turns off the scheduler tick, so that probably needs to remain conditional.  I have not dug in to how coupled the dynticks code is to the EQS code.)

And then we DO NOT ADD DEFERRED WORK.  Instead we pause, review the code, let it soak in -next, maybe even hit a real stable release, and catch our breaths.

----------


And now we add deferred work for text_poke because it's simpler than TLB flushes.  text_pokes to anything other than noinstr code can be deferred, I think (on the theory that, in the new regime, we will never execute non-noinstr code while in EQS).  To comply with rule 2, remote CPUs setting the bit need to use CAS and not do it if the target is not in EQS.  But we need to be very careful: for NMI safety, we might need to leave the deferred work bit set until *after* the serialize so that an NMI that hits between the CAS and the serialize can notice the deferred work bit and do an extra serialize.  So ct_exit_eqs() does *not* clear the deferred bit.  Instead the various non-NMI-like kernel entry paths do something like:

bool was_eqs = ct_in_eqs();
if (was_eqs) {
  ct_exit_eqs();
  ct_do_and_clear_deferred_work();
}

(keeping in mind that enter-from-usermode, which is very hot, can just assume that usermode was always EQS and can skip the ct_in_eqs() part.)

and the NMI-like ones do:

bool was_eqs = ct_in_eqs();
if (was_eqs) {
  ct_exit_eqs();
}
if (context_tracking.state & CT_DEFERRED_WORK) {
  do the deferred work;
  // DO NOT CLEAR THE DEFERRED BIT -- see rule 2.
  // (this means we might serialize twice, which is fine.)
}

(This is totally irrelevant on non-FRED where NMI delivery is a serializing operation (very very clearly so on AMD).  But FRED does not obviously document it as serializing.)


HOWEVER!

There is more to the text_poke machinery's IPI than just the serialization.  It also synchronizes against smp_text_poke_int3_handler().  But now we come full circle: we don't defer IPIs if we're poking noinstr text, and if we're poking non-noinstr text, we do:

        if (do_sync) {
                smp_text_poke_sync_each_cpu();
                if (we deferred anything)
                    synchronize_rcu(); // <--- this!
        }

        /*
         * Remove and wait for refs to be zero.

Because we've already defined non-noinstr code as being an RCU-watching state, we know that synchronize_rcu() will wait for it.  Or, if this is too slow, we come up with some other clever scheme -- maybe we leave the text_poke descriptor in place until an RCU cycle and we only forcibly synchronize if we try to poke that address a second time.  Or we make the int3 handler recover by reading the text to see if it changed.  There are lots of solutions but I haven't found a trivial one.

----------

And then, if anyone is still feeling ambitious, we find and update every single code path that frees a kernel page table and all the kernel TLB flush APIs to track freed_tables just like we do for user mode.  And we audit the idle driver code and possibly update objtool to help out.  And we carefully set up a race-free way to do a non-freed-table TLB flush to a remote CPU that can be deferred (and not forgotten in the NMI path) and we wire it up through the EQS deferral mechanism.

----------

Or we decide that Intel needs to catch up to AMD and that INVLPGB is the future and we don't care about TLB flush deferral or about text_poke serialize deferral.  I still think that INVLPGB + TLBSYNC (on the executable mapping, not the temporary text_poke mapping) is adequate for text_poke *if we handle the synchronization with int3 some other way, e.g. using RCU*.  Even if we decide this, I still think the EXACT_CONTEXT_TRACKING thing is worthwhile.

(I seem to have convinced ChatGPT 6 Pro that I'm right about INVLPGB + TLBSYNC.)



Anyone want to try this?  Valentin?  This is a big project.  Also, Valentin, there is a lot in here that needs to be dealt with one way or another in any scheme that defers kernel TLB flushes or text_poke serialization.

--Andy
