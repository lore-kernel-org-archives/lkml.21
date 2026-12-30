Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620126;
	b=YgwDoeo7p+MrscE1Lkv3tZ61BXEYV/UCf7UZP8LpHNGX/08a86OHAnIyW4TQQEJe/+2c
	 l3t8ePzjPADEmal5f9tZTtyF9BP/uROls37+KiPqmUU/+QZWu1YOWKDeB53JuNAFldoHI
	 PDvboeUC1u7a2KtYwziNzVYxAEQcKrrEjke1jTlsodyfyd9QzSqSO6AUQ5lwNi7UNMbY2
	 z+nx6yKVWC6V9Q7XiFv6ghJybJiNMWBfTXIm0CRAgEdMXXn9oAGKhOxmynZnXVn9jt2yQ
	 6uKAlMbMcLnKvXhO9f0+YfuySgOvz+8skVChYJgEDiA174RLTmhHL6WChqiJ5D4dVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
	b=QV0tB86xj6KOMTPaLoSSzUhH934RE7n1XwpHwv7VlMSGC0gLnsX5euMRVSnRPRW/Ygdy
	 xCGtMK6VgMaL0wzJFDLTSDm0U1+B8rB9I/dAwkRn60oTGnzCE9Y5ivh2/Nkzm/3J/nWfS
	 0i64lk8NoGgEgFpQyCvjOwNSNd3Y08BxbxMnSW3/5f97+HKBi71z8CRtGaz1FdTgB8jt8
	 OkHnjWWzXWN0Sa6vVi0Pl6PEoDgiaIFh6PjMdCZIypD077x1rX5bGtZh5ej2Mc7Q9U+AT
	 nNd+XAEBt4xlYr/RjyvZe4dsGsw4J4yqYnLTvUQ/j9GAXX8X58r1cJ/ITqy/9cNWmYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RzRyTEen;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCE7606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCE7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RzRyTEen
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d854b2c2bbso1218212c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620124; x=1799224924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=RzRyTEenmUYpeaVBDWNoydBcH+GOBtgydtnb+bmcS7hL3u0UeeyicjL3FGwpxRXuFx
         ooMSNA5g0V9N8neWLoYLxmPr5nvvNBzo8jcF6fIalXzYxYX4QKI7Apktgpp8mVEgpEIE
         g92wWDSC0+HwbRirxZJZPtXWpfHuUuDk24oPmwrWarzu1IBWfD+HHQdTZeaCDrJ1dhvB
         o0fOwCvIwCVpuIRP8S+7qc33L4zrUlEPVjwg55eeLZlfLaYfFmzxgeyUY2QurWrMYdwz
         seeCoWbQHPl3ZNYB2+lmYw85DmFEjI3vRup/kl8JCZ/v55mUZJoxfmdEvFLNA4OpdYkv
         TXBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620124; x=1799224924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGpDSUsmYjVW9u6aurWdA8j1CYFr0cWJ92RCeNM8/lQ=;
        b=DwChg3TuG8o5Uy+jDw6HC2tPhocH2YRyYDUjwu1aGSobeMWTFsS0wGTI2bWxcF2gcY
         GJHCWnjfgHl5DIS+eHhHf/apzxACruz47boCeyFPAIIsckGxTlFIzSBYHz1HZn27bvsG
         9r3N8++p6EHYDQAq3dOEQhuzZrRNjpdS7BaR61+79mqz6ipR1ABK4mN9u60r+/zHjJNQ
         w/vqBTVa1KpPZaQA7450ZvhpREwAcEAk2WoXiloMZyPQlaTOvEpF5YMeOuZEPPteWgqa
         +RzUh41m13iK27qhHic95FWHmA6TK+9K4JGuq4t/klur0FYB6jyOBs+tdE1pzJ7BpGOK
         SMJw==
X-Forwarded-Encrypted: i=1; AL+hErEGSfE2fLQ1E4Hc2vrv6Xe+pQqbUgPx501Qfnf/ZBdlHwiav+JAUtkLOU50SsshjfJB3ZQzPAoaIg801gE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5dDe9YrGN283/NxcDJJO3iwDoLBcYLc51C2XfD6F2dcuu9EDi
	c0F5QsES0fZCXAxqnGi7fGcATbrkY63/AejfS5dGYPtBQuW3qHkqHKMcB+FLhggYG7U=
X-Gm-Gg: AZFdTZcHc4l23TlBmPfYLoqR0tTPjQWq8LP5Tb/lyntR5X2A5qSs8mhxWWoqlY0E0YY
	RRY9r8ziq5BC9W2EEV8Xou6sBsf9V6gV4Grq2sE+RrMxiioaow2tcY6iimr/pNObNIOEOLf+Dot
	WrQ0VXNroFwwabwdDgQ1FTk3VsO49Qhum30PvBSh5WtqLdcgxiUdiOb2qLj73Ul1Xkoaz7mZ57z
	8WVWfRoI4/nUKHfUwOM6eOWRQPd/kxUzT8mg/TClU2Sc1nVh4LsJ/xwhJ9P6hxPDabrSpZPNUSl
	3Z8eMBPenOJUYh8dNbtxzKMhL3V9NgbjBmcv4CczRmn4iyH57WgA2D8utasCsSmnEroA/mLC1HN
	K8JlRHNWmWE0o4NOlk0cIdTDB3ywdOxmQ90r/hUdl+3E3IGmnXi5gPz8+68JGsDH+xIf474WIB/
	/lMH3Fp+0RAAerSuebui4yz77UkP9hwulxseqR557UnkUFrfpnvkmgaYhiXZooGGWmPlMONv1kY
	8PPSuSG8E14zoHyHJ1PqgoVZ1NG7vqm0Zjy8ebvRZxS+fjuriStqACj7EwDHBTEdD/UdmZmKiIM
	MNApt/2gHWNhVji0T7oh4w/LvcBylK/2hZKP/CZ7Sf8LZmguUmD0OtMVUnKeWDr1X2f6rHMLzz+
	GVMOxfR+4tyEn1G26pi54sz5Ijqo3
X-Received: by 2002:a05:701a:cb8b:20b0:190:716:4822 with SMTP id a92af1059eb24-1c9ba53f205mr27315188c88.8.1798620124188;
        Wed, 30 Dec 2026 00:42:04 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.41.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:03 -0800 (PST)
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
Subject: [PATCH 0/6] drivers/perf: riscv: Fix PMU counter restarts after overflow and CPU PM
Date: Wed, 30 Dec 2026 16:41:54 +0800
Message-ID: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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

This series fixes how the RISC-V PMU driver decides which counters
to restart after an overflow or a CPU PM transition.

  - A counter can remain allocated while stopped. This happens
    when perf throttles an event.
  - An SBI START request can fail. The event must then remain
    marked as stopped.
  - An overflow callback can change which counters are running.
    perf can throttle a whole group, and KVM can restart a counter.
  - CPU PM should restart only the events it stopped on entry.

Routine perf stat and perf record runs can easily miss these
combinations. We ran into them while working on RISC-V PMU overflow
delivery through Supervisor Software Events (SSE). They also affect
ordinary IRQ delivery.

This series applies on top of Atish Patra's v2 counter delegation
fixes [1] on riscv/for-next at 5789f030ad97. Patches 3 and 6 build
on the changes to overflow handling and CPU PM in that series.

Patch 1 is liutong's fix for the counter base passed to SBI when
restoring a snapshot [2]. Patch 2 restores the stopped state if an
individual SBI START fails, so later reads use the saved count.

Suppose two events in the same group, A and B, overflow together.
When the handler finishes processing A, A is due for a reload.
Processing B can then throttle the whole group, including A.
Patch 3 extends my earlier throttling fix [3] to check event state
after all callbacks have run. Patch 4 skips counters that KVM has
already restarted.

An event can be scheduled out while its overflow IRQ is pending.
By the time the handler finds the overflow mask empty, it has
already paused the other counters. Patch 5 resumes them from their
current values. This preserves the counts even if KVM stopped the
counters but failed to write the snapshot to guest memory.

Atish's series restores the configuration of all delegated events
on resume. Patch 6 limits the restart to events that CPU PM stopped
on entry. Throttled events retain their configuration for perf to
restart them later.

[1] https://lore.kernel.org/r/20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com
[2] https://lore.kernel.org/r/20260823044337.517125-1-liutong@iscas.ac.cn
[3] https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com

Zhanpeng Zhang (5):
  drivers/perf: riscv: Restore event state on SBI START failure
  drivers/perf: riscv: Keep throttled events stopped after overflow
  drivers/perf: riscv: Track counters rearmed by overflow callbacks
  drivers/perf: riscv: Resume counters on an empty overflow interrupt
  drivers/perf: riscv: Restart only counters stopped for CPU PM

liutong (1):
  perf: riscv: Fix counter_idx_base in PMU snapshot restart

 drivers/perf/riscv_pmu_sbi.c | 156 ++++++++++++++++++++++-------------
 1 file changed, 100 insertions(+), 56 deletions(-)


base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
prerequisite-patch-id: 204b27315907f20b7380e5114406663192939df0
prerequisite-patch-id: 137c0d6208e22ce0edb7d613e99ab54b5c54a14c
prerequisite-patch-id: 27bdac83efaabbee0fc856ad6cc1457acd5ab903
prerequisite-patch-id: a2b4c648d13ec9ff8208ec0abb66286456e91852
prerequisite-patch-id: 002ee57a7f276b240d7f00f2ccd86365e10a4eec
prerequisite-patch-id: 7c863ef7eb6a5f453a978b8eb72bccfbb0004ee7
prerequisite-patch-id: e65c1846e277f31ac06ea99917b0f028c85d6807
prerequisite-patch-id: 450c9714708f8e12bcff85f12f501f3d9b259f15
