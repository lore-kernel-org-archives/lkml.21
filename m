Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.92.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423165;
	b=ptK3SNKV/DW1cp0ha1mDlYJuEZFMaM+tY1ax3TicpZar1ELZVWcnh2+coLax7vpPn8Ox
	 E14um4au4dJML++AFPAoEQiTd7dfnjMrvfCJEoLMBo73T0X+4KR1v1Gb1CIq/DXXfrTB3
	 QRFnSg+P6/DpZNW5lR6eTX1w1+8VdCq8i1y1+8VKZk722yVJv2w4q+nv8SCFiLgemkzTG
	 rlQH5SAJgClUTCoywpeScjkpeJaHykAlIEVEE3iyX+3TPqvLteeNGSzojlVx5xRiXn3kB
	 EjV+LV3d9ffE/1AJ9snWpyZ/j5NaON3yKQ1pX2uIy1zRBTsJ8SvNv4FOmQPvzjPdN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423165;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer;
	bh=mQR4Ttgz1dta1j7tQLm2VAIJ5OaBRD4BqCV6DVSyU0I=;
	b=Z6+wv5UmiukfzNuxz1xeynHV8mRe/cElwyrDNCjsn7iNuCZFuWuh5mbFosQ1NniA/khX
	 OgfyMti6/AcHzXUtZdbnnwlr25K6seP4qjZ0Fm//sSujppy86FVGoZYp04Bjxmr0LE128
	 m+eztCqJT7ZOQnKTfVvTf3mtAxuWg2F72TVh1kogkFnH4ExRHCnQEI6Nk1KG7BRXQtZ3a
	 uOH4AQzULzar8WWwz4k6N8udV9rChO6CumXkZ18HvMF2LTzMgVPD4KMLCVD7LhIfHu8mh
	 FHrIOiq6RG7NK49QFyLy86QTIkHmzN/lHgjx5uJyGA/MCAlfe7uSfzrVWta2NSfw0ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=distanz.ch;
	spf=pass smtp.mailfrom=distanz.ch;
	arc=none smtp.remote-ip=178.63.92.236
Received: from sym2.noone.org (sym.noone.org [178.63.92.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF0E606A334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF0E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=distanz.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=distanz.ch
Received: by sym2.noone.org (Postfix, from userid 1002)
	id 4jqCTs3lvkz2Ftjn; Wed, 16 Dec 2026 13:12:33 +0100 (CET)
From: Tobias Klauser <tklauser@distanz.ch>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RESEND v2] riscv: cfi: Bounds check restore token in create_rstor_token() before swap
Date: Wed, 16 Dec 2026 13:12:24 +0100
Message-Id: <20261216121224.21149-1-tklauser@distanz.ch>
X-Mailer: git-send-email 2.11.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

create_rstor_token() computes addr and passes it to amo_user_shstk(),
which executes ssamoswap.d on it under __enable_user_access() without
ever validating that addr is a legitimate user-space address. The
sibling function restore_user_shstk() had the same issue and was fixed
by commit df333b72c0e1 ("riscv: cfi: Bounds check restore token before
swap").

Both callers of amo_user_shstk() need the same access_ok() check, so
move it into amo_user_shstk() itself to deduplicate it.

Fixes: c70772afd5cc ("riscv/mm: Implement map_shadow_stack() syscall")
Reviewed-by: Samuel Holland <samuel.holland@sifive.com>
Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
---
v2: Moved the access_ok() check into amo_user_shstk(), per Samuel's
    feedback. Added his Reviewed-by. Link to v1:
    https://lore.kernel.org/linux-riscv/20261103132003.24312-1-tklauser@distanz.ch/

 arch/riscv/kernel/usercfi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/usercfi.c b/arch/riscv/kernel/usercfi.c
index 86141e5bab82..dd6595322ee1 100644
--- a/arch/riscv/kernel/usercfi.c
+++ b/arch/riscv/kernel/usercfi.c
@@ -125,6 +125,9 @@ static noinline unsigned long amo_user_shstk(unsigned long __user *addr, unsigne
 	 */
 	unsigned long swap = -1;
 
+	if (!access_ok(addr, SHSTK_ENTRY_SIZE))
+		return -1;
+
 	__enable_user_access();
 	asm goto(".option push\n"
 		".option arch, +zicfiss\n"
@@ -200,9 +203,6 @@ int restore_user_shstk(struct task_struct *tsk, unsigned long shstk_ptr)
 	unsigned long __user *token_ptr = (unsigned long __user *)shstk_ptr;
 	unsigned long token = 0;
 
-	if (!access_ok(token_ptr, sizeof(token)))
-		return -EFAULT;
-
 	token = amo_user_shstk(token_ptr, 0);
 	if (token == -1)
 		return -EFAULT;
-- 
2.56.0

