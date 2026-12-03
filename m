Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796257386;
	b=BK8L4NxwdiaBZR5015inEzduClohzU97ITHSnDcYQGwlw3b4QQyjkdXYdHZturoVQg6z
	 KQ79S59m6UabqtnBguoarwrg6p2wJTl0rVuvf1Z6pv7rLzwKSwmiMO6xTkyoIKlWZenfM
	 KWsKSMHsn1IOYOPZMo4vGbs7Njz5JUpEFj95BXqvvfGOwuDEX0ui7wxLi9eikkp07Kl+E
	 URvug6Cxe8snL3FBMqt6GamozVMXeD8j5bV+i6Oi0hrFv9pugtKRMkplouCL/Jn5ywsJS
	 R0JjTNmK6PzSTrpLlbi6av9M15TMqkYqeZmsB9MuiWnSwSfjj5rxBuTbXiXSXUQAAIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
	b=jonrNBP7XjKHRiPCyJOgGP+IZE0sQ3n596qzKhGM/dx2Gg+v1IJewmFg2t30RDOXfCvc
	 0CFylbyLOjG38nI+wIhFiWtFfWj16ItURtRUTMffd8Nzby0XTgHcWVCH9MQwHe2brCNGj
	 IY1DEZwt8NsgN5ro1vmJwA/jlJiXVoOwhZEOaMB4zojrVU2tjZZXbEyiWFSbFXEvVkT0U
	 GfC+QUe2ve4SiAGAOn9orb9ivheqLXEnmv2LVv7zejj0swTlMVUJdWkqjMYbjLyqMiyMY
	 +oF6icrU1M6Sag1twMu1j4qDnaB9u8TyN486HSCGJPEPaj3OR96jAoyt0Dydme8ty3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mbdu56a2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347EF606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347EF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mbdu56a2
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1488277866b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:23:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796257383; cv=none;
        d=google.com; s=arc-20260327;
        b=WyzpYBk8qFc+DWLPRqc1htxFepQeL70m/bG22QU2+o84SxdA8fwdqtf99v22dPeGvv
         DrQcNcaYg74jceIbQgtvuxsHbHlMxatC4aE5SOH78pMeTKSDef/9HctoxRUf5wZ6mhLs
         r+EXAMbjT3E6S1dV8xI0i7dizax3c9z6Wo2bcdseTHuXzScsqWUsuA3VmswWW1c+XWb9
         /PcqV43imcAp/0f6LJFiix1Q5adTtbBZaA3OSK6rgxNba2IH+0nZXXtbks2lge4DyYV2
         aJgUwOX2+U7JGbZWBsbrvVJELowwm23ZkxnrYyN3JYE2dxByN0N9ehjI1WUZuKwE8dO9
         wQWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        fh=lFX2rzwEJixXcs+RJDXxMvIParujwnCRuCHSwDe6CIo=;
        b=ByEA2Qf3V9a4y5KRhTJ/Tg+7k+4YjiaGJ8g7CBk4Lqy9/L8FcNgSMRxEfiyhHLWYsz
         gamVOeUUEL+aaWEtYpk4gKC2VlcfWDSFIB7BlNu7wMmm88jcAy9pE9QVaHWI6OzwtShU
         ps1BFH5u1ov2FgJhycsFTjYgdqQ1DGQkMxwdA5K/z0/AtYAb4y8V2S01sBiHnJK65Hui
         SFjMR19taBA8q7dD6BBxFKecYpOiVpJUg3ELCTFgKYFYnIpLwWRgjCzRqmjieOybvoj+
         R9RWVQF/CSr9x9GSIfrJekD9qawYNlEwl/BuRuAvWs51hB9HJc3b4aooBUOPYS0QxjGE
         yy7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796257383; x=1796862183; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        b=mbdu56a2CF24Sak1gzmtHeyH5iVcfgclhgBcmszUKcC5VCoeJA+RThZ6LZobEK6dpX
         p+d+CUWQx1fYUgiNJ6AVpG7m0I7sfi4XjDNkS07RdcpMp8z6Kkb2U57irCW+n8TpYmDo
         cdbhC8IXhrQLQva6aW+U5HW6cbB+7R/1JMlXZnAWinlLNbZxL7ujSDVX07e79iStsPOV
         ARca47m5rZF68Kwy59nNK6AO2AORVoWCwASpMarBjYP1ScHn4dYJOAxAjmQqO2x/ujfc
         HyL2j6/33zsHA9EoFfhG2mt0tikzkE/ie+O+QGgUOttAZLXUvAg07xCAxGyB1NLfaBbh
         omUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257383; x=1796862183;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lPlFgvhEhBOw99BZ8Od+CHyPMGL6/hqKERyeHum25PU=;
        b=pHmY/qd1HdJ2/v/+li+D6XvGy2rX2+n4JqKvF41kh7QRX1gWRnokSmnf6mEgpsui7Z
         zX/FcQX1ZYTviCrKsCdN9KxtUSRsgIbBMCqUH15iacvllDSgt9PFUOAJlaCURx4pPrq0
         tOhbIBbnzXL/c6fDAk35+Ba/HVDVz26/Qj8IrYhGYgiHFsFVw2d5uwDb8fzVkHkqnrSm
         RRPACeh12BpyjHAVJFDe8m2WxdjTgy9y8ymYBSgfbNToZHl2VBLgziM22jXGcLqsF4wf
         zty7V552cPwFP+yzfaCtzeI5jnyuiubH8kWBjGjYVh9WXomldPHja2XkvvnLY6PQbU9V
         Ocsg==
X-Forwarded-Encrypted: i=1; AL+hErFctZLDz7en1x2teemj/A5JNwkG6TrAlJFa6h+BLn6uF8PBcjZVtQIDPbSlnDBQnhpADpCe9ITEN2nVdEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0M0IHAVAOwvCTPj9tnwCqemAqfuMyx/hPPzdHLQ3nF6HKzdHH
	MrFOUmfVn6Y25n5DV1daWer99hauAjec9n9nrHBoxW7TGaVUDhB6M09kLo2cGDXUEcSII7zewnk
	aJicPZPpugk1W7+uO6890syrvFDvD3NgOcQJithKw5qnQM8V79SlKtvxJ3Q==
X-Gm-Gg: AZFdTZdtV7q80e4Xl9z7JFCAAr45Hr1HyX0CyoGOgVNEPrmB2RjaFz2ehKD6KwTClIU
	lQfV8qlCB2cf9F3xyFbBQNXJ2aMgrGtVNZ7wFR88SXuUQ/lBYwMZqg2gAcoPq4mzSFUBJRt9/2t
	/0fO4Z3hH19w7JsSa9utgRO2paErqMpHpbO9razd9WYH9fK+xglwsONUcakK/k4nDdjzVfcV0SH
	lZXIocofh8ZqJ5I0upECoCvrBVGG1OGGnwFSGYvI0u7YpekCKQJyn53AYjpAdvhwOlEereRppON
	DlgMmQdwfilVZbf8/jKVyAFaEoNXkhz7nMdmWRTcVi8lfYqm1a94V3nTXq8hQSSs32yt0O1jtTa
	WaheOZ8YqeTjDpjJKcHM4FB+kksZ86GgXE6KIIGTO+G8iPOFysDuNPRLvacnnYLKt9RW+lRY/pA
	iEeGPS3WjT/UKwLIGhZo10fA4TFao=
X-Received: by 2002:a17:906:8e17:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c518c15902bmr2422533366b.16.1796257383446; Wed, 02 Dec 2026
 16:23:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202045041.130195-1-kj2864@nyu.edu>
In-Reply-To: <20261202045041.130195-1-kj2864@nyu.edu>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 3 Dec 2026 02:22:51 +0200
X-Gm-Features: Aa3M54q8eNRHHk-iL0UDs-W2qaA4PITNnL1Nphb02023aHBmCOjFQ9bjlQmdoCM
Message-ID: <CAOJNxRKcWrQ1QjY8qWNn4ZXZF4F+oEX+sqHJaECGo5LuBsDZqA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	co+408fcc361565713f@bugs.sh
Content-Type: text/plain; charset="UTF-8"

Hi Kaho,

On Tue, Dec 01, 2026 at 11:50:40PM -0500, Kaho Jiang wrote:
> ceph_handle_snap() stores the unsigned 32-bit split counts from the
> message header in signed integers. Values with the high bit set become
> negative and, on 64-bit systems, cause the subsequent pointer arithmetic
> to move backwards before the message buffer.

I tested this on ceph-client/testing (3f90412e989c) with a KASAN kernel
and a test-only module param that overrides num_split_inos in
ceph_handle_snap() before the decode.

Without this patch, with num_split_inos = 0xfffffff0 on an UPDATE:

  BUG: KASAN: slab-use-after-free in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
   ceph_update_snap_trace
   ceph_handle_snap
   mds_dispatch
   ceph_con_process_message

On a SPLIT the same value makes the client decode the realm info from
memory before the message buffer.  KASAN did not catch that one because
it landed in a live object.

With the patch, both UPDATE and SPLIT are rejected with "corrupt snap
message from mds0" and no KASAN report.

> @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>               split_inos = p;
> +             ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
>               p += sizeof(u64) * num_split_inos;
>               split_realms = p;
> +             ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);

One thing to consider, since this patch is tagged for stable and 2/2 is
not: "bad" drops the SPLIT and leaves the mount writable.  The inodes
that should have moved to the new realm stay in the old one and keep
writing with the old snap context, so the snapshot gets overwritten.

I checked it: hold a file open in a directory, create .snap/s1 with the
SPLIT dropped by this path, then append to the file and read it back
from a second mount:

  f2:           x y
  .snap/s1/f2:  x y      <- should be "x"

With 2/2 applied the client is fenced instead.  The append fails with
ESTALE, and the snapshot still reads "x".

Other malformed messages already went to "bad", so this patch does not
make anything worse.  Still, a stable kernel that takes only this patch
gets the drop.  Could you either fence here as well, or tag 2/2 for
stable too?

With that addressed:

Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo

On Wed, 2 Dec 2026 at 05:51, Kaho Jiang <kj2864@nyu.edu> wrote:
>
> ceph_handle_snap() stores the unsigned 32-bit split counts from the
> message header in signed integers. Values with the high bit set become
> negative and, on 64-bit systems, cause the subsequent pointer arithmetic
> to move backwards before the message buffer.
>
> BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.c:815)
> Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
> CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea8b5861 #1 PREEMPT(full)
> Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: ceph-msgr ceph_con_workfn
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  ceph_update_snap_trace (fs/ceph/snap.c:815)
>  ceph_handle_snap (fs/ceph/snap.c:1057)
>  __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
>  down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 kernel/locking/rwsem.c:1632)
>  __pfx_down_write (kernel/locking/rwsem.c:602)
>  ceph_handle_snap (fs/ceph/snap.c:1158)
>  mds_dispatch (fs/ceph/mds_client.c:7298)
>  find_held_lock (kernel/locking/lockdep.c:5401)
>  ceph_con_process_message (net/ceph/messenger.c:1413)
>  ceph_con_process_message (net/ceph/messenger.c:1424)
>  ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
>  ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
>  ceph_con_workfn (net/ceph/messenger.c:1576)
>  process_one_work (kernel/workqueue.c:3495)
>  worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
>  kthread (kernel/kthread.c:436)
>  ret_from_fork (arch/x86/kernel/process.c:158)
>  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
>  </TASK>
> Kernel Offset: disabled
>
> Use u32 for both counts and validate both split arrays against the
> remaining message buffer before advancing the decode pointer. Use
> size_mul() to detect multiplication overflow on 32-bit systems, and
> ceph_decode_skip_n() for checked skips in the non-split branch.
>
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Reported-by: co+408fcc361565713f@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
> ---
>  fs/ceph/snap.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 54c022d1fd68..3a1b3beaacf5 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         void *p = msg->front.iov_base;
>         void *e = p + msg->front.iov_len;
>         struct ceph_mds_snap_head *h;
> -       int num_split_inos, num_split_realms;
> +       u32 num_split_inos, num_split_realms;
>         __le64 *split_inos = NULL, *split_realms = NULL;
>         int i;
>         int locked_rwsem = 0;
> @@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * child.
>                  */
>                 split_inos = p;
> +               ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
>                 p += sizeof(u64) * num_split_inos;
>                 split_realms = p;
> +               ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
>                 p += sizeof(u64) * num_split_realms;
>                 ceph_decode_need(&p, e, sizeof(*ri), bad);
>                 /* we will peek at realm info here, but will _not_
> @@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * positioned at the start of realm info, as expected by
>                  * ceph_update_snap_trace().
>                  */
> -               p += sizeof(u64) * num_split_inos;
> -               p += sizeof(u64) * num_split_realms;
> +               ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
> +               ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
>         }
>
>         /*
> --
> 2.43.0
>
