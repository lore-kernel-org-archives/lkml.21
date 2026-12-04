Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412675;
	b=kqC4xggCJLMcfSjPy/fO4gdGDXv/1qkkderbO20ddvM+ndmWkVJ/VAqBVq6WBvBW7Mox
	 WNHAuNxw37oXAt+V2i18Ip5Z6YQHQjmYGDP6oPfgNNT2Aj+rH42skIXc+ErTK0wGKlNM1
	 SrhsRw+buTG9H6695EZVKCoKTRsK6K/qdWRU6J6bDUuDtwl+EUQHpbsFqavkrHkaIrPP+
	 zeri2/gHw7RctbzaLnM6GbZdMK0L/KxNEg0LKLsNAqzubLashVGgqP6f6fv12PU0SqobT
	 2rygbMgm8jzWp8C5vCxTjLRRv0yuM9avhnbjbsoM6PlYvOWxERYkRUu5cLR7Ultmi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412675;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=SjWj1N0QYLzjlo8Mt8v8mIMwnyDjU6Z7ZV6EIlC/2so=;
	b=xgyMufcIcpPDfdWwlqVh4J4/DOI97KdmnKxmP3ZOTcFOPF9j2iZpBBqT9StNLNJLw9Qs
	 BGx0ylC0qPF5qaEs6XUHY8d8KoallDS+ZG+rv+OjJ4w9cRAlxF6EycuWmQPD2LdduciI+
	 JELIYWvqvWevB8jJBZHWCIWFnzS2l6v+exjh1xTEDNFNlyyIlDs0o1OpNukLFuZr5MM1o
	 MMZEGQ81MtshcL1BAwfSp1DTVDK2CuKRatgzddPWKhLrbpZP5RYp6qpwkZaPkS3dAZ0wG
	 IH++r5IwtEIPV4kjxof7jzZYmjSlH3HMo99DlTwO+GqWME85O8ThHK8irkfSTrPXhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DjIle3ng;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4950F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4950F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=DjIle3ng
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D0BC3404CA;
	Fri,  4 Dec 2026 19:31:08 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id 8F22F20012;
	Fri,  4 Dec 2026 19:30:56 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:30:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Andy Lutomirski" <luto@kernel.org>
Cc: "Valentin Schneider" <vschneid@redhat.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, "the arch/x86
 maintainers" <x86@kernel.org>, "Thomas Gleixner" <tglx@linutronix.de>,
 "Ingo Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>, "Frederic
 Weisbecker" <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 "Jason Baron" <jbaron@akamai.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Mel Gorman" <mgorman@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Masahiro Yamada"
 <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>, "Rik van Riel"
 <riel@surriel.com>, "Jann Horn" <jannh@google.com>, "Dan Carpenter"
 <dan.carpenter@linaro.org>, "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli"
 <juri.lelli@redhat.com>, "Clark Williams" <williams@redhat.com>, "Tomas
 Glozar" <tglozar@redhat.com>, "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>, "Shrikanth Hegde"
 <sshegde@linux.ibm.com>, "Dan Beimborn" <Dan.Beimborn@qube-rt.com>, "Pak
 Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>, "Linus Torvalds"
 <torvalds@linuxfoundation.org>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce
 text_poke() IPIs)
Message-ID: <20261204143055.0662f835@gandalf.local.home>
In-Reply-To: <901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
	<xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
	<35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
	<xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
	<f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
	<306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
	<901aa103-9b95-4de8-beeb-097eaa27bc18@app.fastmail.com>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 8F22F20012
X-Stat-Signature: p16wg51jy7zji1dnt8scc44ao5cfh3zm
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19IzNOyi8IhJ90RSXigw/0NIh21M8kFQOE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=SjWj1N0QYLzjlo8Mt8v8mIMwnyDjU6Z7ZV6EIlC/2so=; b=DjIle3ngjkioJsb2vZUKqyfuHRvX5sQn8F/FtsBGXZ7uSI4T1M1PmRapT9ZOUhb1b/jadqHXZOCQEEXMe1+8DD76JwydqtQCTpiwiVgdC339DnficUrbo3V6i2qovfFgAOsqYNQcwcnamhtsV2rF7ZTc5iMHfnRP0v6jbLpUqpk=
X-HE-Tag: 1796412656-564476
X-HE-Meta: U2FsdGVkX1/gpvyy5Jbr74jUejHeHeB3RshwZ9GolMZ0KeKxeEr1vxrewMKmvI1bkwfvEge2QgnNpGjR2TJYYhHC6sAbsj+lHIQBWVVBWX+7Y6QuRcYxw4F4zM/zY3sjsnSo/ZcpLeNB9fLv3fvGoUMjhperXPlEikwd8xilQOogdR3wjiAT3QcKX4/4itFUbOpkeHEMkxQUApTWb5o/zsXlzqF9ygdPNJliQCJQM+xb/oT+98aT20zX/6PzrMvjqG92lU0al3BPQRuk08aZXenuSA28iPYIqcI639lz9z7pT5bashhuOELGkXJ+dJl2iW8rBKi8Xi70z48RP10ZkoZQDYi5itob

On Fri, 04 Dec 2026 11:10:08 -0800
"Andy Lutomirski" <luto@kernel.org> wrote:

> For the record, lest I confuse someone...
> 
> On Thu, Dec 3, 2026, at 9:11 PM, Andy Lutomirski wrote:
> >
> > So all this discussion of whether it's safe to run, say, the idle code 
> > while we may have stale TLB entries is 8 years out of date.  We already 
> > do!  
> 
> I typed this, realized it was obvious nonsense, and I thought I deleted it but did not.
> 
> We may run the idle code with stale userspace leaf entries in the TLB, but that doesn't mean it's safe to run with stale *kernel* leaf entries in the TLB.

BTW, your emails would be a lot easier to read if you had an email client
that line wraps your text ;-)

-- Steve
