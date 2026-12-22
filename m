Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965175;
	b=Ok/FMEcLmTsnz1giPZFketyqw7yDo9Ibw8X43eZdwS4gdddFU1nOMQK6fIVC9DNO3TgC
	 iV3I7uQJvyx+q590e1/GOV0dz04U0rK+MdvllK9o+17MZ+CE45rgTanC9NiOlgOgMR6/g
	 rwW6/y9mscvS6Y7F/jv/JU8Yk8O4g8P4lh6H/yh5EWDKQ0Ed3f2QnkD1Lz+2/4+uzEjDx
	 zmxIh+ts92TEfPHWLxPysmthiKwqPjiw5eUTDJBHECPWHrjPn54UWXvYms5KEyX+2eKOO
	 wL2gncKYf8Q7yYslPWv/sN1z6DhmAeQvdNWIFU9yciph1PvGPoUjmVP0TP0O2JSPwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965175;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=Dz0iQMlNi05ummfBYq7JE+QjsPAmP+YLPv1YolHsqpQ=;
	b=VnOYg83oJDJu20Ig+j1GNDa/qnruq+S5mLNJCwBOp4o6sXXInSWdoeRClBDvtUwUMhXJ
	 ISl5wDdFMh5abjaD17yb/nHldZNiikPs+6WBWWyJSZfCGuZl7Z+yzPXa6l1obz854f/vb
	 fKzCp6NfYajHocXjd9feUtVTYEs3o9kXBAK7B0B3eVNSd9X+ryc3v8t4KOHYqqLQB2ged
	 rRMfc1GokF1Y60SljMNI6BhJMwDneiKpoKAOqhBlYMWZSUVcLZf9vz2Sv+sCd2HGHJNNm
	 jL7BltkyTgZouBNmu8ZwhdZr4m6H0EeFSexO7z66nj8C9KIHGgHBM7Y2bBIAHwLuT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UA75sumr;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A77606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=UA75sumr
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6243014033D;
	Tue, 22 Dec 2026 18:46:07 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 6A78B20026;
	Tue, 22 Dec 2026 18:46:05 +0000 (UTC)
Date: Tue, 22 Dec 2026 13:46:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Anubhav Shelat <ashelat@redhat.com>, Youling Tang <youling.tang@linux.dev>
Subject: Re: [GIT PULL] eventfs: Updates for v7.5
Message-ID: <20261222134604.480a3fcd@robin>
In-Reply-To: <CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
References: <20261221113810.4cdac8dd@gandalf.local.home>
	<CAHk-=wiFwrt2p4CKfLLN-Z9yEuYBh6E9gwcQjRd_g3mSmuHUyQ@mail.gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 6A78B20026
X-Stat-Signature: 5euhdmo6d5xjezscq8n39dx11wk9ygtc
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18lbH0LUr+aJh0ibkB0URXMiTkiT5leotM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Dz0iQMlNi05ummfBYq7JE+QjsPAmP+YLPv1YolHsqpQ=; b=UA75sumrmkzV/urNhAxWb35+5fDACmKcyBit8aXc6a5mJi/9Ev7mfl6eVZaX9Ymv05j5ybCMLv4So/1iKsGwtJIREFXXiEgnq0MueyIU9D4+BlxVAcpgmH+UVMIdO8FcB/AyJQLzOUO3bmjjqWa2F8UPG+FHFuDym6GHix1L/n0=
X-HE-Tag: 1797965165-958230
X-HE-Meta: U2FsdGVkX1+3T02WQFKXVa9muqZChUXTfgvL005yKIYI8Llm4mTdWyiliCmW9qrhcYDAO2xpsY8iQPZtEjGyCtaGC+ktThQwSJOZ3HW0xvE30RJARSBYVFJ3WErPVBinO91rz0GICrv5NvF9B+di7yTiRjKlru2tsJZ9vXPExgLRB7NKN/j4a+lZvoMogF7We79MakBuBlr7262F8oVvI22gDZfXPwnr5I6gnL7BwSjvsIOkkMdyMYt3UrZnI3x3tpAI0hJnHg9WKFW62pPnhojwF5JNULRYt6P2bfByv/5FdS5R64xtkR2SOnbAntVx77tY5vFDFIGTxNqm1anXbnxx1GJmmw1rQHdqLwO+pbqMbEgkpybI77aHpyK2ykbBANbRC9UyVr5oAR9E5NfMsWdjnKvNFKoIK583P2z6SF+N/HCbQw/ABoNMhmLyDdIA

On Tue, 22 Dec 2026 09:27:46 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> On Mon, 21 Dec 2026 at 08:38, Steven Rostedt <rostedt@goodmis.org> wrote:
> >
> >   A new mount type called eventfs is created and a directory under
> >   /sys/kernel/events which by default is readable by everyone. The only
> >   files that exist in this directory are read only format files for the
> >   events, perf ids for the events and BTF ids. None of it gives away KASLR
> >   or other secret information.  

It's the format files only, which should not expose anything. But you
are correct, it is possible for root to put in a hard coded address
which would expose that. That is seldom (if ever) done, but yes, I agree
that should not be shown. Sorry, I simply forgot about that use case,
as it's not something people use. But because it can be done, this
should not expose it.

> 
> This looks completely wrong to me.
> 
> If I read this correctly - and admittedly maybe I am not - it means
> that when root adds kprobes etc, any user can now see them.

Yes, they can see them just as perf can then use them.

> 
> That sounds completely broken by design. Making it "read-only" doesn't
> fix anything. It's still completely wrong. Exposing *any* tracing
> information to the world is crazy.
> 
> Tell me I am mis-reading it.
> 
> And Steven - if I am *not* mis-reading it: STOP DOING FILESYSTEMS!

This is why this is a separate pull request.

> 
> You have an absolutely horrible track record here. The only reason I
> looked at this is because your API's in this area have been
> fundamentally broken in the past, and this looks like more of the same
> complete "nobody thought this through for even a second".

It's been out there for a while (since June) and I even asked for
reviewers and nobody but Sashiko will review it.

> 
> Again, I may be completely wrong and I only skimmed this all, so maybe
> there's some fundamental reason why it's fine. But it smells to high
> heaven even from that very quick look.

I could require the perf capabilities on top of the permissions for
showing this. If perf can start it, then showing this gives it no more
information than the task already has. But right now, a task with perf
capabilities does not have access to this information. That was the
point of this code.

I'm fine if you don't pull this. It's completely separate from all my
other changes. This was only to allow perf to be run without full
access to the tracefs file system.

-- Steve
