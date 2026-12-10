Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906093;
	b=3/zZ1fOUWforG14ij9GYun0EcEjJ/UjJP3xSs+hnh6OWZdlRkctK93JTt6O9YZrdqwSb
	 JNmsZ186UppjOAwqvjh6A9G3DvXgL/wiDIMtgeo8LHBMG2+6MdYfijqJNCYWCDQsf/8b4
	 mAJ2X+5bzPFclA1j8TsKhDcoJzQ0x5dENUp99Jiyu/ZcgSHEQN4xi2xdviJV9pkBEfAlj
	 mU1OBnPUC7AaS1oDWVbzb//fxbWwNu+8uM0ML1z5ZFM6W/9662E5Np01NCxrAPr7pwntz
	 sCJCeiEyP0nKME1Ue2wEdpx4kr1ZjJKsJ9/r0DYpXOXsmgSjbIzsxZHAZhlpvrLy5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=;
	b=Abjp7OVosklOfnzgthvwEFTxIpV/yQKq9Wn4Mbg2MUeHQmDd4+AjbdEYarfw8i0Rt2N/
	 91YMioY/NBCsubtb1KHsAyUP/4M6rE1wkdNJxxyInKic/L96F3OKumvpTFG0RDU4lHt7r
	 qOS0M4wfIdGdbAUyAcMRp8vNBwaGxHPql+WdnLoZvhyFbjY7ZJaQOe98tfkymgYuYkTZ9
	 LjTZNV2dVPNJXTocbkLgdT7pjDe5tdGm3CpwNTtf5I53lALFdN8FsZMORE8XVVM7WcxV0
	 KzEX8xnKiKw+aAmAuwGEJJYyeqLrD52F5zwbWhlLT8fAlzftlakbk4NVHTsGtYPAb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ngdxk5OH;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1139606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1139606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ngdxk5OH
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so14367425ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906092; x=1797510892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=;
        b=Ngdxk5OHwBwRQT5/E5DzAjlZcDmNtXzi8Xz4Yo7hygkBqPpugDXJ9XIHJMAArVS6yi
         MMlW9c6jQLkHwl7sbrpneK2dIJ+eauT9MLr0l0gBRkdjABmxmmXFMbJ+pf2peN0edADx
         jiETpYkbcE085rwFnSlhb5ik1haS3HGPnAhV4cZeBSzE7RRC45+Cg8tcRt31GTUxl2Kj
         2lJCUNlNTU88Tdoxtg8M5D8TUCKEvmld2ZvggzSErh/K5JwIHjaDES3hgBSTcbuRWeON
         iNswxcVkVkKywPuNjqsr0UjfT46leG7PrmcvDGAgUb3daVX2UXri0M2hkx6IwkKoprNV
         1alw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906092; x=1797510892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pfq7TammJwitpE4HnZjxhbja9CPfevjiMD1PpZebSn8=;
        b=e9TmgFpUVZn0Ay3u5Ejo2hEhMXdJqwoth6HLrHIj+MymKCt09fDHzME6mWubrwn+TT
         db+nIsOHstpGlrsEod+UfoQl9dbq6cMMORt+YXxKyiXd07ZaduiWo/cZwzrFYKFQ6YTJ
         /x8RWUjbC93B9LF5enhzDVlt7E6wfuSef7WrQcsZTdZhSypcoO59UyB+RU5xVamuaF4H
         VqX097xtMphOvxISL00Qyr7haD8JLOzyvQAFMWa8Pkry1tsFM4+p5JUOnWF9RpSfhTz3
         D/9ukv8NPCAPM4bfFU/lies1xU3gaumiND6JY+FXESiPmlJLj0sVAj9jFbRXBADSWtAY
         SHkQ==
X-Forwarded-Encrypted: i=1; AL+hErHhzMukRFKd2hxaKhnxsrnnhcwG5A3XSGgH/2oxkNfEHpck1Jl4sXoh802DChH7EJNp3LHp3nMrKNPUp3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWr1o9G11sBb5BxSTVRqZ4/LrBlOQNAkmEJ+urlPkVNak7kOEL
	EED1h4wfsWsGu0muijLI+PlACvkDaF25vgu5TQKNPWKLG9Z96Ulgp0Tb
X-Gm-Gg: AZFdTZdI3W3q2DblKuRwc4Q9YY3OeaAvEAS7z3JRsVVSc6RP6hzSzvaDsMeBx7Cz+a/
	NzC7ypk9oFWSlr7Mm1RSnOA1SYeKbkK6ysMTPlYcCtqAj7skfpPoBsDvcV6OZSlFGjXQP0czVy2
	TG09HxOZBrV+xUXAEabn4no0jCefy/zkmUIvzhC5kqPcX/injLp62tzG6uFYVYe6WPZXV44zlIH
	rgBTj0hnXXef1jBUgtGJNxQXgjtw4sM3lZ0DiuEuqqdsiMsn7Izjj5p1aLnLQlEX+1ck5JNFxIN
	DvSnTwZVvoEC10m4Z1MKZ0JBhSrf0C/5idTN5Nd5M9ld/xI1WXDQmvA13iAvTPn9xxGP+HOw7u2
	KOaKS/Y55iETfmYOq1S1jTtS5uJ+SCzSXrWf+I7U7vIkMrbc+vAbnyywlsXJjo213ocDV/sNahn
	Mz9bKYTae7AtGd/8qxrkOae/tZAF0NJ0a4hJ7CFu7Rhu74LzA3x56IGYTBdmPv9nb8/qfJA19U5
	1rApVdo8HIR+UXWtVYjXPF3Q+S0d8WtOWJKXaMcLJK/7+8Fg9wreOiEC/v7UWzHI13mDHGf76vO
	F73Ut1V8ET3kdhjSgyfp20FnyTwL
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr56071415ad.2.1796906092176;
        Thu, 10 Dec 2026 04:34:52 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:51 -0800 (PST)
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
Subject: [RFC net-next 3/3] ptp: document PHC mmap and add a selftest
Date: Thu, 10 Dec 2026 20:34:21 +0800
Message-Id: <20261210123421.2340826-4-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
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

Document the shared-memory mmap interface in ptp.rst and add a selftest
that maps /dev/ptp_mmapN, interpolates the PHC time via the system
counter (cntvct_el0 on arm64, TSC on x86), and checks it is non-zero
and monotonic.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 Documentation/driver-api/ptp.rst            |  21 +++
 tools/testing/selftests/ptp/Makefile        |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c | 148 ++++++++++++++++++++
 3 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

diff --git a/Documentation/driver-api/ptp.rst b/Documentation/driver-api/ptp.rst
index 5e033c3b11b3..96ac51f7e1cc 100644
--- a/Documentation/driver-api/ptp.rst
+++ b/Documentation/driver-api/ptp.rst
@@ -26,6 +26,27 @@ PTP hardware clock infrastructure for Linux
     - Low Pass Filter (LPF) access from user space
     - Synchronization of the Linux system time via the PPS subsystem
 
+PTP clock shared-memory mmap
+============================
+
+   When a PTP clock driver sets the ``has_mmap`` flag in its
+   ``ptp_clock_info`` and implements a cross-timestamp callback
+   (``getcrosststamp``), the PTP core additionally exposes a read-only
+   miscdevice (``/dev/ptp_mmapN``) for that clock.  Its single page is
+   laid out as ``struct phc_mmap_abi`` (see
+   ``include/uapi/linux/phc_mmap.h``) and is refreshed periodically
+   by the kernel.
+
+   Userspace maps the page with ``mmap()`` and reads the PHC time
+   without a system call, interpolating the last refreshed
+   ``counter_value``/``time_sec`` pair up to "now" via the system
+   clocksource counter (``cntvct_el0`` on arm64, the TSC on x86_64).
+
+   This is intended for applications that need a low-latency,
+   zero-syscall PHC timestamp; the trade-off is a small interpolation
+   error, bounded by the refresh period and the drift between the CPU
+   counter and the PHC.
+
 PTP hardware clock kernel API
 =============================
 
diff --git a/tools/testing/selftests/ptp/Makefile b/tools/testing/selftests/ptp/Makefile
index 8f57f88ecadd..2c3764aa3fe7 100644
--- a/tools/testing/selftests/ptp/Makefile
+++ b/tools/testing/selftests/ptp/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 CFLAGS += $(KHDR_INCLUDES)
-TEST_GEN_PROGS := testptp
+TEST_GEN_PROGS := testptp phc_mmap_test
 LDLIBS += -lrt
 TEST_PROGS = phc.sh
 
diff --git a/tools/testing/selftests/ptp/phc_mmap_test.c b/tools/testing/selftests/ptp/phc_mmap_test.c
new file mode 100644
index 000000000000..963fae0dc897
--- /dev/null
+++ b/tools/testing/selftests/ptp/phc_mmap_test.c
@@ -0,0 +1,148 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * PHC shared-memory mmap test.
+ *
+ * Maps the phc_mmap_abi page exposed by a PTP hardware clock and reads the PHC
+ * time without a system call, interpolating via the CPU counter.  Verifies the
+ * read time is non-zero and monotonic non-decreasing.
+ *
+ * Usage: phc_mmap_test <device> [count]
+ *   <device>  e.g. /dev/ptp_mmap0
+ */
+#include <errno.h>
+#include <endian.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include <linux/phc_mmap.h>
+
+#define NSEC_PER_SEC 1000000000ULL
+
+/*
+ * Read the system counter used for interpolation.  The counter to read is
+ * determined by the architecture: cntvct_el0 on arm64, the TSC on x86_64.
+ */
+static inline uint64_t read_counter(void)
+{
+#ifdef __aarch64__
+	uint64_t v;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r"(v));
+	return v;
+#elif defined(__x86_64__)
+	uint32_t lo, hi;
+
+	asm volatile("rdtsc" : "=a"(lo), "=d"(hi));
+	return ((uint64_t)hi << 32) | lo;
+#else
+	return 0;
+#endif
+}
+
+/*
+ * Read the PHC time (ns) from the shared phc_mmap_abi page, interpolating the
+ * stale counter/time pair up to "now" using the system counter.
+ */
+static uint64_t read_phc_ns(struct phc_mmap_abi *abi)
+{
+	uint32_t seq0, seq1;
+	uint64_t counter_value, time_sec, time_frac_sec;
+	uint64_t period_frac, sec_hi, frac_lo, nsec;
+	uint8_t period_shift;
+	uint64_t delta, cur_counter;
+	unsigned __int128 pfx;
+
+	do {
+		seq0 = __atomic_load_n(&abi->seq_count, __ATOMIC_ACQUIRE) & ~1u;
+		counter_value = le64toh(__atomic_load_n(&abi->counter_value,
+						       __ATOMIC_RELAXED));
+		time_sec = le64toh(__atomic_load_n(&abi->time_sec,
+						   __ATOMIC_RELAXED));
+		time_frac_sec = le64toh(__atomic_load_n(&abi->time_frac_sec,
+							__ATOMIC_RELAXED));
+		period_frac = le64toh(__atomic_load_n(&abi->counter_period_frac_sec,
+						      __ATOMIC_RELAXED));
+		period_shift = __atomic_load_n(&abi->counter_period_shift,
+					       __ATOMIC_RELAXED);
+		seq1 = __atomic_load_n(&abi->seq_count, __ATOMIC_ACQUIRE);
+	} while (seq0 != seq1);
+
+	cur_counter = read_counter();
+	delta = (cur_counter >= counter_value) ?
+		cur_counter - counter_value : 0;
+
+	/*
+	 * Interpolate: seconds since the snapshot = delta * period_frac >> shift,
+	 * held as a 128-bit fixed point (high 64 bits = seconds, low 64 bits =
+	 * fraction of a second in units of 1/2^64).
+	 */
+	pfx = (unsigned __int128)delta * period_frac;
+	pfx >>= period_shift;
+	pfx += time_frac_sec;
+	sec_hi = pfx >> 64;
+	frac_lo = (uint64_t)pfx;
+	nsec = (uint64_t)(((unsigned __int128)frac_lo * NSEC_PER_SEC) >> 64);
+
+	return (time_sec + sec_hi) * NSEC_PER_SEC + nsec;
+}
+
+int main(int argc, char **argv)
+{
+	struct phc_mmap_abi *abi;
+	const char *dev;
+	long count = 1000;
+	long i;
+	uint64_t prev, cur;
+	int fd;
+	int violations = 0, zero_reads = 0;
+
+	if (argc < 2) {
+		fprintf(stderr, "Usage: %s <device> [count]\n", argv[0]);
+		return 1;
+	}
+	dev = argv[1];
+	if (argc >= 3)
+		count = strtol(argv[2], NULL, 10);
+	if (count <= 0)
+		count = 1000;
+
+	fd = open(dev, O_RDONLY);
+	if (fd < 0) {
+		perror("open");
+		return 1;
+	}
+
+	abi = mmap(NULL, getpagesize(), PROT_READ, MAP_SHARED, fd, 0);
+	if (abi == MAP_FAILED) {
+		perror("mmap");
+		close(fd);
+		return 1;
+	}
+
+	prev = read_phc_ns(abi);
+	for (i = 0; i < count; i++) {
+		cur = read_phc_ns(abi);
+		if (cur == 0)
+			zero_reads++;
+		if (cur < prev)
+			violations++;
+		prev = cur;
+	}
+
+	printf("device    : %s\n", dev);
+	printf("samples   : %ld\n", count);
+	printf("last      : %" PRIu64 " ns\n", prev);
+	printf("zero reads: %d\n", zero_reads);
+	printf("violations: %d\n", violations);
+
+	munmap(abi, getpagesize());
+	close(fd);
+
+	return (zero_reads || violations) ? 1 : 0;
+}
-- 
2.34.1

