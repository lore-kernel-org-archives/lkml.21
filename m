Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592806;
	b=IgUnrpMFb7tY/3F6qgb80LdnoQ7gwCYqSy+lev++YWpeZBdvXuMUkHfMuCFdUMPzVX66
	 uHcvbSBzLqp6Zc8M6vYxxjdlEUwlx+1vTQDBddxw1pp19DL+LxZy+f+xXtyzzgt5hb6GP
	 soxWLyetDHNOt5NqnMj08p+XwB5QG6arxhN8MIqLsCMM7IsUNROIcfHgC3mLgxeUthxbL
	 QyhpFlPdY9TWC+21i3vf2MXJvpIoN24WXeJXJs24mG7jkHv7nRva7pFstXru1F+Mq04PR
	 fMXCQzdezOea9EVb9ZBRcqBrQUlcAWCV4YkkCp7fr40C47Z17iwDM8fvo6/BiUi8FDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592806;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6yA7SCMgXEVXWni++AfjlBIk/mF1Veog3ceUPlB96dI=;
	b=MOYbBr5Zk7XbRFT66/a0zyBw5U0A/D4MDwOBaOiBI4HmNEKXPvhAmE6m63eIc4gFBf7Q
	 1flPL4aJv6R4RM33X3hxlyWIGnhvbiVRJxyBRO0cTXEBc9iIgYXoDdY00+YuACm94Z5JW
	 rtIUXByJf5tKAPXKJG/8fmefxXpEwuxL+XhBWfrWbT6LTzLxBSeHj21TGGXnF002SwjQc
	 W/sgJf+Ono2R1gCwgSxnYDJ/t0uq5+X5WuDbeMY38N2lq0kZg/5hstFN5FlshT+zhpN+F
	 OZfHQ/9VhNRch9qjdMHqkrL3l3+ccciawLXcTxbHnlneyNUoib0Fj2znsEZFBIgDODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DeXsYQg4;
	arc=none smtp.remote-ip=95.215.58.226
Received: from out-226.mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5151B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5151B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DeXsYQg4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6yA7SCMgXEVXWni++AfjlBIk/mF1Veog3ceUPlB96dI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798592803; v=1; x=1799197603;
 b=DeXsYQg4+Lx5KZ4z3VmB9O9RGA+W1rs0b7XyekSa3gTFb0XSLnrfS1TBchbCVPRuajUkriE4
 92L2afVoFGXJpyOxM5AZ/EAX9uluOz2ONIVoQQH47pQJE839Z6nonzBr1Dadr2q7YNOQOPV6g4x
 GcCclPPn0fl/OSo09mrtcpBU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d13de5edcc3818ed;
	Wed, 30 Dec 2026 01:06:43 +0000
X-Mizu-Trace-ID: d13de5edcc3818ed
X-Migadu-Flow: FLOW_OUT
Date: Wed, 30 Dec 2026 01:06:44 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: eyupcanakman@gmail.com
CC: alx+linux-man@kernel.org, brauner@kernel.org, ebiederm@xmission.com,
 linux-kernel@vger.kernel.org, linux-man@vger.kernel.org, oleg@redhat.com,
 raphael.bauer@atsec.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_signal=3A_make_sigtimedwait?=
 =?US-ASCII?Q?=28=29_sleep_again_after_a_spurious_wakeup?=
In-Reply-To: <20261229184043.15571-1-eyupcanakman@gmail.com>
Message-ID: <E57F0197-9062-4298-A045-8BCD87C7C587@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 29 December 2026 18:40:43 GMT, "Eyüp Can Akman" <eyupcanakman@gmail.com>
wrote:
>On 12/29, Oleg Nesterov wrote:
>> Well, this is even simpler. A thread T sleeps in sigtimedwait(), a
>signal
>> comes and wakes it up. Another thread calls get_signal() for any reason
>> and dequeues that signal. T returns EINTR.
>
>I can reproduce that one too. It gave about 12000 wrong EINTRs in 20
>seconds, and none with the patch.
>
>> How come? That comment didn't change this behaviour.
>
>The general behaviour is older, so the tag is wrong. The reporter's case,
>one signal and two waiters, does come from that commit.
>__set_task_blocked() now runs before the dequeue and wakes the second
>waiter for the same signal.
>
>> signal_pending() can be true due to TIF_NOTIFY_SIGNAL. in this case
>> do_sigtimedwait() will spin "forever" in a busy wait loop.
>
>The loop ends when signal_pending() is true, so it doesn't spin. With an
>io_uring timeout during the wait, sigtimedwait() returns EINTR at once,
>with and without the patch. That case would need ERESTART_RESTARTBLOCK,
>as you say.
>
>> IMO this isn't worth the trouble.
>
>Then I'll drop the retry. Dequeueing before the mask is restored is
>enough for the reporter's case. It failed in 20 of 20 rounds before and
>in none after. With more signals pending, wrong EINTRs remain.
>
>Would you take that smaller change, or should I leave it?

Sorry for chiming in at around the end of the review, but I don't think
this should be persued much further, it's not really worth the bother I
don't think, but sometimes I'm silly so feel free to correct me if
something I said here is wrong

>
>

--- Thanks!
