Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208109;
	b=vT3mFk8mrDyIVl7v8UD0ffwlJcraCNKdlzhyjCKQ/fEuLZtj0D3faMr9gLiwTLSAHuDs
	 fcZtIwrtIOcNNHIXgOTmfiT/EI5axAst/prAw3HuJz9pOdvWCVAZAGPP8QAKz1RkfUFxF
	 Qgb+guav5RC8o3/0xvwWnQ0NWjEabwyE1bsYXaQEfJb8vV4+YFpu66APnWV+nGEr+6n+P
	 XdmVbSU2klQN1JGnjiUnky3bHXLXUm9yzBnrqf7PTk0WzqcAEj83/QJNUlWpBYiZz53aN
	 t3y4vmnIKOOWK0z2+jtGmFsjNu2A5dtKNHVHoUuc3mAHBrxlgWJoCBMZQQ7UTdy2PWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208109;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
	b=gCJ13nCHxNlNSWoOj+VgKfTtKHLIfZLI0FRsR0o90A3sbjE9rtOsPCMTrhVgwQQVsI/i
	 6CD9OMcbWWsar+S37FNgJUujyjl8DeG2EGsJ3BT9EAgWv8KYgFFQbCIlmnn1H5gye4X5y
	 F+8SjUFB8w9iJEoTnOVfjuwvL55voRpo+r4BUJYrDlPSCE6lg3ZQTorRynUv2SpEui0mH
	 VITR0PjDRcZfrUnOAEmH9PEJm5Y1kea2wJCJLkHLE+VwpsNMnvHGuYgx3/zcYHKYzlNDt
	 0OI045SKJiXqd5lUsxl/EuX3RaNsd2Mi8ZakGhWPRoRTIk2qZNys48UE94XtbsHg+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Neoh0XGl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rL3A3muq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35096606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35096606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Neoh0XGl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rL3A3muq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796208108;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
	b=Neoh0XGlPO8n251UEJ+/5AOOcFN4Rc6sJSrMXdao6HFLKizpTFGwfM5mukgd7Jyj0slITs
	oj39F+AVAfAqUEMB34Q2Q7PyO1wRrSzHiP4OlbV+X9je0Tk7CaijpnvMgkisIccdjQJPPI
	kW1WdcQgzMzTax587M7Wprsg6xriih4=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-508-hDZYWgUaN0OwVNIhiWSjkQ-1; Wed, 2 Dec 2026 10:41:46 +0000
X-MC-Unique: hDZYWgUaN0OwVNIhiWSjkQ-1
X-Mimecast-MFC-AGG-ID: hDZYWgUaN0OwVNIhiWSjkQ_1796208105
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso95096285e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796208105; x=1796812905; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
        b=rL3A3muq0gi3NlQ28fqpw93IwiHmB2C76QxL6W9DUJfNbfV2EdyLR7WVAG+7nmM2LT
         4Ax8MA4DUqIupUz83saozEiDzEVev2BXi0I2re99MqK2Jmnt4UYIi+AEfyKf1roCdB5m
         uMr+KAFIN6GOwtadOgWMSFzFB4wsZy09p6LIjnhuBfyZnoOP4E4/DFrA0V10wa2INLWw
         NehCpl42Ph0exrzRVr76BJiLsJgqaKz7pjKFYqLSs/1VP55yi6GxMx8zkCWYgtKCZTb8
         Q04QJfrExGyHM78tR3iPN6XoEUpV+h4pI2Yq7GEVp2fKeEGqiHv0hwHsYb5ClujG0qgH
         H9YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208105; x=1796812905;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqyD/Zk8dHjLR8zJjVYbaNrnvAUYOp6LdLaS14E8gb0=;
        b=EC7RhxO33QH6JpvTjIOPEOMfAsr533AIzD97q2LbBCvaBJkXnYRd1A7k+cKTgSk/1o
         KUkGUz04ZR0WByJHmpdGtoJk7Fqbq0GVcQxjavqhmQl6hukrOIfQ1Mw/R0yAsL+c7cqQ
         tDdLFhu4PjOMviVq5sHKcwCtdM1EOsl0rDVvqkV0sofuy1KsOPrgq4VzQM6K690UPH5h
         lR2s1AeLFn37I9wnWVKREqeTZ9NVCEfPQkLgVefGgqWMZxdzRW4UBoKF9e116qIPlqFt
         gJNoTM44EgG1zOHTSzeIms3f9X+Em53fuGrOjQ5VmtKvQWGYgK0BfGzwW1zZjZDeG4Nc
         iBqQ==
X-Forwarded-Encrypted: i=1; AL+hErGGrX/81AhEygppUMdQ8Ck5UFhPSY3I43KZMMWgznXRjwBp/X5ax5hqq4lEsYqm3gZVJICNBeR0ht7pRbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G8rzbw3l63GGgDKXfv2J9hz/BlHqIINGyuqBY48TYffQl0wYu
	SMPjxXWHNhNGzsBbdrrAWGNquYVgL7lQvqjdGBfZeVsgChNy6pHAb7S0DOCsHIQMZ/9i6q4njKL
	QGy9bHsm59RdBn9FP0NhGuUauVuOpV8tDvRDHLYKeTsRgtr9xQ8zDlRi0XGk7xq0sjg==
X-Gm-Gg: AZFdTZeVj8H5NUQx9JH10Fu3LfniDS3Zb7rWMK8L8MiGh0ybU45GppBoaLeFVvWU1EP
	E2qBBO0TFE9gIX/lIGE0HCYLRWhlq3WkY1WaQJNogZ68C5KaAXNoNpnxBP+O+Ur6h7h/3RKMdrU
	47by3M6Nu49VJ+A16NTn0UhrmSiHQg+QKw7T6ThTQNxq08O2vezxDe3829YRAhZ0zRclJ8Ipocb
	Y98ppZRODZbDpkEGJHpcYjIVzyEffEE/DWwRf+cs8QsYaKoRK3A2PHHdfzZL7oZep2vmYy2ddhf
	dkTOOBwKuCJkF9bEPL6VH4XSZxfnLXiem/fRomM6fAdzhTAFitiLuzc88tQTniSCATHXEkFZTFD
	PnfD1wW+0QLWUsAd0i5gC8RmFSW6cV4YMnOyYWq7RJVbz+p3SMo3/LnZR1a5RRXdYZf6uI3f+yL
	RtUsR4fqZonnOXZE8Akm7OmNGPK8eR8cBulA==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr800008095e9.14.1796208105096;
        Wed, 02 Dec 2026 02:41:45 -0800 (PST)
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr800007395e9.14.1796208104708;
        Wed, 02 Dec 2026 02:41:44 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm1030993215e9.15.2026.12.02.02.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:41:44 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen
 <dave.hansen@intel.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>, Thomas Gleixner <tglx@linutronix.de>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf <jpoimboe@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann <arnd@arndb.de>,
 Frederic Weisbecker <frederic@kernel.org>, "Paul E. McKenney"
 <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard Biesheuvel
 <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, "David S.
 Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada
 <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <ac3844d1-dd44-446d-ac02-1eb087bd26fc@app.fastmail.com>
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
 <7b67ffed-23da-474b-ab62-f9b87fb61a15@app.fastmail.com>
 <ac3844d1-dd44-446d-ac02-1eb087bd26fc@app.fastmail.com>
Date: Wed, 02 Dec 2026 11:41:41 +0100
Message-ID: <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 01/12/26 13:41, Andy Lutomirski wrote:
> On Tue, Dec 1, 2026, at 1:28 PM, Andy Lutomirski wrote:
>> On Tue, Dec 1, 2026, at 4:55 AM, Peter Zijlstra wrote:
>>> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>>>
>>>> The real problem is those (kernel) TLB flushes. I found no way to
>>>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>>>> entry, so the only sane approach was to have the catch-up sequence (TLB
>>>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>>>> switch.
>>>
>>> Right, so the task stacks are vmalloc. So since you didn't qualify what
>>> vmalloc accesses are problematic, it is pretty much the very first thing
>>> you touch.
>>
>> I spent like thirty seconds contemplating exactly how nasty it would be
>> to try to implement all this cleanly without touching the vmapped stack.
>>
>> And then I decided this was a nonissue.  Consider how we actually reach
>> the enter-the-kernel code: we start in the kernel *on the task stack*,
>> then we run the exit-the-kernel code, then we maybe go to userspace and
>> come back, then we run the enter-the-kernel code.
>>
>> There had better not be anything in the kernel that changes the task
>> stack mapping and relies on an IPI that runs in the interim!  If there
>> was, it would surely crash us just as crashily if we were just
>> executing normal kernel code, expecially with IRQs off :)
>
> Let me say this more clearly: no one unmaps the task stack while the task is still running.
>

Right, the task has to reach do_exit() in kernelspace proper before that
happens; I think I had established quite early on that this one of the
few safe cases.

The annoying thing is that I can't quiesce kernel TLB range flushes /just/
for the task stacks, there's too much indirection and from what I've seen
these flushes are mainly driven by __purge_vmap_area_lazy() which is
completely out of line.

Ideally I would like to have some static/build time analysis (like objtool
for the text_poke() stuff) that can catch vmap'd accesses in .entry text to
  1) validate this stuff
  2) prevent future breakage
but again I fear there's too much indirection.

I had given up trying to set up some poisoning scheme to at least get some
debug info under QEMU, maybe I can try again by shoving that to an AI.
