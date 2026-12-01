Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160529;
	b=zYI3AOKbE9G0OvPDnlmx9/95a4G2Y7943R93HybrwebyuCTLmFfTALjR1sI5SNNxepyn
	 82iBWI5khNJt4crV1QfZCs48EVnSsVndwjR+xFjKp4M/miPi0YuyPCTIhzpA7ve4atJL7
	 9/KNO2VF2jcszpRuhKVxl4QFYqeAaKdo9bPDIx00o/OFoJOeNQjQdGrVo6tJ3A3AJBkuY
	 ZDY71ulFSCtp7hPbPVIFL/+OHgCQ15MtYMQOVHP+QIobIJnarTlPaGoKogpOSW+RfQHN8
	 LX5No/yHOh76+fJJfHtoK7mPVI8apLv++KFo2CRkqIAX3KkKFiNQML89fSTbO4OzQEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160529;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/JR0tyZZKakxq2qojJkXszabcBRdz7XL4ubl9kpYu8s=;
	b=ARzoHxMe09GK5kV+CgszoNbI8ms5yUQMSNmccTCbNv/O7ze4oUAiK6N3Qh57D/VrTxyj
	 6lhkfhuWpfLpFEXoMPN2mTbSejS8qT25tf83aL8DKul3COuOKm7ESwANWHguBgIl5k8hs
	 XhPNqNKYVUFVw98ojwaO/D+7shdOz3jInl9q2YUOvVDJMER/VPyysmpv6R/GUarlHilBm
	 WTo9dc3PTiSNhZ5biXK4S9fNwwZygRPEhXzAALcQ2BLMAxkaF3s8uvbLeZTmaMPIzzR21
	 6q5LPAFkcueCF417qB0L/e1D/iBVVwKTNU2Qy19RNkZoOhoTlk9Tz6wXJDSvMzOGkrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HM45i1Pt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24FA606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HM45i1Pt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66281F00897;
	Tue,  1 Dec 2026 21:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160529;
	bh=/JR0tyZZKakxq2qojJkXszabcBRdz7XL4ubl9kpYu8s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HM45i1PtLiCVNBLXYqxvtDgsLXiZVzkyf03N3IJUME3vmvjRe98vnBSk/I4JuW+pg
	 bXjySw8u9BTpQW7xLmytQfbXSeKQtpemlMjqgDz2Nw8I8+VaeGH6h6wRZ3VTjJI8Z1
	 g4RtBHEondDHh848oEA1304q1/bzhY+C8jknPuIV5DzWOsiZUye/6Ce78uQYS2TOmE
	 8oipFis5ReMR24aFNsUHNSx8nrgZqyl+D4jE2643N89SyMo64aqv2WidLSRppcwivm
	 nUmrVR0k5fgVdPjcEUP9hVO07rPtZSDOmrznRQlPVm7JapToHdwEz3jpxM75LN0uC+
	 prmaajGlO+Ezg==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id AB279F40066;
	Tue,  1 Dec 2026 16:28:46 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 16:28:46 -0500
X-ME-Sender: <xms:DjwPa72xZ24eK0ik4meCSFqCnuIy5X5fBp7fvcFJDUsD_ER6_QZg8g>
    <xme:DjwPa05Pocew3ltxQXJICeHQIB3KJuwSF_4TForLK-e5HmWI38R0bB11Pl-Tho5gD
    PxE_3JOa7Bn1DQDpU24tRMk9KRX1kZ7p6gfpfgCh8E-iTsM3y-U36Kg>
X-ME-Proxy-Cause: dmFkZTE8NcsxQPry36TOwx2KLE4dFabtSwboOfYq8g/xb3XFPzaFRq4yduahgeTzM8D7na
    hebospxGN4YrGrEF7I22h0lzWi8ulMWqqFC+Qyej0VV939bmycnUh1YJb+BRzkyfv6iLcx
    X+p3/2NL6UNWQvNxWuhMOH8xQlGD+sS+bMBBxeXhRa2Wj+dYTHw6pmieBuVHqn634YzMiJ
    JwBnC3rxLFt043OA+WDSut5AH0Q03bQqBcjDT9JKEf52tfuki27ZEOC/yyXLiYh/gdqew4
    y4tPX5bGgD5leEpK6UOsrgr1W9Xqkia6ypMWtP8a5AS+EDEWA3b+hKAtYkQcANnDDLiVqV
    N1gW1mQH26EMw2VaTkNaLXAk7qVgxiqh/SGvanXgwjgs9HtzWXfYY5V9M41yrskKlv0Zpz
    XfjvA/fdKwx9RN8IsoTNjk9F+rgHYvCrdLf7EosrPrRUZr9dgMFvNKghxSN6xXFoB2c+i/
    Y/tmAQU0Bn1xGcusg0YONxDi+SwX+xB3vAp0YvCK97FmAil1m/T4R24iqLonP5kDfPxqJT
    p6Pu5C/I03E9/tWtAcPYrwtwi7YCyA1TO9MZ/Y9slNVDihzMcrORQSis6NT9UvEC5QdbSn
    t6/3aMR+QvaWu/CG9naQFAhgjISZ/MaSQoxA2sGhwmMKcFgwFfXM5USH49Lw
X-ME-Proxy: <xmx:DjwPazz7o2SUE2LHFHBYkRtMsBLsK933cK-0xjcyMovt783ntRbIdw>
    <xmx:DjwPa0X2S_anVvFBlXtlq-D3bFUA0dqXEaZj374H2k8zDiLOyDxD6Q>
    <xmx:DjwPawTw1u0AGpjsyzT1mlsUbmwn0jwt98vMGlE0qd36VmfkSdBjYg>
    <xmx:DjwPa6nZhX4ri4kpaLyzl1GZoyZbKKXRH5wvKnNCaWovJ1Xva8WbvQ>
    <xmx:DjwPayAIAR-QY_PMelkPMqser9RXl6YkrOkDwT465BL23IpB-uJ8w_0J>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7826E700065; Tue,  1 Dec 2026 16:28:46 -0500 (EST)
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
X-ThreadId: Ag4FU-lxcIVg
Date: Tue, 01 Dec 2026 13:28:25 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Valentin Schneider" <vschneid@redhat.com>
Cc: "Steven Rostedt" <rostedt@goodmis.org>,
 "Dave Hansen" <dave.hansen@intel.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Mel Gorman" <mgorman@suse.de>,
 "Andrew Morton" <akpm@linux-foundation.org>,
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
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Message-Id: <7b67ffed-23da-474b-ab62-f9b87fb61a15@app.fastmail.com>
In-Reply-To: <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
References: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
 <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Tue, Dec 1, 2026, at 4:55 AM, Peter Zijlstra wrote:
> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>
>> The real problem is those (kernel) TLB flushes. I found no way to
>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>> entry, so the only sane approach was to have the catch-up sequence (TLB
>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>> switch.
>
> Right, so the task stacks are vmalloc. So since you didn't qualify what
> vmalloc accesses are problematic, it is pretty much the very first thing
> you touch.

I spent like thirty seconds contemplating exactly how nasty it would be to try to implement all this cleanly without touching the vmapped stack.

And then I decided this was a nonissue.  Consider how we actually reach the enter-the-kernel code: we start in the kernel *on the task stack*, then we run the exit-the-kernel code, then we maybe go to userspace and come back, then we run the enter-the-kernel code.

There had better not be anything in the kernel that changes the task stack mapping and relies on an IPI that runs in the interim!  If there was, it would surely crash us just as crashily if we were just executing normal kernel code, expecially with IRQs off :)

IOW, the task stack is just about the only vmapped thing that we *can* rely on to be coherent wrt the TLB.

