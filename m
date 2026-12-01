Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150498;
	b=mNkvh0OxrKc/wZSRleL2EcAsqImqCCaz4cc4FZ6OLRsj85oMuqaR/m4J1TpMSfrbjcBW
	 Wc3A5nUTrnemtwsrdlh+YmnmWf7rarvY1E5TI6qoV6YLEG8oIDvJ3XWoVQTDcFhUT6xiG
	 H+2cdPvR2uMVHFvHA4151Zj611v8QNmxshx8b4ybqT8LSGXQUfpWUb8dOIfLy9ic2bej2
	 S+fbF+InXrUcMeuAg32ymo6fUA1a7ePSocFz5iAZDTL2YeNdWNx/l1mxPutqbBIjJDJD/
	 9vI29B2nVOt7nI+B2PYKcrMpeo/XnaB1ZXnXmJ8xRZES5VAgxH3phJIxhZOug2UCWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150498;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
	b=felNDrwKWXrSdlwRk8pN6jONqg8NFi6s+HN8dispT5vmkN2+qxuuvAcv74xrjs3RTnrD
	 l+r5dtjryn7L3/4fqPKeCCcPf11bWvtWKMLJ9UezH/aU5gHi9HMRlvMK0X6NjyBM7iBJh
	 Bv8M5STsQlFDQRAwUwJ4i4Un2S+R1Prjm8+XXotcAW9ao9zvNtK/DJGaQMCUTyjtIm1G7
	 LipfXtQIVlzDJg3nmSuyfpABYCKHxX+NF5Wef4iWR2ru5FAfIf39Ykw/waoa4lvVD2m8v
	 YGBMZUGwjm7oHHeJ2EkupuiZ/DT5yEnXYNEcAJNsGkm5j+t3XX6YJGizoWOCuf4e4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d5OVoIjf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tbLVJbgP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72728606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72728606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d5OVoIjf;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tbLVJbgP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796150496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
	b=d5OVoIjfFDeRzwEDnnIsCX5tccEMVnCMjYL9HZCCi8oOBes52PjyNH7Mt/u+c/y0mPkStz
	Bebiste6fX83f7Kvj5BhW+/V4iEvDBAd511CKnYa1Myy2FroFWC44Px+AzHPDHz+H7GWeD
	72Ia1JXvxi7bgxCqY4s7KCWdm0+9eeE=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-223-35HzVKBQPZ6vB1gLkzyQkw-1; Tue, 1 Dec 2026 18:41:34 +0000
X-MC-Unique: 35HzVKBQPZ6vB1gLkzyQkw-1
X-Mimecast-MFC-AGG-ID: 35HzVKBQPZ6vB1gLkzyQkw_1796150493
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4903fc8537aso8031269f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796150493; x=1796755293; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
        b=tbLVJbgPTnZWS9bEQisBR/vwlCsMuLpih3IAZPjGpuWjHTK4E47teqljDujNRq9QxN
         3qQIwtr70TbEE0WF/hgp8LvfF0LvMilJgMElWjVYC4Nm/kqFQYavyYHDlJ5ODLKF7B1H
         PW7E3n3qgE8c/I29afTpTpgopOHEPtbNyUe8++IIMGrkE9zmsxN74/Rx2Ebd4al/W012
         lrTglK8h9YMWDGnUxFQqxi/Keni0g6ITDLzvHHUuZKT+ZEQXnT6jdJAYqS0j2pR4k6vc
         M9nWtORqpSGzi07by/+WFSYJVcjRRAhiwOgnqASdxC9Wtd9IQogwZDzIJA7DFdPE7cS8
         et8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150493; x=1796755293;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p6Qgteh3JDstmBYI7dkYh2rsy2T9DeDAueGiade/240=;
        b=F6qguMbDVpgIPf0mE6JyWzTzKvBQBK56/qJ0H9lE46lYQaRB6JnsOYmz9VnL7APmam
         o4/RD+qAJnGy7Namt7itM7toHR7ODdO8Tvypq/plOiKVU5BU7Pbdz8nbRK1bIwmh8iFY
         UfP2JU349javeQbyqe3gTkkgnC6DM6o/VMhcp4uIPmKkhG6iZw9cIeDqPDiM6fshREpn
         yXjM+IyEVbFK7kmCez3GnWEx0T2eF3rI6pjh9/PRU1YBqKocfoOL7TRjWlWXs0Lhe+Rp
         eu0hv68vcfSJvSi6h6+nPR0F/NjOkO5kW51PE2x8wj1Hjouwc1hWZoEPlT1PBXfyUdEX
         rPmQ==
X-Forwarded-Encrypted: i=1; AL+hErG/f3baa0Ti03nys9y4p91Y9rgBOWBOM7mvjl3re7fVD33bM61SzHF4yySAI/G0JoHHpPrHM9WW/nasylE=@vger.kernel.org
X-Gm-Message-State: APuU4Z++p2h8cuexGZTXmxLCwQ1pAx75uWqb/nQoy35/gmA9l8z4ozm2
	+A/dqI9j71m36uZtvdgB7HnIGMXENynZaaFZz6/EuMTZCVEd5U0rzONuCn0TwfhvrElw6T6dHQo
	gYcziK48o2TmGqaZCXAzopywOtPYztMNUppk85SuucEllkNV8oUWLyHVSE4xMhU+odQ==
X-Gm-Gg: AZFdTZe7C8iGc+yG2nGkuEuuN/qN3UgMHpKladGbdGUB8HIbJUk0Rnayv3byMi34gNS
	s8L42na4L14/garMj4F58i6DdxKqT8l8HSLAsTXgXUZpoSFH0s7e5rtVkDxvPv+Gb8BOwtCUPq9
	wONcXp/wvCQgeWLrynb9sPnNJqFR02Wt0gfeexcQchfrwbMkC3Zdgxu6JNEtuWqNLv5JlD95PPI
	aQaQBTZukSgpEpNHIuRGcbGstBBXwmt1pyUeQKwSFESAUXnJ4lxBD/+BQjr6RK7EGpFPZR/Y7tn
	6u/SIROEbbS4gW00MZWhXQxirSBX4whBDr78l1wcDlfIQFT50EnwUmXIMmTlFx88oTex62PLRCF
	gG/KWJ8qY43lApmpN06HSyzbbpaaJilqzmjAVsockaiyE0OabtlVorzCgmj5091xzlHqDdcP5yL
	TapsndWcT2zEo86Eyn9XWUJe7pPzurdufYLg==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr787677245e9.22.1796150492767;
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr787676705e9.22.1796150492387;
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1196474545e9.11.2026.12.01.10.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:41:32 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen
 <dave.hansen@intel.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave
 Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini
 <pbonzini@redhat.com>, Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker
 <frederic@kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>, Jason
 Baron <jbaron@akamai.com>, Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, "David S. Miller" <davem@davemloft.net>, Neeraj
 Upadhyay <neeraj.upadhyay@kernel.org>, Joel Fernandes
 <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, Boqun Feng
 <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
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
Date: Tue, 01 Dec 2026 19:41:29 +0100
Message-ID: <xhsmhbj74onc6.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 01/12/26 13:55, Peter Zijlstra wrote:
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
>

Well AFAICT it's quite often the task stacks... At least anything somewhat
fork-heavy on the HK CPUs will get there.

> On 'legacy' IDT systems we do that trampoline stack thing due to PTI;
> however:
>
>> All of that ugly ASM code is to pretty much reproduce context_tracking but
>> at CR3-switch level. If we can somehow validate/confirm that we can live
>> with stale vmalloc entries down to where ct_kernel_enter_state() happens,
>> then I could have this all be tied back to context_tracking() which was so
>> much cleaner. Unfortunately from what I understood from Dave regarding what
>> the CPU is allowed to cache behind our backs, it's really not that
>> straightforward, nor maybe even possible.
>
> all of that ugly CR3 ASM code is totally unused on FRED and as such none
> of this will work with FRED on.
>

Bah, I had dismissed that when looking at the NMI paths but now that I take
a proper look at it yeah, FRED gives this the finger.

> Realistically we will likely live if you do it from the normal context
> tracking code (you done that, it worked), but yes, tricky.

I don't really know how to go about this; yes technically this survived for
a few days of soak test, but the moment it explodes it's going to be nearly
undebuggable.

And that's all going to be hardware dependent, so even if I find a customer
willing to soak test this for a while, that's no guarantee it'll also work
on other setups.
