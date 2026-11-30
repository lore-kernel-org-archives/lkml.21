Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061344;
	b=pFktPFg+kbIQuwMCglg237RjXKcdYtAAUhcDr3k+hBM/PWatPOYwlfie0RTRgrfkSzHD
	 Syxp28t3aaj/h6c6vZ+fVUOHojHiDBId5SfuIlBUmdGyUBZ8+XsV/cFEABvdtC1cmun46
	 LOVWqEzDgOXPdtgeRfcwHPo7nS+17sUgOEwXM//EDY5SL8ZMLspYAbNThUwv6tj2ut+/x
	 GAXug1MIiYMXsCvmmnK/8Lonnxhr1vmMmANW3o/aQV+UdNWWc3JHzmPu2iIz+8Lgf1SvQ
	 hxv3LpR3FFNjPSKbhfSM3pm2S4YHWhE1lHNCKLsxACIfLA/52Dlyv/LDlUdumpUuLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061344;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=l9w3IkGRE6QWDtVt2TOlld4XtELXHHkW2cSK3udSUXM=;
	b=QAZr3upyuW90sMzk0UjpawHrh7BJVwezaTCwmXkU7sQ7nXHQP1CPb+MVFKJSX2wOOlgH
	 lBxSb+ITs+fUalMdVsx7FCPajtC1ojwJ9L8LY39uAGwIdqpOPsF1vK55/wRm6JkgZQ0F7
	 jkXw7a1oxVFC1AB5j+Q8k1+WBYhEgSNta1nOPULAt/kGr6IBf9zrO3MyaM7u4YQIl8zdU
	 HW+CimmuhfXiWFNA26ZUn4xPmS3ttBE8CIjiAUwTa2WHf5lRHr28afXCc21iu9oBitX9R
	 O5KWRMkHRl9FRQQBWrgnusJE1WfjSi6UqQQc1XOkBUqpHbB+cATnyY/GmWEHb+p1p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0EqLt4w;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589AB606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589AB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n0EqLt4w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796061343; x=1827597343;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=l9w3IkGRE6QWDtVt2TOlld4XtELXHHkW2cSK3udSUXM=;
  b=n0EqLt4wgkxVGrzIOAJ1oYLvWerIDiPFdtDVdSv1eOtioUA4JBem4x/z
   K905fl1CCKsiVJcVaJj4M2RyhmuUDOTIfxdtQhFypz1+L7Y74TWw7ukym
   R1eAtwW6fx4FsSV2JCfICKbFs0vdvI0mI0LFS2NgB5kfqF0xBZHYSiXWF
   hJIIp0dMj4hdC4hY9nJPF1WELeznVR7GHMcls9Tphpwwt53cHxgwa+Es0
   m/BsayqaG0XvxG3YzVmJrDMrw7FUPa4jm2Qe1O1LSekeTF9YCyBf6Ygth
   9svQVSlx2VjJkNovyh3sh52/rCdyaSQwA8u//XTZq4MEGKs2Nt451+/Vs
   Q==;
X-CSE-ConnectionGUID: h+zWS6v7TEqtVNDQUe43Wg==
X-CSE-MsgGUID: YKIPVjuJSMmcrZjPJB5Efw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4905359"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4905359"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:55:42 -0800
X-CSE-ConnectionGUID: vWDROGbfS3iFP1TAdDsscQ==
X-CSE-MsgGUID: WAkMmn2WR7SkZS1uochLOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13415455"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:55:38 -0800
Message-ID: <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
Date: Mon, 30 Nov 2026 09:55:32 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Mel Gorman <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261130124446.72136a89@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 09:44, Steven Rostedt wrote:
> On Mon, 30 Nov 2026 09:31:55 -0800  Dave Hansen <dave.hansen@intel.com> wrote:
>> On 11/27/26 12:12, Valentin Schneider wrote:
>>> So yeah, thoughts welcome here!  
>> My first thought is that it's not worth it. Want to skip text patching
>> IPIs? Get a Meltdown-free CPU.
> Hmm, how does that help?

I honestly don't mean to be dismissive about it. There are natural
limits to how far we're willing to push the kernel to achieve a given
goal. Think of the 4G/4G kernel patches [1] for example.

There were two ways to get 64GB of RAM on x86 in those days: Run the
4G/4G patches or get an x86_64 CPU. The upstream kernel path was "get an
x86_64 CPU".

So, how do we avoid text_poke() IPIs? There are two paths I see:

A. Get a Meltdown-free CPU.
   Pro: Simpler kernel maintenance forever
   Con: Lots of otherwise-fine CPUs can't avoid the IPIs
B. Merge something like this series
   Pro: Old CPUs are free of text_poke() IPIs
   Con: A harder to maintain kernel forever

So, how does it help to just throw out all the old CPUs? It makes
maintaining this chunk of the kernel easier forever.

1. https://lwn.net/Articles/39283/
