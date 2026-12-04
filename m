Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357600;
	b=Y6MrTXDQuCb/Ff2kKRDDpXp+gq+zgN3VBIYHHoOVOw49K+PBzJ6OV1l7wze9fnCQDZqQ
	 RSBjoMIr5sFzqii+TIpV+nTTf9Sgz/mqrR/CZG+xg9GHz0g1V/cMVcN8RiL+rz3Wf8SIk
	 S8D6ELMSrrRBpx34hcdFNMMlP9RAudjVd6G7HOghjuZWuYUAmrBpU5Nav3Pd89Enp/INv
	 95Q5z9OfxxSvZvgyKvFwOA9n4SSM2CHEGraF4rWWNBQrIC2uqMYjhxYkt+1tlZAkESDNb
	 Kch0aAusSbSaL+SAy4K95U77eG4ikmhzwN/bQuRGwOm5j2LKRCJDTCVH1nagIckJ/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
	b=RM71RHV5u9PrKffw3vzVWNHFFmff1JXe+lTvU3BR+vyELGo5b1QW16zdnvT11+PFDswK
	 qEUvkz+cpxgeXglZJIhyNGIyCBzoGr4wa7QLdZMSdwF7Yale/KZ3T4wsnWbjKil/SJ8kI
	 d8n49pI66cGoliHP/lF4C9B/BEtOqkqdkaIZPwH/b3m3pTXhKkeyPSO6gr7+pfZW+FCpb
	 QvnzhOyV2FYGYr8hP/L/c+nMDz7A/Mu9UDVWdN/WKyJve1FI1+KI61yVEBS9413yyN+5e
	 3SLr64L0aP34QDqOqjUfSsipy16UGNOMo7LLZoRvcJjakJwKNxpJnC88pia144BQQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4839606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4839606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f05b465cd1so3934785ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357599; x=1796962399; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=NLlrBV6bMjMuuwfqYwX2+aa7wpE1C8Kl9Qe6joNosDnIVdDsAAGzxKblMhOq0alFVg
         98AvHxu3vKrxJhBSmbmZS7h2cWrw65krvmY69OmbKsYUJYW1N47wwTjfEy/D5oa56bLv
         pb6100LI8N6ZZG66g3txUtmcBKh5Z848Ca5+YxIi3WGzFg+LS03A/5r8NlEtby6QSjoC
         02yTg0qgKL3F2Btdr1bLps3NkvEdwiqLJsI+Qo7XdthbaqRP17MCOuTeYNgoz+upWJ6k
         QokM3LNe0S18sIwXwYG3iWcsIgkjHxFAqNY38mRcw3YEy9USl5PoWL1SFhChn5pKAWQc
         UEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357599; x=1796962399;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=A+IinFrzX7h/yeFrnBcjB4YSX0e+713WZwIMnIA+fbUjC64DLj1d12/lbdKiOyzk6z
         3itM8MJZvew40VEN2f68e1AIrQPeIE3q0LsNkJc8TKx2rSQlslY8LZmENoqvna+DMhX4
         RcEGciA/+/Osme2LaXP2Q0VuLGCjqa4+5Qwzx1iKmRdD2A4s5f7x/drK9NZ+B6MSQbg5
         sGmNB8lVgZr59dMs+cJLyAzZcOXGAhG85pGAD4lbmJSKeRskZWKmbPKDTyA0pfOQSTWp
         Vt3ThGAukOXj7yKxJxYQMNHFcijZtWaGq3wHIol3/0oy0Zh73S1KdtB/F522/ILwnO9n
         kCFg==
X-Forwarded-Encrypted: i=1; AL+hErFU79RS564mhFYCNRo67DBlQzz5t0ehgvEIuWETbVwbGzfQ0NN9XqU1j4eVVl6ddxW59Cn2Ast1pnYqOxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MUsWlnS83GPH/vD4Guqm9YHhm1jgm4AW5B6RG80O7YNVB62i3
	FqYzRLrDcyn8mWRCJ3nlX928jMH33WeNldBkma/7ZifL/Snu50WUZtmw
X-Gm-Gg: AZFdTZfjA1nfBOqe2+kMDbj2EQXKKIXPBiGEM5WSENcKRJVFM+3FKe1ZyEotkGr4bq1
	Y7x+Tua7L+sJqRp4dWn0bA2sxdeZl03ZORkWfLkAk1TJR6FvgCw/414J9d7bz3CYTV3E8WSet97
	eObQbJw122ffFqyiw3+8ZiBZYEFGZgfpVQNsJu37Ay7snN6LCHNO6/NFvhIvtLS4UVyxEWyH1I9
	0oWV+sliafVa3Sl18tASn3a3yHqLdHQSLnw9SaD/5X2qXDaUZgoYDW+3uCgTUsfYbuAF9aqoQEa
	WcvLQl0HjB1zIWjEkEhdkgrmdlv+wRO3xxEjXdv1ut3S7DQbWxGZCbYlyYAlQ/HqsF8tINM2kM/
	ggKfCFgWvrByGeQzs0x4t+TM+yTwXenAqNzCySK5Thrcvd/u+CpezMHqkkh6fJzjJk0eXEUwB79
	1N8QsBOmYJp1VKiRTyDqH5vV+w8iqeVSlbrUueo8lPfhEAk3NU8/S3oXzHOq8ZqkiEtBNj7oIDV
	pQ0tP2TRVdlL5OzxYHosmRjZPJmpC7u/e/XNHuCq/a8h5yi6qEGAye93F59r/1BBE9CtoGoGiUz
	P6Zo3GDyhAM/S4414Gbs40+Eu+X77VCMVo9xtvzv81obBsleWCZXaYTqTXb708UACjTUsid00V9
	hNYH0wWKDIyZoRd+hS2GQ/aaUSsEg+1jNojo=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr6466795ad.31.1796357598724;
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm642969b3a.19.2026.12.03.20.13.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:13:17 +0000
Message-Id: <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
Subject: Re: [PATCH v2 15/16] selftests/membarrier: Check the memory
 barriers of each thread
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter Zijlstra"
 <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Aniket Gattani"
 <aniketgattani@google.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 <bpf@vger.kernel.org>, "Naveen N Rao" <naveen@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com> <20261127185822.158216-16-mathieu.desnoyers@efficios.com> <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com> <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:44 AM Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:
> Is this split acceptable to you? Or do you see a way to observe the
> scheduler barrier without kprobes on instructions?

Split is fine. I don't insist, but try get rid of kprobes...
sched_switch sets OWES_BARRIER in two cases. On x86-64:

  prev->mm    barrier after the store to rq->curr    hook
  ----------  -------------------------------------  ----------------
  another mm  write_cr3() in switch_mm_irqs_off()    tp_btf/tlb_flush
  NULL        mmdrop_lazy_tlb_sched() in             none
              finish_task_switch()

Another mm: loaded_mm != next.

NULL: I don't see a hook, but it's one branch.

Then read_kernel(), scan_function(), probe_sites(), sites[], the
cookies and the "probe hits were lost" warning can go away.
What is lost is the sync_core() check of patch 16 after a kernel thread.

tlb_flush is defined on x86 only. Hence the "?" in SEC(). Turn autoload
on for x86.

/* switch_mm_irqs_off() wrote CR3. */
SEC("?tp_btf/tlb_flush")
int BPF_PROG(tlb_flush, int reason)
{
	struct cpu_state *state;
	__u32 zero = 0;

	if (reason != TLB_FLUSH_ON_TASK_SWITCH)
		return 0;
	state = bpf_map_lookup_elem(&cpu_state, &zero);
	if (state)
		state->owed = 0;
	return 0;
}
