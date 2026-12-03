Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269526;
	b=Gu6uRwPgAARVaY/0Kg3/LVFCCraqRmpnkbcHPpaOhawAGSB8128vSq/Tj3Fx6n3OAT6I
	 8/u+9qfgMagpgz45jUiZld0Nropw/Kc3wHMvJYF1CF2iLBHkpxJflmcKZA/Zm3XlIr26x
	 6Cbqd1Idbu7JWZbbmnS7La1DUZ2FbquF/iuiUHxUK69oCJX9+Xa7j3JZyMDnKq28LLVEQ
	 tzIyOlJxIQTeGbd1zlPEA6DrZNOKwj6pLBz0k4BLHiifowrd/V/VN55pz+L/sZgFhQ8sN
	 yLWK9lx31E9Cvn5mVIdTU/aZJs1IW520+5OJ5aLVCKem6qj422BZd23EqQr4GIe2rDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269526;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=SjPw6zg8bqFFOFuNsfTPJVn66YPEie0l285xW+hK+Mk=;
	b=eogN/IxE4Fxe2CkygMqxd5Xz6FwqOgQHShAFU5NDllc2QNj3HcLO77h1F1rokvvXOXhg
	 hvpoDJNyIxVUWaDVd2NG2LVMj2+VCvvvrzOSAsiEuhGUTefvHnjwojuExGdUO/cyR/Dk8
	 4n/nuuVOhfCWMtM1EnGQLzfAyfON2OtJ+EvR8OAuEMOsRTVZtHagJjr+Zv94YwB38q7wa
	 Kv5juwXyGmt8fI/HTfAPtWCR2ANsKKyL30Cui05ZrSvOz07tziO5yjuGYo4BwzFiupfL0
	 Yf2yyKYItpFyyZ29uAWJBof/yuBZ9CmO5dYa/VE2F/i93mopPL/JyPLkVd2KnfIaOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A4C606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADH0pPO5RBrbbtFAg--.1807S2;
	Thu, 03 Dec 2026 11:45:19 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: pi: check the extent of early bootargs before copying
Date: Thu,  3 Dec 2026 11:45:17 +0800
Message-ID: <20261203034517.63221-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADH0pPO5RBrbbtFAg--.1807S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJry3uFyUCFyxKFyfJrykuFg_yoW8ZrWfpr
	WUGws3Arn3JFyUG34xJF4Skay8WwsxKwnFy34q9FyxW3Wjqry7JwsYgr1j9r1Yqr48Ary5
	tFsF9a4F9r98AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r126r1DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUSLv
	NUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

strscpy() limits the size of the early command-line destination, not the
size of the FDT property. Check that bootargs contains a terminator
within its own extent before using it as a string.

For absent or malformed bootargs, leave the copied length at zero so
CONFIG_CMDLINE_FALLBACK still selects the built-in command line. Keep
the existing treatment of a valid but truncated command line.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Keep the property length separate from the copied length. A libfdt error
cannot become a destination offset or suppress fallback.
Previous version: https://lore.kernel.org/r/20260403143003.3-riscv-pi-bootargs-pengpeng@iscas.ac.cn

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 arch/riscv/kernel/pi/cmdline_early.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/pi/cmdline_early.c b/arch/riscv/kernel/pi/cmdline_early.c
index 0afbe4077cb8ffba380e9b1862e711b6323468db..7fa2a9255ad5c524a95d908c69d63967db1e1c83 100644
--- a/arch/riscv/kernel/pi/cmdline_early.c
+++ b/arch/riscv/kernel/pi/cmdline_early.c
@@ -14,14 +14,15 @@ static char *get_early_cmdline(uintptr_t dtb_pa)
 {
 	const char *fdt_cmdline;
 	ssize_t fdt_cmdline_size = 0;
-	int chosen_node;
+	int chosen_node, len;
 
 	if (!IS_ENABLED(CONFIG_CMDLINE_FORCE)) {
 		chosen_node = fdt_path_offset((void *)dtb_pa, "/chosen");
 		if (chosen_node >= 0) {
 			fdt_cmdline = fdt_getprop((void *)dtb_pa, chosen_node,
-						  "bootargs", NULL);
-			if (fdt_cmdline) {
+						  "bootargs", &len);
+			if (fdt_cmdline && len > 0 &&
+			    memchr(fdt_cmdline, '\0', len)) {
 				fdt_cmdline_size = strscpy(early_cmdline, fdt_cmdline);
 				if (fdt_cmdline_size < 0)
 					return early_cmdline;

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3

