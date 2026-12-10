Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906073;
	b=ANjJlo6SVEJAmnBnrqfhXefJpri5WhU7X/mVzKo921P7vUs1N7gRNwWzYOcLWjdHpr2y
	 vdLnVEgHAYX/6ZZm9UbX3m0a1ZmV8G8LRI0Gj3DGxuJV6X3WXUtdH8D459ezXdyntJbpF
	 RE/cJZpoCKA/gpbkyhuv0M+KwJfdYtUGX6y7xTMz2ia+6XPH9oiTb4z9j4IoPBmQ1gL+5
	 zQLNaXnQixpXwphN5S5TIjvCyMmH1FHxil+ertP2elkkg+6DYGaVXd6Zm4jFB4hS83fH3
	 1N79BnRAkBL3dAVIuBrOCEFkHJZC694f9StC2U9cvaxK8Gro9xhMjlSFfnCc4XZDLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
	b=K1rw4+y3lFYSIGSU2ElTV8wzuIJxVj/JKoBA7tyOF/EFl23y22sQjxZ2I9sNbqcxU2nt
	 5eQloxKHZcavsRrB/vhSMCFrwKV71Rzc0TdytIzaOC8JZCX7oiZTSrgoHnvg/CR55GuDC
	 2GrDg0FKUy+KgX+SRXiBfpDHv0bFtFACQfomF2GGl7VqxmZ3wRy/RTq9JLllvzL8EaIgG
	 N230GcK5P3oX0GPpVqg4oJ/uMTRYMCsktVqOXBK0GOUI83KFmscbVKhPTzlSaK5Wd/oR0
	 vYVLq6F6RKksbBeZiLHaeOgc4byLi7+m16bQ4uL/jddPvso+5X4Gsv5C9R7O9TkQWGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7A0606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2efddf749e5so3991225ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906072; x=1797510872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=PzC8r9zwZOnELl6gWhjqZ5HEds1qzlMVwbkYvbcn92dd+f2IXM0meqCJCTz4a/ZwHv
         z20bycEmipAFfGDKBek/C3r1TxFNXUZ9cwA4FuNtCweeufbELZizV5JUl42/891r6+aj
         pmoJkO/m78LO6FhoCcbeWMf+wwScTYpgW65Jh3eetgoB0+qoT5JQxYFGemrixAx5DL2I
         t5tC0b/Z105VUwylouOsJNuNOhqSeAB8SYvx4TARi8I93d/J9BAQsn0xwbaGNWes1Gaf
         2Ry0pErL4q4wtUHDIX/VXabDFjbEwjt6uuaLBEzKE/13Orjia8RFO3M7U/Pfyz/VhjxR
         E3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906072; x=1797510872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=bJBicEcZyVFNbH0NRs3DaUqJxz31ycyYjvHfc2ccZEqFPtoInl3KQxkx3j7EwetSfU
         9SfR/doCXJ3b16YpP42k9lqtkefCYwajZCGggPVjt2ScaO9x1YgEAVK9xfXpWakXd1oD
         tvLIMqPOoAueiopBo5uN3BXeLCq6lFkMcxszS0BCpY8JdjrgPgjZuilHY287Me2w21pW
         XApsN7f888N6FoAJucOIlKQ9AliAajBVlzScgkSENrPdxdwha5d7q6dNcv1E67oL0ynX
         EsMmJIR78BOub8PjpYvM5Duu54IhOo9AZbC2sn3UAQK7Bl6Ty+GxOFP0JM71LGc93CmH
         li0A==
X-Forwarded-Encrypted: i=1; AL+hErGXmQNJBD7X46/gG7+oNgz6TlHpBDOYg79a56M3qYgN2eyy/E8v2AouFby2te6WmwmNihUx9qcc44tB5BE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKTyA5E8vpzX2AXDipwxA/ZPoIHpJbLSBVqEDMow08PJLeR+x/
	etlfSHOXhtb0IowvNR4S2HFmYjiOteeJIWOl32K+rK5FvGVmGU+uY4XY
X-Gm-Gg: AZFdTZfF+h3H4wyx3Soz9LWCF8sUjISU8Z+qeiUd7BKUkurhNQCZTHMIJkQdPaCh2nx
	SR2DMFatzgE8baPApcIIy7X5s4mERGXg4ZRXaAvyTpxlGWM5sgHRG7sj5kt8XdzUpOR7TKQDiI0
	996Ut3dOClr0japLdOi/8IlRJX8PbIzk/1IVrNqRMgSZugDgxrueCQ4qedopXGzZm1+IOflIbNr
	0ETbcCVhkOnWXO/Ik5Nmy5x0bmh17kCQs6rLszpNgQ0Rwggsn27EIv260X8Wq6k4BmsWYo1N2Du
	S3rSSJwz6JTkp5UAX0LNf54AbwQGBiEOJVRUlI4BBM8tD7FzoYM5BNW53IYll41RaJjWYfbwqDM
	ff+U8nUdpebMDuwOSooJFPwvEM+DS/2y1L/2WGg+L4dIVzFPwfv+80Tl3jDTE53WwkrIV0RgjSm
	JWFjIfzOe7EkxRtAg5A2jhYw3t+hb28w5ipMAT5fyW07P0O0JehyJrZLhyVqso+dLxCBLe5I48j
	X9q0h6XOrSkvDyM/57FqQYVNFmPXIkr+yRe2vfvEO41FIRdBTPTUJDyvUiKy9nX+6cyvjR/apqd
	20w9PKzjYf4Rob4ZDh2k269oEJn+APMy5aI2UxjRwz4AerkH+Q==
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr20254735ad.9.1796906071135;
        Thu, 10 Dec 2026 04:34:31 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:30 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Thu, 10 Dec 2026 20:34:18 +0800
Message-Id: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Reading a physical PTP hardware clock (PHC) today needs a system call:
the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
packet, that syscall dominates the cost; on an arm64 board we measure
~576 ns per read, ~1.68M reads/s.

This series adds a generic PTP-core facility that publishes the PHC
time on a read-only shared page.  A process maps /dev/ptp_mmapN once
and reads the time with no system call, interpolating the last
kernel-refreshed counter/time pair via the system counter (cntvct_el0
on arm64, TSC on x86) under the same seqlock scheme the in-kernel
vmclock device already uses for virtual clocks.  Measured ~21 ns per
read, ~47.5M reads/s, i.e. ~27x lower latency.

The kernel keeps the page fresh with an hrtimer (default 10 ms,
tunable via the ptp_mmap_period_ms module parameter).  The trade-off is
a small interpolation error bounded by the refresh period and the drift
between the CPU counter and the PHC.  A driver opts in by setting
ptp_clock_info.has_mmap and providing a cross-timestamp callback
(getcrosststamp); the PTP core only exposes the page when the system
counter can back it.

Layout:

 1. PTP core facility: a new UAPI struct phc_mmap_abi, a per-PHC
    miscdevice and the refresh timer in drivers/ptp/ptp_mmap.c.  It
    needs the cycle-to-ns factors of the monotonic clocksource, so this
    patch also adds mult/shift to struct system_time_snapshot (a core
    timekeeping change, Cc tglx/jstultz).

 2. A generic cross-timestamp fallback for stmmac, so a PHC can drive
    the shared page on any architecture (stmmac currently only has an
    x86 ART cross-timestamp).

 3. Documentation and a kselftest.

Measurements (arm64, dwxgmac2):

  method                latency     throughput
  ioctl syscall          576 ns      1.68M reads/s
  shared page (this)      21 ns     47.5M reads/s

The 10 ms hrtimer refresh costs ~960 ns/tick, ~0.01% of one core.
Break-even: beyond ~173 reads/s the saved syscall time already exceeds
the timer's CPU share.

Open questions:

- Should the page be a separate /dev/ptp_mmapN, or an mmap() on the
  existing /dev/ptpN?
- Is a new phc_mmap_abi acceptable, or should we reuse vmclock_abi?
- Is the fixed 10 ms default refresh period sensible, or should it be
  derived from the PHC/counter drift?
- Is adding mult/shift to struct system_time_snapshot the right way to
  expose the counter frequency, or is there an existing helper?

This series was drafted with the assistance of Claude Code. I reviewed
all generated code and performed the hardware measurements.

Zxyan Zhu (3):
  ptp: add shared-memory mmap for physical PHC
  net: stmmac: add a generic cross-timestamp fallback for PHC mmap
  ptp: document PHC mmap and add a selftest

 Documentation/driver-api/ptp.rst              |  21 ++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  74 +++-
 drivers/ptp/Makefile                          |   2 +-
 drivers/ptp/ptp_clock.c                       |   9 +
 drivers/ptp/ptp_mmap.c                        | 317 ++++++++++++++++++
 drivers/ptp/ptp_mmap.h                        |  18 +
 drivers/ptp/ptp_private.h                     |   3 +
 include/linux/ptp_clock_kernel.h              |   5 +
 include/linux/stmmac.h                        |   1 +
 include/linux/timekeeping.h                   |  17 +
 include/uapi/linux/phc_mmap.h                 |  32 ++
 kernel/time/timekeeping.c                     |   2 +
 tools/testing/selftests/ptp/Makefile          |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c   | 148 ++++++++
 14 files changed, 646 insertions(+), 5 deletions(-)
 create mode 100644 drivers/ptp/ptp_mmap.c
 create mode 100644 drivers/ptp/ptp_mmap.h
 create mode 100644 include/uapi/linux/phc_mmap.h
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

-- 
2.34.1

