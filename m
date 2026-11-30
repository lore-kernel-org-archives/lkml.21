Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046337;
	b=zj9y5meOCH4wSliqFVBnje5A4n6nBPHcgEBcLi7ovRG0AJ32IlknuC1wudyW83ffYWFy
	 WNSX368o9nz9jA/rr3Jvsz77WjSgAb8T49QT7jPmzqpmgq5nbhvDkthFJy0MyPi8R6EfY
	 1H291hNyrwQYg19asLoM5pk8mKd3URQbQScAWWRFjHGJ2lPUYeJnFiInt/KWaEzhxwWJE
	 ZWYZD57HWMap7Mpl/Eq8imcIZG2m95ue8fWywoV/YwzwUa0tjxOxVT+dlGSTm4+T5tmke
	 ST6buX/T4zQ5xfeSy6OOwjZjVLB1RufeJiixYoNrUtBVb49zZ4hlYoc9yv2tJb41WFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
	b=p3TdGOXVzo66eO1AGo0HHJxRbcbbwdPSS1QNTXmaCBQa8M2l47oP8RzwLu+NHq9HDjCM
	 6d053fvQ5q2hiVA7naAwN2D24a678LSw7PcsjvHw7kUWOPFqNdIQbs4CJlnw8A0RiV2z2
	 aRETfkjUTsPEa5XTIBM28nLm2LXTNRVVmqY4UGh5hZqNbGtrVTObjyu0fZ9GIcc+eJw90
	 NYhGovBQbe/loRyj79+wwILs+IsZSelxH6CYvkqjUERxEIHkx/KuYd4f9Zx232llSSOSv
	 rmKEjwloHp/o7SBvhZb6IUFHCEz02m4fvuBb/CBfcRD9NDgbojEKGuxXrmM59zn2oDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STqhrjGF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEF3606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEF3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STqhrjGF
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c506a231b88so1381041566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046336; cv=none;
        d=google.com; s=arc-20260327;
        b=GGfuAkFFzVEbdV9z9Rdl4Quy5/pZwJcgzGrNftuUGepz5C5Oq7iVFsAhUp5EmH6a6k
         qZyrdLxvstpj2hv/X77VKBvMQTrQ2zIlGmYOLJDXoeQlmwhak3be+4P0+tIp4E732Umb
         mgss77AyMa6y9Z157/ZSg5av6aUwNrhoRTVyJYuMz5kDJhxxKkxx9htOjmAKSiv5Qfd3
         hxxSNfwB/WHS2y+HseGYLLysMRFxHbzyVHMXSCRQssyTy3vJ6vh5tD0f+j9cLPRNCsP5
         mORbrYzbUK5YumV2DVm+NNtz6n1RA9XLVVamubMyVog9Te4f4H/bIub9CoGDG7V7qJqB
         3vKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        fh=hgHglFoTrL3P3dwPd5gLG4Ke0ewbAImJts2ccJ0QMgY=;
        b=ZeRQLbHFd58V42WtCZLufSPeKnrGkvUMSy2/0vuUAE9pEM5kKT0+xM3nBwva/j62GL
         7kn7H0p7d9qBiEcAeIA/LmVImSTziq+zWHAJbOEUb5Vzm4MfEF098+/8K+1xgKcCSi9z
         /eIpiwQkwsdlAbVwitIYnZLhWHuVyxyrv6COaytad1eAe15dta2wZQzteRhw9woBTMU8
         I+6XeqNK8ff+buuNIx+rOVTnfREq0lle6vlFAlZSMcgN9rl3HGO3MMvAH+iA4YvlcMhe
         IoH/YxjKt1l+qa58JOvCwtNg2f0Pjq6TpyoluWfq2F53BcPQJrGAVyHFhoNGdxurNexQ
         MCjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046336; x=1796651136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        b=STqhrjGFbC4sUILxrQHMrUoAAmx7t9Kihunp4hrfiYzuB8Wfcy/AsXr06eQt10dc21
         ZgmYuqw6BjYWgLutfo83N+9LSVIRf56Y53wgtZWy+KpYv7NiLJbtQKY3AEAHPAzFVBOw
         IUM6zOqmFy7lxF0wyN+/ybVRE6LbSuf0J1TBCeMNdeXNa73gp1d+2G8OsqMq6gy8Uxlf
         X7wIugsTt9yI0KMT1v5OaNnO0OAPt8zOQbr1065+BKhRbpTbB4i7fJ2L646UVxXqsmiW
         u2Pblot+fnLqz8nHJEo7WeSAWiCNf8mEeeO4ZMQyMK9sDaPQwV2Edfb6Lo0JtkFQ90sn
         x78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046336; x=1796651136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OwJlq+ETTtwaKtGudHR2KwYewepFowN5etZUzVUTe6M=;
        b=dJJX1Y6FsEob8YAHbh5StEEYBM2zjFDuDfP7CS+Ve/i9aVV4AkFpIu9MK5atBvNq7G
         lVRMtODGujq+1zFYsL/XYIKVT/VOF/PjbDpVVy4jZ1onX5N213OK0JR81oWYiDgnUN9y
         D4Bt9LRHv+JASyoC6v8aJnIE4zJCWfq9LlQAn6eW1uah/ogkINmerM7Ha527i5yP2RQS
         pRF3NL3srL4jMgTcE7esTwG+LbIRIyDSG1EiZ/xGGAZ3MIRodCGZjNheGOkw0SBXUApp
         SZcxMcrufqky4GduVo+AakGRerlgLSjInbkEArQ+yfntup7WlOijRRYOUkWxtvv++xK0
         BynQ==
X-Forwarded-Encrypted: i=1; AL+hErGM40C/+FZHEXNdOtBCDldFfjhypoCy8RlwAiavgd5f7HrOWXJ6mc1S5JiGKN5DgW+w9cNv5/s0bctskhA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ThWUryjgv+biQX+ZWiOM5wp05JNY8gZhB1epvEt7wDl0IuQYu
	NFcE0XxrnSIdtF1uzvY0zOGr4w+0hfUs+IsjAHAKsMLt2L7Hvx7nwM5zuISSuRZ2TWdcabz2Zvd
	hYvOFlRh2B8yNF+EQKd/SwOcD5edejtE=
X-Gm-Gg: AZFdTZe+EFMW/x6ckADQV4UBai39xccd/XFF8vQv25o1UL4kakINkj5ypvJtcnOAzZc
	pnsaKApDjG4CL72z+00jnNbGqNDcebbyhw1Kmtfb5nsa44fSXJgfoERfFp1PTHRzuvqGIdyZZwd
	pmnI/KI7lSeVcUZAC1o0XtAiVobqzB9ic/sef0LoxxtZ6Z8LWsvHi7xVAb/HbzeN7lzjiftzqum
	uLxOMECmAA8YPGdWBZCIrIqxJtzS55Vur3HT126ubAKf8Y1Km4k59ada61WIJzewXTeVqsRgXxe
	7UASUUrcUF5W14Qn0naslsXuZbzfv8PJkRu6gKKaKvQc5xpqPPduw3CNeLPGgoOnomThzKepMfY
	EPvqiQBezL4xMcFUFymUl4pHxMDTJ4J2Zvd8/0tCUVpNZ8KLmAaoLiec4pqC8aNPvvtp5
X-Received: by 2002:a17:906:c114:b0:c51:baf0:f9a with SMTP id
 a640c23a62f3a-c51baf010eemr1200846566b.15.1796046335553; Mon, 30 Nov 2026
 05:45:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129101955.939-1-rohithmatham@gmail.com>
In-Reply-To: <20261129101955.939-1-rohithmatham@gmail.com>
From: hyeonjun hong <hyeonjunhong330@gmail.com>
Date: Mon, 30 Nov 2026 22:45:23 +0900
X-Gm-Features: Aa3M54oHpktybik951vfQU2rTxmoSuePAhQnSAYYeESmbNux1IZNZ8aINao7vD8
Message-ID: <CAJSoZ=YRO+RaCRxQN=47eEPB_n1asFdqanmkMqQfuEQ2+GWhBA@mail.gmail.com>
Subject: Re: [PATCH v7] media: siano: fix URB work teardown
To: Rohithmatham12 <rohithmatham@gmail.com>
Cc: mchehab@kernel.org, hverkuil+cisco@kernel.org, duoming@zju.edu.cn, 
	akpm@linux-foundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+0d6ef2b7ceb6014d756c@syzkaller.appspotmail.com, 
	syzbot+9fe09db3795456e0b442@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 02:19:55AM -0800, Rohith Matam wrote:
> Fixes: ebad8e731c1c ("media: usb: siano: Fix use after free bugs caused by do_submit_urb")

The URB_FREE_BUFFER line removed here was added by 564246fd3ff4
("media: siano: Fix coherent memory allocation failure on arm64"),
which is in v4.17, so that part is older than ebad8e731c1c. It is
also the part the 9fe09db3795456e0b442 reproducer hits (see below).
Should the patch carry a second Fixes tag for it?

> -     wake_up_interruptible(&coredev->buffer_mng_waitq);
>       list_add_locked(&cb->entry, &coredev->buffers, &coredev->bufferslock);
> +     wake_up(&coredev->buffer_mng_waitq);

The v3 and v4 changelogs explained this change, v7 no longer mentions
it. Since it also affects smssdio, a sentence in the commit message
would help.

I tested this with the syz reproducer from the 9fe09db3795456e0b442
report, converted with syz-prog2c (procs=1), 90 seconds under QEMU with
dummy_hcd, raw-gadget, KASAN and DEBUG_OBJECTS_WORK.

On the base commit b4e3c4b6a36f:

  WARNING: mm/slub.c:6855 at free_large_kmalloc+0x10a/0x160
   kfree
   usb_free_urb
   smsusb_term_device
   smsusb_init_device

  WARNING: kernel/workqueue.c:4691 at enable_work+0x242/0x2a0
   __cancel_work_sync
   cancel_work_sync
   smsusb_stop_streaming
   smsusb_term_device
   smsusb_init_device

  ODEBUG: free active (active state 0) object type: work_struct
  hint: do_submit_urb+0x0/0x60

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave
   smsusb_submit_urb
   do_submit_urb
   process_one_work

With this patch applied, the same run shows none of these (76 probes).

The reproducer only reaches the probe failure path
(smscore_start_device() fails), so a disconnect while streaming and
the abortable wait were not exercised.

Tested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
