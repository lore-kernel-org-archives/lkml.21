Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426010;
	b=MYj6h3UGv0EN1oRrijdByLdkl8AvYDkwM0QHwe2UNvtAVHKrOtQoRGAHIxu7fGNejnhl
	 hI8R6neGRjSKsUlJBzdvu4hjTSZpxJt6z239PcNwD362z66RozVj2yMXMV4rYbmQBnpq2
	 d+5waLhDpjuNfFsJeTMuu3ayqnbjLs+nWGDF9nfGuPoi8EJMMod7SLVeWnff4JgVCq9ch
	 SmL9UPuSLAeGaNKQJEI0o9Ex3vmDZBzLTZtXvalopxIQcmOPdBzrn4Icj3UWC3kPtqWRO
	 3dqsZOU0wlkjjsm3wWRLHj0DRFSps5JGqtq7im2CSroQYc03ve6veSweTMNR844XjYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
	b=z8CnmDVJPpsRam2ZBZeB2OPFQvDGjM64f6k3lIIETqq2LuYVrZDNyPI0G41/mIilx6LD
	 eHE/ZDuDBJptqZ2bIci4U5hbZhqyweIG2+w7SdhF1LWayWGLIAP1V7Ttqc475UeCsGWn5
	 VBdMghAl/LLAJkxkLhf/0IdQGRBWFOOkpII9aWt146fjShv8+spvlPrHx6f9Vkb/cTPRx
	 PDHr8ST9jHzH6KOq5F1zkyl/rKRmLgAY9Zs8RQlG/UTMV53WWx8OeLGlHmT3J9ta8t+Ks
	 Xz0XjsWWS/EDNdv3xNiyfZsTLXJ+rS5VsPjUpjQtr1sKa51GqgXoGG4xI8uYvplfYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MkqdyY0Q;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71FF606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MkqdyY0Q
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f717c964faso39103215ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426009; x=1799030809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=MkqdyY0Qo5Mi09ErUxZqJcApWC+h4zGTM4bSgJu4zFIHmmoOOOeOguGv2V/5Hij8tl
         WhE425tRk1B2aE83VxOKVmP7BosNiB7Snj0bZGul09qGdZGtxGYXZotd/5/rcF+s8ZM1
         0nDi+++O0qtp1yTMGaF0lK9Zw/hLicq6wy+ZK1qTN7Gv9Z/IM4nUo7VtcC9LjcYccaX2
         ZO8W5KfYWYIdcBh6m2AAiK71RNgzKUnZ9ViSXM2dNIDVlD2r4Xfa92U768erd19AXR/A
         CkwWUnZzAUsmcvbhrKOXytJDzJLS6GTLdF91KX3O3QS1JjS4JTYt+/Y5kSiyDdDR6TR3
         ht6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426009; x=1799030809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UcxhUx/HI6XVgbgB5poa5XYHZFsmEyulcycGyJWpNY=;
        b=kcPyuplttXDkQ8OBvsRqQubeBsfi8cPl6tcXB76UvJb3ArpYndbdtEWBLfMXUlTEAc
         hVnIdleUIbX9g1BgU5zw+LOpcoNRwID1qD9jYUqF/Qj70xT56knIkva9i59OMU/7999H
         v2K+d1E2WAyYW3M13MAqU9CW0MPFG+RnpYKPF0NHjTo5U27SjGs+f/KWBfvkUDHI1CoC
         f6/IoU69hUo2Hw1Z2324i6BzsPS+WMRBN9N966SfgTG0NUkkpUdTbb4MeP65skMhuQQ7
         LCNwqs4wolimjgyGk4RLEYb5fe+SpHdOEY+iZgUOLSHH+8oHQyWYd1RTXLElgSiF+TGw
         8hrQ==
X-Forwarded-Encrypted: i=1; AL+hErFaoSNCU3Z9HARDM5QcORU0aYvtIWkTmm+izBKPhi18c8jgASYSBUh/QT1DnG/k7TZIkRc91e8Qw4hMyEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxOCi7p3JxB2CE6FD5VOomZQllteEHFMeiEQgSixyaBTOT56HM
	WIfsmvN6Df4cCeoDBithuh6sQrCIkfDrO/g9ewhkbw/jN1EHHphlv9mZyVtQHEROgRs=
X-Gm-Gg: AZFdTZfGGjvlPjY3jb+Q2EAmMR91WnFsGhte3mF2TbTSXnT38B4oS+6NuWVKCVX1cuw
	CYPh54vxysxdtByBWrbFOHzpOq3Ks8OhA0EeSNYrnv//+0Se5BExE1xdLp6N/idXt0pongTYGu7
	ydW9CtrmRoMbQ2ekiW1fgrn5mxK49lGJu/rJkLyWbyr+bsp/+D6n+/hEZlay0Xyrwvu1Oiz3fMk
	eJFWBI9hEPQ0uxy3k6cSnXBPF4fnXcLDn6brGhqE/Ktk7VqTtvk7ZU+RAd6tlBDRXFSnhRXinES
	H24rYlGcGzkt7h5bhW4Q3NX4z8FYhYbX/AcYGsljBSBEvyabgs8Dg9GzATDaWd+UTpq4vNWgbNk
	YYwJLXpzjTZ06IX+23xdvgnHXrUVjAI2i5Lfnr+hsDKNvmWwqcnuFHVPsurNfDMneSt8C0o+XLB
	CBCe5MM5qJv3CEvqvR8uRR79PDEOROxQ0hE3Mta1xzv1eIzt/A5yUFLaCfCimoMZHyv6NxmmlSU
	kzneGvkh6fCYkzTKcqAuIrU0Cqat9TwxX+zDCzNYI//Bnar1smiTy84XQW9kKG/20GABT2n/YAg
	xs6v4pgsxlRLwcaDkGSQ7B5dSWH/BbE2ZJgmZLMzAf8huzJUuJFVi2H8hJV7LVKx3tRiRNcjqw0
	R1JuGeCg6PkzHnQ==
X-Received: by 2002:a17:902:c40c:b0:2f7:7250:3762 with SMTP id d9443c01a7336-2f772503e2emr151596715ad.34.1798426009023;
        Sun, 27 Dec 2026 18:46:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:48 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 0/5] riscv: fpu: Reduce FP save and restore overhead
Date: Mon, 28 Dec 2026 10:46:28 +0800
Message-Id: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

Changes
-------

An FP task can leave its state in the registers when it switches to
idle or another task with FS off. Reuse the state if the task returns
to the same CPU and still owns the registers.

Keep FS enabled across the save and restore when a context switch
needs both, cutting FS writes from four to two. Keeping FS enabled
from kernel_fpu_begin() to kernel_fpu_end() cuts writes from six to
two with dirty user FP state and from four to two with clean state.

Performance
-----------

For 4 KiB random direct reads (psync, depth 1), register reuse reduced
FP restores on switches from idle to the fio worker from about 782 to
1 per 1,000 completed reads.

On an RV64 system, the five optimization patches reduced fio task
CPU time per read by 1.21%. A futex ping-pong test where both tasks
modify FP state before each handoff took 2.02% less time. Both metrics
improved in all six pairs, and the percentages are paired medians.
Elapsed time in perf bench sched pipe was essentially unchanged.

Deferred restore
----------------

Deferral can skip a restore if the task switches out again before
reaching userspace. In a separate perf bench sched pipe comparison
(300,000 loops), deferral performed about as many restores per switch
and cut runqueue lock hold time by about 26 ns per switch. Elapsed time
rose by a paired median of 1.11%. The extra amoor.d and amoand.d used to
set and clear the pending bit may account for part of the increase.
The series therefore keeps the remaining restores in the switch path.

Yunhui Cui (5):
  riscv: fpu: Split FP state save and restore into macros
  riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
  riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
  riscv: fpu: Record and invalidate the FP register owner
  riscv: fpu: Skip FP restore when the task still owns the registers

 9 files changed, 188 insertions(+), 22 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.39.2 (Apple Git-143)

