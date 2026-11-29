Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992855;
	b=Qgjkvchbe1El+uk6al6eA3Sy7bmT3GKZMtQ6B3rwYBMp3fQScNPqonTp9j9cAeh9WrN5
	 qYF/HnBpbh9iqtzUhpo04NmVnLuoro9bEJLckCfYoJjPvuiTABLl5fwLKPNbkDpyNTMHF
	 cGT6VYg0KlBGscZ3UpYARNNPRd8jyCvhdDUEeAlmDA9dUxVyh4Q9Kx3CW7dytmEfdwUTS
	 HSFnvuBL50fRsIGRMJt5veBhdi/GzFWLfOuBeqK+1weEClZzMUqYjO3ILPSf4lPkDKP+O
	 Ybq3QUSLa7O9eCWItjGgaVNtlTsmqKkUo8NqXtIUmZ7nHLGFyGcV58SfQdHq1BKUXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
	b=ROZSdBK4I+Ik3TrrG0yyKtD3YUmFBzefFZKp95WcSSFnM6lsSH8Fsv3SvlYjbuCwRi9R
	 20EueRBh+7LifF9G6qdzc8RoPYE9arIyRa3HXN1vVdkUmfpumuFkpeqgrkKYLnbaHtqgI
	 ImVpT08HR9v+/0xgeHx1IuCsrxRBa4p72p4HbFl7mZ54ZDuAa+H89swx7ApLPXIAvRqpT
	 +Ev8yVhpVCK7so80OBC3Zw+5BQk+U5yd4yi0n5cA7rJOtAVMxQSUFZA23bZYiHqvIxAlP
	 cBsfzIdvrObnBjp2t74d1QYZXtmhviSKKXMzBUNJdH5bHP3DnfZrUWzGzFbOcX3lGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA65606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA65606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZ9O2CXT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so65784215e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992852; x=1796597652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=BZ9O2CXT+iaKtnkcOotg+4cRm1WnyuBo46FGPjldaVfmyHNkkhM37OyCDHm0FrxUU4
         wkpuymtVaTAHF3Q+yK6aiG7RTn+c73XIvVPWL7TTmJbbaswrxHKW04N74x2Pt5HypFBp
         PISRaPFufT3p7OPpj1x/8nyEIHEw64xfpQFXqzhzwL2MoCz/kXDb3Det/sbMx6OWvQTJ
         ghRVRnhHVkuy+ScsMY5uBgvf/N6uKYgVfrMHgg5+22i0h6axEHjjJfx+/SB4VILHOImD
         mU9bvVpOuQV+xlYX/M8CiuOKLSAoH1isiw6hV19wwjOCHdz+kZ9lUFq7e+kC2rgKKeAX
         vO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992852; x=1796597652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEbVtc13Scdvx4MIT3/b3Az4jy3aY7nc7oIYdFx6Cic=;
        b=HrRECZNe4Fbb4m6Iq9zzVaF1qPET66ci7ojCTzd1PG8rxCIovVLOYDx+LnBRHgxN8i
         exotyS4cKdZ6h3zitd1d4wK2GVKlK1/ib6TAUfUH5u3waLohkwdITeb2ENfhonNncJHU
         j6WyaSG4tU5ErmoHCTKU4igJmbu3Exk9uQSS4zU32FeuaIHlKs/HyuWzka6KOU62OXWE
         J2fJZgHPxaTgBy5Gi5SSFHbLOyT+qwHoIM/lvgRxlM7tN/Qkvr4nvZFoerrJSExvCmyT
         vKI9VfpghtaTSPPTap61kDyvh6IHyx6dDjLCpwGcRp15tbFOt7fDNTSnj4A73nwvSZK7
         ZyMw==
X-Forwarded-Encrypted: i=1; AL+hErFCULVdqL1AmdKTTwnqxaEIbPhp15/JBxoUDfWMzyXRF2vqLnJw3tB9vwfW2oHWaEIJZrXYHbb4h9ZI5/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RPHJkXIFAdjapZCkry0WM7WLOxRTf48Cci9o42RBLEMaBiANC
	5g2rO8NpJosM2DIEKoBEwXCMFc8Wc2UE+ScQGAStFjxrztXz8vabwDS/
X-Gm-Gg: AZFdTZfTQtsA3Yf/yFs1KrttuWAV8VmDDSx3qMVXIbCcrF34+khVPaK0iavq3YyhcNE
	MTFGhk4+mLD67Jo/8OzLluCvpLxydPeQpw0oQOWZ1trzrC0myodB8CNWr7UzHcSib51MviaQPXo
	vUrs0+/tiOiT7rLTeOp9lD1TM8lzlGsGcq3Qn40ZnyrLkglV4R84qHd86VQW2gfVMERPFQi92ia
	Al/8JOeDFqhZZz6g0schQeBJ/hAsSiBSI91PUde221PRGS7gMWpGbIe6CyQeLo6BE+oiozjJDwJ
	Wi2LFkQ3MvoCTG6Xl8wWeW1Q+5hrwa9F66L6KvMV3agmkrAyADVdt9ze0u5fqDK1df8IBu3TNH1
	m5dYDynr1Jn/xofeT1xEq6xL993ddSEvCxLaBTJRIpu6gnQR58lYD4vYx+Z1mIienDZQea5mX2f
	m5Fr/lnaMeSTj7heSxZA7QGj+R/tZExAwQx6K23TAowDVtQb1SQ/RGhAp2d+9pPnRBp5gWEk1q/
	Udhobp24joPm3pcJG0cXyPSZbpfI1fIkmu3BVbuGz/23P1H4EYlxjDk4wMbWkIg4hquNI98Jv9h
	DZBdpub98wTxmYyV/zV5wwnHH3bIwaoLv12oJDPpp+mtwHH7tg3EEUE/6784bz+LPoTvsPgJnxh
	NbTkl7zRGN01iwyUKv6soR4sNWkLWyCUCGHamv1CDFcaKjM0E3OYgMU5AFOzg+rervgb4xOFm75
	ZKoiGG7OyKc9fqewK44I9BGclpJptdqQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr670657395e9.22.1795992852270;
        Sun, 29 Nov 2026 14:54:12 -0800 (PST)
Received: from unknown748F3CBA5068 (dynamic-2a02-3100-a047-bb01-803a-be9e-8fb5-20e9.310.pool.telefonica.de. [2a02:3100:a047:bb01:803a:be9e:8fb5:20e9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm61855325e9.1.2026.11.29.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:54:11 -0800 (PST)
Date: Sun, 29 Nov 2026 23:54:10 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	peterz@infradead.org, linux-kernel@vger.kernel.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, paulmck@kernel.org, boqun@kernel.org, shuah@kernel.org, 
	kees@kernel.org, viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, 
	oleg@redhat.com, bestswngs@gmail.com, xmei5@asu.edu, xujiakai24@mails.ucas.ac.cn, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH 00/17] sched/mmcid: fixes for execve, mode switches and
 affinity
Message-ID: <awyrCYBrJS-CuBE8@gmail.com>
References: <cover.1794932121.git.mathieu.desnoyers@efficios.com>
 <87bj79s11m.ffs@fw13>
 <20261128192202.93895-1-kmehltretter@gmail.com>
 <875wxgshou.ffs@fw13>
 <8733sjs408.ffs@fw13>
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
In-Reply-To: <8733sjs408.ffs@fw13>

On Sun, Nov 29, 2026 at 10:48:39PM +0100, Thomas Gleixner wrote:
> +	/*
> +	 * Remove the task from the MM CID management which is associated to the
> +	 * original MM. This is done here to avoid leaving and rejoining the MM
> +	 * CID management _before_ all threads of the the process have been
> +	 * terrminated. Doing it here guarantees that the MM has only the
> +	 * current task left.
> +	 *

vfork() and CLONE_VM without CLONE_THREAD breaks that assumption:
de_thread() only terminates threads in the same thread group, not other
tasks sharing the MM.

When execve() fails in a CLONE_VM child before the MM switch,
sched_mm_cid_cleanup_execve() modifies the shared MM locklessly while
the parent's threads are still active. Allocation-failure injection on
x86 KVM hits:

  WARNING: kernel/sched/core.c:11198 at sched_mm_cid_after_execve+0x309/0x3a0

Could both hooks move into exec_mmap() instead?

Leave the old MM after mm_exit_exec_release() and join the new one after
mmap_read_unlock(). The only failures in between are killable lock
waits, which require a pending SIGKILL, so the old MM never needs to be
rejoined. This removes new_mm and sched_mm_cid_cleanup_execve(), and
avoids holding the locks across irq_work_sync() and cancel_work_sync().

Thanks,
Karl
---
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -857,6 +857,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
 	mm_exit_exec_release(tsk, old_mm);
+	sched_mm_cid_before_execve(tsk);
 
 	ret = down_write_killable(&tsk->signal->exec_update_lock);
 	if (ret)
@@ -909,6 +910,7 @@ static int exec_mmap(struct linux_binprm *bprm)
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	sched_mm_cid_after_execve(tsk);
 	return 0;
 }
 
@@ -1853,7 +1855,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	 */
 	check_unsafe_exec(bprm);
 	current->in_execve = 1;
-	sched_mm_cid_before_execve(current);
 
 	sched_exec();
 
@@ -1866,7 +1867,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (retval < 0)
 		goto out;
 
-	sched_mm_cid_after_execve(current);
 	rseq_execve(current);
 	/* execve succeeded */
 	current->in_execve = 0;
@@ -1885,7 +1885,6 @@ static int bprm_execve(struct linux_binprm *bprm)
 	if (bprm->point_of_no_return && !fatal_signal_pending(current))
 		force_fatal_sig(SIGSEGV);
 
-	sched_mm_cid_after_execve(current);
 	rseq_force_update();
 	current->in_execve = 0;
 
