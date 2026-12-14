Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257231;
	b=sJ/ilGDMY9nJqe80AjoA+0V4f3t/X0r4hzo2mvJ3TzI4osFIze8h/B4718HwkcCf3XTG
	 4rfcpnMeRDR//I8YcXwNAH1qs9piL7wr7pF2iyH3z2SeZAA9jAOnrdzjiBPO9/tJzPZ3p
	 uHM2e+vAcLB2EIFmxDLoZw4qRm0TI6uPljOxuOJqmBvtNFfK2/9iggB7FOyS6Irgtxqne
	 E6xSsfQ4LLf6SHQZ5ulKrQpfXsHajtCImbPO1CczRflYiX6GGtIDFep8/dEQY/bC3CeSe
	 KwKuQwtMPuk55Q4/p1xlxAiugZnJotvxIlc3aLCw3yePAWSum0bR2mQma7ttDRHT6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257231;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s0d0ZXuTYPbrhI9a94DsrLE0LDRa2Zhawjcp5yXgTi4=;
	b=eHAq/pcXy+Jq/vvjSdGOALTFl6/KK8H0VRoQwsJ29TanAmWi1UAeyLAgcHA53BKXdxf/
	 OvrgvtPZa36NRPpwi7gRQXYO1stHEIwOtjBQzBD3N21+COQW0GMOjZOfGt5as258oT8x6
	 pIIQe0FTae+0e8VH5e+E2B60MVuyEXvZ0+qhx14089N5uYhmYYbSyq4/sRHXp3+JY9OMS
	 hsRFrL6a4x/Sh3yGLwCj7xeuf/5pswCyhMaRwkHDIGIn7m0U2us4C44uuQKHockJdL5xm
	 gvcu1MRjus5ufeEottHCSO6ULpcVDiAALbckWXN3Sa0NFuheeOGbfdCQtXPRuCddc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=tyMrMhlg;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB0B606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB0B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=tyMrMhlg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:references:cc:
   from:in-reply-to:content-transfer-encoding;
  bh=s0d0ZXuTYPbrhI9a94DsrLE0LDRa2Zhawjcp5yXgTi4=;
  b=tyMrMhlgTSSjSTIxyaszOmv/UAnP+ZV6kGaxndU3kXHCqqjjsppKoSCQ
   KsHwmh3SXIfc7Mn5SKSdg6dM1goe6LLd7cYDt/++EuRqUS4mjrsrdKGm+
   l3nLMuyeQSe72n7Hlu8og1HGhJ/jlcM9+2CS3N0KDAWBfOitw9a1jBInW
   w=;
X-CSE-ConnectionGUID: oc0YSam+SciqeE8F6oZbBA==
X-CSE-MsgGUID: HsrQ6+4vREGboY/02/10aw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; 
   d="scan'208";a="310405374"
Received: from dt-aponte.paris.inria.fr (HELO [128.93.67.66]) ([128.93.67.66])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:07:02 +0100
Message-ID: <8a2a5d9d-c929-46cd-bc0e-5896cb7954f0@inria.fr>
Date: Mon, 14 Dec 2026 15:07:01 +0100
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
Subject: Re: [RFC PATCH 1/2] sched/cputime: Account the whole tick to the task
 it hits
To: Stian Halseth <stian@itx.no>, linux-kernel@vger.kernel.org
References: <a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
 <d373aedf05fecd2148a1d0905509b0b51bdf402c.camel@itx.no>
Content-Language: en-US
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Anna-Maria Behnsen <anna-maria@linutronix.de>,
 Frederic Weisbecker <frederic@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <d373aedf05fecd2148a1d0905509b0b51bdf402c.camel@itx.no>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Stian,


> The test pins a task that runs short bursts with random sleeps in
> between. It compares the process CPUCLOCK_PROF clock with
> CLOCK_PROCESS_CPUTIME_ID. On the T4, 30 seconds per run, two runs:
> 
>    burst     7.3.8    patched
>    0.5 ms     0.94       1.00
>    2 ms       0.90       1.00
>    5 ms       0.66       1.01
>    9 ms       0.53       1.01
>    15 ms      0.67       1.00
>    25 ms      0.80       0.99
> 
> ITIMER_PROF gives the same ratios. In the guest, for 0.5 to 5 ms
> bursts, so does BSD accounting, and the ratio goes from 0.60-0.81 to
> 0.96-1.02.


> 
> The idle time is not counted twice again. The sum of all fields in
> /proc/stat stays within 0.1% of wall time on the T4 in every run, also
> in the two tests I used for 96a494c9cfd8. No warnings.
> 

Thank you for the testing (even on the sparc machine)!

> Some comments on the code below.

I am going through your comments now, and I'm also interested in seeing your 
alternative implementation.

Once revised, I will probably send the next version separately from 2/2.


Thanks again,
Keisuke


