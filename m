Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089915;
	b=3a24iLqlxUNM0B6DlFV1coxASUyWiXhVQdXJg1SrFm0D2xUzYwlRaq3N18l8AXri0EfC
	 WLElBwLaAqgWfk01sXs567oDMGftt+C16NWb10f8fWaG/Wpk84XaQs1EjRYru0IQnRIjO
	 3DVC0ZOWQfF1Y2ksWERRT+8m6S8yAlo6I2aFwQKHrx48x0W6XDlYeCljto5pnRkowX3v7
	 QbC7QUZRAPxkWNwVoDZpdkvkyaAE1EosJIfgjgP7PPp7oO3TNqFg07A65UH/dsHa1l59T
	 nz4YgAPaWOI/YjiZLF4BCx1Th/K0LcHTLmDiqgdFnpxpNqCkB/NR08l/zmocIHKAARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ASvA41ksdLwUv0JMHXyFJhHCLwP/jLJT80fDR1g1wo=;
	b=jhY3YxqhAoAFcfClRFtJTtaBHM/iEy1soTN3kwyM4PTSX4nkANv/zY2K0kpP2/mZeZ/L
	 6o6cHb1LhN+RlJjnwpe5AJGPtvlhF00lKeUnmRgFD9Kwq0JltgZGVFk79hah50CUH1iOl
	 AjoGvFsb7YR0pBGBbDtCq8xm5l2JitTw45jvpcnNHcfQMkc3ekbF3EHw1FIQIxSd/VoT3
	 NH4c+kG2kdbTOQQR123LdmzwLI9kIA5zjIvbfZ+nKIyNrT6JzBYBL4sJS8H66jfIfJWKa
	 C8y2sLhxPgdqbok9p5rKpjcc78RINJND/aFVNq4YZJD/2j36z3NrWF0UKam0cVkyiIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErDq3e8J;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8606D606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8606D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErDq3e8J
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so10915155e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089914; x=1797694714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ASvA41ksdLwUv0JMHXyFJhHCLwP/jLJT80fDR1g1wo=;
        b=ErDq3e8JX/sCjIissQv/htNRMyeH/G1eqUSZDLA3U8hoNf/3SniULiwvBRLApdgDJI
         KnzK2I/E0n9tkWtND1vKCogvS0zv3+ODmpwtvxz5e0TvTD02EbV/blvcx4Cz6qq4yE1R
         3zHkRUANeY/kZZ9dkabVJO3uF02c46RNrDiAe7NtV9+fFrqnZsB1FLBJUwahRUVCgKCr
         yhPyWKPFSyIpe4WexJXv15lfnK6wJytJ2UQ+7WpdCJ/axm45XSODK2DSOpKx/gVqbHwf
         rjhZbdF3llhtCHEDz4bAHQ/q1p8crnoiMgKO14JW2+nUVkUlDOactLV0tLtemJe0mxoD
         2X9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089914; x=1797694714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ASvA41ksdLwUv0JMHXyFJhHCLwP/jLJT80fDR1g1wo=;
        b=prcQrSmyh8K7ZgdldYY6widETkDLtmdJ2XiNZjI0cIAPeRbJKLU2T+4Okkh9ev0akG
         lrL63dM3WhDeizEDpXv+6/yPA8ghltiolqNT9u7eKzoKWV9fXtOelM85TJJwWfvjYjvp
         rPBNr5K8ijg2OrVx3l60kokjoX//R0XYXA9Elo4X/FK3vKvFMNW71lYCJU6HKPcdcXfd
         GxVPlZ3vvPLiwi4QBG5gJZu43k5UiDiVfZneI0v7gEdvwAnHsm8kJiW4L7NVMY1Klhqo
         oRXIB05I5dAV9YTxtCYjWle7VT4YY0v+gTr90b5frUdcfiCdntujbRC8F2mJ23ixGsjE
         wQOA==
X-Forwarded-Encrypted: i=1; AL+hErEjScKR90ilFJcZXkE/+IT37kRCCIoKJu9IgdPzdguwdoXt0sd9Gjqc0A1fZZyR6e9P4aaOBVY7Nw+YK44=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EUxQSqxBi1opmMad6TdrCPS2YQVBHxpD33+uuxXQEgQKsoU5j
	PiDV9ZYuyHH95SJrWECZqV+htyJZ6ScZgoWIf5zjJp8Y9cyz8gn33DC6MGuEdA8=
X-Gm-Gg: AZFdTZdCcLKD1g/csrEV7Q+dz1f+HdLcBR36CImBwoxLZkpHNKmjfdAS2VmgYVSJvl2
	SK4I/ASe9vnejHU05eHTZ+eOXXXEmlYMqdhcZaHN3AhHPw+tQdQP0Zjs695TabXchBLIRbs4xLh
	2FkxZcfnpF8EX+nmtn/A1UOODuDjqj+A2kv+SOjvlLG39Td05+nitEIwmwEEvkdYPw6grFaYUNB
	fJ5ANVFHGRyb2XXXrwI0hq5JcfmXFRbwSFM7uexafKC87sQFLQ7R2387jPdfMddXZmFEo4Yhrao
	0rpgqln/tbBiEga2L5lt+AzAsCv49rAQHquu86YvVfxyB8jb1oVrg1pgEhlh9Jcegb7/SF9Z4yX
	IkZ/7PUg7oJjhIlZvYRknELR61TQY2smXAHs0fAgsfNgAnmyiY5V+9OhZpbS99XvAJRzWUIhYOD
	qzyGY72zOBvZbd+5zYy9hb54A+aLlYyuBbddTf2iXTyNQlMFR3gR0WpueFPYtZRDgQa9f0/Mru3
	S7IDCdOFs1Y5SULMtEtaXArZfyKjHbCHFvFur4o/fWisoQRWEuD/rvuEsRXY+2JUK3Lg6Mg5ChT
	zyYQRQ+tBLA0MIsiylvTHg984DXdKOGC3Ne68CjVwuqR6xkrqJIx6vQy2lDTUy5+hBE+ISPyK0P
	8VxzK
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bc3aff58d4mr271525e9.6.1797089913830;
        Sat, 12 Dec 2026 07:38:33 -0800 (PST)
Received: from localhost.localdomain ([31.223.2.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm104025895e9.1.2026.12.12.07.38.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:38:33 -0800 (PST)
From: "=?UTF-8?q?Habil=20Eren=20T=C3=BCrker?=" <habilerenturker@gmail.com>
X-Google-Original-From: =?UTF-8?q?Habil=20Eren=20T=C3=BCrker?= <habilerenturker@hotmail.com>
To: habilerenturker@hotmail.com,
	gregkh@linuxfoundation.org
Cc: arnd@arndb.de,
	clemens@ladisch.de,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] char/hpet: Fix missing TASK_RUNNING before put_user() in hpet_read()
Date: Sat, 12 Dec 2026 18:38:29 +0300
Message-ID: <20261212153831.9828-1-habilerenturker@hotmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261120093145.134095-1-habilerenturker@hotmail.com>
References: <20261120093145.134095-1-habilerenturker@hotmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Nov 20, 2026 at 09:32:04AM +0000, Habil Eren Türker wrote:
> hpet_read() sets the current task state to TASK_INTERRUPTIBLE within
> the read loop. However, when data becomes available, it exits the loop
> without restoring the TASK_RUNNING state. The subsequent put_user()
> operation may go to sleep due to a page fault, which triggers:
> 
>         do not call blocking ops when !TASK_RUNNING; state=1 set at
>         [<ffffffff85b6d1eb>] hpet_read+0x21b/0x6a0 drivers/char/hpet.c:285
> 
>         WARNING: kernel/sched/core.c:9187 at __might_sleep+0x94/0xc0
>         kernel/sched/core.c:9187, CPU#0: syz.0.873/9126
> 
>         Call Trace:
>         __might_fault+0x8b/0x140 mm/memory.c:7480
>         hpet_read+0x56f/0x6a0 drivers/char/hpet.c:309
>         do_loop_readv_writev fs/read_write.c:848 [inline]
>         do_loop_readv_writev fs/read_write.c:836 [inline]
>         vfs_readv+0x5d8/0x8d0 fs/read_write.c:1021
>         do_preadv+0x1ac/0x270 fs/read_write.c:1133
>         do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>         do_syscall_64+0x123/0x790 arch/x86/entry/syscall_64.c:84
>         entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> Restore TASK_RUNNING before breaking out of the loop.
> 
> The warning was added with commit 8eb23b9f35aa
> ("sched: Debug nested sleeps").
> 
> The missing state reset was present since the initial Git import,
> commit 1da177e4c3f4 ("Linux-2.6.12-rc2").
> 
> Reported-by: syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fc3a448093c17a792368
> Cc: stable@vger.kernel.org
> Signed-off-by: Habil Eren Türker <habilerenturker@hotmail.com>
> ---
> Changes in v2:
> - Use set_current_state() instead of __set_current_state(),
>   as suggested by Greg Kroah-Hartman.
> Changes in v3:
> - Add Cc: stable@vger.kernel.org since the issue was present
>   since the initial Git import, commit 1da177e4c3f4
>   ("Linux-2.6.12-rc2").
> 
>  drivers/char/hpet.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/char/hpet.c b/drivers/char/hpet.c
> index 285c6037417a..946a3806f664 100644
> --- a/drivers/char/hpet.c
> +++ b/drivers/char/hpet.c
> @@ -290,6 +290,7 @@ hpet_read(struct file *file, char __user *buf, size_t count, loff_t * ppos)
>		spin_unlock_irq(&hpet_lock);
>  
>		if (data) {
> +			set_current_state(TASK_RUNNING);
>			break;
>		} else if (file->f_flags & O_NONBLOCK) {
>			retval = -EAGAIN;
> -- 
> 2.47.3

Hi Greg,

Just a gentle ping on this v3 patch. Can you please review it?

Regards,
H. Eren Türker
