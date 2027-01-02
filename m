Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798859758;
	b=bkTz9+eIbYkq03z4cSHcgA3AmOne9oxooLzJE1kgvN15J5rQYdjMSyy06aFrc2TQ1wsp
	 hfx/YpDLBc1zgoVTxuDDYc6JZMqVvJNGOpMdcThyMI27EbsssuF0Zi9WhGjPrZyoX2Gxb
	 NDbY6z77ZYUKOtzR/f/yeASaQrkxJS3Kw6mo9vhydAVNoDD9AHb7TxIYf1ybk/zzLky+h
	 SL8ILqoH/aRxLd3QO7Ol9AlVDoIvM355VJgAq6MiSRnoL9kfnTNbkYqNpvd25jtbInG1J
	 OjDaUVDpIo2Ln3OADGOVe4fNAQLCI+ruLxIvZuPg3VgW2vxfhrASHxBHOLMFaEPWQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798859758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Flectar-Submission-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
	b=Trxwniu4zvhYZnoQk5I20nYN7iA0khmAPCOI767+UDkKGRIybUO8NCjKNkF0FMFvdIKk
	 dzYq8OA6RlEltv3rpMO14g0Dm+j3ZOB7z+SBEe5QWCeY/quYsMRun7BuDoWJbZqgYvB3r
	 FDSF0DjpHD8Yzc9St1gt3vwfD5gWPK8x6t6hcpw6e4dhc8+4dgMJ34zz1TTu/p7FhBdtH
	 Icke9XEuPV0fLYKenWDKzZie/H2WTgLiZx0thvhLWulFMHhk+jztybzDFCAoycYFGiQRv
	 f31EwpzI+8MaQw6ON5Xx4MthMMoyQwL2r6IxzgZ8Px8EKKQgsSjs4LwouUiRCXEKWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Z9/cshIN";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBC6606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9/cshIN
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so17021411eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798859756; x=1799464556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
        b=Z9/cshINa9SjGQ/tETHbMQKGMnMRHesuykiNGJwwZrfY9seTQlmcyruZD2SQXh/Jz+
         tinx8pE7jTt8ZSq8R66TlSf0wlXD27ywTkcSY6OSNPQiGkdWis4LOcttdjhwULnp6Bow
         Fdj5A4IhVq0omNFyMLMWVcendjIfSK3yZx7wI80sU9/dZG9Air/y/wbF2PibJ8nrlUyH
         IBUI77NbY0cTj+EQjDKBVjho66o75YWPqMUeAx1sZf1S3y0HKfqYkFjNYJMVumf2wDxD
         OURGoinVDp2runcJbBxHuaCzfk1trgeJTXKzJnd6aFT6ZZftZDAL+ZYfk4PzT6IefmIW
         Qu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798859756; x=1799464556;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=01DSWgFy4onl1bwNtOOFmWFZiQLo7FyYLhdi4ZEUk48=;
        b=kj9uFz2yda1Wa9VFzvS3qX6OIGJ1tBMvj7mNuI8eUqpthSrW5ru7VWRM3TBW6H/O6i
         GjHdfmsIf0yLOeMzDl13ollmR/4oKPiQgBn+nzM9eO/7LG24VuJ2mX4H22YvgZxKbz2+
         sY794N1z3HZh0WSIso44jtYvRS4A4TcgLOKkt35gJMoTc4PLfaLRZvMH6ghjP2hDrU0m
         mC0MViY+XSZvv4brSUflprcNxdfBuk42OkwOoASdidoAdB79rmVdwbMGoO2I6HOqq/dh
         cbazuI9dWsuR+PYvXgvesVB/gc0zpxOcmQJfy/W63vjIfCIB7mm7U7jNiqZo73NrM+ur
         HEIw==
X-Forwarded-Encrypted: i=1; AL+hErFMIRFZjqT7j8LinJbDApgNgMdTqOx2GuxTfbOFblSzguSkOUqg1zpPsFpg62X7mebuVFyq6qTx+fouRQ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCi1B8JlYvTq3faJG6UzvVLLkGzFJ8EZRqxypahpYGmyLHOKA6
	sqkxVeP7O9RBN1srBrpfxWfm86CPijnCt08Sk1+BJxfhL6y+VIX/j7B/Zk78Ax+TOdk=
X-Gm-Gg: AZFdTZdsvXjaDgsYl/sc7QkKMT4rr0OZniGJkNnRneGWgDRntn8mAWPadNyqQ3YiuAX
	GFO5wGEhBsHYyR+zIdApkdZzeGssTJ2xInoxtf7dIFykSp1wjcASVrPTyvlupm9/yXjaktBQcnG
	o6A7l8vHSCHZSlOLSryxNNr7Cd4+xvUME+MhNxZhvft9721i5Ta6Rk3iPLI+bajjb6KMJS7b0sg
	9j9CgP2p7ZWVLNaPnBLIyKbCPc0M0yVSqwy+ms9fNo90jAxmcBHmBI9P1XerG4UWdAnWJ77zpwn
	184XkyxQxpz1Dpd2SrmZJpRInElF4EWidI39cT21TGVKA2tghqcOYmrYeHW/uV7iW+JjJaF/QN0
	FJW5p/I0bmjiZShWj7R7VU7Mxmea4dDTeFztu4qfC+m3awTwZfy0Twb8BlTENMbVimCHo2v8hC6
	cUzBYDGXhCxpLR2KaSFyMDftmONR+jF9JH0aN3KKpPch6an5tdoRBK/plpWPJp7b6H2F6d2VAfk
	IYi0zAob2FLM+4mNaMRWspGboauan/J8Q9oFhqCWq/JbjdXhiKuzx84NqHoAkqIT5RoI/d7ZypQ
	d/80CxIWEmIXBpd3Oq1rLlQzLfaEtAXT/iIYIb6nf9EIG+MqfrMHcpQzgW3lcNUNkD4Z4VFCrEP
	qSr2NFSTwSPTcznHHySE/+FwUnQy5RngPSKX9CQ0BmYKvv6lTha8V2f8kREMUxr/s+OO4
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr48712857eec.9.1798859756248;
        Fri, 01 Jan 2027 19:15:56 -0800 (PST)
Received: from flectar.local ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm84083250eec.20.2027.01.01.19.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:15:55 -0800 (PST)
Message-ID: <45q9ffny1zrn6ftkxqidv77kmb@kernel.dk>
X-Flectar-Submission-ID: 45q9ffny1zrn6ftkxqidv77kmb@kernel.dk
From: <axboe@kernel.dk>
Subject: =?us-ascii?Q?Re:_[BUG]_io=5Furing/mock=5Ffile:_kernel_BUG_and_h?=
	=?us-ascii?Q?ard-IRQ_NULL_pointer_dereference_on_sync_read/write_with_r?=
	=?us-ascii?Q?w=5Fdelay=5Fns_>_0?=
To: "dangyuyan" <dangyuyan0427@gmail.com>
Cc: "Pavel Begunkov" <asml.silence@gmail.com>, 
	<io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
In-Reply-To: <20270101030125.77-1-dangyuyan0427@gmail.com>
References: <20270101030125.77-1-dangyuyan0427@gmail.com>
Date: Sat, 2 Jan 2027 03:15:55 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="flowed"; delsp="no"
Content-Transfer-Encoding: 7bit

On Thu, Dec 31, 2026 at 8:01 PM, dangyuyan <dangyuyan0427@gmail.com> 
wrote:
> From: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Hi io_uring maintainers,
>
> While fuzzing /dev/io_uring_mock on Linux 7.3.10, I found a 
> deterministic
> crash (kernel BUG in new_sync_read()/new_sync_write() followed by a 
> hard-IRQ
> NULL function pointer jump / stack UAF in io_mock_rw_timer_expired()) 
> when
> performing synchronous read() or write() on a mock file created with
> rw_delay_ns > 0.
>
> Root Cause
> ==========
> In io_uring/mock_file.c, io_mock_read_iter() and io_mock_write_iter() 
> call
> io_mock_delay_rw(iocb, len) whenever mf->rw_delay_ns != 0 without 
> checking
> is_sync_kiocb(iocb):
>
>     static ssize_t io_mock_read_iter(struct kiocb *iocb, struct 
> iov_iter *to)
>     {
>         ...
>         nr_zeroed = iov_iter_zero(len, to);
>         if (!mf->rw_delay_ns || nr_zeroed != len)
>             return nr_zeroed;
>
>         return io_mock_delay_rw(iocb, len);
>     }
>
>     static ssize_t io_mock_write_iter(struct kiocb *iocb, struct 
> iov_iter *from)
>     {
>         ...
>         if (!mf->rw_delay_ns) {
>             iov_iter_advance(from, len);
>             return len;
>         }
>
>         return io_mock_delay_rw(iocb, len);
>     }
>
> When userspace invokes synchronous 
> read()/write()/pread64()/pwrite64() on
> the mock fd:
> 1. new_sync_read() / new_sync_write() allocates `struct kiocb` on the 
> kernel
>    stack with `ki_complete == NULL` (is_sync_kiocb(iocb) == true).
> 2. io_mock_delay_rw() stores that on-stack `iocb` pointer into 
> `mio->iocb`,
>    arms an hrtimer (`io_mock_rw_timer_expired`), and returns 
> `-EIOCBQUEUED`.
> 3. new_sync_read() / new_sync_write() immediately hits
>    `BUG_ON(ret == -EIOCBQUEUED)` at fs/read_write.c:496 (or :598).
> 4. Once `rw_delay_ns` expires in hard IRQ (`hrtimer_interrupt`),
>    io_mock_rw_timer_expired() writes to the on-stack `iocb->private` 
> and
>    invokes `iocb->ki_complete(iocb, mio->res)`, jumping to `RIP: 0x0`
>    (`Kernel panic - not syncing: Fatal exception in interrupt`).

Do you want to send a fix for this? I'm almost tempted to yank the mock
file testing out of the tree, it never really gained any traction for
test purposes, not even in liburing.

-- 
Jens Axboe
