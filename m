Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533790;
	b=u4ddpu+a0xhxR3xobuJbZZcx+xK24Lva9uxAjL3jnHTyM1zrZ70qY6Amt6hdonelCFGr
	 6zPeVVeujh6+FPX5ji4txBRH61zCkWsumFqecvl2otldUC2MaK6VEZvs4P0aBO5dXyvj4
	 N1Bpr41OeSyS23UjAKnhiuzVnOVA/Vwy7apqZkAKn2BDoJkWg4327DluHXSGdc7dQWFQo
	 qHsTNSFmRx58ekBgKo+YpWJZLsRch471iE3u31Ns8A56VZCd9d0BjkUG2hMGUSy8Gyi14
	 kFaOwi05ay1OXYcC5dA+L/a/b+mWlYbUNR4Shzrnpdm8lYnrbRBO2ReN4xZaWMV+QIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
	b=HBCBQeSptVhJsOM8ZXF5aJeKKVJe1LyAA2w745iaaodqbBSkygQ2jGznrVtkzR7gch4g
	 GINK6ndw8s2mC/lC0R+eqRyIIj46ppP92Wt0zaoJXmXMKQ6AzZ/vK+k31+/Hla6XnHoma
	 Cu76EVNrsAkljBX/0M8CVDWuS0ZmxTzYTgGOqFFuV50rCWZHFzflk1LhkN3OVQThKGxjs
	 UU8R9F9moBNd9gRP1gMmd88dcTpZEZxsnTA73XygvzfYC1O4gQz8VwHRyqJZShDSMdrdT
	 2KX/P8JLV8VSM4Eq2Y52mnC9Z8QO+/ayChEoRfvF8n+Fx10SZPuDFe7bJd3x7fedkdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FC1606A338
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FC1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c51a145899so1082242e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533788; x=1798138588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=Y75OZ+wkc/eItbIFlX2clpLLzSimgs8jYfQxNHuk7JVTxThqdQMTJt1haJCAJaTShj
         1I2iTIqUnAVQqHMPXs0Eh9yOggkJd5ceIAw0ngCEo0CqLy1b5wXspUzzM7+HDBYoAJKq
         rWasSnzUmGPL7BpX9tyYWT/QerQ8k7c8LN2EuWuKv2CqvDubQjTrtq3gDyWJ3iO1PfGK
         1R4sCpSsScoXuYJxLlWpidBarKJ/NaGUju1VvZkrfQQOu2OUAxbdOe9y11S33oNoLSZc
         Il463bKvX7adqFm8kM1htSybF9pzo/Z8PZWVh3tGTqNmerFtanFJHDgmboPtwX+TXqSZ
         4RTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533788; x=1798138588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=ZUYqhFxF+wzWkIOPHuE+r9Al+iRWMFQaGVDhC6xltWx/z1FuK/8cEiip5wit990vF3
         DKWGQibk0SCKS2hangIgoQfQ1RjvaohwpjoFJpFJ3IZqDQvTDNgEHb5adm7DzAVS7Z7K
         jK/wDgglUilBQKlyIEpoDb/Ujmr+qG5bKK1HTsTq0t5eet3YLWPQkauL1LOVN7X035je
         gX1aDzysC2yvw2xQ6ARwtjzHbFwE1GrEX54UBpsYk070koknTcyxs1m+ozZHuwwWUyrV
         e9bqls7M/kw+23ZwLMQqZw+nLWUkW98Mw7zElzIxXFh0Og74Qx6WJF/WEUpdKH4/Fb7v
         3tUg==
X-Forwarded-Encrypted: i=1; AL+hErFxYNEk0kxe4XmEUD8q8hFgmcgcAhAYpE3aQd7iyfv+Nh7A0vIhqZxAgnvVS0I/AwUtFDcs5Tv/MJsN+X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOYRgJJ/cCY4+9nUJ3o8aIYMOq+VwbUoh6ljuVc4C9sOv4I7OA
	2SBbDLDOTnToeRpAweUm2jzEM6hevDwySwPo81Vo+LHcUkZ6UY+DFzJc
X-Gm-Gg: AZFdTZfrUaPg72tLliBGTa6ohAkOJkoxSj3+bKHvp6mAvoqhp0QvSEy4iQOMF0XBedO
	aHuHBlV6TvMcOf8AJW6k8uCCdvnDVl4IG6u/Ho6k5WHR3U3gVi2ceJe5PEE0rpG9iBWd3GPHw7Y
	YQhEaBbXPHpFbDP7/WLisll66FLv7NsRl/+SE91rwymjH/XMHxx3ggPFHIrisMlvdFgX74N/DXL
	vmiExSObUQRt/iE+a3fKD6Ws9/R91CXe2xczp9zWwW+7Qu9eEyGpdUIqqnfsBJC4vo0KYm9Ibz2
	ugSTLdMcCux09SKDtYwqirD0WhwKr9sgoZSu6/Kx9CSHxeYG271eKJzBq40aXeAQIlW6QCttheO
	o6iflgk68Tnjtdf4uSm+6kat7mryjXQIvS/5yO7RGGD1RVA95bMPA1tOOBwxR7A3FXz3KPSoKLV
	yY6a+y5K0n3x0GeCOV+o3xwPV8Kz4Te7u9FZn91+KCNQ8Ylh8JWEDAApjCie71b/mLoah2bO6yY
	B6F1FWwPDk1AeVFDk45ofjI/NVNfDPTzztsYB9KC5oEpvQvn9DiOpms499ymzg022xswULpDUlg
	6IJmGxFREsf0xGYYVA0IJGQZlET9i4lmbWKYMvPCba2OXvWYeXh1KS3gfQWaVm8g1QEVwKKubw0
	If9sOPSBIgWq7GM/gjxTyh/Tf1nWOdX9qr3Svl0cy70o=
X-Received: by 2002:a05:6512:686:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c555500034mr1052826e87.2.1797533787574;
        Thu, 17 Dec 2026 10:56:27 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm1910378e87.54.2026.12.17.10.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 10:56:26 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 19:56:22 +0100
Message-ID: <20261217185623.68554-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-274351@kernel.org>
References: <20261217015555.30191-1-od.bjerke@gmail.com> <20261217015555.30191-2-od.bjerke@gmail.com> <sashiko-outbox-274351@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 02:09:19 +0000, sashiko-bot@kernel.org wrote:
[ ... ]
>> +	rcu_read_lock();
>> +	for_each_thread(uprobe->link->task, t) {
>> +		struct mm_struct *t_mm = READ_ONCE(t->mm);
>> +
>> +		if (t_mm) {
>> +			ret = t_mm == mm;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>
> [Severity: Medium]
> Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
> walk under global uprobe locks?
>
> Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
> signal->thread_head as zombies with a NULL mm ahead of newer live threads
> appended by copy_process().  Once the leader exits, every call to
> uprobe_multi_link_filter() traverses all of those leading zombie threads.
>
> If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
> unprivileged process on a shared library, that user can ptrace their own
> process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
> repeatedly mmap() the library.
>
> uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
> global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
> turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
> execve() on that library or hash-colliding inodes system-wide.

Without this patch, any user who can read a probed file can already
make a waiter wait for K * N steps, with N processes mapping it in a
loop, each holding the mutex for K. That takes no pid filter, ptrace
or exited leader, and without a filter each step is a breakpoint install,
which costs more than a filter call.

This patch makes that worse. The N zombies slow every mapping of the
library, by any process, not only the user's own: each holds the mutex
for K * N steps rather than K. M processes mapping it in a loop then
make each waiter wait for about M * K * N steps. Zombies count against
RLIMIT_NPROC until they're reaped, so a user limited to R tasks can make
others wait on the order of K * R^2 steps, rather than K * R. Not good.

I don't think v2 can go in as is; fixing this will take a v3.

Thanks,
Odin
