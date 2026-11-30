Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070185;
	b=mYb57DmlrRGMIqQ7XZihqmUks2iaA52L6xPai0c8vmbJpD3oekivS03xcgT9Ll9GbsCo
	 KzcMBgtKeWsXbCuEDbVrMhu/SAwbks91r1uMkhjbgTf+a/mrobAHo7CZ+IPUJow7DK79c
	 mUYaD0idyD7u9fmTRyGkxHNAr+LX2D02yUDaCvJjbuZIR8kfM6vjAEMJqlNIvJQyQsrsd
	 t4c/iw9myP1iw2ivXvWz+RSdFX2oXQVDdPzBx6SV7z0ftOmaVp7gv3O1KNksbe0iZRPwE
	 TUqDtxVl1aiP52r0HhaUEl0PVTrj7nHpgSJ3iGMw+lnBsylwavqjpsyKOoskk8XCHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070185;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=vEc02ursxtqhhcMn3EhKFnXNk6Py0wSNKucpS2WHPCg=;
	b=bhWREvOu2V/T7OngIQQNCBcA+myotFukgH7uszBUf/4UDMvM+djUEg7vs8s4XsbnAsLp
	 j3/v4yKftZ6SkYejj7vL7w4CFKUx+xZyDJCp14vq1fXyXVRgp44cBzFgLaeynKvLnHPzs
	 xVtVahORKf0WVsrrTPiJuYxBN/Yv6/gs0KT6Ya5eRaWBc5mjilDGAPo+SjmhTYooAdZs7
	 msZ7fA3fhKh7SqSkoxws76SR/giI1yJlcr2M3oHDV9B6aYzUMyJP7UrH6piT22XPONO7e
	 ASjNKr/Rnjpre2UT+Tz147iKb+bS4UQYL8fw6jZ39/uEcDfk4y5D9QzDw8S5VpJe8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nZzH+Pgv;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B152606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B152606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=nZzH+Pgv
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CACF640B9B;
	Mon, 30 Nov 2026 20:22:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 1DBC819;
	Mon, 30 Nov 2026 20:22:41 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:22:39 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Valentin Schneider
 <vschneid@redhat.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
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
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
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
Message-ID: <20261130152239.154d8f0f@gandalf.local.home>
In-Reply-To: <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
	<20261130124446.72136a89@gandalf.local.home>
	<75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
	<20261130135027.364e6272@gandalf.local.home>
	<85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
	<20261130141551.48e2a4a2@gandalf.local.home>
	<cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
	<08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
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
X-Stat-Signature: 1txzdhu8hkrbfa9c6zzhrumphydgmqtw
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 1DBC819
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+oSAaOd2+c41tuGoJCVyXgje24/2OzivQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=vEc02ursxtqhhcMn3EhKFnXNk6Py0wSNKucpS2WHPCg=; b=nZzH+PgvABRd+dLiBzktoZH5qmL0BeO7yqxUkSb8qVFjn1SXEUb4+PILV2qJ7UPU/6UaVzMPnfqbwkJg/dH3cxv9b3u9++etS6OvATHvJ3CjPUGSUfovefxGVb2SpJSN365Qc4CmwqJhQwDhgZk+42Bw9jYZVaczj8d2QQJs7AI=
X-HE-Tag: 1796070161-420794
X-HE-Meta: U2FsdGVkX18q+B10flcqSRYKEADR7phEWy5yuPV+WMLgdIYsVHsT5Di8jVkNCJIy0eGDbScAK11H34sAODo8jzxbOB2voQXxp5Z/N0u1BtlAzdVp124+89/br9+rvpcwJIT/JrJ6jf5aq7ZYN3uGKz6zyMZAxEeTadfdBPn+1RWWiS19xtOV2tpiR+pHnwMJ8YX6bb9mDrXwhYNQrEZRa5N79kEYEs4ygYCQMyiGdkQCj5t/dWL9wtiMD1ZOCQ6tTW5mSvCdAIX4bmih3teaOyw+AM+lwm+cuuweI830Iyh7vaQWne0jf/+3GFjw6/vvv6Ke7T9fvt3nbaxe4pxab0H/oRKeSfurNB2RMu2AR0nPHg5BPW4b69uLmriadH1s2xSWumo/btU=

On Mon, 30 Nov 2026 11:40:40 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/30/26 11:31, Mathieu Desnoyers wrote:
> > 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
> >    synchronizing instructions) when it does code patching.  
> 
> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
> one means that the TLB needs to be flushed on the way back in to the
> kernel as well.
> 
> There are a whole lot of moving parts on this one. :)

Yes, and we have an awful hack to get around that one. As vkfree will
eventually trigger a TLB for all the virtual addresses it needs to clean
up, and reading the proc file system causes a lot of vmalloc and vkfree's
to be called, monitoring the proc file system from the house keeping CPUs
will eventually trigger a TLB shootdown on all CPUS! The nasty hack is to
delay that until *after* trading hours have finished! :-p

Yes, we really rather have what Valentin is proposing!

-- Steve
