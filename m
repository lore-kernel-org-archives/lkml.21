Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239285;
	b=l2R8TuvxNPd6FtxG8M/erUYGJ1UWWyzYKQxj1o4wDnvtSATL5ehvwJINg91Qku8KQCbv
	 dzPVZzOgqtRDq+RmE1o79VS2WVy4+HouJsi8DN7B4D0wX+Ez5iiuMn/LrEB1hQZ/WMqqh
	 33Ms5NxLa287iV6oJVvTMj1Pp7R44fzXQccR7ADesTPbfKFIQBuJqLsH9QurTVKrAKHBY
	 nmTMjfu+P7iVwJAAr537rjyuPDij7RulJwmM7fzQRoj075zLjkqCS/OCC8Pl4Zm9aRCIa
	 Nhr/ywPIALDnE3p10B2mje8kGmZh8X3k5l2vmkVYzeCEXNA/U5k6oVhJXGCwyM/6uoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hKpJkvM+3YW2CduA+Jt1AGQdLpi9SfLhUWnj7bB1DSo=;
	b=I9pzYhlxmrLcCbGgorsOTHaTSlRUqT93yv+KLF1AcIUYagyCPohpfwHaOGCYZsO3aONP
	 n760ByZfOga6fsje+4Cnwjy9eAcGsdAenkaFsiR3KAvyT9CyRWy7d89GLCVHAaVGHXHfM
	 Ytr51LZSDNDammT70TQCUvgscn8c9VCZ4KDyle7bZA29QzJUo++dwNskMNR5jBjUP+loo
	 rICA2xVIJnIW6QXZbO00KSPAxQvLGbjqp0buq3YsLR5SXPoWvHjgdBH+mlnDJoVt/CvQ3
	 3kx3XfyGtNlbONxkeyk9jEnAlmDrJGYWIOmNj0tspj6j0YIgPo8CDHh35Sb/VO1Yeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csdhcfj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6C5607404B;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csdhcfj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264101F01567;
	Mon, 14 Dec 2026 09:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=hKpJkvM+3YW2CduA+Jt1AGQdLpi9SfLhUWnj7bB1DSo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=csdhcfj1snnbQg5lIb3nLsFNTBNbOUJ5KKlxe3PbpWHbEWLWWvFWRTfeHt3xMSPLH
	 TyNl8om3YmWxGh7srd0qE9DA91F86hpfh2BwPga1nQxQy26qEL2ezd79owgpGT8g63
	 4t/qfn+ycXD5GYrq8KLKqBabei4g4A1MrpO7NtQULHdEWHiCiwo657tdFu+lDvtws/
	 uQ1GEyUXBZHk9kIWjsk8ZYQCFK/HHqAcX8MSHcLjxPxIbGqOVp+L1kqHXIYO+XYMEu
	 RbhwumTLef3LHTPp5SG+9XoRSmGDZddd9NCdd5lyTzq6R9KD21CKuxxxps3sCg0Zsh
	 M5UyNyHyXZTYw==
Date: Mon, 14 Dec 2026 10:08:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Stanislav Yakovlev <stas.yakovlev@gmail.com>, linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: ipw2200: fix divide error when reading cmd_log
Message-ID: <20261214-xanthic-spaniel-of-realization-b77526@quoll>
References: <20261212034222.2876911-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212034222.2876911-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 11:42:21 +0800, Yuanfu Xie wrote:
> ipw_pci_probe() creates the ipw sysfs attribute group, which includes
> the read-only cmd_log file, before ipw_up() allocates the command log:
> sysfs_create_group() is at drivers/net/wireless/intel/ipw2x00/ipw2200.c
> :11669 and the allocation in ipw_up() is at :11130.  ipw_priv comes
> from alloc_libipw() and is zeroed, so from the moment cmd_log appears
> until the assignment at :11136, priv->cmdlog_len is 0.
> 
> cmd_log_show() only checks the pointer at :1330 and then uses
> priv->cmdlog_len as a divisor at :1332 and :1334.  A read of the file
> that lands after priv->cmdlog has been stored at :11130 but before
> priv->cmdlog_len is stored at :11136 takes the modulo by zero: the idivl
> raises #DE in kernel mode and the reading task is killed by the Oops
> (the trace below came through sendfile and splice).  This needs the
> cmdlog module parameter to be non-zero, so the window only exists when
> the driver is loaded with cmdlog=N, and it is only the span of the two
> adjacent stores, a few instructions of the probe.  The code is identical
> in v7.4-rc6 and v7.3.8.
> 
> Trace from the driver built from the unmodified v7.3 source on a v7.3
> kernel with KASAN and lockdep, with a kprobe holding ipw_up() between
> the two stores for 5 s:
> 
>  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
>  RIP: 0010:cmd_log_show+0x88/0x2b0 [ipw2200]
>  Call Trace:
>   <TASK>
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   copy_splice_read+0x2e5/0x590
>   splice_direct_to_actor+0x198/0x470
>   do_splice_direct+0xe8/0x160
>   do_sendfile+0x5a2/0x670
>   __x64_sys_sendfile64+0x142/0x160
>   </TASK>
> 
> The two stores are also published without ordering, so on a weakly
> ordered kernel a reader can observe the pointer before the length even
> after both assignments have run.
> 
> Store cmdlog_len before publishing cmdlog, and publish the pointer with
> smp_store_release() so that a reader which sees it also sees the length.
> Read the pointer with smp_load_acquire() in cmd_log_show().  The
> allocation result goes to a local variable first, so a failed
> allocation still returns -ENOMEM and leaves both fields at their zero
> values; the failure paths are unchanged.
> 
> Fixes: f6c5cb7c6f8a ("Added cmdlog in non-debug systems.")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/net/wireless/intel/ipw2x00/ipw2200.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> ipw2200 built from the unmodified v7.3 source and bound to the guest's
> e1000 PCI device via driver_override, loaded with cmdlog=3000.  A test
> module held ipw_up() at an instruction offset between the two stores for
> 5 s; a read of /sys/bus/pci/devices/.../cmd_log in that window produced
> "Oops: divide error" at cmd_log_show+0x88 (idivl on cmdlog_len == 0) in
> 3/3 runs, with the reading task killed.  With this patch applied the same
> run did 500+ reads across the held window with no Oops in 1/1 run.  The
> modified driver builds with no warnings at default and with W=1;
> checkpatch --strict is clean.  On master b3b75d4f18c4 the patch applies
> and checkpatch is clean; the driver was not built for master.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




