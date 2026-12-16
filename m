Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416539;
	b=ffMwK14doe3kPn6NTd41oqWixqHQOTmGaUcE7HgPLzy/ReoNrmxWRD1MnjRTqnLTrnhg
	 NoKv88qFsVKpywkisBdqwxMoCPCm0w8e0g/i5zMrjvf7nOgFlKm3heZyAmd9YcWTyvBFt
	 O8i0iFoR37zlsgWC1lp+w/4/KgjW29FvzbrcZtdI/bGnDQJjw9FeR6R2+RZHqGEvWxB+1
	 Kq8SStUUHECK6vdip5l5RRp0ahsN/evXRzxxfqcBm5orhLALp/Lc8VlLwfpBlLZYUKI6W
	 9K850eW+SOakCyIUUCGIod3D612+89SJDemobQSglQU6bOot4QsBTl+IQUaMhn42kYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
	b=PWymJYMOmvX45rGMCIIJW/easzPUzZqJAZR9RQKzog43leyRCwLxp7uHG0Qjw3NjsOJh
	 mGazibykOq5vjzeaz6GXLiAdp47UGD5S2dJxSbfy5K1mxA+8d9FaTk6NV16gUOHDBqE7j
	 m5pg8E9t7c2C3MIgEmdd6jdhpVbfxt8Z2i2JvCD8aM0+xeoqPPv5huQUOjHXdC/95xD5d
	 Vu3OyQcwGRg6onhBkKulwrBK/Y6GoAGNIP+NX7rCz+c2mAMBZLR0esg65ya5RHHxdkx9A
	 +5iOajLWvxycGWozohLa2INtBUNlbpSsEDGveMcqutQiUd2kWugX+0SJu9C2aPAjQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NubPuANB;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCAB606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCAB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NubPuANB
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a4e434818so1067557eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416538; x=1798021338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=NubPuANB8GNhKB9i7VIHB9zOcrRN2WsRv1g8L56jtNlGn5zIr+miMcUWrKpYGXSjkN
         4kcrupKDBEpSyTuQvT18KblRLPtvoITfxPaNFfQTPOy1lwZWSW1Lgr3KuOPw4azOHsno
         9i5Ts8vPVUdqR3BAZMwjsen/xgHNPeKZVqA3prmRDc6CJKn57I7kqPQnoQdeB42S5x/6
         MviER0wzOy/U0avhIBLbSuIXtZjgL3lpi3qkSD2tBX2cXUV8fNET1UHTjw3/gop46nHx
         OquUBoQPBF8jH6QKSHeFSZ8DjlmSvM9kw0+UY/m1V3mfFw3h3weaEgwg9y9JSlqVJeoL
         jfxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416538; x=1798021338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iby5U5041y+B0OrNjjXD6YkFO59823EU6M7yT9XQPsk=;
        b=mScS9oTsW7ZeeSzg7rPHOb4jnWIeHv3J80MEjHDiUU2mq+HZRGiRXQhFsHF1HgO7dt
         Dqx4E8Yxge6B0A26cWQv6B67oNilD2RSOXSEXy5xO69sWYVEv24xYgjYtuuVO+eP4dhh
         HIWnwuEGi/A0QNsLvt/gnq75OZVh3/u0/bVUprn3I1ZiYCobzqDyRkQ/M22lBWMNbfJJ
         r19MKgfY8/LRFsV+qp5A9tRT0ISE0hzyjwGo7AgY0WiqjAnASehMT4QhkeNRFpuPCFxT
         YypIOFmYJviHqwXSvqelM/wJnGNRrHrolLCqPYL8Ff7af1hRTnisuS9BmR/hOrOWZXcD
         XtAg==
X-Forwarded-Encrypted: i=1; AL+hErEyCOHajzO3l8ZVtjU9cTxfUZqPp+mQWGVduaUDWWNP7FEnDYcZCL0lDDBelRYli8DO5LljdZN0NOGR3J0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKuCDvZ28q5LtMPnML/vOOVnHf4u628+5gtfO8I0DPrg1RtHzx
	K3e9X8vcPqaJEch+OqWGQBXOPsDQPTEKkTMmIhzewNwLdeZ65tVMHNO8
X-Gm-Gg: AZFdTZcbsJMELMfZGm3fcQAHaBUHQ9i+i/xFiiFFl4HehmkNIWekqY1QpP31W4152ki
	PgmbRBhHblBWqwSHwj83M1r8afOLVFR00uRarR7dt/es5PWAIXUxh4jh9ALuKxZVqHDCMrlQdUP
	cSzKH1Qlt4569w5eRjURu6bKdiQtBK4ph8pmBBJeJXnenvFdvH3oSC4Ng0E/H7IKdSSCdR3AzeH
	cwBwOCCibuZ0gTFJeBdWGy9CojnRhnnufgHPVCl/8KDKhU6dNdqHwu58xXk5iN8IU2Qa8j1GFHv
	zS3zKXsYwAHWgJqycf06+obqwfR/6VlZ1RV8Yova1MSXs/Zvn3w0M00znSJPcINyAqsJwWYotXE
	Y/RntPCkWDJn+HrzGJBBfEIygCQoqNFyXVBBsRIhf/vXFtG+pCCCPIv0XP+uuTnGgrVz/DzCumb
	2ti79CwTw7Octpfms+yEQ9tlW2Iyvc7SKgj/BwNkRw+DXWEh8OxfY3tj/1d19Y8CCP2IqyVnSb/
	0u2UD6tfUQ8PxYpTN073aoTfN7tRqBkO9FK4U81Tu8aAWR5Bd4U0fG16k0mdqNBqdlh6IKw4w6q
	Ccal8vvhTDaZvq+wWXdOBjzuTJ876V3lK8FukmwbdxdvXbNJFTc8sBuAc0Pq60WjWF+oEAxV156
	DoBauDtnJEbhsQsOuuJRFnQu1THGbdGIkhCEkJHvU837nVgIUve2kNF3aB5OF1/RHtdJfU/Rh6J
	VtJr5z7vQ3RND+2+8Rz/w=
X-Received: by 2002:a05:7300:c011:10b0:386:ea18:7868 with SMTP id 5a478bee46e88-38a5745e9a5mr1863043eec.2.1797416537551;
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
Received: from Developer ([102.70.116.82])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm10212603c88.11.2026.12.16.02.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:22:17 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Wed, 16 Dec 2026 12:21:59 +0200
Message-ID: <20261216102159.1434-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
renamed the /chosen property that carries the KHO boot memory range,
from "linux,kho-scratch" to "linux,kho-bootmem". The writer
(drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
together, so a kernel only finds the range when the previous kernel
uses the same name.

The property is part of the handover between two different kernels.
A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
"linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
returns without calling kho_populate(). The new kernel then boots as
if from a cold boot, and the preserved state is lost without a
message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
The KHO and LUO compatible strings are equal in both kernels, so
nothing refuses the pair. x86 is not affected, since it passes the
range in setup_data.

The /chosen binding in dt-schema documents "linux,kho-scratch", and
no released kernel writes "linux,kho-bootmem". Restore the old name in
both places, with a comment so that the name is not changed again. The
rest of the rename stays.

Tested on QEMU arm64 (virt) with the liveupdate selftest
luo_kexec_simple: with this patch the preserved session is retrieved
after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
direction retrieves it.

The fault was found with a cross-version live update test harness
written for an ongoing study. The harness, this patch and its
changelog were prepared with an AI coding assistant (Claude Code,
Anthropic) and reviewed by the submitter.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>

---
Found by a cross-version live update test (v7.3.8 and v7.4-rc6/rc7 on
QEMU arm64, liveupdate selftest luo_kexec_simple): no KHO or LUO line
in the receiving kernel and the preserved session missing, while
same-version runs and x86_64 across the same versions pass.

The sashiko review of v2 3/4 flagged a mismatch between the writer
and the reader of this property inside one kernel. 8ebd2eb87f50
renames both, which moves the mismatch to the handover between a
v7.3 and a v7.4 kernel.

The riscv KHO series in review uses the same code in drivers/of, so
this patch covers it as well:
https://lore.kernel.org/all/20261106071459.2003-1-cp0613@linux.alibaba.com

Not done: real arm64 hardware, and kernels other than v7.3.8 and
v7.4-rc7.

The same series renamed kho_scratch= to kho_bootmem= with no alias,
as the sashiko review of v2 4/4 noted, so an old kho_scratch=
setting is now passed to init. Happy to send an alias if wanted.

#regzbot introduced: 8ebd2eb87f50

 drivers/of/fdt.c   | 3 ++-
 drivers/of/kexec.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..46d9375d5 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -938,7 +938,8 @@ static void __init early_init_dt_check_kho(void)
 				      &fdt_start, &fdt_size))
 		return;
 
-	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
+	/* Set by the previous kernel, which may be older: keep the name. */
+	if (!of_flat_dt_get_addr_size(node, "linux,kho-scratch",
 				      &bootmem_start, &bootmem_size))
 		return;
 
diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bf..2f5b904aa 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -267,7 +267,8 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_delprop(fdt, chosen_node, "linux,kho-fdt");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
-	ret = fdt_delprop(fdt, chosen_node, "linux,kho-bootmem");
+	/* Read by the next kernel, which may be older: keep the name. */
+	ret = fdt_delprop(fdt, chosen_node, "linux,kho-scratch");
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
@@ -285,7 +286,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 				       fdt_mem, fdt_len);
 	if (ret)
 		return ret;
-	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
+	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-scratch",
 				       bootmem_arr, bootmem_len);
 
 #endif /* CONFIG_KEXEC_HANDOVER */

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.43.0


