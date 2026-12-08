Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698281;
	b=BrxtRTPnCYt2MlPIw/vJBH9Szqkl8VmyNg2oNo4O+lIssnabP0ZomB/W6UPDqCNEbNZ0
	 GUnqwFKdiWnsbSSw+H3O5FmIHdWszWkbBPd+3SHtFxmsFA2MaSXd6rDhTHKI5KcmhSDBv
	 Fg5//sncMi9Gn5WP5ciCoEgDkx1Dp5v46S4wUuQOAs12aJD5jT00oINUj9aSNBT1FDPYJ
	 SChULFKTvqqiADvq0lZexKHsLCMXqsm4pSG1yjiY3QkYwuIzONCl+RlxLPO0dDqwKYgF1
	 C6LOO1LjM8kxPusbiNsirT2JKZznrN5UvRL6hRwxkcWDlbRa6FXxRBRlX+Eeu7hSYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
	b=PX7aTSf9Li1RPc94phxqFAD2WJhIbLeHntRgXbUJcdksszIK9y5DijdUi3J2Jz33DQUi
	 JIFWvf6ntYylJMc0VlWK5B0/3U0+jfmmcspvOps0G76mOqtwE/GPy8arZkie1qf2+A4mm
	 eRTqeoLrY8+4reFhsbUqyTf/FNL7Y5K9BmmEnXZ66lp8djcGWFZqIrFmjs81RyILH+qxB
	 lxPcwx9Y2rZSy8hBn0rgHgVwfFprG8QcY+oqKiZrTg3UNj32Cfgxkrh2GR4vM8DtInSCC
	 jDP+fLKQBZkCxcAJA63ACBX7gqXaOg1aYyTI7yJTzwUJvo1vZ6w69gxjTiREOumak3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvm9wW7Z;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695A3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvm9wW7Z
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647609a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698281; x=1797303081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=Nvm9wW7ZN+kmrsTTEVLaF6coc8fDPD0EIgQ9h9DHi/JAZ1JbmhoawYvBfzivH3DDjU
         9B316vMiCL47AjhgwKvPFzIZD3JgtqBYcz+7Jf0X4CeICNNAHcM41pMS9yhkVzsxLi2u
         VOn0BicvIHetC8yjtFvaLUqndZaIJNxXJz9WmBs1TxHlAiuRIWIHI+P5FE/ezXI/ee/p
         +oSMjk6zgzlOorJrykl6Icn4hLQzojU0u8512W7ZEJqdcUXWMGlOv5vaTRIZN1ye3jxb
         j2HqQWzHspdea9AnAZ5RMF0kdlk08d7vN+MTLdpx+69UbaOlraWRZ/cYeuv3qIUwaz8U
         39vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698281; x=1797303081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=KzlJg+EEd6e9lxK6NnRWw7g2ihfDR1eiaHzLPuOYSGwth34eZJExH0od+yQO1eKo94
         flkzK+IKL76uUSWI1rFi9GvmJqqsIEENucU2paRd9zN5Zag+W5y+PMwucliq6cYeIxf2
         s/ah16IyhJAFLEx80xJcTcvDmoLUrONfdeme/O/b4ECaaBI6zm44ZshabfY+/8tT0OAy
         1feAWYdFEy8tbxUico4bHmOEMw0S1re/DbS3YAMpvoUdquQ6Cf8Y/6DQOu3CGb4nC4PC
         2V89z1Z5s5dFsEopGweXVjL6VJE3EKtki5OKfPZGrewKZB521TPyXMMOxh42bGBgudWu
         OmSg==
X-Forwarded-Encrypted: i=1; AL+hErGcE+hR7YwmQ0TFjcxFbilAwzyGBbkQKK5ZbWiv69VO9zNwcUzvVqOelTNCQUkYLM8bfzYDo/Vzr9YZqd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuwrRf50pFdlZeS10i+HQjqlgt1ouoFGMKClL+SnIx0ONH5QBi
	GbUSd/8b8ZxOytC3qMeUCqm9R7Yav8lJhNupn42uONnosWM34pQqkY+X
X-Gm-Gg: AZFdTZdQ4F1ImcxbP7v7T8JVSkz3K3eyftxe17sYs4cRHYYsdxw70PNIKD0e290ZWwB
	JduRc/EN7xbFz+k177toQIVoC1A1Aon7WRCifER5Bk85Nxvgu1MxXvc43bttNNmC2MWwRJpIpbR
	9uHYHQjm6XOJnxz5mZZAEzpq3/5YRViZOhvmylYC6xsZpbvx0GYsOy9/L5ZeTJ2NOE0inG1x+tr
	tLhZKstEEHCREvETfuMq6TdnKmVJyh+ExOQTN30FsaI92hXkpvpc1WZ8721KPIsY0JAYHvyrlLF
	TQtQd6gXMZe0hi+H4Yp4Is+kkl4fq030NLKciQwjA7KhOxSOhl1KVyjjIc1q8ogVBqCjJI2fbQ1
	5C3PlIksC356vNJy7sqTksMyXv+TN31FN/eQUfyu/PP/tc8X1wgRMDXD9dtmcJBuw2iN5kMfZ70
	tvHFZ8Tt8lhLBeg7KtV/X20rJYAPbk7b7yivDoR9bXW1AKmsNOQnouunskUPWZhxu+PNk4lo1KW
	VmQ3DECRXqsj5fv+wsygl5sopqJiYalZJ/gMg3dm8UJ2NZxyztoTOmEnubksBTH7yzKHgZHETFe
	uxRWw3I9r+6B0cRLdlpq6T7qOWeLeskgkMxbXOgaXA==
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b5e064cb37mr10708366a91.26.1796698280785;
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
Date: Tue,  8 Dec 2026 10:49:31 +0800
Message-ID: <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
kdump can omit them from the vmcore.

The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
ELF headers do not pay the cost of splitting memblock.memory entries
at NODUMP boundaries.

Mark the regions from an early initcall, after iomem resource
registration, KASAN initialization, and arm64 pKVM setup have
completed. This addresses the boot-time issues reported in [1].

The main reason to use early_initcall() instead of any other initcalls
is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
as early as possible in the initcall sequence.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2fffc3..4c1ae270814e 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
 	reserved_mem_count++;
 }
 
+static int __init fdt_mark_reserve_mem_nodump(void)
+{
+	struct reserved_mem *rmem;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
+		return 0;
+
+	if (reserved_mem_reserve_failed)
+		return 0;
+
+	for (i = 0; i < reserved_mem_count; i++) {
+		rmem = &reserved_mem[i];
+		if (!rmem->size || rmem->dumpable)
+			continue;
+
+		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
+			continue;
+
+		memblock_mark_nodump(rmem->base, rmem->size);
+	}
+
+	return 0;
+}
+early_initcall(fdt_mark_reserve_mem_nodump);
+
 struct rmem_assigned_device {
 	struct device *dev;
 	struct reserved_mem *rmem;
-- 
2.43.0

