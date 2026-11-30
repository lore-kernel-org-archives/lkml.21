Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053776;
	b=DL0Iu3GrRfMO8TzYbtTnttFtSvvfcLLvOR3rtyOSAISHDXzHTKgSmb2f41jnAwoDss1D
	 mpQS3z/q6gWLelUU05e4IrNf2dmeC/jPq75mwWcA2N6xIOdNfZPifyzIIgKKHHLryaStR
	 lOywoyqG+ubeAjlHKpYlnZRB8aE2hdNjiGhGXeCWAewh3zKW5vKe5ss8BQbK6Bj6NAqOY
	 lJkmNN+U/kL7EDcCS/8IcesG2CteEwWCnh4R5AR7angP5CokP4mSDIXnsYgqz0RFN/ELm
	 HAPM8wNgk6j2BfdJPfa6KsPAQtIqf82X7LHka/Qi0k4AEYbCY5JzIH66eFKM7Wi4P9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yOQ+Vq8qq4XaYw+BSQ2DLVpCp3Epv9YY1Fw1ZQRjFGE=;
	b=UjWSlDDpGaRSKBGog2jkCaWcSQsVtTlzqUILrzjZGU2J3P99DJAy3LxVq4olImPYW0W0
	 eViTKnLuN+d03XFArJv10IQvIm62BhW/zGnUrYfdmYY7Sm7BorNxBR3MlIbUgVhNFYi46
	 d+Zbs5WJfZ0s9L1vrQbSn/s7a3DnBJX4XXbfrVlrHuGf737kZwH/yPwOyKrCF+7/W7KWY
	 a5Im2FnwBq+K+2pk0boevhr4OOpDtazShB0gV+DqKvFzrnKZUPv4wnXz3P2l8m7CKe9Io
	 a4Wesq4F187hpCBzo3ls58Du3EgvNDbtk1Nq1sBdv6nfYYT/v+2VtOhXIfsFY6FQzZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3DVqvRC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEDF606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEDF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o3DVqvRC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so6209474f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796053773; x=1796658573; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yOQ+Vq8qq4XaYw+BSQ2DLVpCp3Epv9YY1Fw1ZQRjFGE=;
        b=o3DVqvRCUJZeuY2SYmrf/tep2xDvmhwZdW066Rb/Hi8zU/PD1uvsftBcJ0yIApV+iS
         ArbWbb/fJu9HciMglFZga6OGkQnDOsgUnotXFviJnY/6r8PrrlbUO98Uxurva+/0BTm4
         MyJ3Up8utiI4ssIBTSFGm2dKlJcli2ZD9IIYkLf2XP8U4b2aobvzsFEuvZoHzB7zqEno
         7ioX754cczR2vi7ZwjMsTXN6InJ6+FD+jdWMOyyJ4Z0oFUMv3V0A92aPMPehKhUuOHBu
         /4XXliaBGLclyjXUkMzZGrJLbeyfOEOZtAgmEzMPHLcjS9wgmSQz5dKKsZzuG04QbpHq
         08Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053773; x=1796658573;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOQ+Vq8qq4XaYw+BSQ2DLVpCp3Epv9YY1Fw1ZQRjFGE=;
        b=ISZOzi9BY78J0u6sKRrmOuB6TIBVikhOVLZUTq/sOiJU8WX6LdMHTUQHVT4UNQDQyO
         VrwCvFWP+8HZ5tJ1x625enbPe6mET26dfs3JNnQhSN7xgYOtRBsoHo/MsanHm+0msa5X
         ipKPRmN3RoFf6/NiKk9GI/JCbmtbm0PNYVr+ESJlqIez9ZNUZCm+0H/vjF8lnrCi9Mmt
         7NQGHURJD+8Jb3V/AfBkmgv4wt/Gu7Z4U7ejAATXbXFk/kY3RoHAj3ZDnx4OKMX3Mazq
         1+paeX8a1wOa1IaVYAbKMb8JmTOiauO8DUHc1ngB5vSSfCW/1Mqkm/epqcUPl4fOvDxt
         Crjw==
X-Forwarded-Encrypted: i=1; AL+hErHtv81lF0U/sG88b+B4ZPLO62mZmy55IY1HB49+hlbRtiEsVipOocvz8QEdmm9KVTMnyVUni8ameqUfj1Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RPLn1GRFkoE46j8P1iq4ZBpsURBKVo+rjlji5z7AXstkaotOV
	o4/7b8FbE1R/YYCELF5LtdhOSHBL/2w52PvEojHUiJPpIc60vT79viHKOWrGqZQBeQ==
X-Gm-Gg: AZFdTZehxndsn5y8SRthm+BP/8izbXUaQkdEnIXDl1/BImpe0it9Bn/Fa8XRGlyt+T3
	KvmcPtoHJP1f5iPQSSyi0Vpc5tc58BUV3H4UrrsTDUytx80vv3kiqCbmv0lCgQXE4fcg+9UVfUA
	FBSRtHV4Y3ML/06Ru3K/9OprZyZa1QSKMgCkOZim0SPj/pwSJqzyG0smlBQoyKUSDCirxiE2Gza
	cBUqi1lC2lNqnRjAV+BoNai5az7ZF5OJF7bEEgahXZESGu3yIWolcMhdT/3sSAVBnRVbG7HliAh
	uZJID/r2FHykP9Xa4XBssW7yYVaLi5TGOwC0UIG6CMXDG++QeAaLU/tpPJBjYT14hq591Mc9S2D
	7BL4qkIyWxz1LGt9Psq6NgBYIh3ec2uBwHq0YKvr0ELmFgAsb3jdgqjCIrWyS7nWzTp30SyOGCi
	r/gXAPdkfbkae22vuMlKglUBtoo2v01EM7D5nyxJnKcjXhYAlrrm52s8O/E2JsU8dDblCS4qjo6
	kEY15u5b16JI49OhQ/ynG65cZ9QBuatRgUotF502t8ZQnYBwhxO5A+yz/oSP92NUEtRDuJLaRaj
	P6c1oUCWQV1jbi5Fo3d1ETu8s2v9STgDd6C8kvtSY94JTHk20iqqh3FfDl/QzR0JbPbGmaY8K2Z
	gloogONIL6fIplwb2A3W8wg==
X-Received: by 2002:a05:6000:26d0:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4ad5d5f9320mr68304118f8f.2.1796053772925;
        Mon, 30 Nov 2026 07:49:32 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm54262445f8f.35.2026.11.30.07.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:49:32 -0800 (PST)
Date: Mon, 30 Nov 2026 15:49:28 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Shuai Liu <847807867@qq.com>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+008851bf625629489e75@syzkaller.appspotmail.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ring-buffer: Reset per-CPU buffer state in
 ring_buffer_subbuf_order_set()
Message-ID: <aw2bCCgXptaVW-fi@google.com>
References: <tencent_CEA7FC52933C6E9D98CB44A9FBB9F40D0B06@qq.com>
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
In-Reply-To: <tencent_CEA7FC52933C6E9D98CB44A9FBB9F40D0B06@qq.com>

On Mon, Nov 09, 2026 at 05:12:22PM +0800, Shuai Liu wrote:
> ring_buffer_subbuf_order_set() replaces every page of a ring buffer
> with newly allocated empty pages when the sub-buffer order changes.
> However, it does not reset the per-CPU accounting of the discarded
> pages. The stale counters (pages_read, pages_touched, pages_lost,
> entries, ...) continue to describe pages that no longer exist.
> 
> A full waiter (e.g. poll on per_cpu/*/trace_pipe_raw with
> buffer_percent set) then causes ring_buffer_nr_dirty_pages() to read
> the stale accounting, and the invariant pages_read <= pages_touched -
> pages_lost + 1 can be violated, which trips the WARN_ON_ONCE() there:
> 
>   WARNING: kernel/trace/ring_buffer.c:866 at ring_buffer_nr_dirty_pages
> 
> Since the old pages are gone, the buffer state after swapping in the
> new pages is equivalent to a freshly allocated buffer. Replace the
> manual head/tail/commit page assignment and the rb_head_page_activate()
> call with rb_reset_cpu(), which performs the same page setup and also
> resets all per-CPU accounting.
> 
> Verified on QEMU (x86_64, v7.4-rc2): enable sched_switch events,
> partially consume trace_pipe, set buffer_subbuf_size_kb to 32, then
> poll trace_pipe_raw with buffer_percent=50 while writing events. The
> unpatched kernel triggers the WARN above, while the patched kernel
> does not, and the per-CPU stats report a clean buffer after the order
> change.
> 
> Fixes: 8e7b58c27b3c ("ring-buffer: Just update the subbuffers when changing their allocation order")
> Reported-by: syzbot+008851bf625629489e75@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=008851bf625629489e75
> Link: https://lore.kernel.org/linux-trace-kernel/6af009ed.4dd4714a.f8d02.000d.GAE@google.com/
> Signed-off-by: Shuai Liu <847807867@qq.com>

Reviewed-by: Vincent Donnefort

> ---
> Changes in v2:
>   - Fix the Fixes tag: the stale per-CPU accounting was introduced by
>     8e7b58c27b3c, not 2808e31ec12e5 which only added the interface stub
>     (Sashiko)
> 
> Changes in v3:
>   - Drop unnecessary comment above rb_reset_cpu() (Vincent Donnefort)
> 
>  kernel/trace/ring_buffer.c | 6 +-----
>  1 file changed, 1 insertion(+), 5 deletions(-)
> 
> diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
> index 75cd8df23c1b9..4437b8b926c11 100644
> --- a/kernel/trace/ring_buffer.c
> +++ b/kernel/trace/ring_buffer.c
> @@ -7548,10 +7548,6 @@ int ring_buffer_subbuf_order_set(struct trace_buffer *buffer, int order)
>  		list_del_init(&cpu_buffer->new_pages);
>  		cpu_buffer->cnt++;
>  
> -		cpu_buffer->head_page
> -			= list_entry(cpu_buffer->pages, struct buffer_page, list);
> -		cpu_buffer->tail_page = cpu_buffer->commit_page = cpu_buffer->head_page;
> -
>  		cpu_buffer->nr_pages = cpu_buffer->nr_pages_to_update;
>  		cpu_buffer->nr_pages_to_update = 0;
>  
> @@ -7560,7 +7556,7 @@ int ring_buffer_subbuf_order_set(struct trace_buffer *buffer, int order)
>  		cpu_buffer->free_page.data = NULL;
>  		arch_spin_unlock(&cpu_buffer->lock);
>  
> -		rb_head_page_activate(cpu_buffer);
> +		rb_reset_cpu(cpu_buffer);
>  
>  		raw_spin_unlock_irqrestore(&cpu_buffer->reader_lock, flags);
>  
> -- 
> 2.43.0
> 
