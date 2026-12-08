Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774327;
	b=ssFytxlmPqWmvglMfQCOkuaLoJzdt8Q4uY5f0Q29fqxzYPSEVnLTrTP838S1/r5aOYc0
	 UnJLmA683jc9Zl3IqOQqdsEQ9xGKaeBWh59T9I5Xrc+IAqv0LAI6nbwBCkh8llFp7tMIh
	 mNrUjGQdGKU4kuKC8/bJv1VkDNp3tP9ZlEcE1NKUwdBbGmwOb6zIunA1s13I8s5qAlgDC
	 SVGvAtcl83oS1JOjFvUBEso6zHSQ+FuNexb5SdZxqHW0NuCp9gVdw8p/8v8qHI8nxKRW+
	 PEpzBDhRjUYtS33gDotbqx6kRMphAhGSAECv4c3IaXhQm3TQCtf8GcNsKmRz/oHPp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
	b=RXOnEJZNYC5VZdxfjueGOJX3l0d7A3zWxO5qkHQHqsVbKnIgckX+UeI8nz+T4hEIj8o/
	 AIpKTSaYWneBigZrNlQrZTJ+fvP2f0wT/OI8V0EMKK2TXFubEv632ji8hjMTTcpTwzzo8
	 WVhpfGpPeORe0E/eMquOEpi5/WqUcZCaw3k3JCKFBLNBtbcSgck+wyfgwsgC4nWiCbt4Z
	 hou6KbhC296mRF7v3i9uMIv6hogMfs73oy90tyGU3415foSCYjITa4b4DBBT8rHS1gaRz
	 p3VCQwrG72GGPfC8105K4D/qaHXtvpKvOF6n8fpNkGTWEMbcJkblVvj1MBxlo35hdKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D149A606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D149A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so309005d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796774326; x=1797379126; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=k6BIKblQwSQY06Osce376X6olBcjtsjuv22PDOjDDRowWrxHr07FWr5Cox6gELgsjw
         P3KHdiAW1SrU8CCqDvYJZwkc3fLT+83suM887JTIsmd129yXwSIKRxakh9qTiVgYc1NP
         JT1deJ6GAYhhKtx95Ab5yF4Wri/QkJ43VUqPgxoBEsi4P/aNqZEUGE5lXSzRB1DCG1SN
         KQ2QWzdHIq16bDQFfJj1yMOKZZ7NAafnsTrdrhYn1YgCn+rJpciI7aFsGTyv+EAbyFfq
         rSMii33XikfVAVkEf6uUtjTPoDoHfcMXUXemhc8JguYMOCrolD7poPuFnbxtg5olp6dA
         ACRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774326; x=1797379126;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=zUt/bvEY0F5lXtxB0q8qRO4Pv0vn+ZA2SmPtg8cQermcgufQ6oSkR2hmFfdJ4kOR6J
         U6lKXhe46tAYS4mXYlVH5cTeZpJFtyJEWlGIwFgjkL58ckIwMu6tf7vEWX2HUATJmUp5
         e4/QSJqQiD7LPF8WfejQ+lI3HT51y6B7YnTSZVMCw20ABzjaCI7ok0UPvmWbjjThL/Xa
         dBnQt186f+6E2/zd3huaqwBpXCsKdi5YTbzGBO2LvaP9TO66a8reUVKE3C6UQJ3+kPWG
         6luNYRxxZNjVOT7nhEBuUY8/l6ovo43TDIq7viJ48I0TWqbkMzDqrbAFookBK/1e7uIg
         7TUw==
X-Forwarded-Encrypted: i=1; AL+hErF+jL4WCUFItEvRjh/8XtJYBme3BuC9RdiNpt5cfJHj5s00i7JVTsoKenCVUUflfXvTflq1gOwTrbpuOuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxsxNTE7ALvsaCOw+pJ4m1sJ9iFq//3MDxQUl/RV+PUYpt29Ql
	SJvAC3p0d5RKvOVdCHE5GY/YPFPSfYK7prchAPgPuRbwCRRxEKLnhs3TONPZMzFjApdJ
X-Gm-Gg: AZFdTZcDp9gQifs7yotUgwJ9+XpS+BgdSU7Fb4ylK0+4IOX5KLGKYtHJXLPuKrD1eeh
	rh3Rw84EbGgsHPFQPYIVG2/+c2XD0qMzzxHk47nLe39G7ZogxizLmstFiUVy55WU7PRZTQZGFWS
	cLt+DVsKKvfRxS1KczagB1uSFTvI8XVEOekiuFjSuwdiH+/A1KS0iySuymaXhBHgej4A3LJTWrn
	7jBvfTcU+UlhqbXjoBvMEEoF2vW2fbTtRqYLgpg9VLtfQUUxcPV6OEh4pSBMzc5rMe1RJmvsrnf
	0mYexiqw+oIxFGCNoqy/Rir87R/GrtfYViPLh/UlKz7j3FzW3n/TxfvEEoAY12HTUR2Tpuayewo
	7P2Tf7NM7Z0Kv7Gqo5yZu8eqehjkG+vjqLyzqrR9VFIf6F2lRhY8kqnb/9UO5tVPYbeI7aprBgZ
	xpjYUB33T9JiMCkdGll//pyOaB2cMUqnyIlJhPvYurkQXzJ4gS01Svw0uGEi+czZq+tiL6Yc486
	SYb86+lb2vuK9Q1q9iNcwcViS+E0lUSjZWZaNqmZkLdMxAAn3hJRKi7rNCEr2UyTrp1/AYaIQzG
	9vsk8JCimLTVjgGjiWgC+Jax5/KsEFyFBdsJYzAL9J1aggadl6xmOVls9uRSEn0xomshCVi+
X-Received: by 2002:a05:690e:1382:b0:67e:8104:6765 with SMTP id 956f58d0204a3-6802dae3386mr293491d50.89.1796774325582;
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Received: from toolbx (104-53-165-62.lightspeed.stlsmo.sbcglobal.net. [104.53.165.62])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c36a06fsm558362d50.3.2026.12.08.15.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Date: Tue, 8 Dec 2026 17:58:43 -0600
From: Andrew Halaney <andrew@amutable.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tty: don't spin in set_termios() when a signal is pending
Message-ID: <axiWsNJmlqQSpsFN@toolbx>
References: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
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
In-Reply-To: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>

On Tue, Dec 08, 2026 at 12:37:27AM +0100, Christian Brauner wrote:
> TCSADRAIN and TCSAFLUSH make set_termios() take the tty's write lock so
> no writer can sneak in while the termios is changed. If someone else
> holds the lock we sleep in mutex_lock_interruptible() and if
> tty_write_lock() fails we jump back to the top:
> 
>     retry_write_wait:
>             retval = wait_event_interruptible(tty->write_wait,
>                             !tty_chars_in_buffer(tty));
>             if (retval < 0)
>                     return retval;
> 
>             if (tty_write_lock(tty, false) < 0)
>                     goto retry_write_wait;
> 
> But wait_event_interruptible() only looks at signals when it actually
> has to sleep. If the condition is already true it returns 0 right away.
> And for ptys and virtual consoles it is always true. Neither implements
> ->chars_in_buffer() so tty_chars_in_buffer() always returns 0.
> 
> So once a signal is pending wait_event_interruptible() returns 0,
> mutex_lock_interruptible() fails right away because of the pending
> signal, and we go around again. We never return to userspace so the
> signal is never delivered. That includes SIGKILL. The task spins in the
> kernel at 100% CPU until the writer drops the lock.
> 
> Freezing doesn't work either. The freezer sets TIF_SIGPENDING as well,
> so the task starts spinning instead of freezing and freezing its cgroup
> doesn't complete until the writer lets go.
> 
> And the writer can hold the lock for as long as it wants. A writer holds
> atomic_write_lock for the whole write() and sleeps with it held when
> there's no room. That's the case when the output is stopped with Ctrl-S
> or when nobody reads the master side of a pty. So any unprivileged user
> can do:
> 
> (1) Open a pty pair and never read from the master.
> (2) Fill the slave from one task. It sleeps in write() holding
>     atomic_write_lock.
> (3) Call tcsetattr(TCSADRAIN) on the slave from another task. It sleeps
>     in mutex_lock_interruptible().
> (4) Send that task a signal.
> 
> and end up with a task that burns a CPU and can't be killed. That's a
> DoS. It can also happen by accident. stty(1) uses TCSADRAIN and
> getpass(3) uses TCSAFLUSH. A signal that hits either while another
> process is blocked writing to the same terminal is enough.
> 
> There's nothing to retry. tty_write_lock() is called with ndelay set to
> false so it can only fail because of a signal. Return its error like
> its other callers do. The signal is then delivered on the way out:
> SIGKILL ends the task, with SA_RESTART the ioctl is restarted and goes
> back to sleep, and otherwise tcsetattr() fails with EINTR.
> 
> Fixes: 094fb49a2d0d ("tty: Prevent writing chars during tcsetattr TCSADRAIN/FLUSH")
> Cc: stable@vger.kernel.org # all LTS kernels
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

This makes sense to me and is easy to reproduce based on your
commit details. I can easily repro in qemu and with this I no
longer can:

Reviewed-by: Andrew Halaney <andrew@amutable.com>
Tested-by: Andrew Halaney <andrew@amutable.com>
