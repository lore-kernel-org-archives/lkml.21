Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858363;
	b=OTH/7mitqa/ujtXRAyvM/DJlUH5stWMRaXev250zkvIMonzugErgMdmPzMsRwW6InPPB
	 pXhHnnlEorQEUVQn48ForQa3RvOXwrCwgGLavJ/6LAiI0O/w2CD4BVHLOFPT41SQLbKvB
	 NXI5yjHYe1QgCQ+Hi5nGIC1ew9B0EHaYvVWiZyKE5fqkpIwa3sRparmnlYPLBus5o3Q0R
	 2GWsbZlHU8i/fJMqm9WShgbEr4zs4y457a2IBA9BqiuXUmTrpzNgn0Z7DwgGBd6getbbm
	 NXUNbEyc8gv7O6hVUtuwl04dxCKbq9X74A71ldaCtpCfCaKqXl92s8llTXhNCsj3AWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858363;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EirDOVqtuZGfKQHZ2o5yaxJlfATdRg7L4GosZBlUX8M=;
	b=yjJe+EyU4giHQP1VA7+aOSwN0dILvrsTtkoGLDHVo8hibNgrgFz9rwau8lf0vNVG/Igk
	 b4hj1vuOAY8qYLQ4RFLhDHNKVahiAWjoJQRzhDRB3WK0AkpAYhxv/zvv+pHcZse2W3Zo2
	 jf+WxH3i6lH9csZwcdLpGw0W8nWZX2C3KYQNtNttCUjMi+nmzgt80003V8lgOczBe67vN
	 /hGJL+GmARFsS2m6Dp6CV0oAsZYBFR3MbfFQF9qEI61pgPqB/BImZt3REDr9gcAOg2jY1
	 l6ixOhgQ3G0l2orxjPdUNMkwmRXmfb6kpal7LLj4ibPUeeUSxTRbbxNvqg4yFVtO/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=laJJCkMm;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01395606A683;
	Sat,  2 Jan 2027 02:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01395606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=laJJCkMm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=EirDOVqtuZGfKQHZ2o5yaxJlfATdRg7L4GosZBlUX8M=;
	b=laJJCkMmzVm984QEphLONFKe/mgITM93YSLEBoyW/6B1W4fJP8+QUcSB6AQFCv
	sf97Z4xO88JTGTH5j3AQq0pa6LiF/YgKhfIpEGCeROkkCAj6Cu555RocHdk2Pwma
	GaDyenLXQKDQ5BlU4E4OQ7yxErOnDw85NFK0j/lDuDAZY=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAH5RA8ZjhrBKK1Sw--.31542S2;
	Sat, 02 Jan 2027 10:51:40 +0800 (CST)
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
Subject: Re: [PATCH v4] rxrpc: Fix lost wakeups when recvmsg() contends on
 call->user_mutex
Date: Sat, 02 Jan 2027 10:51:42 +0800
Message-ID: <179885830202.286.12897769746273594290@163.com>
In-Reply-To: <179875722724.2435140.16528013486167158059@kernel.org>
References: <20261229044410.377-1-cod2643377464@163.com>
 <179875722724.2435140.16528013486167158059@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wAH5RA8ZjhrBKK1Sw--.31542S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw17uF43Xw1fCryfGrW5GFg_yoW8Xr1xpa
	y5WrZxJ3W8JrZ2yw4DtFyIqF48Xw1fW3W3Gwn5Jas5CryfWryY9FZ5Wa98uF1jkwn3J3y0
	qa40g34jvay8JaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uca9-UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0hyRf2s4ZjyFTwAA3j

On Thu, 31 Dec 2026 22:47:07 +0000, netdev-bot+sashiko@kernel.org wrote:
> New issues:
> - [Low] The new inline helper rxrpc_unlock_user_mutex() (net/rxrpc/ar-
>   internal.h) releases call->user_mutex but has no...
> - [Low] The new post-contention validation in rxrpc_recvmsg()
>   (net/rxrpc/recvmsg.c:572) reads call->recvmsg_queue with...
>
> Unanswered issues:
> - [High] rxrpc_recvmsg() (net/rxrpc/recvmsg.c) can still swallow an
>   exclusive wakeup when a reader is interrupted by a signal.

Hi,

Thanks for the review. All three items make sense and will be addressed
in v5:

1. Forward pending wakeups on wait_interrupted / wait_error ([High]):
   Call rxrpc_notify_socket_if_pending(rx) after finish_wait() on the
   wait_interrupted and wait_error exits so an exclusive waiter that is
   selected by sk_data_ready() right before aborting on a pending signal
   or socket error forwards the wakeup to the next waiter as well.
2. Context-analysis annotation on rxrpc_unlock_user_mutex() ([Low]):
   Add __releases(&call->user_mutex) to rxrpc_unlock_user_mutex() to
   match mutex_unlock() and rxrpc_send_data().
3. Lockless queue check and unified post-user_mutex validation ([Low]):
   Use skb_queue_empty_lockless(&call->recvmsg_queue) and run the
   released/drained re-check once call->user_mutex is held on both the
   uncontended and contended paths.

I will send v5 shortly.

pw-bot: cr

Best regards,
Yi Lu

