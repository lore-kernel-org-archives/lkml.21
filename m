Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066171;
	b=wa+vkQSLu/Vz0B1oNT37tOlqo5l8tyNNwxOxpMWi2cm8Vl2Rq5bOpkNRk7l1VehT3Kjc
	 pib/9c5C3edBCIVts9DvdvepO6AScQ2CTrJ4k8cHiTeI4TLVRY+Yr+jwowZBd1b0c7I0u
	 p0EiHQNvyLyrZKlMSuJ91n//PIWfhYMQ/4oyuWU5PtNlvw89f1aM/1ym0j60TSeuXazCH
	 TeKQY0DA/OsMmd5tVUWIXtrUTZwJrhCObdXt/nuBU4s1q2CUVDsZjUHbGP8T4HgCC9LY9
	 ne3QksD99GwHOhIGJYBjstle1Fz5MOR6UTwUCd8YJEec+j1Vfn4GL8yeVNFw0ABE03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066171;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=52Z3feUEd0DMzibho6xuZoUCNCttf35OPLdp0uOSxaQ=;
	b=4R8gA8AxOPktj0jGRx3E+Upm6jeWPiv4ko6aEVV8mKqlzZL9UAp/lYN/HpUmRnOcVWw7
	 +QbJViE8bTDCjgL9TRmTw3oFaKxAOVegfEaeabhHsQRrsdgbMFbN52kWUqFqVjl0Z06nI
	 cemQ9H0fG3boQApk4lVfu/MIxMgMdF9rll6KaudKmYkFdbXMyMxaqgywRhcxfw8ZrvG5Z
	 7ANWDQUaRhdfEB/mggXDG3XZiXvSVYg3hHaMkH94Q8M/ChZn0i8jlEE8eHFe4MWleAwJd
	 SWLUzLcCGBBWkb3njB5ennTRbAB+PoJW5I3sYR1l4QXlXHmnQe+ioPYCwC6avJditNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NTMvoYPW;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E6B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E6B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=NTMvoYPW
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E7BAA140B81;
	Mon, 30 Nov 2026 19:16:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 4D80B6000B;
	Mon, 30 Nov 2026 19:15:52 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:15:51 -0500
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
Message-ID: <20261130141551.48e2a4a2@gandalf.local.home>
In-Reply-To: <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
	<20261130135027.364e6272@gandalf.local.home>
	<85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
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
X-Stat-Signature: n1q5axrkj4cwtqgd7jkt6ruim3qsiei1
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 4D80B6000B
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+TCJW8c+4vmoesf1J3LuPylkWR5rfIjF0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=52Z3feUEd0DMzibho6xuZoUCNCttf35OPLdp0uOSxaQ=; b=NTMvoYPWDRiwGxLW9VBg0cY4uar44mInxUPfvgft3FZmWXmBhCshAttGmncM2VCyZdWtCGJtDWK5NmJvahw3tAwl5kan2sQcEiUQU61XlcW02m75q7jdoEfqpuyAPFA2fbC0Jwrg9rrMc0Vk9vM/4LPIzMDkjqkqY73fAxSwcnE=
X-HE-Tag: 1796066152-774886
X-HE-Meta: U2FsdGVkX194ZA9RA/LTTaruIij7Nnq45NLoRO9mOBNu5W9uPFZCEMn1HMm4v/OcNoTSAhFkXftCs0IavnkwwHnCF3KNfEi0yOZ8B+qeQ/dKQlJfNgi9c6YAfY8fOWHZUraCpUwDGv9nCUXZvG8kfM3MQwdAAiqwUbUsBaprfn+O60z0CcYJUBk/S6SgaWpXpXqY4iHByZb/ZIo4/gQgapWZHyIatM2vcWJ8TCNYXXgqV+sTqb1PEhnHJh3Adi5sjinsL2Bfupb7kxU+RySTSBz58RJ1UCEtt8+rme8DutCE0vtIRGTt14ezClSA3rR2iQkchaslfKi0hUtKHw2b6zG/en2zGbux

On Mon, 30 Nov 2026 11:04:24 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 10:50, Steven Rostedt wrote:
> >> A. Get a Meltdown-free CPU.
> >>    Pro: Simpler kernel maintenance forever
> >>    Con: Lots of otherwise-fine CPUs can't avoid the IPIs  
> > I guess my question is why does a Meltdown-free CPU not need the IPIs?  
> 
> Oh, that is a good question. I was forgetting how this thing actually works.
> 
> I was wrong: meltdown-free CPUs don't get to skip the IPIs. They just
> don't have to worry about the per-cpu data structures being unmapped
> when they come back in to the kernel.
> 
> But there did end up being some substantial complexity with the per-cpu
> variables to make PTI work correctly. That's the part I was reacting to.
> 
> My overall reaction is still the same, though: too much pain for too
> little gain. There has to be a simpler way to do this.

I will say that there's a big demand for this in my new industry where we
run most our work in user space under NO_HZ mode where people get really
upset when their applications get interrupted by the kernel.

Without this, just enabling tracing (including perf) on any CPU causes a
big disruption to the system.

Maybe there's a simpler way to do this, but this isn't a niche market. It's
pretty much all of the financial industry and likely other use cases as well.

-- Steve
