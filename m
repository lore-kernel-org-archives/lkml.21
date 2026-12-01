Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148950;
	b=hV89ai5moAZJ0cY8itKEyUJI+HKW8dfPm9+bg9/9akPB7wuVKVRaULavk3jKZp8Wb4zp
	 tCP7mpJEd+bfbHmQBsCggST/q/uoh0Qgia7U1fC/mVJaD2+xmgtFqVH96k3vIInr985I4
	 niEssoTeAX1Cz53c5aXFCNXYjYcYTWX+qCTnPbsL8oW2MrXGmvdvFzjQTZqt+VysWeSkM
	 wCjddT9M7fRfKS4TkaPiJXFEtdHUIJIhG4xFQki1Az0Rp2/4wyvET3JjpztndY+BF6xPk
	 I3fUFIY+TJqDFOXOvINET8yvsq1T11SdsNJSNuWl7lKrCMsWseytS7E9bajApfalJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148950;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHtYNCTUS2J4CHnj2NRXVTSVvEK1fPg9CzqeQegpKs0=;
	b=IPT0klQgpFvekkDi447bUoQecZHg6gi94UzwqKwMieVi+5PkPIKjk88MugvZWuZnLtku
	 BtbdZ3Is5aJ9BzJJXHQwi5jTd3BzccgnMHBrRJM2U8L95eiQA1Q+H4KWaUrMcFTcfTvfq
	 6EskH1cd2C3aRVsMo6+x2ydTZh6gNrG5hOcb9Ykx06WGiWo2C0c1+965W3L/VboW6k5pl
	 qbfQQXn3R2EueKuI2FgCduyDKnvueyOgWrL8DNjpStE+fc5OT1gfDaRoxT1yS1lT3CGJi
	 8Oj5j/sm256BEGa4ZLZLigTWpSAgLZWO3qRCePHkjD1UKc2aLihCreKdyRmD9o4CKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qrjMWfB3;
	arc=none smtp.remote-ip=95.215.58.157
Received: from mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B255F606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B255F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qrjMWfB3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UE04Q5y8Aq2YNjJhilWowghrEfQtafFUWv4rEYZNORI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796148946; v=1; x=1796753746;
 b=qrjMWfB3gVhm1ZlPW9ktoHtjHW0ku0JLx9wkoQJSIfWmr4dtASGs1nC/XbPkN3s33ZjNKC4s
 hhhV5u+U8+kvx8OToHrPbjWNT7V0hDwwZ4GbOXP3fuI8cmIudsdjotPTGqwk5YuptP9a5WRTjEc
 OGkOo96U4GnnuM6vzJ3FDb0c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 24ff2f2decf247a7;
	Tue, 01 Dec 2026 18:15:46 +0000
X-Mizu-Trace-ID: 24ff2f2decf247a7
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 10:15:45 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Suren Baghdasaryan <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, 
	Usama Arif <usama.arif@linux.dev>, Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aw8OQ2CWiv42U0El@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
 <20261201095532.6e638bcaea0119ef81c69c54@linux-foundation.org>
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
In-Reply-To: <20261201095532.6e638bcaea0119ef81c69c54@linux-foundation.org>

On Tue, Dec 01, 2026 at 09:55:32AM -0800, Andrew Morton wrote:
> On Mon, 30 Nov 2026 09:34:14 -0800 Shakeel Butt <shakeel.butt@linux.dev> wrote:
> 
> > cgroup.kill and cgroup.freeze take cgroup_mutex and hold it while they
> > walk every task of the subtree. cgroup.kill is how userspace OOM
> > killers, service managers and container runtimes stop a workload, often
> > when the system is already under pressure. Waiting for cgroup_mutex
> > makes the kill as slow as the slowest cgroup operation on the machine.
> 
> I gave this series a fairly thorough workout on my LLM-driven live
> kernel test setup.
> 
> I told it "if you hit a bug, fix it and keep going".  It seems to have
> found four issues, fixed them and then everything worked OK.  Its fixes
> sped a few things up nicely.  I'll send those 4 patches in reply to the
> patches which they patch.
> 

Thanks a lot for the testing and the fixes.

Three of the four fixes match changes I already have for v3, after the
sashiko review of v1:

- the NULL check in the nonleaf freezer selftest (7/11);
- EBUSY for a switch to threaded while a kill of the cgroup, or of a
  cgroup below it, is running (10/11);
- refusing cgroup.kill below a threaded cgroup (10/11). Mainline has
  this bug too, so v3 also adds it as a separate fix for stable.

Skipping empty branches in the task pass of the freeze walk (11/11) is
new to me, and the numbers look good. I'll fold it into the freeze patch
with your Co-developed-by and Signed-off-by, if that's OK with you.

v3 will also fix two more issues that sashiko found in v2. The fork path
decides whether its SIGKILL is forced from the parent instead of the
cgroup.kill writer, and the task pass of the freeze walk can visit a
cgroup that was created below a subtree it skipped.

The populated freeze rows are a bit slower. The freeze walk now takes
css_set_lock for each task to check which cgroup it is in, and I'll look
at whether that can be avoided.

With v3, the four fix patches won't be needed on top.

Thanks,
Shakeel

