Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411431;
	b=UGziITsCldoLndrmshkpatkOGQu8M+lHRpILa5zgNV68VPzupXnhPGoRs59lz97EOZwZ
	 Ux5GVeK5DY0o7421p8RXW7+cdMbwWuQZD7M3vagT3VSz/e9lM0g+v00r7NnEsD5qnjUvh
	 I75htZjA/s2GwjlIfL0IWFC8FYc82rYuX3zZgcwh+vE0ABHhPwV4XbHAlXsAdlLVNtpQa
	 ULTS+ksl4c4UwbFyHo+hpSl32I9gX4ANHc1dq/hAi1iV/S6cZuoYAPSCxBfc6YwP4yNns
	 lYLb9SR9zlQ2dDwzV+aRte2s0tTtni7DpGJs9/BWaKc+fKXxa1E0YVd4KklFz3qb8ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411431;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bqIdKSPA753AQtcbyd03M7iiz2UHr0xQWLMkw4kBM/M=;
	b=zB3IFo30izb5dYu3Kyr7CGFWm12cSGVWen2We3563xhfz00xTNg/2GBz/O9022Uno1UB
	 DRqDePgoM5u++GQr3XKV/dfxUuG1Nz3gRHluuIpOJdxhdXfH3UpX3WsnFFiUZtZ97/yRX
	 I8kOa/8qUFRrHMqEvIultz3AjO72IIRkdPr5a7N/hLwMXSN9nTZSnpNuDrzLVQ3yJL4dS
	 CJU0+QLgXyUk0nVAynwzzghXZMhTaD+1cIb+m5CvbxZlKdlWlUSHqnaS18R8PI5RfXdeo
	 uMafUBjPi3cDozw/bNJ+FDW6HMJgQBAyiPMfvhPuYLHXGNNSBFVUWn5t51bpOgu5Img==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dc/Qi8yA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7577C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc/Qi8yA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8651F00A07;
	Fri,  4 Dec 2026 19:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411431;
	bh=bqIdKSPA753AQtcbyd03M7iiz2UHr0xQWLMkw4kBM/M=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Dc/Qi8yA5ZL5fWHVl6F13g3u1em46bofxyWQbOvIZYSS7TDqMcETfAeWRVaBiXhq3
	 OPHd/CD2eWNAD3SHxatZD6kd6cqi5LghHZa5Yr3NLxn38c5dA+VudZjVsLdR4pgUdM
	 RTMMxwcsqsCLeM7hfBcGGgp4SvWFFqp8+wlv+fImtJ74zsiUArFQ3gsF7jzYv56BaI
	 ml4QHxj2wCXBfkpFPerDFK2Egfu1QPthYW6062iEcBU9pPbwVkmJ2S1yMl0ipBU9KM
	 9RS4UIV3/7eI5UhTGr9unMhN48++LlSA+DCMJu0wVQec1f2WLas44xqKLkxSabslaL
	 B1IKZV3uFDBFg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id AC6E0F4006A;
	Fri,  4 Dec 2026 14:10:28 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 14:10:28 -0500
X-ME-Sender: <xms:JBATa18Oo5YF_nsrvLqXt0YUWCV4aJQma82668Y7Go3mBqbkvyroyw>
    <xme:JBATa0hMeR-Z71uJfsDmXYpfCt90PF6ZQShs8ylDN56n3JjSezAEdkkCBKhkR0omK
    Fr8xC8jKDDIofZHyuKGcGFyl8L47U496S6n-1LM6MZppHALC0E-6QMN>
X-ME-Proxy-Cause: dmFkZTFUIea0ohE1cBrE8rQ1vIz+1OpEx3pWFtijuEE/vM5X7opCAZ4Tvh9NoYI4v++EGl
    5UWLwYeR24Bxh1KtuI147HJZ+xzVLj9LEUCFHSw8dn8bth/7UinxL+sfGGkYn2BOWsJNWK
    UjxFitmVGbFWMLJ3jFHXEUBrmz+jrwUXHVzR/QSajWZYMywOBLSpGOqc8PbGBA9DvfBdH3
    xyQjgWMi0+V98rc9LSQvdOgAbq704HDiCA6/b61l0PkFrcGgVvlIht1qOwSzN6KUlyX2yd
    VfNWkMGX6YT6A1m3uWmPKCQBBYdCzzAUVmwxuqTDAZSuSk2MMMqnGP4oMNmUwc6FPsCHOF
    bRGuQAApdON7fPwOw2tYPMXfmvNYu6peNTXAdgfWJNwV87i7y8bxRxywcx+I7GqHuJodcv
    TPcRE6MX6rWo2byBJSjiDKkKeu6QfT8WK7Uc5FQLPUNkEhTsAZbt8oWURyQ0BxiAUAOrmT
    3cSEVH4fPWykzVRM4aNIxiydsnxjfx35XI58tt8ubvOpQKIIreuyauvw85IF5jv8zDG4PQ
    Vjfk43N3SSxQhCwx4XbezoaGDzJgWU1WjRFb/2zinbjD4EzZsmvV4bEcnBnbIpPccySODR
    2vHMhR6bGcwpuZfRs9B97PI3vDhOLbm3JG89eC0gt2llxVDFLaNWEqvxOEZg
X-ME-Proxy: <xmx:JBATa75i1iFWz3A2xh1VCzUxTSqcmR88y-m82YMc_vo6hG8cfAycTg>
    <xmx:JBATa5_UmPWX55IT-TOtT6Eq-32ycGVN2x8c5WYHxZ9WUszAdKrwIA>
    <xmx:JBATa1Z4TrioWZ5ogcAsV_5H9ENgypih88V62t-BXmhTUfQAniGhGg>
    <xmx:JBATa5OQfN8ShbbF6T0fDYAjf_QnHY3YmEOi0KiOh3sJhiYu-gWwFw>
    <xmx:JBATa8IlG5wNs_ywz1Bewor3Lf2cAt86NZd7Z30ZyFPJ997exi3SR3MP>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 72777700065; Fri,  4 Dec 2026 14:10:28 -0500 (EST)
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
X-ThreadId: AhcdI-Rdw43c
Date: Fri, 04 Dec 2026 11:10:08 -0800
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
Message-Id: <901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
In-Reply-To: <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke()
 IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

For the record, lest I confuse someone...

On Thu, Dec 3, 2026, at 9:11 PM, Andy Lutomirski wrote:
>
> So all this discussion of whether it's safe to run, say, the idle code 
> while we may have stale TLB entries is 8 years out of date.  We already 
> do!

I typed this, realized it was obvious nonsense, and I thought I deleted it but did not.

We may run the idle code with stale userspace leaf entries in the TLB, but that doesn't mean it's safe to run with stale *kernel* leaf entries in the TLB.
