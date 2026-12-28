Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462854;
	b=jglVshQUEYg1sHwppCj7Tgb/gO50Ynqjq72AEJCXoEOK/8QUiQq8B6EhqGJl+MZ+zgn5
	 JizxRhLzFdas9RzDxRnnSTT90Vv8SGNHVZSNlt23apEBgzaRYEbq4dAA36Es+7x1q3maE
	 vSK+ufFQDNv2pA4nFmPvKAkX6tTqDxYaplgVo+PE3MrCiU8ixMrHpQKW8Hq2SP363w3IR
	 hGbBL6VwqbKh9ClY84SS/7FABxHuqkAIKsP+bdSy220b2t8vN9jdP2ALMlQTchfYXxJSV
	 wiZMSr4llYXoBOPWl8dJrFCv1GFvXE/MwpjMTN5BUWrGQP39BfKIRs1brolVkR5EEUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WMlo/1DHYxaVdt2ZCM79IiT7YGFh4CUF+sTGRJ7/a8I=;
	b=2OOJsHs9ETLjVjnFqzLJmLysQB4wkcCb06RaJ5fjodUOlzaiDLCOySIszet9LuBoUpLB
	 ZwHTmb0pIIKkPMs455qd2b/pfxmtJ6Jn1ClPjuQ3jIbhR0dWEjE/cqtQfSaDdOVeKKoeX
	 kdj6r/CbfGf2pGsPulv+15iVK3FRO/C/suBshTpI/05OtoxxzeyO1ToLrKzfNqRU91wIQ
	 lOP/4fUC4W800qBL0fXAUkCRIeadgQapb/eW4vU5MC4A9nfrT+BX01ZQoMKn7uvHtuJx6
	 cjCVoHnkW6/LlW0xpFXcVYFMPgdizHj7/BbreY9xjPtj7OZY1Jt+de+gbidgmPyFFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsMzmJoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DCA606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsMzmJoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AA81F000DB;
	Mon, 28 Dec 2026 13:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462853;
	bh=WMlo/1DHYxaVdt2ZCM79IiT7YGFh4CUF+sTGRJ7/a8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SsMzmJoh7lb+fHmlRWsAAElv7bN63C2/Q/mUV6ncdvwgndg3URmXlaAWM2jPoOsRL
	 hdu+H0h8ApvqssR0etAP5x81zavB+DQlRXfCaYmvxJqJqBZGiLeZgdatXmEEWhfE1F
	 wnO47HTXcjXBfp+oIUOMPcP125wvuCHhIVPQOx6VyJchlvn0kRSTEZKoi4wtfW/J0A
	 MR6mVe+c4XpdrM+6mowtpQoFJb1EZd4wPuEwLWybw9Ht7SCvY4STzxS50SF4SEvm2G
	 RsYOJIY9LLtP7MzuY1g7Rhlqk4GI31Q87c719ekiOFcYzMbQ+phT7R5brf1f44PlgW
	 CIw26NFnT6xNg==
Date: Mon, 28 Dec 2026 13:00:48 +0000
From: Daniel Thompson <danielt@kernel.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jason Wessel <jason.wessel@windriver.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Douglas Anderson <dianders@chromium.org>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	kgdb-bugreport@lists.sourceforge.net,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [RFC PATCH 0/2] riscv: kgdb: Coordinate I-cache synchronization
 on parked CPUs
Message-ID: <azJdgAZ2z_tkXRKE@aspen.lan>
References: <20261215120829.744277-1-evers_chen@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215120829.744277-1-evers_chen@163.com>

On Tue, Dec 15, 2026 at 08:08:27PM +0800, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> Hi all,
>
> Can KGDB use the debugger wait loop to synchronize instruction caches
> when a synchronous IPI cannot reach a CPU parked with interrupts off?
>
> On RISC-V, the CPU writing a software breakpoint may wait for an IPI
> to complete while the target waits for the debugger to release it.
> This is a possible circular wait. I have not established that it
> caused the original hang.
>
> Patch 1 gives KGDB its own flush interface and preserves the default
> behavior. Patch 2 lets parked CPUs execute a local fence.i and
> acknowledge a request. It synchronizes the next KDB CPU before a
> handover and the parked CPUs before release. An incomplete roundup
> restricts debugger operations that could modify instructions.
>
> Two questions for reviewers:
>
>   - Is the restricted GDB command set appropriate when some CPUs
>     have not entered the debugger?
>   - How should KGDB handle a CPU that stops acknowledging requests
>     after parking? The wait is currently unbounded. Simply timing
>     out and resuming could expose stale instructions.

kgdb/kdb are "stop the world" debuggers so I wonder if this problem can
be solved purely in the RISC-V code. We could avoid the IPI entirely if
in_dbg_master() providing there is an unconditional fence.i on the
debug resume path (which is also arch code). This approach is safe since
kgdb/kdb shouldn't be modifying it's own code.

Breakpoints are cleared and resumed on each debug enter/exit already so
it should be fine to make the fence.i unconditional (since it will be
needed).


Daniel.
