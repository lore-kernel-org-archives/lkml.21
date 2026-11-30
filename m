Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064647;
	b=d7L2/Pbc1/qpfwoygv3ydSgcmL75snnn5koyrvt3sR7zQwA951crCra/kaYNhQ+7oqqf
	 Tsh+Jo0mSXFSHE1ntWa6D073f+c+lesDJPX1KreJ17CN+nJgvE1wx7M9kWhuXAededjIz
	 h6xOgLVSKe/rDICTMohLPQwUJS1V4oM6Fn5lvLIaCnkrtd6Y600GlWy+iUefmv5hwbOqQ
	 4/0I7XbzCIGCrlgF9616df8yWwKYlORkboBOFYlsv033uO3OMx8dIxIgXVUxMhsAmDFg0
	 gjBZaO2H4QpbFZ0Dd2gjYImoQmmXuU9fyWwhWzXY6We2l+iZbsTPqyP7GwSp7+BxXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064647;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=/kgRXYg3AOFMWRJBY35dJoi7Y4pcYJTYLPwDI3j306E=;
	b=vg66bZ3aO5s1M7WKiC1DQmA/fgV9IoMt+6WCmO4pcvWh7cVahwEsVMLmemvSvpNvMZm+
	 Qiy73HRo6q9bpjNerq0/kVTCcGRPvTPz8OfAMvJ7Dv+TKaejDdhO5Ds3+lhD8INOzG3ve
	 v+HgViHD9DpWJwknGhJdxg8auj0H9T4uRfrscYvJCUNvIY6LJTqMMXivVyPeCG2ttgr4y
	 Un7GUHyQHNhu1g/ifC14d7YfKNlXF235OdKak3a1YjNLUPxF+RoF+25TfXJbY+pUwz/oB
	 xK5d3GLOCfZLEGPbjlvYPugge94ArK2hlf8Oda7X+v8e2UqPcR22U9fz3gMxBrEqijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=XjQ3j4yO;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E431B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E431B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=XjQ3j4yO
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D20DA80B77;
	Mon, 30 Nov 2026 18:50:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id D77A935;
	Mon, 30 Nov 2026 18:50:28 +0000 (UTC)
Date: Mon, 30 Nov 2026 13:50:27 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov
 <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark Williams
 <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair Podemsky
 <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner
 <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Dan Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130135027.364e6272@gandalf.local.home>
In-Reply-To: <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Queue-Id: D77A935
X-Stat-Signature: arm53q5ycqzjq8657e6qzfqff7q4spc8
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+89cbd1kgRS+Jg2+yp4VqrVlSDAalVIRw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/kgRXYg3AOFMWRJBY35dJoi7Y4pcYJTYLPwDI3j306E=; b=XjQ3j4yOa0zNxnymsfb+pN5aA6u6tk8QuejYWkpP10jsRxPuyojbg1FeUtOsfU16zYxGouuj6Iaic/RQFLyMmRscriK2I1c/gYAyfZzlTl1rw7GG93g7VisIoBm0CzXkkkPsEnlAPBym6GwqCj3JCbOK3s3hQ88pNfI25PObihU=
X-HE-Tag: 1796064628-568861
X-HE-Meta: U2FsdGVkX1+kpuQENq+wEEso7Xy8JOy+BZLHFkT7WLYRlZub0vAX62CHX5iYNpoDZZY/ltUvdWsdz6nSIGLwPbiyNV/rlRZ35epKEIxzI7GDLp458sDfeVfrQDkvA/HO4dLnwPYaRIJxj8x2zVmBvDWvAggBUZB+Xf0N9ynz77JqLARguX6u6b3ixCxWAhBCdOCHrBBUgQ7wY8h57Kg9a5+PwdydRSzIOrH6oxZlRx2wJi/O33zKRtf1U8PH4PySHxEHKIOLhPHyMPHbXDQdBAYuLkJ9cGXDkxu1IjiEdbkzbCdcDf/sPe8arypA++1PAasEQbl/4Ai5iERjLkcWijkTgc9c9Yj9WvSNI1NJBMJwmf1sB0UEvqJU9bmsXbJ4ZNVij7ZS+PoZQVqT9MEs5w==

On Mon, 30 Nov 2026 09:55:32 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 09:44, Steven Rostedt wrote:
> > On Mon, 30 Nov 2026 09:31:55 -0800  Dave Hansen <dave.hansen@intel.com> wrote:  
> >> On 11/27/26 12:12, Valentin Schneider wrote:  
> >>> So yeah, thoughts welcome here!    
> >> My first thought is that it's not worth it. Want to skip text patching
> >> IPIs? Get a Meltdown-free CPU.  
> > Hmm, how does that help?  
> 
> I honestly don't mean to be dismissive about it. There are natural
> limits to how far we're willing to push the kernel to achieve a given
> goal. Think of the 4G/4G kernel patches [1] for example.
> 
> There were two ways to get 64GB of RAM on x86 in those days: Run the
> 4G/4G patches or get an x86_64 CPU. The upstream kernel path was "get an
> x86_64 CPU".
> 
> So, how do we avoid text_poke() IPIs? There are two paths I see:
> 
> A. Get a Meltdown-free CPU.
>    Pro: Simpler kernel maintenance forever
>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs

I guess my question is why does a Meltdown-free CPU not need the IPIs?

Text poke changes the running kernel text. To do so, it must synchronize
*all* CPUs. It's needed because of required memory barrier that all CPUs
must perform.

In order to convert a nop into a jump, the patching CPU will create a new
page table over the text page that needs to be udpated. It then inserts a
breakpoint at the beginning instruction. In order to make sure all CPUs see
that breakpoint, it issues an IPI to all CPUS to force memory barriers. It
then updates the rest of the instruction and issues another set of IPIs to
force all CPUs to see the new update. It then replaces the breakpoint with
the jump op code and now all CPUs see a jump and not a nop.

Of course a CPU running in user space under NO_HZ doesn't need the IPI as
it's not executing kernel code. Which is the point of this patch series.


> B. Merge something like this series
>    Pro: Old CPUs are free of text_poke() IPIs
>    Con: A harder to maintain kernel forever
> 
> So, how does it help to just throw out all the old CPUs? It makes
> maintaining this chunk of the kernel easier forever.
> 
> 1. https://lwn.net/Articles/39283/

I haven't looked at the entire patch set yet, and I'm guessing there's ugly
logic to handle old Meltdown CPUs. I'm fine if we only make this feature
available for kernels without the meltdown mitigation. My point was that
even with a Meltdown-free CPU we still need IPIs.


-- Steve
