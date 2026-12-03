Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280693;
	b=hAHDfHvj33TTtMMaFZSRSLaKQ2B1HQDv3e71oERKE2Do2JYE3AX6tSy9xrHvI3lGz9iy
	 8nohwdyFhVS1WIsp1w/NjHNGTDTPKhMupia+Pj5ZCPLLxpfzg6L4ZK2H1FQHsFKJ2HgLw
	 XqTkaVVHNi/uZtmcll1TcuJxEo0qvBXFKUNjIcgdbvwgy3PDDHdamyFYj5l6IenzTReW1
	 s9HNaxzD6+KJy/DisRHQTVVTAfLs2uAQEsYkQdYpLX2ivq7iJJ4swLhqytLq0JTw+ludF
	 zghJXQ3LeXAxwSx2t+HNFVK+Q7c51nCDpA6tWszeOQ3Dt+dsdl39Jsh1FGZIY08KnCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JDrwJPL6FjlCyBnUAgQAO9JR4Vrz1VO2f0AFPsjBsuw=;
	b=QDHeGi3m1s8FVNKFGieiLs62cD5fu4U1J33JjfAPxWf5Cbs9RqEJW3Dv8FI+G2GO8eMf
	 VJmqyI6SMwK2eji7luRTPJRcbcPU0DKKnRlylYMoioS7RJ4RGlXtdu70INJB1t4JpDCtX
	 cROARSwaczHxx7BgQFj1Umoh8PXMDGUZmZqAet8gawG+Zm13iU2c4FmDPAXgVXal+Wkt1
	 8QoWYIyr89hCUfofW8YiKOd4lOG35WkSuH8CMS/jdADtIWV5FSr+iR0kyWEPioLwuV8k1
	 C9f9lQvBW06CZuEcKK5GTJhRiGnm0ter5I/YpBDnwTA+bLvFGy5ZK47AoERayj9AdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPGNTVdx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182D2606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPGNTVdx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so9337753f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280691; x=1796885491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDrwJPL6FjlCyBnUAgQAO9JR4Vrz1VO2f0AFPsjBsuw=;
        b=YPGNTVdxyRvkANqu85VGz8g3AaNSn6qlp6PimdeafW2NruMDhXSPC12J0U+vvG0ege
         ZcE2OfazzS+arzssBHfE5hKmS5EEJMNKHhHcVfXaP2z8xz07OTzLbkavAb3eV8hd2WTP
         BtuuKoycjzPM+QdDdhe7oWR2AeDxFSY2e4w0F2x04FKLOkkeJib3jZYYsE+zxqg6QvoL
         YBJ5Fpcxa+wgBUhi3l0oRBs6OfD0yy2qGTMbUZMB/Wea/qKwMk4QQzKTK3zAOz0scn5C
         26S5EAHLiGTQvPtWX/uQv6YVJw6on3kuQjKuDKofCMnTMewHQ9GxfS0I0DDnOXVRYLtB
         8ZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280691; x=1796885491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDrwJPL6FjlCyBnUAgQAO9JR4Vrz1VO2f0AFPsjBsuw=;
        b=TGEvJJg/3k40yiq+yn3x6QC/okHVYXdt08b2RihtXXuHrWnE4B7oPH5Cr3N53EkPBP
         y/MyniERmC+AXgHQeXl9ituSVjYxCPf86BwP00DsBMMKmOZw9H4Ot2HLB3nNB3E9OpUH
         sZMALXe/Yb+/oauHIsWUHdYdJvU8HN2lX3nsvDD30fL33HqUNCBDcYd3MNUV76/hoM+j
         B0QB8EdPo5POTsiy2PZFEnoVep7OyQixuOcMr4m3skcTrskL+w9Q4JByaFlD+xwZZ9UK
         iOCgQG7eR3huvvSQr8C0aKyh+77vjwrUu3nPiSKda4wRLZwWX5FQIePTECIto97huFEB
         oxpw==
X-Forwarded-Encrypted: i=1; AL+hErG/XQnb8n1HXYRaCSwuUpd9PJCWCiyxlwbFWNWPuB8Irb+x5A84v9UxKbV09ie2bgCHPWceHN5h2KlxeoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QZg4pt6grn5WL1OLMFpYWIOqTRPeWXg21Gh3cRrcKywa+6chx
	5KQKXjOrkeUvcupDOEPbYixuqn1LVi3z/CPdk/rkesOKO2YM9CKTmlkn
X-Gm-Gg: AZFdTZf+JjLW2x20e41tHQftNEKvUAwOqTo+yBjykuatmR3MLAwN+YM/Vt92V3MWNh7
	a/jUCaS/QOLFsO5mtE3UhEa/LjqCmhcIJ5Jucu/zQTVxlBK9yW56bvnRCmQWX4Zj5cOfWsfIywj
	4X7ovaYyNWqVWRlCtEvELZXUb/CtpNJCXQnpAgkD9cfj+mUHiEdJHsehKT9wJaZP5e+6bzOjYiL
	BWLW0aNpNLxKnYT2b+J1ipmTPuQJfWBA+CW/zkIqxFqzbtVJ/HdA49M4q2j9Vut3WH1pg8Bjbf8
	qNsP1/9MXPM40vZX5j5iFdire4JdFbeQukPCRN8U5GuDaEb/E8SBZRxLNeu6dSwah8czrAlayE3
	iGG0EB+AF8QUdNOnKPSi+p3W2UQfA86JvNdxevdpah4P4b1gLEg3EA65A+DB29NFBNUWWntHlyw
	73onKtcKtGabLkPwafR0SJ0MJfmsFvKSu51jfd8WHAemlfZgSArlNwM6F104RF7Xxm36bB6g5gd
	CxgUbieVo9eNqJ19Tf0QGHkw88elqFRqhUpBe1DkATVzNKY5oNwV25sSdkR0O0RME4pRzA0k18U
	bEy383G8AjX9DGfTYV0B5LPPJ/3jezI=
X-Received: by 2002:a05:6000:1848:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4c8802e4669mr19530834f8f.33.1796280691271;
        Wed, 02 Dec 2026 22:51:31 -0800 (PST)
Received: from thinkpad.lan ([2a06:c701:4778:ae00:1570:7564:8573:37])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm84253590f8f.52.2026.12.02.22.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:51:30 -0800 (PST)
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
Subject: [PATCH] watchdog/softlockup: Fix CPU utilization across counter wraparound
Date: Thu,  3 Dec 2026 08:51:13 +0200
Message-ID: <20261203065113.686608-1-thnkslprpt@gmail.com>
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

Store the difference in a u16 to recover the modular delta before
scaling it. Keep the percentage in an unsigned int until after applying
the 100% cap.

Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
---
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

