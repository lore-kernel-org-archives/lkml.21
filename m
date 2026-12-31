Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714687;
	b=vNVMw5Wj+PWyCIM0apx3zD5Y70U95Dhu3ieFQNtG7ToPrUi69TRzjAK7vLwum2OHzGby
	 y8HRcZv+xV1q9cAhy8w4w+N6cm6CNkx3NtsyuhEIUumMOxttuHFKbtUFKdpHjq9V4//w6
	 cT/g3YIxVzrlgbZrZUIL2RSjuI9jcUt301hoRS52PSxdN2bKAOag+RQsc7VDid7uiLLHk
	 qzAp2CUyZkZB+WRlF9c3CKJ/ESUVTWJ8hyZwfSnwFgULq8ISZRQsf4hrPcmDlVjIoEF6Z
	 w5V2IWvobjisq7rAmCxCMl/4JUQlEhjFxegrigjCff4dxYEmFOb6RHjYFyPtxuxn6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oH3dZO1v+8JSFPwwDHjzQ76oIQbEYKWjG3UhCQ/V8R8=;
	b=kSw0g4ufzUEisEEpSxyqasTGb2Cxg+OE0XpahfFGYcK/rl23j9Lv4SlimXqJKO2hMdhC
	 BRb4XI8vE+Epc++jUbySR1xPuorKnDEKD3dEXXDgT8IQf2qe32noG+qF75O1qhKHpqcJ/
	 tQ0OEkKRkE4kM6GeHcsQk1rVCSjZdmPZzoOb3X+hE0KIosPI0UyIysR2KBE2cIu1mfrbk
	 zd7NKi/1K5Mzeb6AFUWn/8zY4WZk+flDc5OAiTXA2K0bllsWELO+WQx1Eo7ySXCb0gqKF
	 vfcK9/OEyGrClxqicyroUSFu4C3/GNPNy9hl5SJxm+bmlSnAwOGHC7lnr/uK7OTU8Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=gmail.com;
	spf=pass smtp.mailfrom=runbox.com;
	dkim=pass header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=Ec5qvszs;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BCB606A687
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BCB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=runbox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=runbox.com header.i=@runbox.com header.a=rsa-sha256 header.s=selector1 header.b=Ec5qvszs
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDr9-00EeKm-EV; Thu, 31 Dec 2026 11:58:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=runbox.com;
	 s=selector1; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:
	Subject:Cc:To:From; bh=oH3dZO1v+8JSFPwwDHjzQ76oIQbEYKWjG3UhCQ/V8R8=; b=Ec5qvs
	zs6bSrHjxL01cPFtoT35wbWPIf9/od/kGgAVjy9UTZLsl5XtTxdT17zS+YkUMy8K46hulAkpJlhQw
	DmGRVN/06bmEjfMuSBd3gnUNwgQHlah3JWY2MkMCjq4nrYfXsRWIXIzLNGmHsJpPhuyJ283JMsKqB
	Yq8a4xmyhwdD8zHJ8oXDX9gR44n3RzX/ZwYidnuhkvnZXTmSMZc3bkcXP+hLc21QOlcJNWiURBPxD
	lq44BIBBExL1PMlW2dlN0oMxtPIPR1xkNkB6Dk/lwGBbO4oytpxZzRR/qIltICkyqUCPUo/TP3Rw/
	mpyl8USOQ5tCsGyaGQfqFBYzNpZA==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <david.laight.linux_spam@runbox.com>)
	id 1xjDqx-0000P5-35; Thu, 31 Dec 2026 11:57:51 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (1493616)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xjDql-00AKxS-0p;
	Thu, 31 Dec 2026 11:57:39 +0100
From: David Laight <david.laight.linux@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Cc: David Laight <david.laight.linux@gmail.com>
Subject: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Date: Thu, 31 Dec 2026 10:57:14 +0000
Message-Id: <20261231105725.293069-1-david.laight.linux@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Commit bec261fec6d4 moved the trace_printf and trace_on/off definitions
out of kernel.h into a separate header, but included the new header into
kernel.h.

Very few files actually need these definitions, so explicitly include
trace_printk.h in those files (or local header) and remove from kernel.h.

trace_printk() was moved to kernel.h from ftrace.h by 526211bc58c4.
tracing_on/off() were moved to kernel.h from ring_buffer.h by 2002c258faaa.
(Both on 5th March 2009.)

I'm not sure of the rational for not including trace_printk.h in ftrace.h,
but I chose to leave it that way.
Pretty much the entire kernel ends up depending on ftrace.h

David Laight (11):
  tracing: Fix nested includes in trace_printk.h
  tty: Include correct header for ftrace_dump()
  sunrpc: Explicitly include linux/trace_printk.h
  kgbd: Explicitly include linux/trace_printk.h
  panic: Include trace_printk.k not ftrace.h
  rcu: Explicitly include trace_printk.h
  sys_info: Include trace_printk.h instead of ftrace.h
  samples/ftrace: Explicitly include trace_printk.h
  trace: Include trace_printk.h in trace/trace.h
  trace: Explicitly include trace_print.h in the benchmarks
  tracing: Remove trace_printk.h from kernel.h

 drivers/tty/sysrq.c                         | 2 +-
 include/linux/kernel.h                      | 1 -
 include/linux/sunrpc/debug.h                | 1 +
 include/linux/trace_printk.h                | 2 +-
 kernel/debug/debug_core.c                   | 1 +
 kernel/panic.c                              | 2 +-
 kernel/rcu/rcu.h                            | 1 +
 kernel/trace/ring_buffer_benchmark.c        | 1 +
 kernel/trace/trace.h                        | 1 +
 kernel/trace/trace_benchmark.c              | 1 +
 lib/sys_info.c                              | 4 +++-
 samples/ftrace/ftrace-direct-modify.c       | 1 +
 samples/ftrace/ftrace-direct-multi-modify.c | 1 +
 samples/ftrace/ftrace-direct-multi.c        | 1 +
 samples/ftrace/ftrace-direct-too.c          | 1 +
 samples/ftrace/ftrace-direct.c              | 1 +
 samples/trace_printk/trace-printk.c         | 1 +
 17 files changed, 18 insertions(+), 5 deletions(-)

-- 
2.39.5

