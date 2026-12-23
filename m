Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023123;
	b=DFON26WZWBcR8LhhAnUKQYIBYmjVXuUS+7WNUTlZppoz0xcTuamUCs6QUG/7w3jrjDiw
	 02ougggW1MwIjqNyXAFa4SkKTtEV5xjpno9oyrc450mm31gZS1dmY/mqCRt5gT6PuAP4t
	 2P44EAZbgiWfhmvD6DV1BPf3Uf4fAECPYjP7G/VJPGDJKw2YxszIyKTH6/YKI1pFW9cOP
	 0KJFRHAjZGvTJvw9lQbnkE1DYB85o6e/yI3UxkYRqKGS38k+7/bM7dTD5CYrFeoGf6GKO
	 157d308AvssT7k6M2D6OJY/ndOs7DN37AeyPeoGwC0yt6S3+0eyr3GBV+dJUeI9rPkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
	b=w2OIqIo/grstQYtX1HGMmRhuIBOKToIM+sbPhclCt5y7MYsgCxX5xvhjBnE4pSfcFSYe
	 oODDeF5XuI4trgoCBZMMRFxwl7LzAo4fSOlDIK7jIpQkZ5gMQqL0Xzb99+15QoZ5/6xnh
	 GeT+iAzCkjtlIyQWlHrH4RzWaTGu2YsExGhUJqbMX+cragTSXR2zD8bwPW5LigIAc6naD
	 kwhopmu6v0Etcrvk9gTXLHBxd1PfE3OPeCdtYipSDHSvR4YkwO26jwPOv5wf/bHal6nwc
	 AQ4zGbFTGv+zayDAvFWYAhsa7erMbuzswHAjx1yoMOObjI27yXquMAHRBWDlHzuwc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBaqNvCA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2AF606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hBaqNvCA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so4609335e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798023122; x=1798627922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
        b=hBaqNvCAf8Yr87yXkRB5d5DYUsOT4FqsfnOsTZgkvw+jtU6CvtM9jLAOumuoxUUy45
         fZnX9xcayc3SuSuPXqB5k9/VjlcxjJ6Quu93V08ES+QtjFrOVgPGewTFMAoS3YXd+p4b
         nVoMAWTTjIwb5pefcrlHPpOmGGtDMun8yY9LbGAWTgAxokd9AcNvAERqallWJC1+WjWg
         NDcBq6HJbeLzbsV8l9ypOY8Y8QKnLnKKcyJ5kua01NSlEdIF7xBXvJHhjSCcDrRb00Lx
         sppAea1QlkRQ135wT+544nDwI/Lo9S3r4LPsTmX6ZqeOT/rA5ls0fFbL9aZDdeUDIQn8
         SyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023122; x=1798627922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5shvrlwSGrSPyXX+oT4HekQmavtsoEeCOP1KGeUkMIY=;
        b=1xj1enH32Zrm9G7LhIJidyJlQ0SaKKcFCcrjgBIaFWhEQQxW4oIHzHbxuLflXIbGlB
         VOOvSEUF9lXRMTs7sn+iFL36R7dm2CDFU5a0X45KaltbSlyXsbDbjE79XeF5EAlzwRU5
         BM+UWwNOAYWWbyhFFEHBfgHW+0jh5aWJYnCnkfvKBsOKIE5AXCH48hSr03Kkm3CkXaGN
         2SlW1OLmttul7c8VScf8UeLfwjb+ZNVxENE3AkaNSgxOdfkf4Z7V0+c+m3ZxLtyQVPsT
         uSVRq1Wl5RC9hQayqBZM0oGpfqQWSHjd7mdFkkb1wdDloGYRUmXlBiTm95PitwjZM76e
         mjCA==
X-Forwarded-Encrypted: i=1; AL+hErECSGA7PMgcdENiCn7ysUOVAJsRp75guyQyCsczaf38sl/KKHS9sl97t0sIO//rqH3x3cDjBvpRBfDr2YM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ+njB9TnoKMQ2AoOtfDBpFrf7QCO1PMB4o4wkVlWRE36TfJaO
	/JWtfU20FRF8/mq9l/29umtAKD/3YnMToW7drsOGWa3488ZK7U5IFq+2XWoz/U86gl5Ufc98tyn
	Wv9ozHg==
X-Gm-Gg: AZFdTZeKzPjHviI1qlL9h/xXxdfva/7MCNBrHAPCPpPGEbSD/dEJGadewV62WXfdoQ7
	gAX0Rvjkug2Q7JsaCL8BiKkBg8M72DgYYWTqfJPLcm2pgQuGPho++Lv5l6QtImz+fMRRIpButFj
	tEGq0dlmVULdkYaHQ7OTVmarPUbU28aLO0BRnGCAylGjFBDi6dXhkqELa+S6BsToh6tf62UFyFA
	tW2QF6BMwGB4VcwBwkBL3Uy62WfO4yWGjyx8qReDKrI2pE9N32pIRCo1/ZKgTwn1A6IBcUkbX6Q
	BjYm8sOHccEdtsAcHi0AYsZacHSwN+b5cio93wghneaAasfCnkSEEIvtNjlSOauC3lM1yuQVChH
	m7zK2eLY0KHues5lirEvrU0g/pNVgSwXCEKiP8WKaHyYmh/fjTva6DwO5vtggnoSEITb+zJ2MqS
	hCtDGcGeROBHRBEEpghQaxm3UK9UhHAAeDqyBor0Xv0EFmYisgsxOPqVWedkMxs13bTIuVBjwJi
	vj8NI9AGLdKIA3yxyFq3A4Nlp/+K3wRaw/4LwJgkkRg26e+ZqUeLXW/+8wLmtXssnu7MC9Wd1uf
	Uj0+37KiP3PDvp6bsINKEoajDLfwpnSciArGRYoX4Msg8I+bcRmzSTRYWcH08P1xzfwoe47UKdi
	x+ZB36y6zaos9folG0+15flnIaoh15Zu2ON8XdiL6an0=
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr91427245e9.5.1798023121251;
        Wed, 23 Dec 2026 02:52:01 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm354431185e9.5.2026.12.23.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:52:00 -0800 (PST)
Date: Wed, 23 Dec 2026 10:51:57 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] tracing: Drop the grace period before resetting a
 ring buffer
Message-ID: <ayunzQOYMgWKXtzu@google.com>
References: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
 <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>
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
In-Reply-To: <20261222-feat-trace-reset-gp-v3-2-c9d213a6d8af@linux.dev>

On Tue, Dec 22, 2026 at 09:35:45PM -0500, Qiliang Yuan wrote:
> tracing_reset_cpu(), tracing_reset_online_cpus() and
> tracing_reset_all_cpus() disable recording on the buffer and call
> synchronize_rcu() before handing it to the ring buffer reset helpers.
> Those helpers disable recording on the buffer as well and call
> synchronize_rcu() themselves, so that in-flight commits and per-CPU
> buffer swaps finish before the pages are reset.
> 
> Every reset therefore waits for two grace periods back to back. An
> off-CPU profile of tracefs operations showed the time in both of
> them, and clearing the trace file, switching trace_clock, changing
> the tracer or removing a dynamic event that has been enabled all go
> through these resets, some of them once for the main buffer and once
> for the snapshot buffer. Tracing tools go through them on every
> session: Perfetto and atrace truncate the trace file when a session
> starts and again when it ends, and trace-cmd record clears the trace
> file of every instance it uses.
> 
> Drop the outer synchronize_rcu(). Read time_start after the reset
> instead of before it, so that an event committed during the remaining
> grace period on a CPU that went offline, and thus was not reset, still
> predates it.
> 
> On a 32-vCPU guest, tracefs writes take (median of three boots of
> twenty runs each, range of the boot medians in parentheses; trace_clock
> x2 switches the clock twice, the kprobe event cycle adds, enables,
> disables and removes one event):
> 
>   operation                     before (ms)           after (ms)  change
>   clear trace           14.42 (14.20-16.03)  10.22 (10.22-10.55)  -29.1%
>   clear instance trace  14.93 (14.49-16.64)   10.30 (9.74-10.57)  -31.0%
>   trace_clock x2        47.02 (46.26-47.46)  30.36 (30.28-30.44)  -35.4%
>   kprobe event cycle    52.03 (51.16-56.46)  45.55 (42.90-45.97)  -12.5%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  kernel/trace/trace.c | 13 ++-----------
>  1 file changed, 2 insertions(+), 11 deletions(-)
> 
> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..cb66edbe3d2f8 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
>  		return;
>  
>  	ring_buffer_record_disable(buffer);

Since atomic_inc(&buffer->record_disabled) is now called in
ring_buffer_reset_cpu(). Do we still need this line?

-- 
Vincent

> -
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
>  	ring_buffer_reset_cpu(buffer, cpu);
>  
>  	ring_buffer_record_enable(buffer);
> @@ -1570,13 +1567,10 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> +	ring_buffer_reset_online_cpus(buffer);
>  
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
> -	ring_buffer_reset_online_cpus(buffer);
> -
>  	ring_buffer_record_enable(buffer);
>  }
>  
> @@ -1589,13 +1583,10 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
>  
>  	ring_buffer_record_disable(buffer);
>  
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> +	ring_buffer_reset(buffer);
>  
>  	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
>  
> -	ring_buffer_reset(buffer);
> -
>  	ring_buffer_record_enable(buffer);
>  }
>  
> 
> -- 
> 2.43.0
> 
