Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614688;
	b=mCs6y2UUw13PxkXuM5OvPSmZg6hVq2DBWY0okzLcLjzr8uZN4XfIJqf7a9IzAZHz05M1
	 BPDwW8o+W+8HxDA87fXy1tw9SEf9gtSeUfn5e50f85ruCIR75iBIN0P4yB9zHxcCevfoJ
	 10WMjZd1nIRsumE+ROEsSBXluIN8aHtxLvTL9cnt0b/spyuHm8cR7hCvIOmZ9IiE4f5b9
	 ECWOZF10yyN8+JwLvQfOViWENY4UambXoKccMBjJSgBKeKLuiyGPDByni6fd4inaS6IIs
	 XJ4lAJvqU3NknGbDDXUHYOXsAqlw8Bu49wLzCpjhH9HbAR6EsFEvZPWmb4mwFDYSCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614688;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AemkWxbK7GgsQOD8ssFNwH5HRLbe5W6jQv7r/RZVgpo=;
	b=4iQF7RLV9peBxjGa1uJyGqP6chLjIZOXRvyQ4a4lMw4W5IE2EyM5n3zekISiHCcnGoSg
	 dUDizRthULIiPkjdJbewGsMdCsq0WaoBOccT3buz9YMnpSxazN1zFP94gY2D65RVN1eHc
	 BdAWb3MI0qga69p2Atw9aak3MJUConTJ4ROYcYlQKNupU1X3pGwx8Daz4FErFVOJboHae
	 GZERMYTHjzG3jMYNgC72pqvNkPxGBAZRFR58YP5zIVTHjkrtcjpR2SYSvzlbsN0pyOt6T
	 T2HH4Ba6D9O8Q25AYMjESXGN/wNYY5/8b4thjqid+pRMTO7+Omvyud4+inlk7R+ORAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1jNBntr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC821606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC821606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1jNBntr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=AemkWxbK7GgsQOD8ssFNwH5HRLbe5W6jQv7r/RZVgpo=;
	b=H1jNBntrIx0tMsrfrsKlcnkazegxNwB0lG7o13jE474DozKEBrnjIzDypJGeBV
	WCMMG1P/A7NMlArE1egbMuavR9ny8WVKNwZSjgaKkKYY8YO+8WMuKc9K196QLyxb
	3X0nhnU/JDJfwoY9BdpqV6eT79Qqk1V1ufiSey4xNMISI=
Message-ID: <9afcfa71-1cf0-4655-b211-aadb90a66524@163.com>
Date: Wed, 30 Dec 2026 15:10:15 +0800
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
Subject: Re: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization
 on parked CPUs
To: Daniel Thompson <danielt@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Jason Wessel
 <jason.wessel@windriver.com>, Alexandre Ghiti <alex@ghiti.fr>,
 Douglas Anderson <dianders@chromium.org>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, kgdb-bugreport@lists.sourceforge.net,
 Xionggui Chen <chenxionggui@lanxincomputing.com>
References: <20261215120829.744277-1-evers_chen@163.com>
 <azJdgAZ2z_tkXRKE@aspen.lan>
Content-Language: en-US
From: Xionggui Chen <evers_chen@163.com>
In-Reply-To: <azJdgAZ2z_tkXRKE@aspen.lan>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wDXvwVXrjRr_NoqTg--.59626S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar15uF1kCFykJryUGFyxGrg_yoW5JF4xpa
	98Kayj9F4DtFW7Cwn7Ar48X34SyrWrXr47Xr4rt34Fy3s8tr9agF18ta4Y9F9rWrs3Gw4I
	gr4j93s5X34jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRy7KsUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7Bips2s0rlhUjwAA3c

Hi Daniel,

Thanks for the suggestion.

I agree that keeping the fix within the RISC-V architecture code would 
be preferable.

Deferring remote instruction-cache synchronization until each hart 
resumes from the debugger should significantly simplify the 
implementation and avoid introducing additional synchronization and 
state management into the KGDB core.

I'll investigate this approach and focus on fixing the reproducible 
deadlock in the normal stop-the-world debugging path. Incomplete roundup 
handling could be considered separately, provided the proposed fix does 
not introduce new regressions in that path.

I'll test the architecture-only approach on both QEMU and RISC-V hardware.

Thanks,
Xionggui


On 12/28/26 21:00, Daniel Thompson wrote:
> On Tue, Dec 15, 2026 at 08:08:27PM +0800, Xionggui Chen wrote:
>> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>>
>> Hi all,
>>
>> Can KGDB use the debugger wait loop to synchronize instruction caches
>> when a synchronous IPI cannot reach a CPU parked with interrupts off?
>>
>> On RISC-V, the CPU writing a software breakpoint may wait for an IPI
>> to complete while the target waits for the debugger to release it.
>> This is a possible circular wait. I have not established that it
>> caused the original hang.
>>
>> Patch 1 gives KGDB its own flush interface and preserves the default
>> behavior. Patch 2 lets parked CPUs execute a local fence.i and
>> acknowledge a request. It synchronizes the next KDB CPU before a
>> handover and the parked CPUs before release. An incomplete roundup
>> restricts debugger operations that could modify instructions.
>>
>> Two questions for reviewers:
>>
>>    - Is the restricted GDB command set appropriate when some CPUs
>>      have not entered the debugger?
>>    - How should KGDB handle a CPU that stops acknowledging requests
>>      after parking? The wait is currently unbounded. Simply timing
>>      out and resuming could expose stale instructions.
> kgdb/kdb are "stop the world" debuggers so I wonder if this problem can
> be solved purely in the RISC-V code. We could avoid the IPI entirely if
> in_dbg_master() providing there is an unconditional fence.i on the
> debug resume path (which is also arch code). This approach is safe since
> kgdb/kdb shouldn't be modifying it's own code.
>
> Breakpoints are cleared and resumed on each debug enter/exit already so
> it should be fine to make the fence.i unconditional (since it will be
> needed).
>
>
> Daniel.

