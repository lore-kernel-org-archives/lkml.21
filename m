Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890566;
	b=n2JIRZixaOLGIfir0vlLeK5LTsKtWxYNDfEmQUkeqNBG+tVuXL1YWd+89ZRE2NIWeE3+
	 vkrpr9+J22G4wvE0QzJuTy8GxWCgdsmdsr067MWftVkNhbhTmFjVzSoPcYBrLScWJHHQ/
	 OwDPT6kwWuNEiPpbYSLYsjXUT+H1f9gqHBJxpRe8hrcJiE/nD+DxCwqg66MrTr8eyxRJQ
	 RVnkzMXmpvJdRVAgj8VyDXCiIhA5IQs8eoUvpV4i0nRele32imldVIckTbQb2ruK0PyBs
	 3Cg9/z1HIFsYi5/Wc1ZOZiro6HKChgjmFLEZ3FXvOc7jG85x5jn18XRC2OcpgC1dTEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890566;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ovkoTHqOTlHkACIjoRF2UrIVmuGX42G2hUvvFiVsZ/0=;
	b=KxpqqoVdZGDEpur6ZMosvN0UtkH+zVQLR69nkQOIoJFtsq2cTSukLdLeS+++Oqe/InUV
	 g7c4fPRncNn8qatB6Ks+8GjyOhh3Dqlh3anKx2BJYmjbRwQ0AbF/egbrDjM2y1IlLR2rX
	 wpEV3BMvJBXgzVRszYRTbPPHSeQM9+tfLnNSE64y9CNQZdhHfuxSn7hQlUE2DZkUSmLO7
	 aulxTZJ2i8Z5f92h3Y5gC2A14I9+NvBAbPEqtKLcdQdifkVMeRnsO/NCf910T069h8YkJ
	 GSOFmN8yfjtxLnTmVYsQenG/2mFR3Fp2Ui8dnW7pLSNDNMLZrqDUDcN+b2lDnLM0BFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2BE9D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxHNLCXxpr61EnAA--.4033S3;
	Thu, 10 Dec 2026 16:16:02 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJCxtMzCXxprdXs7AA--.23703S2;
	Thu, 10 Dec 2026 16:16:02 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] objtool/LoongArch: Fix typo in instruction decoder function names
Date: Thu, 10 Dec 2026 16:16:01 +0800
Message-ID: <20261210081601.29919-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJCxtMzCXxprdXs7AA--.23703S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGry5CryrAF18GF1UWw13WrX_yoWrGr1xpr
	W7Za4DJr4xXF1v9r1UJw45Z343ZFs3urZ7ZFnagws7G398trySq3W8K34FyFn3G3yjgw1j
	gFsYvF47XF45ArXCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8j-e5UUUUU==

Fix a minor spelling mistake in the static helper function names
within the instruction decoder by renaming *_fomat to *_format,
aligning the function names with the corresponding member names.

No functional change intended.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/objtool/arch/loongarch/decode.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/loongarch/decode.c
index 6cd288150f49..613539e75787 100644
--- a/tools/objtool/arch/loongarch/decode.c
+++ b/tools/objtool/arch/loongarch/decode.c
@@ -84,7 +84,7 @@ static bool is_loongarch(const struct elf *elf)
 		return -1; \
 	else for (*ops_list = op, ops_list = &op->next; op; op = NULL)
 
-static bool decode_insn_reg0i26_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg0i26_format(union loongarch_instruction inst,
 				      struct instruction *insn)
 {
 	switch (inst.reg0i26_format.opcode) {
@@ -105,7 +105,7 @@ static bool decode_insn_reg0i26_fomat(union loongarch_instruction inst,
 	return true;
 }
 
-static bool decode_insn_reg1i21_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg1i21_format(union loongarch_instruction inst,
 				      struct instruction *insn)
 {
 	switch (inst.reg1i21_format.opcode) {
@@ -123,7 +123,7 @@ static bool decode_insn_reg1i21_fomat(union loongarch_instruction inst,
 	return true;
 }
 
-static bool decode_insn_reg2i12_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg2i12_format(union loongarch_instruction inst,
 				      struct instruction *insn,
 				      struct stack_op **ops_list,
 				      struct stack_op *op)
@@ -191,7 +191,7 @@ static bool decode_insn_reg2i12_fomat(union loongarch_instruction inst,
 	return true;
 }
 
-static bool decode_insn_reg2i14_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg2i14_format(union loongarch_instruction inst,
 				      struct instruction *insn,
 				      struct stack_op **ops_list,
 				      struct stack_op *op)
@@ -235,7 +235,7 @@ static bool decode_insn_reg2i14_fomat(union loongarch_instruction inst,
 	return true;
 }
 
-static bool decode_insn_reg2i16_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg2i16_format(union loongarch_instruction inst,
 				      struct instruction *insn)
 {
 	switch (inst.reg2i16_format.opcode) {
@@ -290,7 +290,7 @@ static bool decode_insn_reg2i16_fomat(union loongarch_instruction inst,
 	return true;
 }
 
-static bool decode_insn_reg3_fomat(union loongarch_instruction inst,
+static bool decode_insn_reg3_format(union loongarch_instruction inst,
 				   struct instruction *insn)
 {
 	switch (inst.reg3_format.opcode) {
@@ -330,17 +330,17 @@ int arch_decode_instruction(struct objtool_file *file, const struct section *sec
 
 	inst = *(union loongarch_instruction *)(sec->data->d_buf + offset);
 
-	if (decode_insn_reg0i26_fomat(inst, insn))
+	if (decode_insn_reg0i26_format(inst, insn))
 		return 0;
-	if (decode_insn_reg1i21_fomat(inst, insn))
+	if (decode_insn_reg1i21_format(inst, insn))
 		return 0;
-	if (decode_insn_reg2i12_fomat(inst, insn, ops_list, op))
+	if (decode_insn_reg2i12_format(inst, insn, ops_list, op))
 		return 0;
-	if (decode_insn_reg2i14_fomat(inst, insn, ops_list, op))
+	if (decode_insn_reg2i14_format(inst, insn, ops_list, op))
 		return 0;
-	if (decode_insn_reg2i16_fomat(inst, insn))
+	if (decode_insn_reg2i16_format(inst, insn))
 		return 0;
-	if (decode_insn_reg3_fomat(inst, insn))
+	if (decode_insn_reg3_format(inst, insn))
 		return 0;
 
 	if (inst.word == 0) {
-- 
2.42.0

