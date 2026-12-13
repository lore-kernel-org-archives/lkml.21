Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179750;
	b=MVeT4QA5jirzS78E9fq6a1AS+GWAEXTwVwtm5wDutuShmuBrnGk9dHOOq712X4EMqeRN
	 MNiqajvipKN3pVrCyFD560OXjZhw/l2mrqkaALEEsExnFlhf4UY4HkVBiQxcVWdNP8IXC
	 fKK5PBWP9pGNu2ERwIsK8OVjcM/8aOwVKQJg8n+mR6cFc5ifNRzJAM/tuXKTm5uaQIc4V
	 7NL0DlfRSLTUvnT1DW9C+YLHVqZY2ppl5JiU6mkE51axWKwHElt9OWvYMnEXgop7uxxZC
	 rr3HFuA8UvJ4X8CBOiqgk6r7xlkcp2jVUYq2NLEZWpa1mman1qJN9bcSBSrAwevR3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179750;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BNWrWpYZvO1vXlOkl70io9s8gFqRqE2NDJ/Q15wAQaY=;
	b=mnkdzt5pJPW3qGefFQhq1zi8jnLXKcCoWrX7IiMg3D3sO0AI5QBkVV1c09jiqs3xTiON
	 Ijjt+Ll+GBtV8sgOUXKiw9EwaHwb+30L4YMGBEU9ZG8BkZJvG8VsRq2KQ3ubptEcWGiMJ
	 BHm7IxYMRbFDzzYMDXZWYcWbWwXhYbL8cvuFX7A+d2hD6HgYEEEBrfydTYPvgqLBTnnL/
	 UCA48w5uGpPy704TkkZuI1uNYSmnFmbI8EzRBT+RNhqPFY6i3re6eWM/Z8irBA3JXFp9X
	 0aHuJvD5I/Xw3Km84/Ku+zvST7LOHmaka3yXBERrPzO1g7uGMNfRFXnoGYLJOA4+aWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HMfQosTU;
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72E6606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HMfQosTU
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BNWrWpYZvO1vXlOkl70io9s8gFqRqE2NDJ/Q15wAQaY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797179747; v=1; x=1797784547;
 b=HMfQosTUDiBkz9axZacUmc3mtaxfAOw7ByIQs3HLMdQRwNKttny2+Qk/wB/qtA8/qE5ghqHT
 kxagaIvNWW0XGndJnqvBywKD9oA0rbfd8Fgr08sH5OpdckkCcI+GGiQGMdfKlYyApZw7DHx1gcD
 87ke7HHP+f1ZJfqhdwjhFF7w=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ddb615ca4cf5092c;
	Sun, 13 Dec 2026 16:35:32 +0000
X-Mizu-Trace-ID: ddb615ca4cf5092c
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: yangtiezhu@loongson.cn
Cc: chenhuacai@kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Sun, 13 Dec 2026 08:35:16 -0800
Message-ID: <20261213163516.542000-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210070814.7447-1-yangtiezhu@loongson.cn>
References: <20261210070814.7447-1-yangtiezhu@loongson.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Tiezhu,

On 2026/12/10 15:08, Tiezhu Yang wrote:
> (1) For ptrace breakpoints and watchpoints, ptrace_hbptriggered()
> calls force_sig_ptrace_errno_trap() to send SIGTRAP with si_code
> TRAP_HWBKPT.

What happens if the debugger single-steps first and then sets a
hardware breakpoint in slot 0?

If slot 0 is initially empty, PTRACE_SINGLESTEP causes set_single_step()
to create thread->hbp_break[0] with ptrace_triggered() as its overflow
handler. When the debugger sets a breakpoint in that slot via
PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK), ptrace_hbp_get_initialised_bp()
reuses the event. modify_user_hw_breakpoint() leaves the handler
unchanged.

PTRACE_CONT then clears TIF_SINGLESTEP. When the breakpoint is hit,
ptrace_triggered() only disables the breakpoint. With this patch,
do_watch() no longer sends SIGTRAP in that path either, so it looks
like the debugger could miss the stop.

Could you check whether the debugger gets a SIGTRAP in this case?
I haven't tested it on real hardware yet.

Thanks,
George
