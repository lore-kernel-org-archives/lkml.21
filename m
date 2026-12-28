Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=eqTUyFj3A5kwdCEvCdc2J41nfy0CQNWLdq+hE3iorHfZRq6V7uVEzYsL4Tgt73wH0Al3
	 sAzpLvXeQkUwIt2hFZxLnxuSBcOCGiPk3m0xvFCwd7aypuUa9uXgAug3foXkVIzugdc0S
	 yxJfn46/520sJczQDre0ivwmL4iKZ+FDHIiQyBV0pPrsWAhEkRKA7ccry3QSmzPFrQffM
	 snfzVvUQ/sm/4H75gQM7Q9GTnkmFJG/4JKVy1a0S3HGp6bGrBsNWBeITOzLFWnGmEjFJg
	 dpsA/Oz7pTIYoUzg1JJVBxmDeLG/4vmnenXAIOlUf4hNpBvUnAGtaFsu47cL/ntolsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=X6Ia9Vr3bXOFRHnlOlr7/5PMLJpGjUY0Sho0bBPyfwZAapiJS929kfuFQExTm93vWWQr
	 YZkQD2SxdboaVcx/9SE0C9m33Yi1Z0yYda4Jk8uihWP3jVXKMfZETtdqZaBe3gLRJkNBa
	 5zNkkmiJaJvSVEGmbYJOzuPUE4YuR0XGU2OOoxDLHPVPfMRzsFgi2BzIJQUzH725tEZEN
	 yK7s5W6nzfQh44JTHo4xFmbcUeCt+O4tmmVua1nU7KkWWi9hgr0X47rGAcytlam+Rlq4z
	 +bLfZEDhrbthGRg0MdC17M2J+Lfn/btRWOckstR3LKtRRHeU0paxm/GNn8bQaKiwAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A700A606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A700A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b0803169eso504147485a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=IIgFwuGBjllecckXIxTrum0PYQAWjngFKvkO896HOtgtFT1LvHPiwUU2jsXR8iWoW5
         8zIw2Jgv4osD77PZKU3wh1be4+LZJcrKsEB13QYKcbh1KDaCc/IoSfVYbPlxzkHZmGQx
         BlfeiWmRKqvt+6nHbZZ49SAs3tw1HZn5XQDrhiFNLbvnMyZl2jDeG6/OTXtPq/5mMNUH
         Kj4/c7r1YybOgOUpy1k2SGZFhVzIBf4pdyuwZREJk0PV0lrnipEZsntgQ8/O/6WmEx7q
         XNP3H7md9cki7JYQa1CtiLnayfOPfqGHB4MhsD+PsH2nF0sqE9XN1eq/4bgDyOE3vtfb
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=HoyT1FOoSukFR8MHVjPlveoaeusyPrHwTzY7JxPnjhwtd9Krd+Zu3o4876TOCZC5HI
         Ghw1ZXgLYbBjT5l7G3EiDJFxLpuA4jcmNCSi+XPpkaKt1RPLk8p/4NBAYR+HQPqPe/oV
         7pzyDzzvQYuK7z85tkP6a5w1Xr8qS0cnbvLqPBGN4c8g4N1QaOn0sBGQnkuDBXkt7v6l
         eRAKuEb3Ic8spMNrIqHh2Ielh6WmzUjWEQUtcPSSO5dwuePZtismhcc7bKJ8CILM+gER
         ndcWc/+kNWAjqBjx6OpDzhXtncTow4KatY+QHJSrLY0Wv15eEi0o4p1sw3fvJbc+zSc8
         ufvQ==
X-Forwarded-Encrypted: i=1; AL+hErFX31oNGu9beH0ZgcpAkBE+CW7xFUSmToj76jQ1o/XCyZuud6qbM9SvuBR/eO18F2gznxOA2rz3pfh9k8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGnXkIo8KbfP/Jngem97B8zoKDd44z/k7tiisAeXx3eUKNiFTV
	t5TKFK9YXAiTb5wFmFRc44Ls+K0e92AmXNK1scighSyhbTBBJwrop2LLy1FSvta7gw==
X-Gm-Gg: AZFdTZfCUsuA1x+8hTAGiE1hWFCb/3ohtkCZuvZvdsIEAG5uHj6YUo4TH8XsOGFoVzP
	OlXUWR14/2HOycdWpW4IEfM8DMH4nutFU2+cEx75QYmn1x9W8yu9C8g4r7ag4sZlKVy8ByI0ozo
	kwGLmqChyQ4ro/luWbwm3wTIcnlw3liiYAz1jc2FVgokIawHQk+uAerugAOpmPFsa+EFdOX1VIn
	y04bDfRiwqBGYd/7bUGOiVANT91WVxy4DkK4UVHOBoxkN5V4FOYcVv0n/9DR7j9wsoWO8QgR6Kg
	eZcz5TFzEVmUkK3/JCEGWJRyKj7BA2/jI8pBTB2yKvH9NvmrkpMgrD/1mPa4OX2ppkgRBGeUCKy
	My9sqjqy49eDhrjQ+IWXh9xdYhXMFKmiwiK4XxZWimVagPB/WSo5IBks9c3vYR/7ngrSUhcRc7y
	7LE9HOGa1jfs982wuxmD3tKwweCmhuVUu93A8AhmgqHHHvfgdP19kS8xrf208lkNuaAFJhucftb
	zllXAGTKr5lbgu1avoxBRlMlBwVyhqsYVBIm6OIxr0tPMbqasTfDeX+fRtchxG9ZVBRJaB8ryGQ
	FSiq+UB9nttbsc/ITsM4pN6fdHNw9l1+KZ2LKJA0IvZ47ju8Bso=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
