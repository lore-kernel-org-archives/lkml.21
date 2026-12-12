Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070199;
	b=oz4SqYnJnj+PuwM6zNstRHKGO7vLrq37QFq+bowUgry4Rs0Lbjc8OSFPCbyVgqYGBHQr
	 QVLQMBTFUW2fcHFLGZyrvGTAzBEfAh5y+mrHrLNXPAHe1pUDtxLtT3CBBcdeicXr9PisE
	 /oTiqgMXcceysI96+zka6Ms73hDYhPejqIoY2A5i1CSUrCjnjk2QJcfBNiseBFZT0vQym
	 gg2JSjTnNBvRAZIP5duKdOhoedT+uG/RQuPpkBY9sxqQYzR1PnkG9gIrOiWz2WLXzpjsD
	 3PQY7pTlUH6k3rPZIsxb4SjbYaJAwTmdRahztjlvUTG2ca/J1ztWKvqwxksmnke+KNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070199;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=8eOqcKR4r0TWny7XARN/hsQXzhtWH1bqJmgSsDyZ4qc=;
	b=sfpDIRBbjx8SHZGRQrXup+Kq6MHo6md10zrtVaSHH4aJoQ9xEDHJKbEnBBr5JH/at2k2
	 EGSd5fX6WQa+BfX/uQssDKpFoO9hyyaGd+arFmB35yj99w3LkC4Aa5dnDf4osMrdNDhqu
	 wn2W01t7KHOlwmwCu40NOD3N5NfzZReJQ46W2BJCXCvFbpInGpiw/DExhZaFOJpRY31cJ
	 cHYh13lSnLiQtXyicmixHMD3dmt7NeS0EuOF1W9LAW8HGxXifHJFqwtBTOkeW3s/TrCZp
	 8rYBtggr+J23Zdfd9T+ku3mu8QFAs6j/3g6R3sbIdixFg/DdFxsDQEK+MvuAFfdqprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jvAHQCy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DF8606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvAHQCy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0471D1F00936;
	Sat, 12 Dec 2026 10:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797070199;
	bh=8eOqcKR4r0TWny7XARN/hsQXzhtWH1bqJmgSsDyZ4qc=;
	h=Date:From:To:Cc:Subject;
	b=jvAHQCy/ekXonILycD2hKaGyTG1XhZFiCzhHh8ndIlhpr51iOnVnANM86Sfz8Qy26
	 jTPmlfqizvPM+vImfWfqTSZExIuK6TAhQ72I2OGIJD66e8IMm15jbUL8ND7GmCfOiG
	 f3+7AsyDOP7rWGCBjStTT8dNuDp7A2zq4iJsD/O8vDlkeODVygR7hLq6iL/Ie81B3l
	 l2Sl0o20+Oe8noBM61XhPNgqQMuvoI3IeAD/WQRgDvpDiMEZc0nOq+957tAT2IWbxz
	 A4ZnrnSyJQKC+Kf55YH1DKyFSE8IxIz2nuDn4JafGFeu1fjjZG8HxLBO/Lne9HGKg6
	 kxrwUZJmKhIyQ==
Date: Sat, 12 Dec 2026 11:09:54 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>
Subject: [GIT PULL] perf events fixes
Message-ID: <ax0dcuiEzbwgUTUL@gmail.com>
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

Linus,

Please pull the latest perf/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-12

for you to fetch changes up to 4ce5a917c2c09bdf0891365634514a9461629045:

Perf events fixes:

 - Add missing read memory barrier in prepare_uprobe()
   (Masami Hiramatsu)

 - Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
   (Masami Hiramatsu)

 - Avoid 32-bit truncation of pgoff_start in perf_mmap_aux() (Jingyi Sun)

 - Preserve parent lost counts in inherited group reads (Qing Wang)

 - Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS (Weiming Shi)

 - Fix use-after-free read of ctx->task in event_function_call()
   (Kwonyong Lee)

 - Fix refcount_t underflow / UAF in detach_task_ctx_data()
   (Peter Zijlstra)

 Thanks,

	Ingo

------------------>
Jingyi Sun (1):
      perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()

Kwonyong Lee (Null2Root) (1):
      perf: Fix use-after-free read of ctx->task in event_function_call()

Masami Hiramatsu (Google) (2):
      uprobes: Add missing read memory barrier in prepare_uprobe()
      uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set

Peter Zijlstra (1):
      perf: Fix refcount_t underflow / UAF in detach_task_ctx_data()

Qing Wang (1):
      perf/core: Preserve parent lost counts in inherited group reads

Weiming Shi (1):
      perf: Robustify perf_ctx_{dis,en}able() vs EVENT_FLAGS


 include/linux/perf_event.h |  2 +
 kernel/events/core.c       | 91 +++++++++++++++++++++++++++++++---------------
 kernel/events/uprobes.c    | 34 ++++++++++++-----
 3 files changed, 88 insertions(+), 39 deletions(-)
