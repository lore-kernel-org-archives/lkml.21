Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093072;
	b=Hk1yuYnM0QXUjHxoHGffT5JcnCzCdYQTXiAnajScn+liIWkzlB2GwABcyJaIrNXf+9Qr
	 7B0ZM4qrgYGEOMRtzvCzaz6s4r/ASL31wz8Z2k63H38RZIa7m8EHi9rvC/NqC+hTpt1sX
	 aXeuZ3riQxDX+fxavQbV2BTrpEMtV6KVesdrwDHEbhZK0VZIKg0lgBJY5T/WgqA/Ra60s
	 AIl3jR+t7hcDQYQHAr2+TJ+Zr6ulihj2uj/brfDWgIl/bcu17sK/M0LxuiE8lRy1qxp/+
	 XhZI3ThHpFzgmx0NcyDrNmvVJeB8H8vroHCNhNDF2cDK9oJjQeN/pwjoUZcjNgGmMzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
	b=jnBeuFXBytGv8ie/fTw05IWsci7ZB/GMKPZ4thIScaxT7dAu4hBb1bCQtxnkvgxA+zjV
	 gYuMUO378JPZuRlxLIPejtoBKIAAHK2mxhAs1RcE9lLvxQZ2mk7wfVz/OaTN44BoABcKF
	 HqHAANgtoSnZQ9HDBfHn+jdkPG+sJvvhGjDe8hf09iVmAIOcqddSZsIgNZw/JQoWI+ZM1
	 4ZWSY2B2eQWcXvbKdcpzZa+ARkjBL3GCeqMVvd/K/zHSGseJKH2LnDMDh2XfZn4h0Mt+t
	 9XNpjvUwYiT+kPkJ5//Iut84n8Wzl1FFbQ1cFnGfmyJffUuyYSyiZGt3BffwMnzQPig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5029B606A33D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5029B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHUZKKv8
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so5036370b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093071; cv=none;
        d=google.com; s=arc-20260327;
        b=WA3j/sJU6ph2O1i16MQjQyP+dG1crbFOyT7UfOrlGtB39iuHnINDtZOW5P/Ff/pTrA
         Yb8gyPM+s+Z7TQA8NbiS369d1fXgD5fV7wLrhE8huxzqdahCrhI1Rn97SVEfVMVYPnbm
         u1aL+GOi74AkinuXs71reC8Jn0WYMGK1vCApgjRuPZFVsAFhEwlTv24wPClSJWeVgpVS
         kgMSNM8wdLkbqXu7rRraLWyRTELaVs/kPrhim5DJRzKmo87R4IB5Gtv8iuzRhrAnelb0
         HwGfdTHsD/uWW57ar9Qi3E/IR0xpEx111MjMV2Z7mr9pA8Fc5GdbgYWROcl0Ruww6OtO
         Zfbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        fh=J2IbW0KTy7byt+gmpgy62DUHd1hsz7GKTwXC6Rsr5sc=;
        b=Z7G6GfiDg4Bb380/5giMSEES2okfZhHnRXt3k6azSGEVuJXcJ8Hcxr/xtEm8mZz/KS
         /wZrjGWKSrZQSEs5ctKxqtQ35SyC00ynVfsuEcHymbXBmxMWJsSQVnjRWC9sFO1DEyGi
         WiIdfm+CjlJN6TuI0zurIo5oZY7Q4Fp/fjg2deMgCmbGLB9jtsGlT+4vokjQ8ODDu0HR
         TZ6FshpwGtAe67fhKDBJ76S07QQXxo2ZWEitKxG8OLO07clijtOKovDt+VR8BJ29mJhC
         OTqht2GOyGhyUi4KHeAdAWkvfG3R71Rp700Nvin+vMZw9souoEtK6intoZMWnicKdin+
         Tlaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093071; x=1796697871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=ZHUZKKv848f3JLk4R5CWcJSKKqV3X17NJ8pkxUxuoKjYk7+I0/VEYDuA1A4qs4W3EG
         VwcKqELMnwFQ8YOxADdBt1eI0Bsht8oGp75y5c2pmmpFRj7htefc8N5Z4OrSaDiVBna8
         W4e+vlL0YniJ5rqoafzFex4ZxERGYiI/VhP/6BxNqvC/78yRsyuWdkrsh+Zjg2M4vuCN
         5pKoyQMfNl38kAyD4KDIqM8r0KQMcAvl/Jbv2fW7uN1ap2Kpr6fdLgzX6tsUS6e6c5Jm
         3EhYVmuqJi43/u6/nuRUH2Hr/ZNfNgC7d8YeuhKhF+mWuMNJ1M+UMrgmIRzRG8yJzqq+
         p8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093071; x=1796697871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0JpcHIEfOFbXRpRSjKllhV8mPUYk38xoen/bmJCX6Q=;
        b=jP5FzZTlXbfSO68pceJDduz22KorLOZ5M5fN1OKVl5YjAlXQdv90ayDTVQM+OxX6At
         epl7jsD9Mn37WJkI1gLDi9xoXONAUQpeUvAhUvsLhtdp5+iFktAm0SvFw3+AjaV8RnT6
         QeiL1+4hAvbhqeE3QJHa7WbkbdqnPs8h8es0xGuLsylzRIE0KHfOuAB9CNHaSOKfx0xk
         yqCK/g5xqLo5bYx4mxFGUXOJGCWSRznMACh/Fi2P68Su1r4DZKFGuEdxKcBjqALuvxkT
         iRk5jDqttpyaySEQCpaHilwQ5Xcn/NVY+JAVK+p7iE2boppEyWC6HmHU1PUt6F8Swqm9
         wzIw==
X-Forwarded-Encrypted: i=1; AL+hErGl5xGdy1IpDSSsWaBeypurZaVNYP525cBS+KCfl71f78xslfgsbjT26NNOPd2Dv+1lCPy1Yz0k9wXsxcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X23zGNm9biq7KOMGDkNg6f5QEfbgSYzqya9rrPndLJPXsg1ni
	5lUIhiCP58Le5qf+CKHEKOJHdx3o1PpqdE9l1HL+V7yJAA6R20CfKkdL8wQG+CXdb8/MZ7i3hZ5
	XgNb/va5mxXY3NpkuyssRytwdd3blYyI=
X-Gm-Gg: AZFdTZdnEnwmnxA6DqS7EtSQ+iHDs6NziKpyi+m38alQP487OR4fDw2eZI1SMYxotWc
	cTkBo3wIEnRqvy+dgcQBz8VGwWxy1LVXn9fjaL0ifPT1yiOSI0zxeCvZLH8fa7DJ3rupHt5ZN2J
	ktlp1jYeKo2SjehSteyWZ+aZZ69sG0iyRmlJozrjZQgU9LnKYBJ77e3wbOoSvHG+z/MSNARE2Ph
	gcWLFXfSjTsEkg7fwlRCxKxGS74MijqnQQqU8K6UAy9PTMEHmPgwc9hZkmZ0ZUyaNLKGrthL6mZ
	jkUT/A02MG1NSYHJGP7GG2wtxWcnuLkUwjjg1xyJ1nPTG8C4W+JgczesQypYMM2/wyE97SJBmH/
	jsUrtKOFH4W+xI25ed9Rnl6n93EIPc54nDIyB+Opln1L9DgrXuNquj3PIGE8PHlaYKj/wtcMUdx
	BQY9d9RIabeeQFxeGVvUGYU9IUSgw2Axy316EPLVNgWwOXK18l3Uz9cpA=
X-Received: by 2002:a05:6a00:4207:b0:88d:8074:1a7f with SMTP id
 d2e1a72fcca58-8c87bac53d5mr29443553b3a.12.1796093071562; Mon, 30 Nov 2026
 18:44:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
In-Reply-To: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 21:44:19 -0500
X-Gm-Features: Aa3M54oDVfHCiBHAdVLquq9gYDjernPv5hSSIHz1VJ8kAku29NRbY1YJ-4a7Jnk
Message-ID: <CADvbK_cvH4Jn1B2G6HG1Eur5po75j2Y9dG9D65BYwpOfZE6VZQ@mail.gmail.com>
Subject: Re: [BUG] sctp: WARNING in skb_trim() on partially pulled SCTP GSO skb
To: Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:21=E2=80=AFPM Xinyuan Zhao
<zhaoxinyuan24@mails.ucas.ac.cn> wrote:
>
> Hi Marcelo, Xin, and netdev maintainers,
>
> While fuzzing Linux 7.4.0-rc3 (upstream commit 4405c18) on x86_64 with
> syzkaller, we hit a reproducible WARNING in skb_trim()
> (include/linux/skbuff.h:3346, WARN_ON(skb_is_nonlinear(skb))) called from
> sctp_ulpevent_make_rcvmsg() (net/sctp/ulpevent.c:728). We verified both
> torvalds/linux master (7.4.0-rc4) and linux-next, and the affected code
> paths remain unchanged.
>
> Summary / Root Cause Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
>
> An SCTP GSO skb whose "cover letter" head_skb has been partially pulled
> (e.g., by a TC/TCX ingress eBPF program calling bpf_skb_pull_data())
> bypasses both skb_linearize() in sctp_rcv() and the frag_list switch in
> sctp_inq_pop(), resulting in a nonlinear skb reaching skb_trim():
>
> 1. In sctp_rcv() (net/sctp/input.c:101, 120):
>
>      bool is_gso =3D skb_is_gso(skb) && skb_is_gso_sctp(skb);
>      ...
>      if (((!is_gso || skb_cloned(skb)) && skb_linearize(skb)) ||
>          !pskb_may_pull(skb, sizeof(struct sctphdr)))
>              goto discard_it;
>
>    When is_gso is true and the skb is not cloned, sctp_rcv() skips
>    skb_linearize(skb), leaving skb_shinfo(skb)->frag_list attached.
>
> 2. In sctp_inq_pop() (net/sctp/inqueue.c:167-184):
>
>      if (skb_is_gso(chunk->skb) && skb_is_gso_sctp(chunk->skb)) {
>              if (skb_shinfo(chunk->skb)->frag_list)
>                      chunk->head_skb =3D chunk->skb;
>
>              /* skbs with "cover letter" */
>              if (chunk->head_skb && chunk->skb->data_len =3D=3D chunk->sk=
b->len) {
>                      ...
>                      chunk->skb =3D skb_shinfo(chunk->skb)->frag_list;
>              }
>      }
>
>    This assumes a GSO head_skb ("cover letter") always has zero linear
>    payload bytes remaining (data_len =3D=3D len) after pulling IP and SCT=
P
>    headers. However, if an ingress hook (such as a TC/TCX BPF program
>    calling bpf_skb_pull_data(skb, 2048)) pulls bytes from frag_list[0]
>    into head_skb's linear area beforehand, head_skb ends up with
>    0 < data_len < len. Consequently, data_len =3D=3D len is false, and
>    chunk->skb remains the nonlinear head_skb.
>
> 3. sctp_inq_pop() parses the first DATA chunk from head_skb and passes
>    this nonlinear chunk->skb to sctp_ulpevent_make_rcvmsg()
>    (net/sctp/ulpevent.c:728):
>
>      skb_trim(skb, chunk->chunk_end - padding - skb->data);
>
>    Because skb_is_nonlinear(skb) is true, __skb_set_length()
>    (include/linux/skbuff.h:3346) triggers WARN_ON(skb_is_nonlinear(skb))
>    and returns early without trimming skb->len, leaving the cloned skb
>    untrimmed when queued to the socket receive queue (and crashing
>    systems running with panic_on_warn=3D1).
>
> Possible Fix
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In sctp_rcv(), if an SCTP GSO skb has linear payload data alongside
> frag_list (or cannot be treated as a clean "cover letter" skb where
> skb->data_len =3D=3D skb->len after pulling the SCTP header), linearize o=
r
> segment it before queuing; alternatively, handle nonlinear skbs safely
> before calling skb_trim() in sctp_ulpevent_make_rcvmsg() (e.g., via
> pskb_trim() or ensuring chunk->skb is linear).
>
> Reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> A standalone ~100-line C reproducer (attaching a 4-insn SCHED_CLS program
> calling bpf_skb_pull_data(skb, 2048) to lo via BPF_TCX_INGRESS and
> sending an SCTP GSO message over loopback) deterministically triggers the
> WARNING immediately on a clean, untainted kernel:
>
>   https://gist.github.com/ilidanZtormrage/3ac261e41d217e2ce1d3880a7ac22ba=
d
>
> Crash Report (from clean standalone reproducer on 7.4.0-rc3)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> ------------[ cut here ]------------
> skb_is_nonlinear(skb)
> WARNING: include/linux/skbuff.h:3346 at skb_trim+0x153/0x170, CPU#1: tcx_=
tmp/9402
> Modules linked in:
> CPU: 1 UID: 0 PID: 9402 Comm: tcx_tmp Not tainted 7.4.0-rc3 #1 PREEMPT(fu=
ll)
> Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.3-0-=
ga6ed6b701f0a-prebuilt.qemu.org 04/01/2014
> RIP: 0010:skb_trim+0x153/0x170
> Code: 5b 5d 41 5c e9 fe 77 15 f8 e8 99 1f 8f f8 e9 fb fe ff ff e8 8f 1f 8=
f f8 e9 40 ff ff ff e8 75 20 8f f8 eb d6 e8 de 77 15 f8 90 <0f> 0b 90 e9 ef=
 fe ff ff e8 a0 1f 8f f8 e9 62 ff ff ff e8 96 1f 8f
> RSP: 0018:ffffc90010bbf2b0 EFLAGS: 00010293
> RAX: 0000000000000000 RBX: ffff888023baa8c0 RCX: 0000000000000000
> RDX: ffff8880262f2640 RSI: ffffffff89b0c4f2 RDI: 0000000000000005
> RBP: 00000000000003b4 R08: 0000000000000000 R09: 000000000000038e
> R10: ffff888028ec2ee3 R11: 0000001801060478 R12: 000000000000038e
> R13: ffff888028ec24a8 R14: ffff88804d8de550 R15: 00000000000003c4
> FS:  000000002c490380(0000) GS:ffff8880e9262000(0000) knlGS:0000000000000=
000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 000000002c49e000 CR3: 000000004d768000 CR4: 0000000000752ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  sctp_ulpevent_make_rcvmsg+0x417/0xab0
>  sctp_ulpq_tail_data+0xc2/0xf70
>  sctp_do_sm+0x3b50/0x5e50
>  sctp_assoc_bh_rcv+0x392/0x740
>  sctp_inq_push+0x25c/0x310
>  sctp_backlog_rcv+0x169/0x590
>  __release_sock+0x3a4/0x440
>  release_sock+0x1e5/0x280
>  sctp_wait_for_connect+0x1f3/0x750
>  </TASK>
>
> Best regards,
> Xinyuan Zhao
>
Hi, Xinyuan, Thanks for the report.

I will also address this issue when posting the next version of this patch:

https://lore.kernel.org/netdev/112afb6053d880d08bc768ecc72853357240ce29.179=
5789564.git.lucien.xin@gmail.com/#r

Thanks.
