Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744573;
	b=ykOq4Uy3cJ0+iLzqkndpOPbksjs2IvP+uC6cki7WOGco1X49kn+HDDfUi6ze4hg6ktxZ
	 SRM7mn/Qj9z5ac7gT8MYlFsuRHcTmZYVeLEaHa12oxQ0GZEvVIUbtKk/6cfcG9hj8uxeo
	 XDjpSLWpluCzv/ovv9IsY1utHrk6Cvq2fujkfmtWJzgtxe6R4VQp4bqfKcCalS5QYAn0I
	 IXFYu2cY/LJMdSofRNNKe4Zgd60HFg2E2gCEXceJHcVJkbPH44bBnjYvkwL0MSwVsgimA
	 3lKRWjZuHVABmZSxha1AfbdHdP0OAR/XE5Qtm1ta1pOhsXX2tS+VMXt3cl/ztnVMxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744573;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wCh75psL06M87uNWMatfmqxTs0MbSvU5U5RIPVDAGvQ=;
	b=YtYXMHj9gI7rGHhmrBaZe5L8iwy14VKYpuQfLzig1cTLQxJk321mlMOI7Ji0LHRuVBmj
	 kwc+Qf0e/3F7PgIoAG9PpAqFrG/wkWN/PJBVfzxz6GqSNMAICrs6RFjTjZ5mn5FeAogL0
	 JIHvjtPVYr/dtKbprb0FgTaja32+A+uNZNfbl2FsIqdWjYkNo0zy3Iz8+6lq2t/WERg4B
	 ayjm/Wv8ZovKeyhYcmMWg+UPMqth2j4u5ZPvrTP06kawZb/WXK3vlmY5C+1atR45+vfQk
	 ZXKRuHz5XG9rKztiyi6Xe+JlenG/J/56nkYyV0rwO/hC0qMTPpMOG0ac2uWH7sP6XMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lAKSSwxS;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B09606A31A;
	Sun, 20 Dec 2026 05:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lAKSSwxS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=wCh75psL06M87uNWMatfmqxTs0MbSvU5U5RIPVDAGvQ=;
	b=lAKSSwxSZbwT0S0kocoGBnxmZM6w/qHC9hCxgbG7FPuSrDMRZfzRq3+U8DjFqz
	bi8/W7ufSemekAaFVetiIw4U9yeR/LNCfiG53rBcAyI6qCj3Rg1S+28rT/SOcqXJ
	WUA1GyaqXAJKtFhgEcMYdUvxnV6xVvLVCesfzu+Kg5amA=
From: Yi Lu <cod2643377464@163.com>
To: netdev-bot+sashiko@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, Yi Lu <amatri@whu.edu.cn>,
 Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>,
 Ruichao Liang <ruichao.liang@ntu.edu.sg>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, linux-afs@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rxrpc: Wake socket waiters when requeuing a contended
 call in recvmsg()
Date: Sun, 20 Dec 2026 13:28:32 +0800
Message-ID: <179774451203.34828.2622836064636120186@163.com>
In-Reply-To: <179774243432.3147.11291163392399822426@kernel.org>
References: <20261216043618.1511-1-cod2643377464@163.com>
 <179774243432.3147.11291163392399822426@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:PSgvCgCn6hl+ZydrYf51MA--.29468S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7XrWrCr4DXw1DAry5Wr4xCrg_yoW8JrWDpF
	W5W343X398Jr97ZrsrtryIvF1rJwnxWa15Jw1rJFn5uryfZas09rWkKan09a1rKws3tayj
	q395u398ZFWrGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ua9aPUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0QCejGsnZ4AYZAAA3U

On Sun, 20 Dec 2026 04:53:54 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The fix is incomplete: the MSG_PEEK branch of error_requeue_call
>   in rxrpc_recvmsg() (net/rxrpc/recvmsg.c) still loses the wakeup that...
> - [Medium] rxrpc: sk_data_ready() on MSG_DONTWAIT contention causes
>   EPOLLET spin
> - [Low] rxrpc: inaccurate Fixes trailer citing 2c28769a51de in commit
>   message

Hi,

All three points are valid:

1. A blocking MSG_PEEK reader interrupted on
   mutex_lock_interruptible(&call->user_mutex) consumes the exclusive
   waitqueue wakeup just like a non-MSG_PEEK reader, so it also needs to
   forward the wakeup if unread data remains queued.
2. Unconditionally calling sk_data_ready() when a non-blocking
   MSG_DONTWAIT reader hits mutex_trylock() contention re-arms EPOLLET
   and FASYNC while call->user_mutex is still held. Leaving the call on
   rx->recvmsg_q (pinned with a reference) until call->user_mutex is
   acquired avoids both the transient empty-queue window and any need to
   call sk_data_ready() on MSG_DONTWAIT trylock failure.
3. Fixes: 2c28769a51de will be dropped in v2, keeping only
   Fixes: 540b1c48c37a.

I will send a v2 addressing all three items shortly.

pw-bot: cr

Best regards,
Yi Lu

