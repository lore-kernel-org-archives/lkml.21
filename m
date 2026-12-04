Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361460;
	b=r94X7KQY/C0PTkGiJ/5zmlu2F+DWF5UIvKZRd+o883ySXntiELH6ld+LwLSmuV5f4q/z
	 r/eeUPbuuTcSCZ5wXfmPrVoLekJ8pI8L1xhHmJWfHfDJyAijxeCsRaKlJr4CxgZf9to3d
	 7ekM6iKzJKlKW/N/pRSjkEiVT7VJ1JBTyEnnLqKRNxCx8Xp+1JK/krNSn32zq2HjJVvB7
	 LR370Q5kHowUECt9VpL/f73a/l7JWO7TQdnvAw4RCij8l98Q+qYifesM+HcVidiw0v6dR
	 nskmwfUbxk0u25wk7oLNFeol770M1AZ1CKFlUzj4KLOYpVvIstjvdMnwgfcwJhhRFYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361460;
	h=DMARC-Filter:Received:Received:Received:Date:X-MD-Sfrom:X-MD-SrcIP:
	 From:To:CC:Subject:Message-ID:Mail-Followup-To:MIME-Version:
	 Content-Type:Content-Disposition:User-Agent:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=zEvcVF8NnUV7npY7bwGPcMd2bAigQl0A/YXSlrgIYCk=;
	b=MNlTQFESvp7BsxNQfX8MKIgcKZAlNPnN/G0JYNvtqAHB2Qtpw+EeRiekbsuiAgMEmSVx
	 pErv82Qq8Y9HV/Bco4lIY8+5fxKvUg/x5ELEgC3zJ3V52Yl/JJv2KLTHgBNQ+t5fl7Z4E
	 e53RTuBLEgVzukjVbiyp/Su0pq3cNt7UYlIAopn0Q4jI4MzPh8gxKeypsCs46g309H1DP
	 dXgOshWaub8xVQ6O/8ZJrPpxbVsNaIjewmjN10IWoRjKu2Pw4FoVEDcus1Cp/98IXTxzB
	 87BK/Y7GOA1lT/wd6tOtFqnfzjAauMs+XgNefXFybEqFFr4YGOvRiCfaxvXEdKFWb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=kaZRDt5j;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 3EF72606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF72606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=kaZRDt5j
Received: from mail.didiglobal.com (unknown [10.79.65.19])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id AC8EC189FE7B36;
	Fri,  4 Dec 2026 13:17:14 +0800 (CST)
Received: from BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) by
 BJ02-ACTMBX-01.didichuxing.com (10.79.65.19) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 4 Dec 2026 13:17:14 +0800
Received: from didi-ThinkCentre-M920t-N000 (10.79.64.102) by
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 4 Dec 2026 13:17:13 +0800
Date: Fri, 4 Dec 2026 13:17:04 +0800
X-MD-Sfrom: jinkehan@didiglobal.com
X-MD-SrcIP: 10.79.65.19
From: Jinke Han <jinkehan@didiglobal.com>
To: <linux-kernel@vger.kernel.org>, <mhiramat@kernel.org>,
	<dave.hansen@linux.intel.com>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <x86@kernel.org>, <hpa@zytor.com>, <peterz@infradead.org>,
	<nik.borisov@suse.com>, <rppt@kernel.org>, <jinkehan@didiglobal.com>
CC: <laoar.shao@gmail.com>
Subject: [RESEND PATCH v2] x86/kprobes: Fix boundary check in
 insn_jump_into_range()
Message-ID: <20261204051704.GA28748@didi-ThinkCentre-M920t-N000>
Mail-Followup-To: linux-kernel@vger.kernel.org, mhiramat@kernel.org,
	dave.hansen@linux.intel.com, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, x86@kernel.org, hpa@zytor.com, peterz@infradead.org,
	nik.borisov@suse.com, rppt@kernel.org, laoar.shao@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
User-Agent: Mutt/1.9.4 (2018-02-28)
X-ClientProxiedBy: BJ02-PUBMBX-01.didichuxing.com (10.79.65.22) To
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1796361441;
	bh=zEvcVF8NnUV7npY7bwGPcMd2bAigQl0A/YXSlrgIYCk=;
	h=Date:From:To:CC:Subject:Message-ID:Content-Type;
	b=kaZRDt5jugQ4gq26uc9cSOXJoXNv+WHi77EXqP9JNoMautCKYOwSPv0NN9+9t4qfw
	 ihd4g+IFdgdzKgoZKsCqHsvIsIomPDE2BLIlU3geFxY9PzQ6hGDfjxNY2fOlVCn90W
	 ZwydRrOfP0JnzZW/DhFlx0HA4rsHXpYXgnSLTDsE=

The range checked by insn_jump_into_range() is half-open:
[start, start + len). However, the current check treats the upper
bound as inclusive, so a jump target at `probe address +
JMP32_INSN_SIZE` is incorrectly considered to jump into the
optimized region.

A valid jump target must be an instruction boundary. A target at
`probe address + JMP32_INSN_SIZE` lies just outside the overwritten
region, so allow the jmp optimization in this case.

For example, with a kprobe at queued_spin_lock_slowpath+17, the
optimized region covers queued_spin_lock_slowpath+17..+21, and the
next instruction boundary is queued_spin_lock_slowpath+22. A branch
target at queued_spin_lock_slowpath+22 is therefore outside the
half-open range [probe, probe + JMP32_INSN_SIZE).

Before this patch, the kprobe falls back to an int3 kprobe because
the boundary target is wrongly considered to be inside the range:

  0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
  0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  int3
  0xffffffff823ebe02 <queued_spin_lock_slowpath+18>:  add  %eax,(%rax)
  0xffffffff823ebe04 <queued_spin_lock_slowpath+20>:  add  %al,(%rax)
  0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax

With this patch, jump optimization can be used:

  0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
  0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  jmp  0xffffffffc0401000
  0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax

Fixes: c0f7ac3a9edde ("kprobes/x86: Support kprobes jump optimization on x86")
Signed-off-by: Jinke Han <jinkehan@didiglobal.com>
---
Changes in v2
- Only the changelog is updated; the code keep unchanged.
---
 arch/x86/kernel/kprobes/opt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
index 3f8fea52619f..a920ecb99381 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -252,7 +252,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
 	}
 	target = (unsigned long)insn->next_byte + insn->immediate.value;
 
-	return (start <= target && target <= start + len);
+	return (start <= target && target < start + len);
 }
 
 /* Decode whole function to ensure any instructions don't jump into target */
-- 
2.34.1

