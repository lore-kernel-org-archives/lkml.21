Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532235;
	b=eIM9xC7pFXqoCWfnq/7rrfAoLwHFJsfSntHLi5CZaOqRDQBPjxqh/a/vOm5iyhY5d6rn
	 bYTCHPUBHh2fs8JpCMW/l45ZsUioRUR2z/s1XU49uQRgBYVm7TZ0E04OseapHVPWHmP9g
	 fRN65L9BVfPmC39BdolphN8iuFVPXyW03CWXnt5mERhPa6qm5aQl2TjxhONophKvjKu/n
	 0eHxcfN2SBNaiZyNbC7jxZIMkHIHhdNQhZfJyL959F+wNZ4HuzIL/8lDDA4r9WjSSxFoj
	 Gep4G8jBq4WDDS6+XoVwR4pp4SOS5G0lQu37ZJPTgvZcoys+WXmkiu8sggRk8tZcEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hkzZKPkhl0H/89MxBPELxu759j20VDfX442ruo4ixvo=;
	b=4FxygFeEG+SSQG9kFMqNoOZ8SGNz8L/bgrzyh7UwXknS1E4Na2esS8JINtpoN3QE2QhJ
	 Gp9SttdiUq3bIIBx3sx0XytOKBEzS85h42ONfJK4DVg5u38Olz5jbemJjU23HFjrOT0kg
	 14bfyuyh2L1ZS+H7vS3EDLEln8wPHrK6AUVtqvtB5WosABW8q3Clzfn04shlaCzDzuW9s
	 MTHUwIPLMVwKUpA+VkM+qiBesgLSw52vfZ6nXvWkkR3qUNIkQ82PLS/2dZEO/V5pJ78Mr
	 GrXsimYuonSe7z0Yl6+A7aTJrwTjxPiK/QafhIdcsOT+l09VXfEuiJ/sw8MgiASz/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMXGm8jh;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B21606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3B21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMXGm8jh
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so17074325e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532233; x=1797137033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hkzZKPkhl0H/89MxBPELxu759j20VDfX442ruo4ixvo=;
        b=oMXGm8jhZ2/VpCkZpMfzwKgu6uxMmpd9lrKwdTN+QfL7LciSf75A4828LOLNFMfjfb
         wQO+6TZ7HV2fY59p1HrW1cfPM38mZs7x2Atrtdhd/93Itg+Y+McyCCVmMAI7vzAusDam
         YeKqwtzTsx1OpheBPXzFmG7fq16mLxdGp8dHsgbBU/TenK3kksesF4SpH9nnOjHU7mtu
         h2xyMbdbHJbKnTp440yi7Y4qT5bUlq8YieosacBONYZtB14AtATN6fBlKDUTovIzCAd+
         iQ15CS+vO4PIYJPZGemiE8fVqBx2yLuzAO7r9fLKgtcTe/ylZJUwulPuFXS1vGBVfJRm
         NkKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532233; x=1797137033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hkzZKPkhl0H/89MxBPELxu759j20VDfX442ruo4ixvo=;
        b=craSiPfPjyuTKxihsYZZfxwA3SPIlj7SZE3IC7ZM7A4EvfE11uTSfmLQMiGEnURvPL
         i7gpOPUub5JQslgiAMAoxuzrrG80JkIRj1iNlVYy7KhaRITRR52zq3FOIUfzscnynLIX
         GlJJG/xmc7cOv44FtmFhhDHEedJYJ5Ngw36JRyYrnt0gbgqbAOqHygOgUy11FpwV5rG0
         CMip/Qzm59YgGvxStu2y9BrY+4sPvQtQIII7rGNty4D0DmIb5amG4lIR4jSu9sAsfdtS
         1vr2ZiIeiL+oxphT/WCLQrlzUcPqzr+rY7IjSmVGmGW76goeK/5ZBlZhSpAq3/kfd57O
         /4IA==
X-Forwarded-Encrypted: i=1; AL+hErEtu/954UBIPKarjYLllCAuvvUSBLWcA7qiCq2+tIGz76fBS1XvTeeRD1T+E3XiSR+cu7eQqp2hOsQhUl0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xp57v1X/GiGBdYlTWO4O8FEQPpYgsHz4FlTJuqT+6/nTxI8qt
	SBQPZgGatr7daMr7BXn2Pz+3tcqK6h0pXwq1o8boh1SHhKOouf8AmYm2
X-Gm-Gg: AZFdTZeqJf48WcNHh/wCpf89q21IxuR6tJG6o4/O234mBO2A+k9/Kkbzv0CrLcHwYYP
	FXb5W+eQ3HNnd3PNzt489cZqfuAs3gCyTIxotPee3Ql9EbtZsvl2//b91+aHu93AyOZuIA7aON6
	gs5bk4MTgPjJ5cbhvnJr1vxyKKAx9ozDSNVYgmemvO9LPXa4hPLDS7hGphcsxs8Uc2/tcXVxG/s
	zG4xmNZhpkNGfvIaGf201IxmLADzzbRXvtZCwQrqh4Bv+xUSA/5YmeHa7MHd86xP853vQXQbGqT
	KqhJLwzQXANrqHOCLxlyX+oOerTs2m3WnXTP/GKCPxFNQvYSUmsXmvj0d2FO3uLO8AC0DqrMEO6
	qnQ8aIIpK1tTKyFr4YA2c4ET20vpXvNEndGMiGqV84MCGYP6xokG+259kgy829BEx9KY4B70iNO
	i7dSQCr/oY8OiIk4tBAdxk/twbPp/8lA6f/dv6daqjFLmFOsOjBXf1jC1dmnGO9/o55oKnZbmqY
	C7yBcJDM4B9SXRJm/QV9gLDcyJua0WC7UhyK9jGkVyMb48G0sZ3Wzh62Kg8FvZi+QrwOZpJ6HW2
	GfPkjl2lhfYOIJDm8XiQe6pVCSS0
X-Received: by 2002:a05:600c:8b46:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bbeb8bdaa7mr134426095e9.10.1796532232998;
        Sat, 05 Dec 2026 20:43:52 -0800 (PST)
Received: from thinkpad ([2a06:c701:4744:fe00:1c88:5e99:ebe4:4fa3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17cd773sm65678155e9.3.2026.12.05.20.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:43:52 -0800 (PST)
From: Avi Weiss <thnkslprpt@gmail.com>
To: akpm@linux-foundation.org,
	pmladek@suse.com,
	dianders@chromium.org
Cc: tglx@kernel.org,
	yaoma@linux.alibaba.com,
	yaozhenguo1@gmail.com,
	mrungta@google.com,
	liusong@linux.alibaba.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] watchdog/softlockup: Fix CPU utilization across counter wraparound
Date: Sun,  6 Dec 2026 06:43:37 +0200
Message-ID: <20261206044337.93661-1-thnkslprpt@gmail.com>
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

update_cpustat() keeps the low 16 bits of each quantized CPU time
counter. Subtracting two u16 values promotes them to int, so a counter
that wraps gives a negative delta.

For the sample that spans the wraparound, the softlockup report can
show 100% utilization instead of 58%, for example when the counter
advances from 65500 to 100 over the default four-second sample period.

Store the difference in a u16 to recover the modular delta before
scaling it. Keep the percentage in an unsigned int until after applying
the 100% cap.

Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
Cc: <stable@vger.kernel.org> # v6.18+
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
---
v2:
- add numerical example of the incorrect utilization reporting
- add stable cc for v6.18+

v1: https://lore.kernel.org/lkml/20261203065113.686608-1-thnkslprpt@gmail.com/

 kernel/watchdog.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index 64da2e500144..b75564260562 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -489,8 +489,8 @@ static u16 get_16bit_precision(u64 data_ns)
 static void update_cpustat(void)
 {
 	int i;
-	u8 util;
-	u16 old_stat, new_stat;
+	unsigned int util;
+	u16 old_stat, new_stat, delta;
 	struct kernel_cpustat kcpustat;
 	u64 *cpustat = kcpustat.cpustat;
 	u8 tail = __this_cpu_read(cpustat_tail);
@@ -501,7 +501,9 @@ static void update_cpustat(void)
 	for (i = 0; i < NUM_STATS_PER_GROUP; i++) {
 		old_stat = __this_cpu_read(cpustat_old[i]);
 		new_stat = get_16bit_precision(cpustat[tracked_stats[i]]);
-		util = DIV_ROUND_UP(100 * (new_stat - old_stat), sample_period_16);
+		/* Take the delta modulo 2^16 before scaling it. */
+		delta = new_stat - old_stat;
+		util = DIV_ROUND_UP(100U * delta, sample_period_16);
 		/*
 		 * Since we use 16-bit precision, the raw data will undergo
 		 * integer division, which may sometimes result in data loss,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

