Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289756;
	b=pp6Xia9YmWPlNr6Ng2k0jCur+09+tRO70RLIBtdGtoMl4Ue0ljcbljNX9MGv7RGrUZYF
	 0DTdOwUaUByqgCEFch3YSsLraz3oIOxRJ4pngyIH4v/sKhxFpbETyHUeIJZjBXNGhaNTW
	 gy7uRgXyD6/WKxCzgqysZNhlbkfwqDLzGF3RZ1KqT2D5SOYNP2TVdHbsnYn19uNJz9/v6
	 cJN9ptNXrG4z1SA8xYd0VKpPi0PA743k9+ScXvpCFEbIaGuQV+pjacgqNaZiJ2dO62Qqo
	 xQPUTRjuYDW6PJhwNafGylOLXUzPoyCVzNxnSyAuD8+6Oe7O+Ub2ZFXZoaaSYHaISIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
	b=Ad8WDFPqtGQ394tCHebCV3h5ft5gBH+L9IOOrEo9kVGLTuBGwwrFyplvj3JRlDJ3js3E
	 itN1bkSn+KvR+gmqSMvlsjO3T7wTcPTpAMqkloQ7o+/DEotM0Pc8uTEkNduldaijrjWjI
	 y6n0rKSjV6l4Dlbuwz2CBe9En6+I/pR6j0L7CcWhNy5RMtRSQnGCmKUtfiekVrq/0eTwy
	 HoWv+B91XxC3qoeDRxFJFSdwQV/zH5G5PZFThrkCqR5cmU2hCL6a4b6lSzhEnKeWQw+/n
	 sNAzCzcaLXK0FMLlgbb+WkQ20L0D0FZckvJ0bZx9yVMBmA30m7+NkInPu5ycG6LrpSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hFSiT95m;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B995C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B995C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=hFSiT95m
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5578d07096so85991966b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797289754; x=1797894554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=hFSiT95mAbc7g6hC+bjwbyT1tL0qSg0KQqzW3KYQLUQdVdBMlzmaYKVT6HMWywKkGC
         lK2q8OJtRoFdU2YnaXq5qhwK8i7eJj7dm62DFydxpAFDhqimQvZqOQHm1pzHEy8EAOPt
         jrbYWrnh4EUjBl7g5ZRuKausf++Ei0tGdb67s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289754; x=1797894554;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9vbM/xGR3d07mmQandtqwykeaPqAPwykANF27ZFwo0=;
        b=0q0qdMDHNOzfbsKeQwiQT1CsatuhpIaSBjI1C+jQSvvjFkp47m9z7zs8YcM1Ns3dnv
         lXxEJISx/dcpuoT6HMnrNGmYzJoTBCei8Uh50R+VYfo5ouhutRqeiT4d74132gqukvjv
         i3DXaak/q0btaFT0TG2Od9moIUYDqYpiap01D6Hd1y24YO8rkqZrmsKbrdzfvbzQFPtp
         0+nNRkEwPnxzamhPIqio5ewDW5epRSVfENV7tQ4Z+MRRO0sobqPdv94GcofwiBoa3EAB
         IItM0n1yLGW/3FdcLUYOgPWbIH8OBCn6NPSOJJv+IxHnOxrHbrirO/XNhUDRZiynrARU
         3gpw==
X-Forwarded-Encrypted: i=1; AL+hErHBNA/En1Bxzto+jpF6RQhrRXcJcyATFXYabTZn8bXCsgYxrg5hSi5b87yHj+Adi6pmt5dWTyUcdGVh8FE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FTEyfkujQves4SXi1YIkfbjUiOdmyR/sf3pMdUZ+mTa5B2hwX
	n4mt2hkCSdcNgnUP6fMeSM3km12hPuY+yCgUhW5iG0E11R3gjCrsmbrM83tokdv9IjMOyrf58Ei
	D6KVfq8k=
X-Gm-Gg: AZFdTZdAcH8VZegoe2Y8+9+/FnHQKocfSDn3MCjVcH0TyH3PL7rRrFpk6TDySvGNzin
	1uvabsQ2rFiGnyrwYvLscwOt7QABcnEUai8Xzut+Pa8aNI83qCjz2Ug7nZmCjnY6Dwwe3RIyptS
	Vg3SlXPmuQRrrW//Ra6zVPn59T1zc4jBQJ2cb4CYK+3HDqBUS6UfLORGK+IvnutCuledykSj792
	DdmK7RPz9Bg973MpJ2miy0NdFvuBusxl3nXyQTZ0CWvWYvwKvwAU/lvP74XswR8GNTNMXkDkGaI
	MhrjM66GSRiQ/uC00Uw96u6cIY7dY3hCiH03M+X8RGdPSuXNOGKrRH2VnfsbJ9dEeC4GlaIOj9D
	/HFmW5AVjq86xxLj1+P7M2Kcn5pRE9AvB2oLjN7yco+A1Epr52tWA+n2vnr1S6tNXhGJK9JUskV
	wBShgsgfLbnSU6C0TwMGOeQWKKqMbTB+WFAgbYAcK3XPP++x9+y2ZXvwxioyRKdYHS2mqK0JjN9
	3cNVUreuReo3okHWUcoUv3bl6M3gC45g0iCo+2bKOHYiIYQ00Qdl7LV97ya90+uSNuHBi/Ggbl7
	2QQB7exfz4eiLGi5ENhF7pfMIecfm3wIXfuAm9o2NUIPd82UwhJdnBmY4pYwO0H3w531222ETMy
	3wd4=
X-Received: by 2002:a17:907:800e:b0:c55:88ad:b5 with SMTP id a640c23a62f3a-c564b36ea43mr25125566b.19.1797289754078;
        Mon, 14 Dec 2026 15:09:14 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5651091790sm4168666b.45.2026.12.14.15.09.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:09:13 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso994720a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:09:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZAp3wcQOfiNURTd37Hid0GfU/chA0EN2LJRkF9CjF4BxviyDRBkN5Ccen8MsABo162GJ5NntkNurU0/M=@vger.kernel.org
X-Received: by 2002:a05:6402:c742:b0:6bb:82a:eb9 with SMTP id
 4fb4d7f45d1cf-6c7c5fdb4c5mr292523a12.5.1797289753457; Mon, 14 Dec 2026
 15:09:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
In-Reply-To: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:08:56 -0800
X-Gmail-Original-Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Gm-Features: Aa3M54rrlXzloHepkaK1TiTCyOO6FWyUhzuCTx_wc7LfB3WdzqoVKydby9lXH1k
Message-ID: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 14:45, Christian Brauner <brauner@kernel.org> wrote:
>
> Great, if you're doing this I'm all here for it.

So the first prototype was a fairly simple python script that scans
the whole kernel from the git tree - so you can scan different
versions without checking things out - and caches things by git blob
ID so that it doesn't have to re-do all the work every time.

It takes under a minute to scan the whole tree (ok, my git tree is
always in memory, so no IO) to generate the cscope-like list of calls,
and then a few minutes to analyze it. Part of that is scanning can be
done in parallel, the analysis is single-threaded.

It took your known bugs that you had mentioned, and verified that the
tool found the bug before the commit, and didn't mark it afterwards.

It follows the known operation structures, and also knows about the
special seq_operations rules.

Let my try to make it a bit more generic - right now it was *only*
looking for that namespace_sem -> user access pattern. And as you
already thought, it didn't find any remaining ones, at least with the
normal call sequence rules.

(Note: that tool does not find stranger patterns like the ones we have
where we do token pasting to generate the function names - things that
tracing and bpf etc do, for example)

But I already made it find a few other global locks, notably RTNL:

 - getsockopt(IP_MSFILTER / MCAST_MSFILTER): do_ip_getsockopt() takes
rtnl_lock() and then does copy_from_sockptr()/copy_to_sockptr() on the
user buffer. This dates from 87e9f0315952 (2015, a fix for a
lock-order deadlock). IPv6's MCAST_MSFILTER takes only the socket
lock.

 - ioctl(SIOCGIFCONF): dev_ifconf() =E2=86=92 rtnl_net_lock() (which is
rtnl_lock() plus a per-netns lock) =E2=86=92 inet_gifconf() does a
copy_to_user per address.

 - ioctl(SIOCGIFBR, BRCTL_GET_BRIDGES): br_ioctl_stub() takes
rtnl_lock(), then copies the arguments in and the index list out.
There's no capability check, and the bridge module is autoloaded.

 - With ns_capable(CAP_NET_ADMIN): the SIOCADDRT device-name copy and
the ethtool setters. The capability is per-namespace, but RTNL is
still global.

So honestly, I think that tool is *already* better than hacking up
some random lockdep test and then running things to try to find them.
It found exactly the kinds of things I mentioned: random ioctl calls
(or getsockopt) that may or may not be things that then get run in
testing.

This is why I like a static approach: it may miss call sequences that
it doesn't undserstand when the code is written to be too grotty, but
for the kinds of things it finds it doesn't require you to know to run
them.

Look what it also points out based on reading your notes:

 - exec_update_lock: proc_ns_readlink() copies the name out with
readlink_copy() while holding the target's exec_update_lock. name[] is
already a stack buffer, so the fix is to move one line after
up_read(). Christian's planned lockdep marking of this lock would
splat here first, so he should know.

 - cred_guard_mutex, a regression from this year: 4a9b16541ad3 ("lsm:
hold cred_guard_mutex for lsm_set_self_attr()", May 2026, Cc stable)
wraps security_setselfattr() in the mutex "just as
proc_pid_attr_write() already does". But security_setselfattr() does
memdup_user() internally, while proc_pid_attr_write() copies before
taking the mutex. So the locking was copied but not the order. This is
exactly the "people keep reintroducing these" problem.

Let me see if I can make it something that would be usable in general.

               Linus
