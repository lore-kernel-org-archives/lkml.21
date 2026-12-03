Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318477;
	b=iMoWaayKtlDOs7EyX8CLQDyVHr0iAVSi+LtjMWDyIJQaeKtNKh+ScVvuUnoD423pzLYR
	 ak/gryihhvoRQ2ivH8hQvzuKbva1Jvq+FkWRRn9qSw45rNloHbIiGu/BhB9DBIpgKwriq
	 r7C3dQ7//b1fUBrEx0vTIU0uwbFZa0AK3cfJWxcin2fPif6+hPwuwDMF25h8pSNwnTT46
	 W2WS1ueEGURMahPdIjQJ9W4XaIWc4ms61i7ZMAPYLn5sO/Bz6n2xedmlzsteHjQuKmgEc
	 D90AvrfTjnd6+E4ZPWhQ6z+8WxdriUouPqWjmIOKcDqfES9dBfIJHnrHozbg/l3Y0mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318477;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
	b=i/ZH3kvPQN9GKKA+xa0yQqOl71TeNZKXVrXQSaxqo/vMAzQeZUCta4Rxqrp3CJJziqb2
	 QK9owKy4hcvyl3+LcMY3hjLVXXIQlQ3HbIovgFvSGdC4nHz8IpASXhKKzPvaGUza2UfoY
	 AN/6xIHKrErHzRfQ5jpdCn/2+OYhq5eYHlRKC5wNVEViyB8GvvEAH9eCFhellnsIF90o4
	 ZPmugYGGu6Eop7jatI3lsupMXOtp8poIrZf9RJgF5m1XDTnMoBqjaA8vZ2Bna1Y9A70XX
	 J3e1bj0mapVZCqtEdkmJEWmObbQO7KH1HzTH3UxKtnOrnuP6F3tSzI8O8nnv6J7ejPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HZoKoUy4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="bg2/qbFm";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427AD606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427AD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HZoKoUy4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bg2/qbFm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796318476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
	b=HZoKoUy4WCph3rqLHyCrfemnWN4JlF36DNWwfY3bZoiU1Bns1QW5PNmKJDIuWlbLtp9S99
	hY6lG0YFurQW1tIydEwvX6a8i5scp4QeGdNYILbgpePMJgy6cY0zx7v1J07NAYzz06oUbq
	ndxnI5TxaeDe5jmFwN/6dw6RvMcfgc4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-486-Ev8LzyDdOWqFWkq6COQymQ-1; Thu, 3 Dec 2026 17:21:13 +0000
X-MC-Unique: Ev8LzyDdOWqFWkq6COQymQ-1
X-Mimecast-MFC-AGG-ID: Ev8LzyDdOWqFWkq6COQymQ_1796318472
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso65485e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796318472; x=1796923272; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
        b=bg2/qbFmjT0mLSkL6a4DWEfe862JjVAa4frJ4kzkns5plde+qSvAoHykb9eeOPLNHf
         XPQEgauQ66HuBsiKkVB2OQaRr6/DSvhEtup97C+RePQGC2kwFS10wT64S+ihBiDNtjg8
         0yKzzsuMdbaFbZzzHvEbpKWs85zv4t20adp7oEcqPPT5D5e/rhS1+JKbXtWlbPh7+N8w
         1HmI0IjtLJjj+5gDXtm64gxO+lsD4abaMJVkmrSiegfpN2QTXQFuAZHwtGIdI/E5g80e
         6fOyeqlXBHdPzJi3pCOKnehGnevbE08ugsvjeI435K15cx6suxcdUmLiyKPtjgZwTQul
         mauw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318472; x=1796923272;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVoU+AOnRdv7PCPWYb0CTP1ES1wAFCG9HXbIIm8TQmk=;
        b=SHMrAE/MBed+oUGrRqPcM8SLkHwl2N23zr7Wxgl/PYn3EC+Cyq4DAQbLfsMLs1aYdT
         bY14uIUK308CVIUa/Ta3DNJtrexequ0imHABeffU/zDLFHyvGOJgIi00Xy+x6zTLfjnm
         nMqU2fMhrKpDhXeBiCZMppiCoaM+m06S/ES3Ytkn4nXDGHamC3DKatlWpDH+RlSVVAGU
         RQQUg1T8o8wji/YqXfb+0rdBB71Cr1taJ57Q7nA9knE4ktPqfbMuov4P/CskwGQtNDrA
         M5UyyIDgDtIsu+FHahfZiDLp+3BanuANmGWD09LBu3ECJa1+9JWsfCQddZBu32apSPPf
         GZUg==
X-Forwarded-Encrypted: i=1; AL+hErERl1gMsvC5xTICrsm7yJzUulyYuiUWmt6vnmyq+RFiKggi8STEtRNE6EMvAPHpRjaSfFxxF3Z8I8AQJG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//Fii4kbw1IJhNeSfp+4/W3SPf878nfLwOQTlylrqiZMY9//jG
	p96JcaO1Et4e5XBw6AxZsX8qvRltSVf0VgN8F3dEe5+kREuqBzfzycuT5uDcWXBEXl37+I4Crkd
	s6OJBGqIoVerHkYrlClEoLQBWf8x1ypnEAiansgrNxMkl2SK/jMwSGUcYNypsEQTYOQ==
X-Gm-Gg: AZFdTZeoUuNIqaC0EpnCipB2Fqvx12DQp1IiBETDw7vtTIc5OL2XsGWCQVhlDewHpPL
	QIl3/j+iXcZMqIiF2Fhh2A/zFGWlJeaPh449++e10cJbdr6XhFo7/hpf0Xl8QLGajMgCxYy5EfP
	KTIhFPwfx5zvR2fGDfUYa8C24YojoZtg9H9P9IpN0W4UctuKZasXstHA2kM4qrogqbYExlL4m8q
	YCHdu+fcf0WAn05GhaUo5k1uCGr0tShI0ihG1BjzAaUSIMeFmOaJ5NVYCbsKDPia8Amxi28SCpF
	cD3877WciOs/RM376//hvCvpWd5BuhAOYijTu9JsXBCtm6f2zNttNuGcOV8oOmGeVWDXk84LP2u
	ThGLGqjKdiLMeFJAzzyhvtesvyvBzsZVaZwnsablhMvOhk+TZVkP+aN0e+FZm25N1YB9NjwR858
	ZmpiFFwwbC+z826aeS5YwINPiAim2pD3C2QA==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr831435625e9.9.1796318472429;
        Thu, 03 Dec 2026 09:21:12 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr831435355e9.9.1796318472042;
        Thu, 03 Dec 2026 09:21:12 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906e4ce6sm794522955e9.4.2026.12.03.09.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:21:11 -0800 (PST)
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
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg
 Nesterov <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark
 Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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
 <xhsmh8q28nevu.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Date: Thu, 03 Dec 2026 18:21:09 +0100
Message-ID: <xhsmh33senuuy.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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

On 02/12/26 11:41, Valentin Schneider wrote:
> I had given up trying to set up some poisoning scheme to at least get some
> debug info under QEMU, maybe I can try again by shoving that to an AI.

Well colour me impressed, my good friend Claude wrote me a QEMU plugin and
a custom init to stress all of the entry paths & figure out what memory is
being accessed.

Supposedly, all vmalloc accesses there are:
- the task stack
- the idle stack
- the hardirq stack

with percpu_alloc=page this adds percpu accesses (e.g. PER_CPU_VAR(cpu_tss_rw + TSS_sp2))

I now need to sift through the claudeslop, but that sounds promising.
