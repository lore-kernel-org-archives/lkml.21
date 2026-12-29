Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542827;
	b=D3OIVr3HapNO43+3JQJ7I9DbPwDqF+cxT7dab15TBmVprVldJI+Tr1MNBKWDA9SzJtHX
	 sXhL+1WLTjsXYX1Q9K86FjKX8nlHkxNu45A3L9VB0m/th69vRUWB2VoucAHC3JKWcC6WI
	 QgRhc6oidXuQO9g159Puuoaf0vMUQrDUPqZd7F02iTZr6Z1D0nAWgoiZi/eCyQzdNxCeu
	 3vOrds5Q6Nt4sU7AJHygZEcVZs32ZPWJuGrAULw09otDuCNOZP+bCd6kX/p2YRccNgtbp
	 3JImYWh3gaS4rKUAvJLsjlKOBSJV//5nKXA5LfrN0KlQYt4Vs7pkF+PAsypMBOIiVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=;
	b=lxiG2P148SwgzBUjAALGdUXNt9BM0bAFmFVxw09S4HPrnNhb2PVlllftJ/yAIvDUzRuz
	 1mqTHuCvxWsnz7HCtmpA6ba33L/D4GFWhkeP/YxJUGRWmZpfhNoaHExdUZO46mUNF2bdI
	 Z5Ij/HmBRUM+am/0hbQMTvU8kxNi8pC6C90TLnQ2Vv5qkjF44UD8wcTN7E95bGnf2Bv9t
	 0WrvQ4k5EUcuPfh4vnareB55BAFySu5cT7t8kpjUiRB7jenObdkNIPQxUd1GiqonuYNHv
	 ZLJOT4D3784yp9Bxa/HpaC7/pumDfMfs9QaKODIfdFwJf4Fa0X2V0XaTLRj7NmUlAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo0Lgz+w;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FCE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo0Lgz+w
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f156ce1844so3501224b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542827; x=1799147627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=;
        b=Qo0Lgz+wSEh5zYhNJKRt+U3TurXEwols50EEloHkaUKecJLW5pEfDrdhMfF1+YA1sQ
         Ee+JloKu6k/4BfiAsC8tYgOJzN9549gNI8udgITV1DJPMI/V9OXnQqyGM7NTZ4aWFW1j
         WxZOYRZMet+ja3/jPtCu11RmhCDCID2Fk7tsnRpB5d+fbbltSqqiDm2Yq315WTbXU8vI
         urLj++ANVIO7+e5BCqir6g52PWmTJ17OztKDlCUanYzg2bNWav0CK1Uh5eUS6e7fHctf
         JMEnA6EoEiah64P3N2IT9PIPdK1MeYSyRyMbPOMKXVngmonLbYxPqd5UXOZYMwNoi7vv
         BNUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542827; x=1799147627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu/B49ECWGW4StpmczXKMajGebQXH22LrGrXyN15PgY=;
        b=d0txG8zz6WB106CEqUdKc2ShnB0gOF4E7KcPZxEU+B9iAyvWndSjKaUK1qvASYosdw
         3kjAa3pS7G5DnCdJgz49iGTOBdkNxoMbozqvCuARNzvYy8HLnUrwgu0yYI68ecVYsDFp
         IuLnH+1IxnDkF07PfI916gpeGlhQzhpGdP1/Ar2Z8JznozrXUMTenkpM2cgkrnjyDDeq
         xmtr4pXiUfmCz7luHGKF0cgycwg4WMrJjyg6WhasiDFIhA0krAq8++6XGnBgO7Lmafr6
         VZ5yqj8wCAjVX+jf31xmFqLxiptIqDXQicALRPN0d5G9y0svK3Jv6Eu5jxOEdJ+6SC1v
         zp6g==
X-Forwarded-Encrypted: i=1; AL+hErGAsjSHvAkmc94GkfL5yWzjGrl5Caf97YVheMgvTOoXiXjTZU1rb1I/NSC9hnmJDvHUyCkvxxLA5kTNHEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFSdF77pAFZOCbg1eBOnccTey9Ba3QxiVNJnFFTJ3V6pKVJNNW
	jA6d9bgM4dJwe5SN09U0AyUeoaMIexjC+tlwD48Q5EXsfkJxkUGAIGIG
X-Gm-Gg: AZFdTZduzgLC9xiHwIdeIY2LyqVrXFPUG9PYGq4ERk7p28jxsT77kS5R1siCrde3P2A
	fcaSy+ZAlYDFYJbvG2TvNjOIH/IXeWatuCBVXrmIwS3OYglczqUnAD0RsJThaOPEjA66JC2Br3+
	KR4DkXOOTVFQjwtL0RGIvbQey4niMAxIeJg2sMYYLuSHfnHy0X4NHvyRpZPZGQWOT98HHOl+jEY
	tgZQEZzbBFelo0Sovp4gROqF1FXbywCwz+c1Zd52GQyoie5T2utNP8kxE31uEo458HZwmwgvBlG
	Qverx7GOF307fwON+kxWJ6DqmfCtyCMgmPqCTUisVWa0+yDKpf4fyHbxM4WIRSJO+m1wp57BUzC
	qHHCRMVzjbPpvDMrxWLEBL4/A6aFsIuUOhGxgTIrsTE9mTpEwDsnH39LlV5iCsTXYeeeJRnbgbH
	TmmKgQFiN+G+rOdKWvi+HcUsG9uWiW9yHJdGONBXickIzA9dVv9CaSIris2/Sp2UqjqjPPxE+7X
	D8Oyf2jQiYPoIOAZ6iXrqHBrdw6p+WTtCRWNr/U9efNpi2xaLyZy670h9WPHJHKurs8rsTtmkgH
	Y9ZNFrPfI+bl1wriukGfk+8nXOz4/6p/6LjbYZkcb2gjlEfAKWwwSo6zWYUUL3lX
X-Received: by 2002:a05:6a00:234a:b0:8e1:899b:ebfb with SMTP id d2e1a72fcca58-8f274c07613mr16844465b3a.7.1798542826787;
        Tue, 29 Dec 2026 03:13:46 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm22580516b3a.25.2026.12.29.03.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:13:46 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Jason Baron <jbaron@akamai.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] ARM: static key used before jump_label_init() during parse_early_param()
Date: Tue, 29 Dec 2026 19:13:44 +0800
Message-ID: <20261229111344.7434-1-lty2wxm@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Russell and all,

On Linux 7.4-rc6 (292ac9b693fa), booting an ARM32 kernel with
CONFIG_JUMP_LABEL=y, CONFIG_MEM_ALLOC_PROFILING=y,
CONFIG_MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT=y, and the kernel command
line parameter "sysctl.vm.mem_profiling=0" triggers a warning during
parse_early_param() (and panics immediately with panic_on_warn=1):

[    0.000000] WARNING: kernel/jump_label.c:230 at static_key_disable_cpuslocked+0xc0/0x100, CPU#0: swapper/0
[    0.000000] static_key_disable_cpuslocked(): static key '0xc21b00dc' used before call to jump_label_init()
[    0.000000] Modules linked in:
[    0.000000] CPU: 0 UID: 0 PID: 0 Comm: swapper Not tainted 7.4.0-rc6-g292ac9b693fa #1 VOLUNTARY
[    0.000000] Hardware name: Generic DT based system
[    0.000000] Call trace:
[    0.000000]  unwind_backtrace from show_stack+0x10/0x14
[    0.000000]  show_stack from dump_stack_lvl+0x34/0x70
[    0.000000]  dump_stack_lvl from __warn+0xf8/0x270
[    0.000000]  __warn from warn_slowpath_fmt+0xb4/0x168
[    0.000000]  warn_slowpath_fmt from static_key_disable_cpuslocked+0xc0/0x100
[    0.000000]  static_key_disable_cpuslocked from static_key_disable+0x14/0x1c
[    0.000000]  static_key_disable from setup_early_mem_profiling+0x160/0x1ac
[    0.000000]  setup_early_mem_profiling from do_early_param+0x58/0x88
[    0.000000]  do_early_param from parse_args+0x228/0x330
[    0.000000]  parse_args from parse_early_param+0x6c/0x7c
[    0.000000]  parse_early_param from setup_arch+0xf0/0x1e4
[    0.000000]  setup_arch from start_kernel+0x60/0x350
[    0.000000]  start_kernel from 0x0
[    0.000000] ---[ end trace 0000000000000000 ]---

Reproducer (QEMU):
  make ARCH=arm LLVM=-19 multi_v7_defconfig
  scripts/config -e JUMP_LABEL -e MEM_ALLOC_PROFILING \
                 -e MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT
  make ARCH=arm LLVM=-19 olddefconfig zImage
  qemu-system-arm -M virt -cpu cortex-a15 -m 1G -nographic \
      -kernel arch/arm/boot/zImage \
      -append "console=ttyAMA0 earlycon=pl011,0x09000000 sysctl.vm.mem_profiling=0"

Root cause & caveat with a naive fix:
In arch/arm/kernel/setup.c, setup_arch() calls parse_early_param() at
line 1138 without having called jump_label_init() first (unlike x86,
arm64, riscv, s390, parisc, and loongarch after commit ea68d444a658
("LoongArch: Move jump_label_init() before parse_early_param()")).

However, simply adding jump_label_init() right before parse_early_param()
is not sufficient on ARM32 when CONFIG_STRICT_KERNEL_RWX=y:
parse_early_param() runs before early_mm_init(), so pgprot_kernel is
still 0. When setup_early_mem_profiling() subsequently invokes
patch_text() -> __patch_text_real() -> patch_map() -> set_fixmap(), it
hits the guard in arch/arm/mm/mmu.c:__set_fixmap():

  [    0.000000] WARNING: arch/arm/mm/mmu.c:401 at __patch_text_real+0xa8/0x100, CPU#0: swapper/0
  [    0.000000]  patch_text from __jump_label_update+0x60/0xe4
  [    0.000000]  __jump_label_update from static_key_disable_cpuslocked+0x70/0x100
  [    0.000000]  static_key_disable_cpuslocked from static_key_disable+0x14/0x1c
  [    0.000000]  static_key_disable from setup_early_mem_profiling+0x160/0x1ac

leaving FIX_TEXT_POKE0 unmapped and halting boot when __patch_text_real()
writes through the returned fixmap address.

Since kernel text is still directly writable before paging_init() and
mark_rodata_ro(), patch_map() could potentially bypass fixmap when
pgprot_val(pgprot_kernel) == 0, or early static key updates could use
__patch_text_early(). I would appreciate your guidance on the preferred
way to handle early static key patching on ARM32 so I can prepare and
test a proper patch.

Best regards,
Tianyu Li
