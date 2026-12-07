Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644377;
	b=zX2slPU4qLZbdGD+xNt+BJxPXKxA/3AujAFJNYdlzaAeAL9pox+P386Il4cyW/Ip0zod
	 +BjiEOFq+IlRdqMUPzqGfeP3VbClEdCRpT38d8+szxEWjyPbXN0vI2lx1v0tRQtxoUA0/
	 vdUIwYEHGhQ7/LUFeBD4bn3ZtFOGa8lWvPXT/PgbDH0O4E8HTXq+7+u6uALJB8NlCi53f
	 KLdJpSMYFBur6Soa76Kg+pDWMExfUVFwVgm2uYu2iuTzGudxtuUH2oFPgwMNGIQ/GuTqu
	 e2Pt+hwpVakurBBMthbqvFGLC8PJ9QZfXKm4BF/eKOevaHoostZgmjIpjXwSoj2gUjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/p2GLZhP4S4LN+sI3wnyQKHBRGq1IqIOEETVZzmk8gw=;
	b=fRlhHJlWTuD2r5r978iGTJ53tHV+QUDPUlpKdnBrTUmFvUlTjmUPtD2fco9NIMGFKRPG
	 cZRvkKbm7S+gDQSrgrKnGZH1vgY3UCXZlI2aLG6bQgioFvCigZEq4sw5XbjaO4NSWuT3U
	 4uvJTVZGrflCL/u51iDmHUQ4NF2iPDFimlhhU6reILe0eRYE7nqD++XL11wo5f0lia75B
	 kAyLE8k/1wQKHoZUW0xgdTEj9PW2+itdy5RgWCnpfZrueQG/VpkqWebeL4gZKaB7+fxq7
	 Gf4+CheX6ndgJRBO30HMwFRLpWn3hX/Z4gHFkhbm65sJDn//R5mzwrTLjHXMZLuSo8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/EoaFqN";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E25D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E25D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/EoaFqN
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so4190973c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644376; x=1797249176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/p2GLZhP4S4LN+sI3wnyQKHBRGq1IqIOEETVZzmk8gw=;
        b=M/EoaFqNtVpFpSVvHkUIuMgaUBuTDoSCJcWTT3mZUGTr9qjNocUmRw6+0x/B35Qvt7
         66/RkL6g1o9z6LRaKp5yYpWQ7sJc7zOu/fmCQJ3bh9PdQf0KhE1Jsq0ueIZj2fNKw5/j
         i8p95eMW3civ4Kl9HOY7kdIG4RAoq3MawPdjjL6AjLzcsIT/0nPdVzF8ANCBtCiDfTJS
         G8E+DbBsv+wc4XLF9h0pILpDEKk0wnJxiWG64ibuiyt9R4D5N/GWX/L+QrSV6/JQW8Vd
         Rmp9/u5ut8m0hbAUdS3skhZ0wpw23EWkjOubz3UloV5GWpVNh3rO/AgfaFXkFuDiC7Ty
         cH+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644376; x=1797249176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/p2GLZhP4S4LN+sI3wnyQKHBRGq1IqIOEETVZzmk8gw=;
        b=jbcnqHEPr0OI9chTW+i0m19aeJbZNvchsnX24ErR7rjMACRTSiriQgDj5iz8lDITgl
         twKHYkifvk1Q7vb6TC9OdbfdKDsD3pkW6pAIpYKXkHODJeRaH+H3R4pFZtsopWqUwHWz
         cMGTTK+bbtpfRL6vWVYQ+8HZ3FSHHh15P5tEZhyKJcg0359lmnEk1TVzsjXy0dGHXrzh
         nE6tfZiSsryRBubE+ESWJiBkyZUak1Q6NkE+3bGB5DuD5hZ4+pvfA16xIOP+whfazxuw
         dVIoYBr86QHDzjSEowxY2cUFXNoHelbgIZmrKjN5z5I+fj5C3oCwACJykYwXUTCLoWfO
         FJ0A==
X-Forwarded-Encrypted: i=1; AL+hErEE3wvJBQwoJCjsDeQieLYyD3UZLqcjy8pcJNXdHpvCruH5x2+KAcUYDboO7XxE5TpRnz6R1yZFUltBgx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB7RzJNDSDEfM3ajRzGWW6TQoXiUNTSjYdNKFi2FNeOfuePoe7
	cXOdomra74P2dLH56gHzN3CrUVo/L7+1v6f9omkf7n9uclsTGjByccIO
X-Gm-Gg: AZFdTZf1F7nxy+zk7YHyAMexEQ03jJrECp4VapeXCXdhTTZZLVPSy7hgkIkk7vUUZgy
	ybIzbC0NKHk5/F2sUN6Hx8NQc1RcYHpHD1EZmqvbQHose4emQV/A0EYXOsSpp2cVfJvwTci/dTo
	yncEpXy83+FJQV4MYAY9ZDEkUbY5t5b1OojR88CzquK1l7DFt3ce8NVvdbPbnhEjm88Hq1K5kwX
	kX4J3B/HGSbHDhboimDVCe9koCUtEWJ3AKPuy31WVBrLJT5QY/StzuFYCGDAakY21rs9gnrtzVt
	TTFowU7JXGfNlVWAwLMQSmZv1kK+n5tgJyQKgWfACELTOdV5q1yMYnaiJ3LxRUxre0M+9SSaMRN
	gVfgu69r1T2103/v/8d5JfSJ248/8BBJIdesn0IAlZ9kZDiWP2GbMkxhNd/N+6IwbLlrQvOlGqc
	9IeLUYqi+iAnHtLnJ5JdBxzuFD9txe1TZbUpu6KWj/1kCm9mWChlS9YQ7iJUous5KSG0att3zs0
	5F+WcqnOqZBQ7q5OMxfnrr43ZQrK0WGqsyDYVMBUKD/9J380qOrZP99EaHIVgh2Ipq0jM1Oyfsb
	MAouPIm/TUcN8QhygBCWF0OkPAjaUG4euFtPUv8wAOmschQq40Mfnz0FjlFOhMTmy5dvMZ8sgSV
	Z7qEjoE+H+4wR4514rC93Ww==
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id 5a478bee46e88-387521ca799mr10868069eec.35.1796644376120;
        Mon, 07 Dec 2026 03:52:56 -0800 (PST)
Received: from cachyos-x8664.SNU.IN ([103.27.167.100])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm45822808eec.3.2026.12.07.03.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:52:55 -0800 (PST)
From: Shankar S <sankara1626@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org,
	Shankar S <sankara1626@gmail.com>
Subject: [PATCH] x86/amd_node: Do not check the value after a failed SMN read
Date: Mon,  7 Dec 2026 17:17:53 +0530
Message-ID: <20261207114753.1203617-1-sankara1626@gmail.com>
X-Mailer: git-send-email 2.56.1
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

amd_smn_read() tests PCI_POSSIBLE_ERROR(*value) unconditionally after
__amd_smn_rw(). If __amd_smn_rw() failed before reading the register
(invalid node, SMN not initialized, or a failed index write), *value was
never written, so the check looks at whatever the caller left in it.

For a caller with an uninitialized variable, such as smn_value_show(),
this reads uninitialized memory and, if the stale contents look like a
PCI error response, replaces the original error code with -ENODEV.

Only check the value when the access succeeded, and return a zeroed value
on any error.

In-tree callers check the return value before using the result, so no
functional change is expected.

Signed-off-by: Shankar S <sankara1626@gmail.com>
---
 arch/x86/kernel/amd_node.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
index b7926ba361..feb86c03e3 100644
--- a/arch/x86/kernel/amd_node.c
+++ b/arch/x86/kernel/amd_node.c
@@ -120,10 +120,11 @@ int __must_check amd_smn_read(u16 node, u32 address, u32 *value)
 {
 	int err = __amd_smn_rw(SMN_INDEX_OFFSET, SMN_DATA_OFFSET, node, address, value, false);
 
-	if (PCI_POSSIBLE_ERROR(*value)) {
+	if (!err && PCI_POSSIBLE_ERROR(*value))
 		err = -ENODEV;
+
+	if (err)
 		*value = 0;
-	}
 
 	return err;
 }
-- 
2.56.1

