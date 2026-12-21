Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892391;
	b=w2yZUZhxsJknsHYuXa+p02ICQRAWVZwyFx8Fb41mKmjomTWM8N1AhrJf3U0dRwl8uwPM
	 VoII5yVFZs5XxKyIiC6IkEOLmr5/Vin+OzE7p4LiLPQhcNPO6h+S3bbt1qsMHv9qrUk+/
	 LpRvj6xIL7ElxxwtmoDRqe0EPUvry9QyzDswLQVf6ui/lyyaiuERvLcsnoyi12ZlJ7n8z
	 FshYErNjj9pTLPu7G5gwJ25X8U/tS4SvIeEyEhDZItv+YN2StH+3hEkZQP9K2X3dJJhT/
	 +H/p/0XbRmstqUqFKrTO4WT2AuxxiKkCFGTS6ZZX409Fh+P792nf5lhbceIMVLbm49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
	b=lnhyFG0HKD57SfD4RyVGcVsaAFuZzyz+sGvPcEGnJBv8JrHR7Dq8BlkFlmtZaISTEXJS
	 /utW/ju8nlEwyrP9z/t0XzBp8RIF/EjhNgmhnCRoKZY6GN80xGNkd/ciIDV/ygPWGAKi8
	 P1zQyMqQjzpG+WHlAuVi3kBzH6f+Jc5OFkW04CNF6+U+LbpVJhDLOKwwo58lzf6+4YsgA
	 y5plC/TATSoEdS5g0+ZuoZokUMYmM61jXz0fnpKyIj0QMbuAbP4mLnZNPqKZCIEcdtx2a
	 5oWKL+eYZ2iyjEbI8IcPr/T4e0hsAN9tYFEDL11h/HViS+61+VO+87j5L/UQaNKr53g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5864606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5864606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6fyhxId
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so98692f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892389; x=1798497189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=K6fyhxIdWNCTEgzswF0U+KwP0HpmkqGAZIqiS9ePbZ/d2UPpfDveqghLjSCezNcEbE
         abiPMYFn5CAwP3/lUQIdlDtvfJlUXiBMs7nEk4m6yO7sO6zHv0PUcxhZy1qpOnoztcvV
         RUD55D2pFNBtCX7ZXFYlBB2CpfLt4IsftpJDPnaRzUbR6sG6TlWHR/906qoAlykZhFrS
         dgkdGaX6PxOxCLykWxYGDcW/phDx4bFum+sjKcDSVVcuaSNndD2eH3/Xv8yuUcnauLUl
         ewDqHV9U+0taGKhORRS0q6GBwtL5vgee7l9vrDWvErvlXI3AR6/4EwViCqKNsSMF9Glp
         hMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892389; x=1798497189;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIUC1+MSdLbXCNoyClFVI5uUVSBEn8uFTfyBue8GbIw=;
        b=VCNXAmIGsiFTiwrRZDTOmL9zPD4Kw1Jsh3H6a0D7j/5C+L5TwZUZmHgjf9GaOXYZVl
         DNMugzq5PMmCi+p9yNIbj0fWRHCGh3SFm/T5UUL35BsSNULo7UYU8pEBIvBjnn5R67vs
         HzgNB7BUfmRlJZoBSdtFilbnMlt+mTmBui2Su808k9aBbBQa98DkzdIZfIRCJvShuf0v
         PPyU76SK7iDgo/mPVxJVR+2x7mYluZFvi+Sf4kSGD+I5vFpx8CP7BhugoXkBErf2cG0N
         JoUC0KKJPLPPhQaZutku6vv3YdgZAVN5mElskUSBnhkqdg1ExVZLtTmKktZ54TrdYxWE
         4v8g==
X-Forwarded-Encrypted: i=1; AL+hErHAi60FQz52mRUHBxvOsgcQbHcVaJAxymRDaNnUvzFuycOtlSrC6iEXrEO1hSIuKYtwDUbZ+HEIrhfxXB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uET5euDszIXyiaNzGblq2eWJZHXhjYnDKiPm6/Hdaq+qFvPAZG1
	Ciy6H3ht11HK2oCwKSfy5T3cMYpaNMqhunRSE+K97OI/FR2s7/qGZU9o
X-Gm-Gg: AZFdTZdyXh/25fOpOYG7PtI03eQ2ITMWYkulYuaTfWenm/2ZRGOmRAjLSBAwVpSmRvu
	faLNLQ4o0P6xY6Pjnw0lBWIHjRAwPepn9ZIf2LLucAvYDkk38Fu2vdWivWXZstHXvuizWvlElhy
	AkimT69Ggkko4SKg8CmdEmCu2SDbLt7hvAv3ar7HuiUnxmHbvEL+VcYT9RFFZj1rtpMDUq9URD4
	fi38wSQUAgeIzvRWFdTxY1+EqbaRMzK/a1b3pSvPWVJ0MxeowFKgHKFYEAt/ThZ5TP9GVzNTFuU
	tNzHs1pr2Ip5dfNOWeTaqwjW3+U1hb7QjBso9dtKaOfV8ESa49+I5mqdg0BdLxqNray9uObv0vJ
	ZxDJaI8xS1f/hwEXVVXOmtcz7bnX07nZGyyf8vpc5oPxqlyeivjx2KvSQBRmDHbUmXEVVxgDrP+
	2oIlHlZkdBil9wraBbXmNNU3pmGUfXXXKSP1B3igqQdxG69mqQ7+eMbYML3SsMYBMyhvpW32+5k
	pCVVOn2ZDN22afERjWiV3t3jDeOLA9uDtUbNgbQ6cx443H2wYyf7PnQCRhvQ+xQn9kWG3RI/PoB
	70snXy1edflMaECR1rXn1vmJWWy1UGogSxHAoHtr1xRpTdIVO8DH0yTRzso9BguElo+jCsRQeTu
	1+gkRdDqeKAmlwN9CZC5zR1gq9iiuGas5CpCCFj6ZzpluZ+3y6zy2GkdZY8MbLqoDK6ONLYRqBG
	p3Z+x0hkiWqOgEVaz7hjw/MYbj
X-Received: by 2002:a05:6000:4516:b0:4ec:c9bb:383d with SMTP id ffacd0b85a97d-4f00dc0263cmr86312f8f.26.1797892389009;
        Mon, 21 Dec 2026 14:33:09 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm20136340f8f.16.2026.12.21.14.33.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:33:08 -0800 (PST)
Message-ID: <926da849-702c-4664-83e5-e7c176e9706c@gmail.com>
Date: Mon, 21 Dec 2026 22:33:05 +0000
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
Subject: Re: [PATCH 3/3] io_uring: defer fput for bpf_link files
To: Yun Wang <arsenova@a7snv.com>, Jens Axboe <axboe@kernel.dk>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219034738.2729132-1-arsenova@a7snv.com>
 <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261219034738.2729132-4-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:48, Yun Wang wrote:
> Commit aa001b5a2660 ("io_uring: put request files before posting the
> completions") changed __io_submit_flush_completions() to drop normal
> (non-fixed) request files of non-shared, non-reissued requests with
> __fput_sync() while holding ctx->uring_lock, keeping io_uring files
> deferred because releasing one takes its uring_lock.
> 
> Releasing a BPF_LINK_TYPE_STRUCT_OPS link attached to an io_uring
> context has the same problem. In io_uring/bpf-ops.c, the established
> lock ordering is io_bpf_ctrl_mutex -> ctx->uring_lock (enforced by
> bpf_io_reg(), bpf_io_unreg(), and io_unregister_bpf_ops()). When
> io_req_put_file(req, true) drops the last reference to such a bpf_link
> file under ctx->uring_lock, __fput_sync() synchronously runs:
> 
>    bpf_link_release()
>      bpf_link_put_direct()
>        bpf_link_free()
>          bpf_link_dealloc()
>            bpf_struct_ops_map_link_dealloc()
>              bpf_io_unreg()
>                mutex_lock(&io_bpf_ctrl_mutex)
>                io_eject_bpf(target_ctx)
>                  mutex_lock(&target_ctx->uring_lock)
> 
> This inverts the lock order to ctx->uring_lock -> io_bpf_ctrl_mutex ->
> target_ctx->uring_lock:
> - On a single ring inside io_run_loop(), submitting a batch that drops
>    the last reference to the ring's own bpf_link fd immediately
>    self-deadlocks on ctx->uring_lock while holding the global
>    io_bpf_ctrl_mutex. Because io_bpf_ctrl_mutex is never released, any
>    subsequent bpf_io_reg(), bpf_io_unreg(), or teardown of another ring
>    with bpf_ops attached (io_ring_ctx_free() -> io_unregister_bpf_ops()
>    running on a kworker) also blocks permanently in D-state.
> - Across two rings, it triggers an AB-BA lock inversion and same-class
>    uring_lock nesting against concurrent bpf_io_reg()/bpf_io_unreg()/
>    io_unregister_bpf_ops().
> 
> This was found while experimenting with io_uring BPF ops: closing a
> bpf_link fd with IORING_OP_CLOSE while another request still held a
> reference to it made lockdep report a deadlock. The reproducers for
> the cases above were then written with the help of an LLM.
> 
> When CONFIG_IO_URING_BPF_OPS is enabled, also release bpf_link files
> with fput() as is already done for io_uring files, so ____fput() runs
> from task_work after ctx->uring_lock has been dropped and loop_step()
> has returned.
> 
> Deferring the eject inside bpf_io_unreg() instead doesn't work: its
> callers treat the ops as detached once ->unreg() returns. Both
> bpf_struct_ops_map_link_dealloc() and bpf_struct_ops_map_link_detach()
> (BPF_LINK_DETACH) put the map immediately afterwards, and the latter
> then wakes up pollers of the link fd with EPOLLHUP. With a deferred
> eject, user space would be told the link is detached while the ring may
> still run its programs.
> 
> This defers every bpf_link file, not just io_uring_bpf_ops links.
> Telling those apart would mean inspecting file->private_data, and the
> others only go back to the deferred release they had in 7.3; bpf_link
> files can't be executed, so the ETXTBSY problem that the synchronous
> put was added for doesn't apply to them.
> 
> Fixes: aa001b5a2660 ("io_uring: put request files before posting the completions")
> Assisted-by: DeepSeek:deepseek-v4.1-flash-1214
> Signed-off-by: Yun Wang <arsenova@a7snv.com>
> ---
>   io_uring/io_uring.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c8690157a..e1f984b6d97b 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -60,6 +60,7 @@
>   #include <linux/security.h>
>   #include <linux/jump_label.h>
>   #include <linux/kcov.h>
> +#include <linux/bpf.h>
>   
>   #define CREATE_TRACE_POINTS
>   #include <trace/events/io_uring.h>
> @@ -990,8 +991,12 @@ static void io_req_put_file(struct io_kiocb *req, bool sync)
>   		return;
>   
>   	WRITE_ONCE(req->file, NULL);
> -	/* releasing a ring may wait on other rings, keep that deferred */
> -	if (sync && !io_is_uring_fops(file))
> +	/*
> +	 * Releasing a ring or a bpf link may acquire uring_lock on this or
> +	 * another ring, keep that deferred.
> +	 */
> +	if (sync && !io_is_uring_fops(file) &&
> +	    !(IS_ENABLED(CONFIG_IO_URING_BPF_OPS) && is_bpf_link_file(file)))
>   		__fput_sync(file);

That's some nasty __fput_sync crawled in here. It's probably fine as
a quick fix unless the bpf folks are against the helper.

-- 
Pavel Begunkov

