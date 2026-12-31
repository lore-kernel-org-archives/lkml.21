Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710349;
	b=FaXuWF8xf4bqvAZstuj+Ly9IXZdg6r8eaLAq8q+l/sWikjad36oZEQFz3wRnLjUHgnGQ
	 KWfOFUqDVEBOvE1BEN4w3zGDAiaeRLMoKIONhOIn8U1ACo2DQXK/C0B9b23Y+/Pn+Bh3J
	 TYtPJEUoXOJEeZzQ9XBVWH5WZfn4nL8qcdynF5nVOak9PCpUQ9Thw9/6HKPJSd9FnxNSK
	 dxgdwArWRgZH/dLwEIjQs5zbF31FGYPXT/5DNg/PdotHMnpfRF+bqfDb2IbLLrfRdS/nc
	 zPBw+JdZvRxZkzGhPGZAJf8pm64984k7jEB9rkWbPejGhSS9PGSP+7cK6w8gl0Du8gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
	b=5NiQ1FdEJLyf9flwgoA8N333y7icKxTAc87HquenFzypPujUBC+nJibdthnxsWjkcR5l
	 p59iLsSmCYmBUL6EQl7OOPgtr1G/kFJPJHfWLBNkghntJCoVGJlMUTEJXTiqTpuCjzYCL
	 glMbxF5NlWb95lCR2c7c/ZXeRTZUPopkI1Nbc3qfv+7RxjTcI8YrlndNeEJ+5/U52xP59
	 U/5AJqzepiNQhq1E4W6n3L8TUZSdaZ1Z3wdyaIGxoT8r3+W/Rc//LZjo9RbvStrw1VKct
	 hC+vhdR/fQeJb5D50rpG+BgJQ84iPgfB//YlruFNG/SYabPPL8tv2v0Wkkc7tdnfitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GqQDkuXZ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5008606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5008606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GqQDkuXZ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b978so4582104c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710348; x=1799315148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=GqQDkuXZT1q9ienfUk20LCc0OQf4mnixq/xyevbDsbJzKRloqZ1N4Fiw8s6FMMYvj9
         M9DBOCp1szqrkTnthsfGqJpv0Ff3QPfSmmcin7cmhYmABuYv6qcRhGvBck4VFSljBgRu
         IeFGbFtqll2XCiUsm7KblClTjx30/tc6x7VBD2kk1KxzbRcPP3h0uNVSSaTwCsEpLGJQ
         msWeeuERlWYAENVTFh/CJtaAiZ6XrPw8E/SioDNCwO3oh4bZeQltkcc23Ttg2LaJtXI1
         v3iYkNY3CQueFLbT7VBkHv2lWyKRqha6mwC4JYdn66PujEMTRv9wJUKPAm81Cn+OTssb
         ccWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710348; x=1799315148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTqLEzrBsiISVw+BIofsaRZ1YbGVOg8HdKES8bFiYLQ=;
        b=FZURoHCi6j73LHiectdNw6uZLv+epcsBecMkC+yTd3k/EqIoksyQDYr0O1FEJpXp5A
         t9DKR8RL/pHUnj/hgrCfT8KcxqGyCwEUHx6Q2vRv+KarjwvdRGQeZQawaNBmpUkMpYch
         D5hKUQtC//9aIO9IEsq/b+bqz/GlyTHFvj2FfzmG4H/4Ylrf3NeX7Dm6C/k5OjV8Hppn
         Lxdrf/BnYKuzfgBScFbxoRn6AKvg+8rXOMp6svs6VwgTidPRK4pVQjBTBV+R0GyiMLTq
         GE3OjdW10TD1Y1ETBELJBOrnBCKeDRuoRpIfGD6fsUfvVjfgVRZabqnfexamH/fGgKHx
         4nRQ==
X-Forwarded-Encrypted: i=1; AL+hErEq9rOQPzCNAHrMBBCorOv7wWuLDh10bHDQypKQUgPdYau/9Sr3UZIU2lHIWEY+6jNA3DY8BGtI+nv79bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeiyR+dimk6RDBO4sqMhN0V7h3dqKm7RnoMho/jBqa1eJbtDju
	0rS8/IiqCwoteNGkejLjnetNkyPkgyBo/8cmWJUCHf7/n5TwMIaqPsLtD0bpw9jYdgs=
X-Gm-Gg: AZFdTZeTSaXsFj2tyf/cWuLLjkTD0bmApt8mll7W9gPH9M+V0va/ne1A2EbwR0emHNI
	zTLMbGvpsQAZESPaByQmaZLf37VoeqlcOQXsP66dGgHa/jZ59F1lIpKWnv5B3M+IAeG7XixGEIJ
	UFE0disJyMZCiOnPSDYQvPF356/zr3IEwUVjSjT0tJ6/ShttkezKcmlMKMYsk7WanYC1aA+pmh0
	E3vOohYBh1JFoGcE98ep+Dcxx4WXva7veKR58sB2NlkrIEdjFEUdW3CHlh9hk6go+GDEBMppMad
	19v/HFsfPiBnKA7hI6XT0yd6Tcewo92iO6m0NB/0TK/ZzP7FIwicFoT+LK7zw5M1aoa3IGdjfBA
	skZ6Uw0AD4X62D58/8gTUeGPFiDxjUFYyqMo/G5vbmT9iioWmZjOzmqVveoJRdZLNEOvLf7hFGl
	qIIn5SGxiBXOeEBzjID4T5NIpYGwP3Aqz9SJiz48bM22czWMbg27cpUcSszjNaa4nDzZBWe54+U
	B7eK4ngiT7/Ao0BRes84U1Qk8PyqPFE/JAMlw91R151LoiFsPg2rYEY9gxmC3gWhsUTfmwB41by
	BjYkoDIjmXIZ/y1cZemGYkKYUMfxyXM788oLq8NmJ2cSh1XcQCF+Zp+drgz9fB86CRWwQTc+bnE
	IYQD3gfP9IQp2e7OVqcnn0R+3M7bW
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr30343596eec.0.1798710347719;
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:47 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Thu, 31 Dec 2026 17:45:35 +0800
Message-ID: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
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

Happy New Year!

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU power transition.

  - A throttled event keeps its counter while it is stopped.
  - An SBI START request can fail, leaving the previous counter
    value in place.
  - An overflow callback can throttle an entire group or, in KVM,
    restart a counter before returning.
  - CPU PM should resume only the events it stopped on entry.

For example, if A and B overflow together, handling B can throttle
the group after the driver has queued A for reload. The driver now
checks which counters still need restarting after all callbacks
have run.

These combinations are easy to miss in routine perf stat and
perf record runs.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1]. Patch 1 is liutong's snapshot restart fix. Patch 3 builds
on my earlier throttling fix [2].

Patch 5 uses the regular counter read path if the snapshot write
fails. On RV32 this reads both CSR halves. The current KVM handler
subtracts CSR_CYCLE for both ranges in kvm_riscv_vcpu_pmu_read_hpm(),
so a high-half read can raise an illegal instruction exception. This
also affects ordinary live reads.

Changes since v1 [3]

Sashiko's review of v1 [4] prompted the following changes.

  - Patch 2 distinguishes a failed START from a temporary stop
    during overflow accounting when enabling user access.
  - Patch 4 preserves the result of a callback's restart attempt,
    including a failed START.
  - Patch 5 uses the current overflow mask even when it is empty.
    If KVM stops the counters but fails to write the snapshot,
    the driver reads the counters and checks each sampling period.
  - Patch 7 preserves counter zero's saved value when a single
    STOP reuses the first snapshot slot.
  - Updated Fixes tags in patches 2, 4, 5 and 6.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com
[3] https://lore.kernel.org/r/20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com
[4] https://lore.kernel.org/r/sashiko-outbox-292542@kernel.org/

Zhanpeng Zhang (6):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM
  drivers/perf: riscv: Preserve counter snapshots across single stops

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 226 +++++++++++++++++++++--------------
 1 file changed, 135 insertions(+), 91 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15
