Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038800;
	b=lkoB6502847FjbHyev2NH2byy4qgCJQh1qNabvoJ+9eWjFt4jVHbxa9BlW4+6u85Lk8s
	 Jq/iNNhV7HgdgIl7iXN8cRMGQk9lFOIZyHr4dF1VYUp0BNNgalxtRsoQ97VDT0Mxdtny3
	 kEGUYXyxCN2pscusiqjOw9In2Uv7cjJRKy+NnAbwh07lxvk+7WqFkNcMYiwigTOYUtqb/
	 nJaf1ioK9nPxTitmFMsGof6JTdX1xztXMWatR7W8wy7ik3b4ySnBQidWZQrcy2erJIScz
	 n/rXieLso4xX2Ht+pGz9Gk4TzOlqW5DRfWLRC+GeKoknxFn1cj6j/tdEjkz3k+BR4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
	b=pcxuT1+2P25NOPeqeg4alGLWX0dKhK9rq4wXyX9mRoe20FE/oi9hP5crmFvuBhOfnFgT
	 dQItepGGdAn+lkRXUyhLuY1FuNc6WBQRIu2ew/1UmHr5D9qsbxg0DMfkgAvJ/wA7JmLlU
	 WzDlRCu8peZzB1mQYg+XbJ6pZAGhFIENIA5pNp2QcEa+lrNJiqzPbLL/7nM+CFXEeCisH
	 mKbsD7rzgxdDotzSrDyI2N/J+0kPfePPhK1rdbc400INhndiSDKgUA9JpVrpXRLxv4+BE
	 a1ceEDrl9veRcZ7boJfAa0g5aPAIvky2aSJX0uNwacwOz+Xekyq9ImJ6sN46UkIs3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SAxGsujf;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E08606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SAxGsujf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso1324427f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798038798; x=1798643598; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
        b=SAxGsujfymeVVOEc9L3+fVz4HNSWkqA7JuToXVrk3a7FhX62vzOzQCsUfmXy7NRolH
         JvuaVlbayYJHfrZDCH6yc1xiaEnajcdtcbvbfCRXSH4RC2gtD0YruNct9onKqPVwT+za
         U9uIvlO85ofGh7jo+OlOgPZfzEIxsA2Qwwby8RRY41MvVBVrM2l2rQ+7tWMcPu4eEUpy
         OO9/5lEOXgbPkizqn1nbrBTDauPpNfeMZaknskwHCyDZ3cIVuW1j1SlNs2kqDDpDthQc
         HIrlU4yPwKHunUBXgevj3kFf0aHGHsFrggA2DbKd+lF4AE8Q/UUM3YfqsOL34L7x8EAE
         69Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038798; x=1798643598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
        b=OJo9vnvN27ro6CwPXDcGpqUYaFydrApikCvU0x6QEssRry9kG7sbbEAKAFU+4oi0Jw
         s/qPIDbMeE/EWwoJDZ5SSJdd03jRiibFVe1IcM0QVCLcd2G9WAY5DY0myZmWUiRHp7Lf
         +KPBlxp2T5tJkOElsywOlxEVIyYBTj83i1uqFXOQFnTZzTPFkkQpjtZ5Ki1C+tUCnDm6
         jgPXzeefaOT/ffhQRLuIDPBP1muYHuP7FdMUXAVd+cgKWdByYFbQlGuZ/CHlqzZbNMlG
         0iOiFZqVLJxD/q0/308vx6WU95aDvwmfuN6kMUVcG0tpJhIsWSyvI2lyBgjhZ0I9UqJD
         /UrQ==
X-Forwarded-Encrypted: i=1; AL+hErHixU9x2YYxoraUIS2jn8I+8BUEASNNbIK+i50yU0BPYhdMvY5/4KbQUNZ/WbHmydnARaq1xLcGSwLGzZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHrDuXGTh8W0Q7dxrpVpZUCg1/pqbbbPse1A/la1vGhbSEqDA3
	0nYjSltkUVG06PYh67UMP/hVeTgD69eFBqsmQhahXa+pxoBN0bOjlbh/b8NDovDSMbw=
X-Gm-Gg: AZFdTZfraY/ToiEkW+9k3FHBxbLL2P8vWmAmgJfkkIzMsKeDquJRZp1UEMuEFSWoIk8
	ybo0FNmk6f3GfztNqsGx4cScJCTZoaJnVmh20hcbVb25VO59pn18nN8/9rvBAYX9nuj8EpRxGvA
	WkzA6pxs08dXruVpxt0qwuaTtf0KUkmMWQvK+PZQ5i26KQeTlE7OM5PKg/13AsMrcVljrG87RAZ
	FZ2cm4+fG2SMQ5q3gwCYQfnYo9aS/Xo3KUrhu25vgrIHvyYspWiHwQ+vVnSs6OopMnRYMKJ3ena
	Cag397/CbyjRnPhdmNoj1ct8sQdWtmZ9q/m4/m8SwQB7rbjwWiqXmYKiB3AbOw1Dasx3GQMW9w/
	imTijt13UFR0TNJgND6Cl+CoP+VRx2yAMnuYR2SMoi+Ak3sDW3caYPowcd3D6uirvcs/o0gm76v
	9g47fIdOiCGaLn6tyuRw8rA8sztgF1U6M8cEuchLSz0gkCaXZ00J8vuk5u+JyYYudMxmj7fD55g
	pS/g5XqhYFU3FhUqkEqErUe+Jc0sX7wtF+0IwE2Foo0wXbdc7E2eAX9Yra5Ds3N+aFZNaifRGRe
	4DKBEsZnSj6bw6iQQaD2SEDtxkFbWn0D3esYKikes/F324G3V57p
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr11131559f8f.48.1798038798422;
        Wed, 23 Dec 2026 07:13:18 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm4666131f8f.14.2026.12.23.07.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:13:18 -0800 (PST)
Date: Wed, 23 Dec 2026 16:13:12 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: Re: [GIT PULL] printk for 7.5
Message-ID: <ayvkYvMHUaXayMX8@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>

Adding Kees into Cc.

On Tue 2026-12-22 10:21:16, Linus Torvalds wrote:
> On Tue, 22 Dec 2026 at 09:29, Petr Mladek <pmladek@suse.com> wrote:
> >
> > - Print hashed pointers when symbol names can't be found
> 
> This seems broken.
> 
> There's a reason we print symbols as hex: not doing it breask oops reports.
>
> The whole - and pretty much only - point of '%pS' and friends is for
> debugging. No normal messages should have them. So trying to hash them
> looks like complete bogosity to me.
>
> I'm dropping this pull request as nonsense until further explanation.

In reality, I see '%pS' and frieds used at nearly 800 locations, see

  $> git grep -e '".*%p[SsB]' --and --not -e "%%p"

And many of them look like reasonable debug, info, warning, or error
messages, for example:

arch/alpha/kernel/pci_iommu.c:  DBGA2("pci_unmap_single: sg [%llx,%zx] np %ld from %ps\n",
arch/alpha/kernel/pci_iommu.c:                 "get_free_pages failed from %ps\n",
arch/arm/lib/delay.c:           pr_err("Ignoring delay timer %ps, which has insufficient resolution of %lluns\n",
arch/s390/kernel/jump_label.c:  pr_emerg("Jump label code mismatch at %pS [%px]\n", ipc, ipc);
arch/x86/kernel/static_call.c:  pr_err("unexpected static_call insn opcode 0x%x at %pS\n", opcode, insn);
block/sed-opal.c:               pr_debug("Step %zu (%pS) failed with error %d: %s\n",
drivers/acpi/device_pm.c:                       acpi_handle_debug(handle, "Running %pS for %s\n",
drivers/acpi/pci_mcfg.c:                        dev_info(&root->device->dev, "MCFG quirk: ECAM at %pR for %pR with %ps\n",
drivers/base/component.c:       dev_dbg(adev->parent, "binding %s (ops %ps)\n",
drivers/base/component.c:               dev_info(adev->parent, "bound %s (ops %ps)\n",
drivers/base/component.c:                       dev_err(adev->parent, "failed to bind %s (ops %ps): %d\n",
drivers/block/floppy.c:         pr_info("do_floppy=%ps\n", do_floppy);
drivers/block/floppy.c:         pr_info("floppy_work.func=%ps\n", floppy_work.func);
drivers/gpu/drm/i915/gt/selftest_migrate.c:                             pr_err("%ps timed out, size: %u\n", fn, sz);
drivers/gpu/drm/i915/gt/selftest_migrate.c:                             pr_err("%ps failed, (%u != %u), offset: %zu\n",
drivers/gpu/drm/i915/intel_pcode.c:                     "warning: pcode (read from mbox %x) mailbox access failed for %ps: %d\n",
drivers/gpu/drm/i915/selftests/i915_active.c:   drm_printf(m, "active %ps:%ps\n", ref->active, ref->retire);
drivers/mmc/core/quirks.h:              dev_dbg(&card->dev, "calling %ps\n", f->vendor_fixup);
drivers/mtd/ubi/misc.c: pr_warn(UBI_NAME_STR "%d warning: %ps: %pV\n",

Also many seem to be procfs, sysfs, ... interfaces, e.g.:

git grep -e '".*%p[SsB]' --and --not -e "%%p" | grep seq_pr | grep -v trace_seq_pr 
arch/arm/mm/alignment.c:        seq_printf(m, "System:\t\t%lu (%pS)\n", ai_sys, ai_sys_last_pc);
drivers/block/drbd/drbd_debugfs.c:      seq_printf(m, "%u\t%d\t%s:%u\t%ps\n",
drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c:                      seq_printf(s, "IRQ=[%d, %d] count:%d cb:%ps\n",
fs/proc/base.c:                 seq_printf(m, "[<0>] %pB\n", (void *)entries[i]);
fs/proc/base.c:                         seq_printf(m, " %ps", (void *)bt);
fs/pstore/inode.c:      seq_printf(s, "CPU:%d ts:%llu %08lx  %08lx  %ps <- %pS\n",
kernel/fail_function.c: seq_printf(m, "%ps\n", attr->kp.addr);
kernel/irq/debugfs.c:   seq_printf(m, "handler:  %ps\n", desc->handle_irq);
kernel/kcsan/debugfs.c:         seq_printf(file, " %ps\n", (void *)report_filterlist.addrs[i]);
kernel/kprobes.c:               seq_printf(pi, "%px  %s  %pS ",
kernel/kprobes.c:               seq_printf(m, "0x%px-0x%px\t%ps\n", NULL, NULL,
...

Honestly, I am not a security specialist and I am not sure about
all the possible threats.

My understading is that people use "%p[SsB]" when they want to print
the caller without showing the entire backtrace.

IMHO, most users believe that they are not leaking addresses
with "%p[SsB]". But they do when:

    + CONFIG_CALLSYMS is disabled
    + the given address does not match any symbol in kallsyms database

And these are exactly the two situations where we changed
the fallback from %lx to %p.

Note that the hashing still can be disabled by
"no_hash_pointers" or "hash_pointers=never" parameters.


Background:

This all started with a locking problems when using "%pK" format
in atomic context, see
https://lore.kernel.org/all/20260608-restricted-pointers-final-v4-0-9a436615799e@linutronix.de/

Sebastian, suggested to avoid the complexity and finally get rid
of "%pK". It was mostly replaced by "0", see the commit
7c0ec6288b497fc ("net: Replace %pK output with 0"). But "%ps"
was also handy in one case, see the commit b98179a6e1948c87
("can: proc: remove pointers from CAN specific proc output").

During this exercize, Sebastian realized that "%p[SsB]" can
leak pointers in some situations and proposed the two changes.


Alternative:

If we really want to fallback to "%lx" in some situations, .e.g.
Oops, or any other panic situation then we should do it _only_
in these selected situations.

A solution might be to do so when "oops_in_progress" is set.
It was primary added as a hack for busting console-related
spin locks but it might fit here as well.

Anyway, I believe that "%p[SsB]" should fallback to "%p" by default
to prevent leaking addresses in non-panic situations.

Best Regards,
Petr
