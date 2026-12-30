Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612653;
	b=0t9J5HnQRJtILAIkS2taR1E2H3c4zoANUea0euARo2jiLaDB2ujStZEzmEASHQNtZ02o
	 ExR7dcYEkxVbjeAJOFI8rLsPVbhE7OUb1vr5UgTReV9unXyl/AmQm+4pW/RW5CbeihIL2
	 iPPWOmSTky8ym5iQrPk1MJZB3aST/XIm/4r0+ZyOkvlK5p8WE8sXkm+dLwWIYoJKpEvzk
	 NU8diE+XFhfANVudSJiE4NHVQCLvunJ1VDn0N7GHz+toPuNqagkcG54VE+51FphcPWcKj
	 PjF5/X0lT8gDXfMK/ELc0/IasvESQIuSESPllu06Bp0E1WduXUZ/RbN5m0jRod9ODSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612653;
	h=DMARC-Filter:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=JXU2GcxillCQxPs369p3fe9uBhH1lPsxxapV0gSAii8=;
	b=zrrFRbkjP6f6HopyG8sWMZW16Ce64SrYtB4J3akWKEe2QOIMatSAMzGOwSBFbKdxDwVc
	 XKvtf9Zi0B+hWNPtx453ohjwcCxED4IUVVmjQ/bhSJv6rMpJpHK/Gj5ylkhiSVfyaDYiW
	 CfVgqWLC7oYEY8u+Knn8fLELlLUlaDYRZ3wXgLza9TCSqzpuqlkrUMCMqhEfPSqygn7ud
	 /G8BkUngC1IadoKaj/crzBOKrV8TbA3gWDMTTZzd84m5S3ij63FBaZYkG+wlNtbcJC+uO
	 BaMSne6sUwPmO3W6Jt4EEn0jEFsHwBj5jEQc6lO5Wk5JOOOxzsVwXgkCg0wzerFaMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42B1F606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B1F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxC9KfpjRrG3YtAA--.15526S3;
	Wed, 30 Dec 2026 14:37:19 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxILOdpjRrf6sAAA--.3778S4;
	Wed, 30 Dec 2026 14:37:19 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/7] LoongArch: BPF: Optimize signed word loads with ldptr.w
Date: Wed, 30 Dec 2026 14:37:10 +0800
Message-ID: <20261230063715.13495-3-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261230063715.13495-1-yangtiezhu@loongson.cn>
References: <20261230063715.13495-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxILOdpjRrf6sAAA--.3778S4
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7uF1xJF1DXF4fCFyDtr4UJrc_yoW8Ww45pr
	nIkw4FkrWUXryfWF17Jw47Wr45tFs3Gr18Wa17KFWrJ3W3Xa43XFyfKwnIqF15J3ykXFn7
	XFZYyrnI9FWUJacCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU82g43UUUUU==

Currently, word loads (BPF_W) follow the same two-tier pattern as BPF_B
and BPF_H, falling back to move_imm() + ldx.{w,wu} whenever the offset
exceeds a signed 12-bit integer.

However, LoongArch provides the ldptr.w instruction for 4-byte aligned
signed 16-bit offsets with sign-extension.

Just split the sign_extend paths in BPF_W so that signed word loads can
leverage ldptr.w to emit a single instruction rather than move_imm() +
ldx.w, while keeping unsigned word loads unchanged due to the lack of a
zero-extending ldptr.wu instruction.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/net/bpf_jit.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 13304b3ed6f6..3371aaea1017 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -1508,17 +1508,22 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 			}
 			break;
 		case BPF_W:
-			if (is_signed_imm12(off)) {
-				if (sign_extend)
+			if (sign_extend) {
+				if (is_signed_imm12(off)) {
 					emit_insn(ctx, ldw, dst, src, off);
-				else
-					emit_insn(ctx, ldwu, dst, src, off);
-			} else {
-				move_imm(ctx, t1, off);
-				if (sign_extend)
+				} else if (is_aligned_signed_imm16(off)) {
+					emit_insn(ctx, ldptrw, dst, src, off >> 2);
+				} else {
+					move_imm(ctx, t1, off);
 					emit_insn(ctx, ldxw, dst, src, t1);
-				else
+				}
+			} else {
+				if (is_signed_imm12(off)) {
+					emit_insn(ctx, ldwu, dst, src, off);
+				} else {
+					move_imm(ctx, t1, off);
 					emit_insn(ctx, ldxwu, dst, src, t1);
+				}
 			}
 			break;
 		case BPF_DW:
-- 
2.42.0

