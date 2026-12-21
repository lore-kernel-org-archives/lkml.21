Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857925;
	b=o++WaMXgCx+WsMf7W5cz/AfvXg6ZxbEtCX3a6HojLOrli8j7scMRZnVSIbV+RXNND0K2
	 VXU3QyqoQZs4OUOm+HP3KCGCdq1V61vk0R3IhnpPpKPrNvj6BaSlmTO1a8kwyAVnB/W+H
	 TZci8GLra8SeCXp27EnIcpaVrtIRShCu5WV5a9vyuo3f4rk1mK1rcXwyirEN8NAGncrb7
	 Pzl0wQr2gRaYyHRDdtq5IUDUTBw9zSuV9RIr+UUrfvSpOjoCaEkbRBs2hTduXf/FY3KkW
	 39AV4Uh9oP9vKOnbEmzmTAZE9z+mjZVfOb84cWE5BKNcSrTN5Lze5siruT3LvPgyqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
	b=2jSNgIn3staxIL0BhAEVucsK+ipdginG3dv5mYLMcsAJKuTA9+Bztj7wEzlFcZASYGO0
	 KBsfGp5tLNt2sPNGLFC/fboddwDwwPjiZ75fvE86hzmUJ89FTMuDCzvBhUPGel6iVGoXV
	 rQ5D51E8eSZRWTzvsmLCaCh44ZH+6uCG/8bJ2o/rqq052HpdEcVvGaKFoFZTqIiLMUqij
	 97lieJi9fPtJwUnxHO18JlAvuYvl8IoloSp8dp7+GNLDsBj/+4FM/4M72az1Yx4EHWfYO
	 rnO7l7qLnNeXWA+XSe4T8RsaBNnwf8+AIY0cIEsvFjWDRyNx0gYPpnTu9rUaB6tXNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aa7XHZm1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78682606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78682606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aa7XHZm1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce145bd7so606234f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797857924; x=1798462724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
        b=aa7XHZm1pYAu51ka9cOLZU00IuFhajh1xYtt1OpAbHcZzRqN+RSW4T3uEXJhyAP9bs
         WKPhc4wg/tKeqcRsw5ApWifJibk1XUAu0SxuHcjPKLoPUPy7EIhbtPHmKwpWFxUVVBy+
         tLaUGWoZ+plquv4wrwI6ThYEGRikyoPPNdhdM2dCt/sr9j7X2U7ts1oZAlAbn2CE/3O5
         DvE8vhV82yIgHa/k761ZR8T8bLMNNvg3WXn80BXJ4jaqtAbYiQVl20SWa/ZpcF+IpPP0
         Kn5+9mBQMW2brKSWxqvAixCeXlVxL0XEaSyME50oJ2lxITib9FpGDbLYddxp+LQbP+X2
         tW4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857924; x=1798462724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNK2A6Di+55AhaeWWArJ/xATT8tfW7FiIEe4N22xm6A=;
        b=bglaUMcvwPGybCd0NQ1fVXlCKOpedztu7pswCijDcTQSIiRTT1pp20fwPDfW8QNG2h
         CSghZ7PoPJaMMeFGUf7QWrREFGmTmZHqlzeyxEFzNMRUZFQHEwarDynOJebcbS7gamdT
         B8v8tnDLyXIk5Xj03rzOSoAn2RDRHnunKUzQ7iAmuHl7h2Xv3GzwNWbVUoMmJS+sjB1J
         I0Xwpn26QL4+USJWzG6FkLE6ATj9hqMqeKG8aegNdwyTCo/+IYqkwvEsqjmWebF/LzUo
         jV9d+vIM/9WVNttRjdlTEN4Nrs8TQaJlYUvHqwBvhoIq789Kk6Mvm3K5XGYf4Cj7Xh7Z
         uqfA==
X-Forwarded-Encrypted: i=1; AL+hErHF2X3y3zsgh64IwAv2vt9Suoo4FNdw4yESVh11TdalCJNS+JgIkMtDAEaV+shm+RrnjSJ1uPeAA7tK2hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgIjC+fQlTrQvooToaX1asv6VtJE0trNgXqzgkUMvSYhLwBO13
	h2ReNT/+ZKXadJIb01tCJOeiWR7OGehIMS5NFuXT2ucplOInOE8/Pk1KfK/52nXqvg==
X-Gm-Gg: AZFdTZf0LNOQ6Ve5vHpOROHWWR3iFPe9Qsaruvs97C+2P+2eMJZHaFZVgqZE1m4Xu5V
	gSar/anmsVoymSgXwmB2KIiprNU4YChS5jzGK2tGkrLkKFntjSjQ11+u70kznT+TcX+j4NXuKfu
	/pulhEWBg5S00UwBpUrBMrcr+bVJgxf6FhZbWaIlD8TQHbu13YU8nGf+jqPWqDr8yP7GmGXII6H
	79HeE09pKKFI+vy06e8Vx+uPr+dVRx9YRJeG0TZBGkZkvyCEozUCbeIaFnqwd6iAAYOXWwEnVeS
	BzCdEntM4nCdd1xTXOFH3jcHLft+N2r6HuKGYD2r3kMeZJhiQdVnwWOVvjf9Ae3t044+8lOfvc9
	DHLy5fbgpZCJWOp2g3V1G/VsNpHMSfeHU+BU+4UWWz7aSnfUwethNlDaWwFv0W5gR2Q68f4FOrY
	vTRhmR1GhB8mmNypMQnlq141xA22cB5P8LJk+gKfT4T7zo/18EbhEjOriSWEbcevKIGtNj2izz8
	iYfd95ZuDBl4YspnV5SAmNsQ9Vt9UjbwtWfkbp6YfvilTIaAopnCrtJGku043AAp58Dq/olYGWS
	O4hnRlKjlt2qg390CjLcBrJDygDFyQe0ajWt1RO84bIOY/lajI7cak+ypqzbmQgbcM3fJ4frtVS
	s/Zmjo0xx9zZXzrw0Sm0wLt4MdpMmxJm53wegCEz9+GOy
X-Received: by 2002:a05:6000:2c0e:b0:4ee:6878:e2ea with SMTP id ffacd0b85a97d-4eee1cc0c1cmr12427018f8f.31.1797857923303;
        Mon, 21 Dec 2026 04:58:43 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm15898855f8f.22.2026.12.21.04.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:58:42 -0800 (PST)
Date: Mon, 21 Dec 2026 12:58:38 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Drop the grace period before resetting a ring
 buffer
Message-ID: <aykifpek-RwLlnNI@google.com>
References: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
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
In-Reply-To: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>

On Sun, Dec 20, 2026 at 09:35:15PM -0500, Qiliang Yuan wrote:
> tracing_reset_cpu(), tracing_reset_online_cpus() and
> tracing_reset_all_cpus() disable recording on the buffer and call
> synchronize_rcu() before handing it to the ring buffer reset helpers.
> Those helpers disable recording on each per-CPU buffer they reset and
> call synchronize_rcu() themselves, so that in-flight commits finish
> before the pages are reset.
> 
> Every reset therefore waits for two grace periods back to back. An
> off-CPU profile of tracefs operations showed the time in both of
> them, and clearing the trace file, switching trace_clock, changing
> the tracer or removing a dynamic event that has been enabled all go
> through these resets, some of them once for the main buffer and once
> for the snapshot buffer.
> 
> Drop the outer synchronize_rcu(). The grace period in the ring buffer
> helper comes after recording is disabled on every per-CPU buffer
> being reset, so it already covers the writers the outer one waited
> for.
> 
> On a 32-vCPU guest, tracefs writes take (median of three boots of
> twenty runs each, range of the boot medians in parentheses; trace_clock
> x2 switches the clock twice, the kprobe event cycle adds, enables,
> disables and removes one event):
> 
>   operation                     before (ms)           after (ms)  change
>   clear trace           16.92 (16.82-17.91)    9.93 (9.15-10.25)  -41.3%
>   clear instance trace  16.94 (16.48-19.57)    9.98 (8.79-10.23)  -41.1%
>   trace_clock x2        47.35 (47.02-47.62)  31.21 (30.47-31.37)  -34.1%
>   kprobe event cycle    58.65 (53.78-60.76)  49.16 (48.94-50.14)  -16.2%

Resetting the CPU is just slow path. Does saving a few ms really matter here?

> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  kernel/trace/trace.c | 9 ---------
>  1 file changed, 9 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..c7906943d382d 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
>  		return;
>  
>  	ring_buffer_record_disable(buffer);
> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
>  	ring_buffer_reset_cpu(buffer, cpu);
>  
>  	ring_buffer_record_enable(buffer);
> @@ -1570,9 +1567,6 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);

As pointed-out by Sashiko, we must make sure all commits are written before we
sample time_start.

-- 
Vincent

>  
>  	ring_buffer_reset_online_cpus(buffer);
> @@ -1589,9 +1583,6 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
>  	ring_buffer_reset(buffer);
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-trace-reset-gp-9fce43750b6d
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 
> 
