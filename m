Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655985;
	b=CYbFeZ+470BU2i3+AwCVONm1GKWCzIqqoiGgkccqb2V1cZY0kE/Y7DUfAdEdGKE7hkmD
	 io2sAfk87ggKA1EaGaHhEHRDUEuDy1aODQPq2qtuWKkz1/Tu5UbUN0e+Mjo1oTVyiEQIQ
	 CQAE1PPWul3S3jLXWDN8KPrLB92dr5Hv6u1k25h8ENOjZ464c3Y7fQCOpaIk5NRNHVabZ
	 VjmV6TAD5yrdovJ3Qz/vxPEeeYRDuCjmHR7PeL0Ehwujv1F5hxbUrvorQzWIWbYAMrCsp
	 04jb0/WyKrAzL5hkPC0mg4IhgCcllNIWT+Z2zGkF7agEd+1UFvXxLTx6Xb4bJPLgULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655985;
	h=DMARC-Filter:DKIM-Signature:To:Date:Content-Transfer-Encoding:
	 X-Mailer:X-Original-From:Mime-Version:In-Reply-To:Cc:From:Subject:
	 Message-Id:X-Lms-Return-Path:Received:References:Content-Type;
	bh=37KHms75ocFVALBWJOUTtrCVnPwljnLHUTBYrGwcweg=;
	b=sfBC0jwoJWwkJCPgLN4zwDebLMNiYE5ekh8+SJdBcZTH0iH0RLrhHhXy1DRXbq8brAQF
	 0JKRY4C3tw9GGYP29GKvV7Xv0QIkIPxHQfQsXi8+Gw9Qr4/JFGuhkNutfBB/Q8VB0HDkb
	 d1QhCc2Rdb0t20vMbcd09ofcd87K4GCl9uVzizMKKCs6iF4mzd0wseEeOW6MpLpGtFzQj
	 nF0zPc9cUFp0T2p2+UKX0Iy1p7OC581UNlXtiLvOmgTkZeNFEyvPswi5r96OF8f2CUEdf
	 iqOFh68O9NYk4AonVyoexlzttjLUCtll8T3k3jThRsgw4yOEwhT7B+33dch/y0am7Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=tqPUBJyM;
	arc=none smtp.remote-ip=209.127.231.30
Received: from va-2-30.ptr.blmpb.com (va-2-30.ptr.blmpb.com [209.127.231.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7978F606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7978F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=tqPUBJyM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796655974; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=37KHms75ocFVALBWJOUTtrCVnPwljnLHUTBYrGwcweg=;
 b=tqPUBJyMYYjcO+7o3ZQAYfeiKLoWzkTl8lEs9FUXPCPdA119+KQuQLZZTpF97GOYAnarb+
 tXGT/Ol7h3zfx2JQDGjoqxR8w/y+CfaDkmIcqqBeIlpQ6DdWQVV5Py4KPNydNa0sf+yK5v
 GfPQlu56Os4Y4lCZJD2pUwU3SuS+5COI3EUPd4NZ5s0sfQJjXiVF8hiekHgMi5U0WuPlLz
 edCrj08KQQimKPrXTcnBBilswHDC0N+QNI4yhVRjqQvUjjAyX0Ghy9ua9nzzrzluSbzf8b
 2sKAag0C2B5woV05efZxWKA1OiExwEIU45v2uq0zsNKJM21Rjef4w6eQF5rWmA==
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
Date: Mon,  7 Dec 2026 23:06:02 +0800
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.54.0
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261207150604.44872-1-yang.yicong@picoheart.com>
Cc: <conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <cuiyunhui@bytedance.com>, 
	<gaohan@iscas.ac.cn>, <yang.yicong@picoheart.com>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Subject: [PATCH v8 2/4] riscv: insn: Support decoding of CBO instructions
Message-Id: <20261207150604.44872-3-yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b16cb64+4c6b8d+vger.kernel.org+yang.yicong@picoheart.com>
Received: from G9WYR9K0VW.ramaxel.com ([61.141.241.108]) by smtp.feishu.cn with ESMTPS; Mon, 07 Dec 2026 23:06:12 +0800
References: <20261207150604.44872-1-yang.yicong@picoheart.com>
Content-Type: text/plain; charset=UTF-8

Add definitions for decoding CBO instructions. Rename
RVG_OPCODE_FENCE to RVG_OPCODE_MISC_MEM as spec defines
it as MISC-MEM and it's also used by CBO instructions.

Tested-by: Han Gao <gaohan@iscas.ac.cn>
Reviewed-by: Yunhui Cui <cuiyunhui@bytedance.com>
Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 arch/riscv/include/asm/insn.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/include/asm/insn.h b/arch/riscv/include/asm/insn.h
index 5537f892a200..964c062b95ee 100644
--- a/arch/riscv/include/asm/insn.h
+++ b/arch/riscv/include/asm/insn.h
@@ -12,6 +12,7 @@
 #define RV_INSN_FUNCT3_OPOFF	12
 #define RV_INSN_OPCODE_MASK	GENMASK(6, 0)
 #define RV_INSN_OPCODE_OPOFF	0
+#define RV_INSN_FUNCT12_MASK	GENMASK(31, 20)
 #define RV_INSN_FUNCT12_OPOFF	20
 
 #define RV_ENCODE_FUNCT3(f_)	(RVG_FUNCT3_##f_ << RV_INSN_FUNCT3_OPOFF)
@@ -135,7 +136,7 @@
 #define RVC_C2_RS1_MASK		GENMASK(4, 0)
 
 /* parts of opcode for RVG*/
-#define RVG_OPCODE_FENCE	0x0f
+#define RVG_OPCODE_MISC_MEM	0x0f
 #define RVG_OPCODE_AUIPC	0x17
 #define RVG_OPCODE_BRANCH	0x63
 #define RVG_OPCODE_JALR		0x67
@@ -171,6 +172,7 @@
 #define RVG_FUNCT3_JALR		0x0
 #define RVG_FUNCT3_BEQ		0x0
 #define RVG_FUNCT3_BNE		0x1
+#define RVG_FUNCT3_CBO		0x2
 #define RVG_FUNCT3_BLT		0x4
 #define RVG_FUNCT3_BGE		0x5
 #define RVG_FUNCT3_BLTU		0x6
@@ -186,12 +188,14 @@
 #define RVC_FUNCT4_C_EBREAK	0x9
 
 #define RVG_FUNCT12_EBREAK	0x1
+#define RVG_FUNCT12_CBO_CLEAN	0x1
+#define RVG_FUNCT12_CBO_FLUSH	0x2
 #define RVG_FUNCT12_SRET	0x102
 
 #define RVG_MATCH_AUIPC		(RVG_OPCODE_AUIPC)
 #define RVG_MATCH_JALR		(RV_ENCODE_FUNCT3(JALR) | RVG_OPCODE_JALR)
 #define RVG_MATCH_JAL		(RVG_OPCODE_JAL)
-#define RVG_MATCH_FENCE		(RVG_OPCODE_FENCE)
+#define RVG_MATCH_FENCE		(RVG_OPCODE_MISC_MEM)
 #define RVG_MATCH_BEQ		(RV_ENCODE_FUNCT3(BEQ) | RVG_OPCODE_BRANCH)
 #define RVG_MATCH_BNE		(RV_ENCODE_FUNCT3(BNE) | RVG_OPCODE_BRANCH)
 #define RVG_MATCH_BLT		(RV_ENCODE_FUNCT3(BLT) | RVG_OPCODE_BRANCH)
-- 
2.54.0 (Apple Git-157)
