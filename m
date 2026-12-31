Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798731018;
	b=hiP9es3ZDnEt7nLLH4i69VfDT+icO6cF/C9c+LaCG8M7VAynG+0fbT636czKD2xwTNkW
	 xdyzBcW7EuAHDeYiA6X+Jx1M4rzIvyxcvMNIQvYRm7TOuerQ9KWJ5PcWxgTZ3JzJDUH4H
	 DSGrRF1ntdVeM63gk4ObNHjAw5lpoT2tKjMQe3F27neMWpfFF4c6sFhhp6TvwRQ8F31+A
	 FKdzNjg3c2HMH9qr+HjvkOIfhrXiQH77L13SdrMNd2QC0wvya5jKQ4zHKMHVLrCMEzwDw
	 SF7YDVnvCvzPVQDiiH9ZRXPBW7cXusDCBDRq7DBPU5mnYc4Nlupr6I5PNPYeQE5mWJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731018;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E9ATIfDCUNvSD6AI0QIcrhkWFaIvNmJwuIE1gyJ4f4E=;
	b=SIqxA2nyrEhbulImDHeJzjdkfFKwTcfKWDyK66Wal/xmhvyv+t6VBrZpjS5Mak+2D8ef
	 7yQ9GhV5CXjYwIYFW87NHF4oApBMCKL1SfyftQ3oJWkJfScaPa+ROm2PIO1ZGadlHHFSB
	 M+XMjBuktEuEPqYra5fPuVdfLYSAo+kbV8bPcX82eEBHm1kxpYVp1SZrKNOeYdhMz2cLf
	 DvkjKFMhnGIVHP4gHcqpvC1IjlEBQTSHzWR1RODthIkygUEzdVg3/tFIF4cw52EqZs07Y
	 YBmSLVJCiivK+ATvJDfV4N1rZS1fo1pzC92l5F3Pa88/cTWgVvAWs5A3jZHxdekwc5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUokoMUD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B28C606A686
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUokoMUD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798731017;
	b=1WjaORFi5O2m9ZHTxsKS73CT+XOFhTYgrInYXZfSHgzcPxrg2KeediUaUxo2UZFucLN4
	 Naa3ynsiIAA+Uo9OA4HT9nAAw9xDf/GV1UEvwo7EAuO5ZeQEtoSmhSCOSnlsPqqYucXHF
	 2rZ+TGVOJrX6JYZceXrq3hY82DVEI+u9JHGGh9TzPsOjaxL6OK2/Q9tdfJek60z4OiUEG
	 n8v1KqCC9MV3fnMZFqKIVYGcm4LU5feJhQRJ3I+0TobdCzHDShYc4DOrzJabS7nf35CRh
	 8cAADPqYiC/XOoyV/GatH5BGp9JAqUotmltf8gbBFrxB9YN+45m3fuhfo6CX+coNEAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798731017;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E9ATIfDCUNvSD6AI0QIcrhkWFaIvNmJwuIE1gyJ4f4E=;
	b=j1+0ZvF+LFmK6fR8GqYURyr85VEGyxlgrtgAqRuK3RpZobu3i4kspVrKdF7SMKC7FZ31
	 Xs5z4107APozHycG9IXlI1D61MJqfVBYcUCgiS6i7iMEFlIXTzDCs6wrvhjLkU++04ymj
	 bn21KWCBHIy76Mwq11hT3k/nHNePAsIpoFWNzjjQNdAOSOt9GEqbE/LvCXCAMAY9zHKSm
	 VuNKhrji8MJ+WQfuyltvEo9e0lBm2GY/13LwxKzLqENQvsc2kAOfWPXCxyOFGezMEjrB4
	 QSUUd4c84do/3FVARVzh2ffjBoGG+0ga0nk8TwGxblO+NuvQOJlWMEWRc1Esn3gvD3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32B521F000C4;
	Thu, 31 Dec 2026 15:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731017;
	bh=E9ATIfDCUNvSD6AI0QIcrhkWFaIvNmJwuIE1gyJ4f4E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kUokoMUDLlIVODLH4JsVrivwhXFBW1RmyKGHYpECqtw5InsfDQfrgxpUEnpqQm9aU
	 R+r4tmx84VI4zMdmJOX2uT/Tg4h+Hyj+nJ41EmXqBHX4D/7GO9KBNUchU/dajoGXZQ
	 1Ln4EBypGCvk+terXp7chSJ5hax5RAizrYI+d0koIc2YtfQu3qYJmOVXSVTxUEN/8G
	 UceND5Mz+IAYYdMhqUl/P1Wd30wLy9xCqlNSm7lhaCacnqziQumr5kiEqzDDdZHWg8
	 TqLXLLTVnoAkRIUbpz5GXvq38DjUB8OicmRJHe9v6TCcWfig99o22scJ05ZClkLnAV
	 40nRxNyWQ8VfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84D0058EEC;
	Thu, 31 Dec 2026 15:30:16 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Thu, 31 Dec 2026 23:30:09 +0800
Subject: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAB1NmsC/x3MMQqAMAxA0atIZgO20iJeRRxsjZrFagIilN7d4
 viG/zMoCZPC2GQQelg5nRWmbSAey7kT8loNtrPe2N6gsMYHVe+kvOIlKRC6EOJgN+8MOajlJbT
 x+1+nuZQPMo1IT2UAAAA=
X-Change-ID: 20261231-riscv-ssqosid-probe-5bbc82f651e5
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>
Cc: Han Gao <rabenda.cn@gmail.com>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798731015; l=2637;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=odrNpdaPYW7pmZl/DZ1AH96dHqZlkuMM4xRRtNqqD+Y=;
 b=EpM8xGQnbbAfDHeEH1ptOl2HO94FzmYfqu/rjzlr30dkPI3evhJ6NTX4uYJgEuHJ7ycdiDjoR
 VDUj5vZ8oZfD583CbTJZ2WgZtT+qJycLb28AXKERKB4PXmfJfLql0Ke
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

If the firmware lists Ssqosid but S-mode cannot access srmcfg, the first
context switch panics:

  Oops - illegal instruction [#1]
  epc : __schedule+0x680/0x10a8
  badaddr: 0000000018169073 cause: 0000000000000002

Probe srmcfg on the boot hart and disable Ssqosid if the access traps.

Fixes: 326ba66db949 ("riscv: Add support for srmcfg CSR from Ssqosid extension")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
Tested on Lanxin LX500, and in QEMU with ssqosid added to riscv,isa-extensions.
---
 arch/riscv/kernel/cpufeature.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/cpufeature.c b/arch/riscv/kernel/cpufeature.c
index 42abd59c2cca5e49209949fe8108c61636a0bc64..1c02e36e6b6dba0ba44a07e4e7dec4f942f42f8c 100644
--- a/arch/riscv/kernel/cpufeature.c
+++ b/arch/riscv/kernel/cpufeature.c
@@ -17,6 +17,7 @@
 #include <linux/of.h>
 #include <asm/acpi.h>
 #include <asm/alternative.h>
+#include <asm/asm-extable.h>
 #include <asm/bugs.h>
 #include <asm/cacheflush.h>
 #include <asm/cpufeature.h>
@@ -384,6 +385,22 @@ static int riscv_ext_ssccfg_validate(const struct riscv_isa_ext_data *data,
 	return -EPROBE_DEFER;
 }
 
+static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
+				      const unsigned long *isa_bitmap)
+{
+	/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
+	asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
+		 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
+		 _ASM_EXTABLE(1b, %l[fault])
+		 _ASM_EXTABLE(2b, %l[fault])
+		 : : : "t0" : fault);
+
+	return 0;
+fault:
+	pr_warn_once("Ssqosid detected in ISA string, disabling as srmcfg is not accessible\n");
+	return -EINVAL;
+}
+
 static const unsigned int riscv_zk_sub_exts[] = {
 	RISCV_ISA_EXT_ZBKB,
 	RISCV_ISA_EXT_ZBKC,
@@ -689,7 +706,7 @@ const struct riscv_isa_ext_data riscv_isa_ext[] = {
 	__RISCV_ISA_EXT_DATA(sscofpmf, RISCV_ISA_EXT_SSCOFPMF),
 	__RISCV_ISA_EXT_DATA(sscsrind, RISCV_ISA_EXT_SSCSRIND),
 	__RISCV_ISA_EXT_SUPERSET(ssnpm, RISCV_ISA_EXT_SSNPM, riscv_xlinuxenvcfg_exts),
-	__RISCV_ISA_EXT_DATA(ssqosid, RISCV_ISA_EXT_SSQOSID),
+	__RISCV_ISA_EXT_DATA_VALIDATE(ssqosid, RISCV_ISA_EXT_SSQOSID, riscv_ext_ssqosid_validate),
 	__RISCV_ISA_EXT_DATA(sstc, RISCV_ISA_EXT_SSTC),
 	__RISCV_ISA_EXT_DATA(svade, RISCV_ISA_EXT_SVADE),
 	__RISCV_ISA_EXT_DATA_VALIDATE(svadu, RISCV_ISA_EXT_SVADU, riscv_ext_svadu_validate),

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-riscv-ssqosid-probe-5bbc82f651e5

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


