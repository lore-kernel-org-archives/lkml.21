Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.70.13.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142638;
	b=c5fbZFeTmON6ijWxMl9tfnozrmk0bhoLwcSWqS3qvJSPOs4dCAi33TsG3NSU5xxv3+fh
	 n7RZ9Ss44mXhqrbNrNbLyffacENnAOfYtzvuy7WlgCXxuPdtjGI5wvsMkPgS+m4oFjO4X
	 qorAniEoMm2LkPzOI+i68EQMT0G4tiPyRfsDbDiPTkdupNokFhoWUxP12yiUHCpi13BPp
	 yhVmEerDh5mSHahXDhGbONNehZOcJE5YNmAtymjUcT7NG0Jg2sDt2FP2Ukojzq6qj5sEi
	 D1qW9Wa5lToJQSMYkMkbQnyr8hYR++i6J2Dxf4tOvtJvfiTJGaLSqvfGx/897t1MloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142638;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-XM-SPF:X-XM-AID:X-Spam-Checker-Version:X-Spam-Level:X-Spam-Status:
	 X-Spam-Report:X-Spam-DCC:X-Spam-Combo:X-Spam-Relay-Country:
	 X-Spam-Timing:Subject:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=QBWb6Ou32lE3ndR188oeSo9gLYzCE4N2B2moT7gANIc=;
	b=siEIdPJZO2Ecpyqs96gD0eTUVOuWDJKPiTMLP5D6PONIJTw+aboK+jFDYHtpyCeRY519
	 GdNtFmKOZiK/hy6BUqP29FuzMwwyBNeK/dSZMHFrDJiLquH5S+7ScpuaEHFkPKAXs0X7n
	 fVLGeu+txGDPorhzvINmsuJ86uzVfbLVp0Iu/JB5yS1mCplPv1sEJaeCFEGq/XryihtJk
	 1qadxsBeMXvoxq0U6t4u7LNLaTnMkbmBzoj0gTNKgOW36bbNvKSHPRaPQ/w/5hgZUOo+C
	 wra+4bxxJ3P4JJaNu57+VP8nZueC9iy1BTMgScP3KGuBMGUlrIYflEO5UcEiFRWbavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xmission.com;
	spf=pass smtp.mailfrom=xmission.com;
	dkim=pass header.d=xmission.com header.i=@xmission.com header.a=rsa-sha256 header.s=xmission header.b=HmDdZJay;
	arc=none smtp.remote-ip=166.70.13.232
Received: from out02.mta.xmission.com (out02.mta.xmission.com [166.70.13.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B6606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2B6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xmission.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xmission.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xmission.com header.i=@xmission.com header.a=rsa-sha256 header.s=xmission header.b=HmDdZJay
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=simple/simple; d=xmission.com;
	 s=xmission; h=Subject:Content-Type:MIME-Version:Message-ID:Date:References:
	In-Reply-To:Cc:To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=vVtan5DiVkfXGk7i5QWTgUps63q3AB45u/CMXdak3kM=; b=HmDdZJay6VlNLWepA1jnkFDUkV
	2YpQ8p8rRrgDakn/cP2sz28Nm9oLIIE8NzOraggKwD6SXvM8lkcbegTwmGz9JRi8EPM0aUSSau11V
	Dtajcon0nelCy6Z1in8K0FV7SYabT4ZlIEFsFfSP2i2uOaU5YE9HybtHklb1Ur4bsycQ=;
Received: from in01.mta.xmission.com ([166.70.13.51]:50232)
	by out02.mta.xmission.com with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <ebiederm@xmission.com>)
	id 1xYQkN-0025Sk-8i; Tue, 01 Dec 2026 09:30:27 -0700
Received: from ip72-198-196-98.om.om.cox.net ([72.198.196.98]:56954 helo=email.froward.int.ebiederm.org.xmission.com)
	by in01.mta.xmission.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.93)
	(envelope-from <ebiederm@xmission.com>)
	id 1xYQkM-006fy6-5R; Tue, 01 Dec 2026 09:30:26 -0700
From: "Eric W. Biederman" <ebiederm@xmission.com>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,  Avi Weiss
 <thnkslprpt@gmail.com>,  Christian Brauner <brauner@kernel.org>,
  linux-kernel@vger.kernel.org
In-Reply-To: <aww3-2LIfZqiIWMK@redhat.com> (Oleg Nesterov's message of "Sun,
	29 Nov 2026 15:34:35 +0100")
References: <aww3-2LIfZqiIWMK@redhat.com>
Date: Tue, 01 Dec 2026 10:30:20 -0600
Message-ID: <87o6b5hskj.fsf@email.froward.int.ebiederm.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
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
X-XM-SPF: eid=1xYQkM-006fy6-5R;;;mid=<87o6b5hskj.fsf@email.froward.int.ebiederm.org>;;;hst=in01.mta.xmission.com;;;ip=72.198.196.98;;;frm=ebiederm@xmission.com;;;spfnum=0;;;sPf=pass
X-XM-AID: U2FsdGVkX1/0GELMn3Rh3FlFAuGV9EFcxc3RqCsSriA=
X-Spam-Level: *
X-Spam-Report: 
	* -1.0 ALL_TRUSTED Passed through trusted hosts only via SMTP
	*  0.1 BAYES_50 BODY: Bayes spam probability is 40 to 60%
	*      [score: 0.5000]
	*  0.7 XMSubLong Long Subject
	*  1.5 XMNoVowels Alpha-numberic number with no vowels
	*  0.0 T_TM2_M_HEADER_IN_MSG BODY: No description available.
	* -0.0 DCC_CHECK_NEGATIVE Not listed in DCC
	*      [sa06 1397; Body=1 Fuz1=1 Fuz2=1]
	*  0.0 T_TooManySym_03 6+ unique symbols in subject
	*  0.0 T_TooManySym_01 4+ unique symbols in subject
	*  0.0 T_TooManySym_02 5+ unique symbols in subject
	*  0.0 T_TooManySym_04 7+ unique symbols in subject
X-Spam-DCC: XMission; sa06 1397; Body=1 Fuz1=1 Fuz2=1 
X-Spam-Combo: *;Oleg Nesterov <oleg@redhat.com>
X-Spam-Relay-Country: 
X-Spam-Timing: total 522 ms - load_scoreonly_sql: 0.04 (0.0%),
	signal_user_changed: 21 (4.1%), b_tie_ro: 20 (3.8%), parse: 0.89
	(0.2%), extract_message_metadata: 22 (4.2%), get_uri_detail_list: 1.22
	(0.2%), tests_pri_-2000: 30 (5.7%), tests_pri_-1000: 2.3 (0.4%),
	tests_pri_-950: 1.21 (0.2%), tests_pri_-900: 0.80 (0.2%),
	tests_pri_-90: 211 (40.4%), check_bayes: 210 (40.2%), b_tokenize: 6
	(1.1%), b_tok_get_all: 5 (1.0%), b_comp_prob: 2.8 (0.5%),
	b_tok_touch_all: 187 (35.8%), b_finish: 1.15 (0.2%), tests_pri_0: 219
	(42.0%), check_dkim_signature: 0.47 (0.1%), check_dkim_adsp: 3.3
	(0.6%), poll_dns_idle: 1.35 (0.3%), tests_pri_10: 1.70 (0.3%),
	tests_pri_500: 8 (1.6%), rewrite_mail: 0.00 (0.0%)
Subject: Re: [PATCH 1/2] signal: fix/simplify .si_signo checks in
 dequeue_synchronous_signal()
X-SA-Exim-Connect-IP: 166.70.13.51
X-SA-Exim-Rcpt-To: linux-kernel@vger.kernel.org, brauner@kernel.org, thnkslprpt@gmail.com, akpm@linux-foundation.org, oleg@redhat.com
X-SA-Exim-Mail-From: ebiederm@xmission.com
X-SA-Exim-Scanned: No (on out02.mta.xmission.com); SAEximRunCond expanded to false

Oleg Nesterov <oleg@redhat.com> writes:

> - Use SI_FROMKERNEL() instead of the open-coded check.
>
> - Pre-calculate the unblocked synchronous signal "mask" to avoid
>   checking .si_signo twice.
>
> - Use siginmask() instead of sigmask() to avoid shift UB if
>   .si_signo >= SIGRTMIN (on 32-bit, or on MIPS where _NSIG is 128).
>
>   This can only happen if a task sends a SI_FROMKERNEL RT signal to
>   itself and we could probably disallow this, but siginmask() makes
>   the code cleaner anyway.

Acked-by: "Eric W. Biederman" <ebiederm@xmission.com>

>
> Signed-off-by: Oleg Nesterov <oleg@redhat.com>
> ---
>  kernel/signal.c | 18 +++++++-----------
>  1 file changed, 7 insertions(+), 11 deletions(-)
>
> diff --git a/kernel/signal.c b/kernel/signal.c
> index dd770e68faee..482db380a498 100644
> --- a/kernel/signal.c
> +++ b/kernel/signal.c
> @@ -676,21 +676,17 @@ static int dequeue_synchronous_signal(kernel_siginfo_t *info)
>  	struct task_struct *tsk = current;
>  	struct sigpending *pending = &tsk->pending;
>  	struct sigqueue *q, *sync = NULL;
> +	unsigned long mask;
>  
> -	/*
> -	 * Might a synchronous signal be in the queue?
> -	 */
> -	if (!((pending->signal.sig[0] & ~tsk->blocked.sig[0]) & SYNCHRONOUS_MASK))
> +	/* Might a synchronous signal be in the queue? */
> +	mask = (pending->signal.sig[0] & ~tsk->blocked.sig[0]) & SYNCHRONOUS_MASK;
> +	if (!mask)
>  		return 0;
>  
> -	/*
> -	 * Return the first unblocked synchronous signal in the queue.
> -	 */
> +	/* Return the first synchronous signal in the queue. */
>  	list_for_each_entry(q, &pending->list, list) {
> -		/* Synchronous signals have a positive si_code */
> -		if ((q->info.si_code > SI_USER) &&
> -		    (sigmask(q->info.si_signo) & SYNCHRONOUS_MASK) &&
> -		    !sigismember(&tsk->blocked, q->info.si_signo)) {
> +		if (SI_FROMKERNEL(&q->info) &&
> +		    siginmask(q->info.si_signo, mask)) {
>  			sync = q;
>  			goto next;
>  		}
