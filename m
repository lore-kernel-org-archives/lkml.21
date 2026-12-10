Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881906;
	b=xtdk12+Hq4AzpoQe7as8yQsKy6TADQFdBeB9FCvpPhtGbmv3rDTV7v5YcegVcV0Z0XY2
	 KxX4dqWXffRV8XWoWieYaOFSNs+n8fPjol5VEldqqliMo1VxEhpSxTtcYWVl+0QclKdAM
	 I8Sqcz2L1vESZ7/QJVKO2oIqTMC4/Q6eE2F3w00NnVQqWpjbFnv0pO5G9/r9eH6nOPrgh
	 fgrKsv4R7UxJOBVoeurAb7ccqNWydL2zBNUEUe/ul77FDLrB2vcSMqM1rK22m9zhlIr6F
	 gcwicm2HBdKb1loIL1JGPJV6dflFzhqa+s1/QUEULtjwAU+2V05/iw+O5kTEvuJsGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
	b=Qmm8LtNByYS4JLhUChZhrlBik/xIK8xnQOw5mF5P7VUTpO9rlfDxqJHo5oGfEj3XEKOG
	 AEhbZ3o52aaQ4s5E4x16uzcXBErCIhyvHgOfnZrXbX07olsGG4tXWR8C8zokXRzv/TW7O
	 bujZQ99F7ywn92rQVf+j8099TWRTpm7IOThgRLKMBYorwmUPnmoqYh6VwBHikaxvJJA0k
	 nsI6U5Ld4q+XKC4ZFp9EcsgjBUL7GzTkAm2dTQ+e7haMSO2E2CZ+dUiUGxZoOUWj7oIKA
	 SLkYLGWioKpu05JCbwmMwC8m+Eh1ElZYEgEMR5+6HUEi6OqBmElGYGSOVAmrRx1V3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B953F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B953F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so802021b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796881905; x=1797486705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=DUjDrtl6Kzu1DzEez+8GZ2ddInsl0J5QRJ+F0i4qvbfvxyN06AZBwVO6KHMjuJCQy1
         GFl4E7qvatdiLu7ovbc0t6R3TUCDqIB4v+s9V8psnUc4NTmXvY4pbJdew/6aXKvAooC1
         qJE4AHvDGoZ3Cagv9e+dLnQ8h6WVZKjG6uF44TEOomLzaqnON9bP9KIBFXryKf6DvWnu
         4vvTnIffNN0XWH5JBEDTTfFKqo+r1eoLzZ9NQri+QG2yFsCTL9SGgPSgWiJw14vEiNys
         uGJ6DVTcWo4la5ClYRT6JOX7d04jb+rWxqjZ8CnAtUfdibJGg+TyCaLcsFc5HlTlnIm1
         TReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881905; x=1797486705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=L3XTD2jlXb+/S8MEnHtLdXwunoqVFwk/Kl2i9fn+62YmbX0zvmrANUV9G7cLZIUz1T
         nKYFqPIy03ysOIFoN+x6kge+Eg81jdHdoIfGQwEThsmjbIzf2W8pUrMKdfz3/F1vkBH1
         ugwQCZBswc4936eMMvj0r2hZIvirpbMQ18nSxFGSPETRLSjelBKPi2/K/EsjT77E8BJS
         t2x/eIto9hPG/AAu2+cSftI4zsqoK1wof2l8YssSWRRN4mCACfsUbyOVDGWjTdJdv+sr
         /sMHEwNACF8mNen8ds/wyhnAuhoOHcO5zoYnOTHUyBS1OvzkYP5deEw9JdCZ65vpIfyO
         MlEA==
X-Forwarded-Encrypted: i=1; AL+hErHyJqQr9VyEPrhp2hFlQp48am74l32kMrrM74YrFtogI50uDiTMwme/QyOpvZdSdAaFXmcJnTC+KJsLVAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzBc2wcuEcTzobKxp3vf7OPOfwvfPIYpgl4ukXJmJw081UKt0e
	neLt4nWQtOO1ZV6onHvN0ll7/hZ0J3Yp6yjEdJmmofVWqrxOEhSZ9RAC9xqbKFr8uQs=
X-Gm-Gg: AZFdTZcehvw6OiwdMjHDlhSkZi5cps5qLMDsAMLM+q5RY+fsTv9+eyH6L3KGfYqCC8T
	XXXxhfYYm4mLkj6BPgAyCc7DCUL31yfWVoHU0D80l9lDj/P2ecADMS+QF9BK1VK+QanL6Rrnjag
	b7vfzuOgZh3lTj80FEccOdjwFM3+OXPIPNBl6TSA5v+4QkTbn7qzkL2qZCNWQqTGJ57rcJjuiCv
	pu7Fuc9Ycp36q/lDRO0ZIPqElAFo5KK1acktB6j3euQsXf9BR6uX71gruDOvqaHZLmUaVxxoSLk
	UgVn3IlhbB+aLcHYH2AV+MsXFFpgn3xsAfzhhG8gIs604jJtV9jxMwp+TugxfW7RoXO3E365ej9
	7d6ZKMvzsMV/24favlGAoj39YiBpQ+d6EjN37fcFHcmOADsogzTdir9hGHMJiD/4P+xUaEsVMoY
	hhPZ8OIyH8Hs3IHx9awDYhEqd3jGKMMEitKT44rPnNKPtVwHyiqt9PB34kA2THZsgkw3MxYsgFH
	gE3dK1Wm2K8pAS3XxRefgFxomM/MBL7Rqugzae8a7oIwerkAyYXeE9EAlun4/QD12gJJVTfzQvv
	/Uh/IjeIWCw5VaCMGNIW4L48WghhHXYQob8YO2TzJ1NUsNdjYrB+MCw6YkijmJyGuCs=
X-Received: by 2002:a05:6a00:1741:b0:8e1:d974:cd9c with SMTP id d2e1a72fcca58-8e4fc477376mr4900334b3a.44.1796881905010;
        Wed, 09 Dec 2026 21:51:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm2724772b3a.5.2026.12.09.21.51.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:51:42 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: atish.patra@linux.dev,
	anup@brainfault.org,
	will@kernel.org,
	mark.rutland@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	thecharlesjenkins@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 13:50:41 +0800
Message-Id: <20261210055041.60488-1-cuiyunhui@bytedance.com>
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

After unbinding the riscv-pmu-sbi driver and attempting to bind it again
through sysfs, a subsequent perf_event_open() dereferences NULL in
pmu_sbi_ctr_get_width().

The built-in driver initializes a single PMU at boot and has no remove
callback. Unbinding therefore leaves the original PMU registered.
Rebinding fails with -EEXIST, and the probe failure path frees and clears
the global pmu_ctr_list still used by the original PMU.

CPU PMU drivers generally do not need manual binding or unbinding. Set
suppress_bind_attrs to disable these sysfs interfaces.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 1 +
 1 file changed, 1 insertion(+)

--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1587,6 +1587,7 @@
 	.probe		= pmu_sbi_device_probe,
 	.driver		= {
 		.name	= RISCV_PMU_SBI_PDEV_NAME,
+		.suppress_bind_attrs = true,
 	},
 };
 
