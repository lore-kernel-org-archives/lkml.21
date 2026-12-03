Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301118;
	b=hvqgmHKguiVu+2hUE6ClwGeCZXQ2MfYqdzsWYB8ZorD/3UK3Cnjqk71J6ERtdirdN7mG
	 QU3Y54TlWsn/w+2x/SWkk8om4P5nUD6/k3WLBUhnkATVQbbfrYkm7ZVQ+85QsJuFBzqSo
	 NohQDWEJxKCKgC8sKy2eChA3BYTt90JDNzquxMBfENuSPtwAiFPxtma3n7QXbcIEsNuQD
	 ic+Ww+MtnY6LLZlq5EbnEaqdSRK8hoXS8qrU5UW68S46laqDs6DfRbnVAITayjkJYIesA
	 cPp4+pCy4VLrJwszvIikW5mpr5+6Ko5IPeET+xPqG6HQFrfw+Sv3S0JyUxV83IUn1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hmoOKwMWYJ4YZcbgJsSxkJeFkBLT7uTVPfP/xcqs4Ro=;
	b=Qhpko7uXuRGGbAKIb/XJCcySRi9zyCOT4mn6HgD9AbHpTyDS71gS2txCjqQAPkAW3Ef8
	 iI/jOFszGi4KcvxQpsQWePiYsMb9P9VIDIOzjO3MURjjBxKOT7SIWy56cs1xZ5hDAeuCu
	 1EshrLy+HiOCpXaueyQKo1/6fWJNMRpsXW+VwtrcRwKKO8EsK7kMsLYHBG/DVEJA1ztIj
	 B7XDu/4fYotmzT5yD+qy0A46KASmsG0Lqgxew8la0l6PP9+JbreEMjd6+mWTuum4O41+h
	 +qpPCNdeVns0wdIMQNJN6ncRUZ/VLpKHSu4qXJqTEuezR/DtLijEuhtnU6+068ZWo1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ib1vdcDG;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05019606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05019606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ib1vdcDG
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0621eec70so104712645ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301117; x=1796905917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hmoOKwMWYJ4YZcbgJsSxkJeFkBLT7uTVPfP/xcqs4Ro=;
        b=ib1vdcDGzTmmhdm+KM+DMm+TM1z2xUw9hMbDka4bSkZzSEnsU0TAdRkc0+5Nv27QSn
         aDNXYPYlWeHWI9v1zCms8RzazuRaXfCfkiqluRcbtPrht63k0yLRQPXovBXtVBFq1bZp
         1pu/Twpv8yA9FE6x8QS8KCKRDVGhxvWXV+9jOQXJtr7JoMRCSNPD1oLxxhwJhbvcGTN1
         ALuvOFc5VLg2TwB9IyDaDeBLf65Ix8nN5h3hFyxntVRJYK3dT4znpJR6USOhcc5LhRwb
         9HOYGaxJCcgAzo+GFn+GPDsiisu0oR4oNoCHaOXq8tu3ZqH3d13pbommDUouSx0q96Q0
         tzHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301117; x=1796905917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmoOKwMWYJ4YZcbgJsSxkJeFkBLT7uTVPfP/xcqs4Ro=;
        b=x9SW4LKYp+0LzMdzmYgxMRcnL3LFuuGinZ5+9F1ZVpRDE0wNURYKqXFO9NmNa81HtE
         VFS2y0NKrhQ6HfkoHjG701FWCwARgZg3xV21YZC+Tlpt2LscD5xkH6ON3AYB14J3TYt8
         Hlxz2LtqsOjB/nixpSzMTnwlUnZtjtJDQiMbfNrk2VTf9zmv+9pvekLCqk5xhZFS/B/e
         VSD/BBQ0tCy+7ys0jTd20HspBzVYDcZWzDEchi+Tt0WAM+oM/934LOptGrW88f0OqHky
         wdb/Oq3gG5zPqBqNZxGtyR9czLARGnH1svPRBOEpAI/eZMGU+tMdyGdcV/nEmaYhkAKx
         UwUw==
X-Forwarded-Encrypted: i=1; AL+hErFGNPDatqq0JPaH+LCnIKj2sjs4/Zwd88Woaf27z70S7fKYVMX4rzKesG2EVp5eUfOo1GuVVWnR3dl+fWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z980FMipFzXOzkmGEzVks/bbulAI6y9wU9gCrc94SYRM8eVk6fT
	teu5ylX8z2PaljxOdWlWgwlmuRZTwNieLAuCujnzArJ9mPUxY2Qx6DF6a8t1aU086jk=
X-Gm-Gg: AZFdTZdnx1spdLA4xxS+N1wYSOvoS+UjwaMha/LNQUgYg7WYU4sOcN/70QaJVeUrkFI
	dgRVLxzjEoJ+mmUG2ewZ/Q4MukBKzW6qExN7yB1kxzP9OKiKFXd1zBxUm2PDwo+JVCWJR5vcciX
	S7/Nsxg2ugND8WgQeGnpCxJ83GnemJ5cKBJSGoLR0j3A/LQe4kEOujJh87QiD9c1sMz27eUVKej
	ahCPu1JzCvq8jIo6bxshfOkkrmG9vc9jyTRN0hIlcH+Zuh58b5EJJds0bXi+Kopf+sWP7uGwh3x
	quuGgNdhh815Me901qAi3YmS0+p2idlZ/RdnnfkwXuLDobUyHrUh6ejPDKQJ3Hme6+sm1isEeal
	GXKI4uMILrjpx5FZ10NhXIJPVJ7iHP7AH0q8wQl9IYQ/mAM16P/J5MSQE2/UOMLdKY5lZcpJ0NA
	XOFm/ViFQggOYrliUlyqJAEc9rgz8TJBQaK25IRC6XBFNN3bj3gUMX4GgK2CEzcK9mD3Yz7OZbz
	W6lDs41g4BiCDZBhEGOZuBjGV13eJ1GS8QI3OLiWR2B9aH4uIxV6PN0YTqeHF6eRt+aR2A8CsdF
	XOYjtqHYPqtQLg1mdkQlu5pkzPK5/U8/KR+RqHOnl4oik9SlFFkj/OJfNs7QoL3+XUJn4ThGvYJ
	bC5QngQ==
X-Received: by 2002:a17:903:1ae8:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f0b56fd90emr369885355ad.31.1796301117061;
        Thu, 03 Dec 2026 04:31:57 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.31.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:31:56 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 0/5] irqchip/riscv-imsic: Fix vector lifetime during IRQ migration
Date: Thu,  3 Dec 2026 20:31:42 +0800
Message-ID: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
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

An IRQ move in the RISC-V IMSIC leaves a source vector on the old CPU
and a destination on the new CPU. The old CPU finishes the move from
its local sync path, which can run after the affinity change returns.

The host panicked on Linux 6.18 while a guest was running fio against
a VFIO passthrough device:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000010
  irq_can_move_in_process_context+0x10/0x38
  __imsic_local_sync+0x170/0x298
  imsic_local_sync_all+0x7a/0xc8
  imsic_handle_irq+0x2a/0x118

At the fault, a0 (the irq_data argument) was NULL. Commit 896f8e436f99
("irqchip/riscv-imsic: Special handling for non-atomic device MSI update")
introduced the failing lookup in v6.15. One teardown sequence
consistent with this trace is:

1. An IRQ moves from CPU A to CPU B. CPU A still has the move pending.
2. IRQ teardown returns CPU B's destination ID to the vector matrix
   and the IRQ core releases the descriptor.
3. CPU A runs local sync and follows the old move link. The IRQ data
   lookup can return NULL, and pending MSI forwarding can target an
   ID that is already available for reuse.

CPU offlining has a separate path to a stale move. Forced completion
can return the source ID without clearing its forward link or dirty
bit. The outgoing CPU later runs local sync with the source IRQ
number already cleared.

There is also a window between reading the Linux IRQ number in the
IMSIC chained handler and looking up its descriptor. IRQ teardown
must wait for that reader before the core can reuse the IRQ number.

This series cancels the move during teardown and finishes pending
moves during CPU offlining. It then fixes completion tracking,
drains IMSIC dispatch before IRQ reuse, and uses the temporary MSI
ID recorded at affinity change to handle pending MSIs.

Changes since v1:
- Split the teardown, CPU offline, move tracking, dispatch lifetime
  and temporary MSI changes into reviewable steps.
- Skip cleared IRQ mappings from the first teardown change and keep a
  disabled ID reserved while another live move uses it temporarily.
- Describe the failure paths and why each change is needed.

v1: https://lore.kernel.org/r/20261202114905.1357-2-zhangzhanpeng.jasper@bytedance.com

Zhanpeng Zhang (5):
  irqchip/riscv-imsic: Cancel pending vector moves on IRQ teardown
  irqchip/riscv-imsic: Complete pending vector moves on the outgoing CPU
  irqchip/riscv-imsic: Wait for the matching vector move
  irqchip/riscv-imsic: Finish vector retirement before IRQ reuse
  irqchip/riscv-imsic: Use the recorded temporary MSI ID at completion

 drivers/irqchip/irq-riscv-imsic-early.c    |   5 +-
 drivers/irqchip/irq-riscv-imsic-platform.c |   5 +-
 drivers/irqchip/irq-riscv-imsic-state.c    | 224 ++++++++++++++++++++++++-----
 drivers/irqchip/irq-riscv-imsic-state.h    |   6 +-
 4 files changed, 204 insertions(+), 36 deletions(-)


base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
