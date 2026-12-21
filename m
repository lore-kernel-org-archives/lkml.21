Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855150;
	b=09yni+3J9cLORXab7HWnsaYVXJZehW60kYfeg7aLGQx843/+135+cqneU8M3+AmylRH8
	 iy4oVRTPyidtLoCWuuzqcCvxML8pO/Bis+cWhIbu5Q6c4OaaKIea0aJ2Yxb7GBZrb6/5n
	 Nvg3CR91bTZ4TXF5XWTARMdMNAaqlFh7QKOe4Onyw+e2INqfjHWZWEN578smo7OSPSMHb
	 6RFxhy7NKeEmfD6neuG2T2zMZUIhNA9KVq5IYWzDpJU0FxhKxUMVsg+1BkxpwYCA1WJ9J
	 l4N0xAX19IWD0AiHejPZZJuqbdmAKClm5233BF3BbW4YL0AQ/dKqngaG4hf010GiPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x4pAxWDHgxRp06Mje003jDCIy2nrz/hKAjcms9cH0VI=;
	b=F8saghld4n0lAQhokWYr0SmHYaEEN6eB4hz1Uz3H96awv/nT3/7vkVNvAD+TpGSRsZI8
	 pyA3qwP+MdXWt4zKnFXALQkX1fYPHJacJBzc1gfEbL4z6UGR4PswAwpbhDFzCqwOYzQGV
	 BArALEwZZ3JJGjRgeyUC2r2/5pcT4bbhBPC32UFjuBLrSQnzLTb8xhRZ/4GPP83TjDUJb
	 QeRbL6II7FtM+4f2wIFJ7un74KTL3S9f8Sja37sAMOwzJZpcYeJ7A0Taq16MLCAQgdQzI
	 KtYttBIB+7axAd+DeM7aRxMfMvx14soaQlQaGdIYGVsR9070aT9zAFUeuWGIvysFqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8Xc3NuC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C954D606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C954D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J8Xc3NuC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso5620151a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855148; x=1798459948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4pAxWDHgxRp06Mje003jDCIy2nrz/hKAjcms9cH0VI=;
        b=J8Xc3NuCAzzschFoz1hWd0REB5tAe53CZy70JZ2N95TsN7cHUCKcMtgNUVB+N5F0Lb
         wLUXDhhvExgXAkavoDYHFoEPYuMSnKSPwRfYTemLGPmmjPsah50mvhekYT1x1aclKaqc
         QikTlVMxhRT6OWd1O9olFn1QzQ3f2TICVlrUAhxea1N/WLov30l4YsW+d3bJXrf/rI8K
         fgM3BgKq9kNj5fFeoPa5wDz6wPFqFNKhzAcDMIhOB9iPsLA20GomtA357KP96EDuY0Bt
         5MOaU80BSUSsmN9hE0Qzoc4NhZ71Dbe4zj2mq9QnCWWY5RIV3rHIqMcIRBSuSNj1E05h
         R0MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855148; x=1798459948;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4pAxWDHgxRp06Mje003jDCIy2nrz/hKAjcms9cH0VI=;
        b=IKmN/ScqAJ7/Vkx9NHeBYoTccj+VvSq9IWSAoGg9OPe0HFb3jKNLBR6arPIMbb7luw
         EkpmsIFRlPgWnIe0+01ujy5MHkgM2GJu8O7Il9PVOfIq79UgM8vuDu4ORKZQklDHuDb+
         jL/V0CdfemKbIBgSwmQ4rHdRUTcODqOVqpz8/XIlBeBkEGZ9WImwp4g/0xblVtKpjWtb
         BfvqEIrNO0tqI9x5NG8cUINmIPCDAB67eww0ruWCzs5ZkZKK4r/Pp8hruraN8+qCzu5L
         k0mC8nZFzQJzFJJomsydzbmAnxtwmAGijVzi7wLyWXSacOz8sv2VFTRLHQI8k3wgkQC7
         eG9g==
X-Forwarded-Encrypted: i=1; AL+hErG5cXzGbNyvAksHLAg8wumWvkMQZl27TCgTvsiTcvqhcUUVymOwZPzj+Axly2iNvZhnbGBfQlwceIvSih4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6DsGuVZsRkHdzKlF9S5t4rhxmXGKHBBJwVqR2Ph0fmoKZQyX4
	zJXPVdW+VRjOwPRZKoUDezZxyUprGc7WkUh26uLqgYY71ADvemBI6ytgwKSDFuZa
X-Gm-Gg: AZFdTZcxXv0VsF3TtNHPprEZakdNcdhWWzdSnlHjsI3SypEm3j2u2tkVHkA6srIx6Ce
	xn7L2AYCAh+nP3DT9RKxpdi6jdHsk+WvcLu+fBEZOUx2EtJUyuYjSw5oK9ArnCQtgZRMvKT73Sj
	xDdQZ5O9KlhiNtf0gUzo4C2hnEWSKtp01gai7ReP7tf9zHzLQJzgS7Md83GII28hKVOzwmEcuYO
	j/stTfECSWIj5gxuD+D3UJ1c1O6IpKprMKYUq9eHZE5eCl2gGNB1Wr3AAKWQ1mtiMfYxE5THALW
	NjgyHtQqJS4T5NaCvLWRo399NyVBoy8WaZme1bpWhLpKhB5PMJ85zRDT6aEpA8COl9d36XOfVNf
	7/qTwMW1thOxwFzldp6z2YtIpddX1j963CyLxmFbH53aaC6oIDtCy4Cgc3iXL8IXINFjjXZgA9t
	PbYE+Lj5g5f+eNF87Mz6Cv+DYw4EmHLONNHD028UPt+/SNcBv2wYXTCVNd333uZ34lDo6OfDkRr
	i1QwzjHaPwRUUGRT32sWa4ecpmFfJ0V74Uyrk5hugnrt8n8AnCuMU2vYkKbkxReG8a4RboJcS5C
	H+IWOqenmAllRG667RfHMUP9FNKc7Ajov1IRkjIuiyJofhgpl9IC4GZi3oe9KvbJh/9LlwdtN0k
	Mekk=
X-Received: by 2002:a17:907:2d90:b0:c52:1ac1:9cbb with SMTP id a640c23a62f3a-c599c068358mr415236166b.0.1797855147882;
        Mon, 21 Dec 2026 04:12:27 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm167187366b.12.2026.12.21.04.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:12:27 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Mon, 21 Dec 2026 13:11:40 +0100
Message-ID: <20261221121140.36526-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C908 implements Zicbom, so the kernel uses cbo.clean and friends for
devices that do not snoop the caches. But on this core the data of a
clean can still be on its way to the memory after a fence, and even
after the write to a device register that follows it. The device then
reads what was in the memory before.

On a Siflower SF21H8898 about one of 140,000 packets sent by the CPU
left the Ethernet port with 16 to 200 bytes of old memory contents.

In floods of 200-byte packets, with this between dma_map_single() and
the write of the descriptor:

  nothing     23 bad packets of 3.4 million
  dma_wmb()   13 of 1.4 million
  mb()         8 of 1.4 million
  th.sync.s    0 of 2.0 million

The cache operations for the older T-Head cores end with th.sync.s. The
C908 has the same instructions, so use these operations there too. They
take precedence over the Zicbom ones. With this patch there was no bad
packet in 3.5 million.

An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Suggested-by: Qingfang Deng <qingfang.deng@linux.dev>
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
v3:
- write the id of the C908 so that it fits into unsigned long on 32-bit
  kernels too, no other change (warning from the kernel test robot).
- v2: https://lore.kernel.org/linux-riscv/20261219133601.1600094-1-matjss3346@gmail.com/

v2:
- use the existing T-Head cache operations instead of a new erratum that
  adds th.sync.s after the Zicbom ones, as suggested by Qingfang Deng.
- v1: https://lore.kernel.org/linux-riscv/20261218194613.2895424-1-matjss3346@gmail.com/

I found this with IPsec: the bad packets failed the integrity check, and
a capture showed old plaintext, or parts of older packets, where the
ciphertext should be.

Tested on 6.18.68 on a Banana Pi BPI-RV2, with CONFIG_RISCV_ISA_ZICBOM
enabled too. The speed of NAT and IPsec did not change. On for-next I
only built it, because the SoC is not supported in mainline. I have no
other board with a C908 (such as the K230) and no errata document from
T-Head, so the description is based on the tests.

 arch/riscv/errata/thead/errata.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/errata/thead/errata.c b/arch/riscv/errata/thead/errata.c
index 6f1c683f0ec0..5e5984b8225b 100644
--- a/arch/riscv/errata/thead/errata.c
+++ b/arch/riscv/errata/thead/errata.c
@@ -24,6 +24,8 @@
 #define CSR_TH_SXSTATUS		0x5c0
 #define SXSTATUS_MAEE		_AC(0x200000, UL)
 
+#define THEAD_C908_ARCH_ID	(BIT(BITS_PER_LONG - 1) | 0x09140d00)
+
 static bool errata_probe_mae(unsigned int stage,
 			     unsigned long arch_id, unsigned long impid)
 {
@@ -112,7 +114,11 @@ static bool errata_probe_cmo(unsigned int stage,
 	if (!IS_ENABLED(CONFIG_ERRATA_THEAD_CMO))
 		return false;
 
-	if (arch_id != 0 || impid != 0)
+	/*
+	 * The C908 also has Zicbom, but a fence does not wait until the data
+	 * of a cache clean has reached the memory. th.sync.s does.
+	 */
+	if (arch_id != THEAD_C908_ARCH_ID && (arch_id != 0 || impid != 0))
 		return false;
 
 	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)

base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
-- 
2.47.3

