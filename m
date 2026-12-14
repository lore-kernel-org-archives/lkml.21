Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291417;
	b=TDCiHL4cqIXeoqvjhLQ8gsXiZBZ88H7nAL+fTnqo8pwp+zW9V5eUhr3rOrB0L2ON2jiv
	 4kVjmgzdjI1k456HADUJY54uiER7PxOhc0sZTWL6Cst8pz7VPJrrG/JyIVtfvTpFyh3Bj
	 QVk2+698RPTICuHn6VLLyENcwx3AWktJJBJywTb5u+fSSNaszMBvQo6JgFEfZKexHEtlu
	 GfbzMUvCxZaJIRGvva0oD0SIQ4moyGvniyH/Bxdt9zM8pVyv5U0/fveI5dt8yIRNEnc1K
	 XNUeWhOIWbbi3HrPcVQSKxwsvTDortBoILy7pkPkBuNx6P1+Qw+kiDVPaHzIiNlEZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
	b=W/y0l/0oT2hDW32FU3IAGCcHE9nq16Sd3fXuyC8AlUlgZrxLU/cNCjgQ7EZqztn6uqEv
	 M7Fk0YngC0gqIuxJOLvFdMLL0M4EPz9VvaqfSrtZpCQxLKkVzj39dmHG6g3ExmWN3de/n
	 94Ht+bVhfFTRtrbSx7UN2lX3E3jk8+kW6GBu5vDqM8w6vs7xJF2l8FBu23y9JJU47nbF6
	 acBzP88CU5wZ3SYZdTYgf71Nf8Od29gysXlMGvojCrIs4s+IkosBJSwIBof4GKHuko5l1
	 tikxRXKsaafmOfVMuZAJ3HaQxkUgpgT5qoIhIjPkW28ijgoOwJcLnB2jG/6R03XzK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9+OspXD;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D4F606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D4F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9+OspXD
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so128437c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291416; x=1797896216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=f9+OspXD/NdA0WrBydOkh9nRqyUP7YHD+UvJSIheFOubt1ohK7ybQFoIV6foQxasWg
         41wuElKvaQHWtXvoqsr6wvUIFT64O8tIfKwstoJm4xuEcrckft65I5UlA1vB4bzSB2d2
         OflmkEX9oSnVzHu2lSnNFGjhLhARjYS7Un0k0OVHUdJDKt5D1gBatlQ1k8qZncAY+1ch
         SrrZuBqtSs2//ePzZ2ergD0ysAlFL5/lAa1TYizNWbM0aMyCaJIlFHbUk+qJTRMt/RNI
         BPyrRkCSwiZfcv0/VYv6Xitl1JPnOgE3djkLbIjQIiVWywhVFTUSWbwTfspVw4sgNfcG
         IEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291416; x=1797896216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ecj/2YidUGG/ZHfS+kJmQijT4B3MJwjEOxS41CEGN5Y=;
        b=EqauXq7uhFYBJJaQkCuhzUFIp78rodin+r7yMMjfBRWna24hcu34qIR28K8YflQeRV
         xr/tPH7LsPVRwgeAyW2j2Z1UtWdNDW/Sf/AAyy9R9ku3YhwSY2QygPI0myTvhdckW8II
         g1VyE4lSLXP9iRcxVCQ5BM+2s7MLhgfh87oxCZB7gs0Pz8kywrX5z51jbu9GAIlYgx18
         chuXh92W6GYWLqnQqNTd5ZEs/1OdGstpEjrSUrfO+qoMnZ+QIyTGLTLfNw6SyES7WEGG
         ip53UONtjkVxUrSlBWX5uZAHiZIAsM7QC5JUW8Dn/G0uNYi2DUueLg4KJOEeoKoO/a6w
         Q01g==
X-Gm-Message-State: APuU4Z/RBKYyEY+A9TDrMycGk8OZXFGLRbBCU74uZI9zPt6bGq5UvDtJ
	/m00yqI/F0K10RxL28nr7TBHnCZ4FnAS5zRtFJCRJQpsDCKUIbPyQ9WiNGO2uwHTEb8ixNxFmSZ
	SyYl1WNKNbae/fahA0Cpwggl+SPxvDlueEiIsDTG341nVf7AuMn3iuiGGL0a85y3AdtfKw+ak0f
	4bWztKMDu1NNTbcHuVNptDrlSnC5Tiv1+FddFhuxW8ChRHDzgsTg==
X-Received: from dlgw15-n1.prod.google.com ([2002:a05:701a:cc8f:10b0:1b6:27c4:9f76])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:d20e:20b0:1b5:39fb:c6ba
 with SMTP id a92af1059eb24-1b783c1abc8mr142774c88.35.1797291415829; Mon, 14
 Dec 2026 15:36:55 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:18 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-6-irogers@google.com>
Subject: [RFC PATCH v4 05/15] unwind_user: Support CFA based on any register
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

The minimal DWARF CFI interpreter maps a CFA based on any register
other than SP and FP to DWARF_CFI_CFA_REGISTER with the DWARF register
number in cfa_reg.  On s390, GCC may emit such a CFA in the stack clash
protector, using a scratch register as temporary frame pointer: for
frames larger than a few probe intervals it probes the stack in a loop
in which SP changes by the probe interval on every iteration.

In unwind_user_next_common(), handle UNWIND_USER_CFA_REGISTER by
resolving the base register via unwind_user_get_reg() when
state->regs_valid is set, and adding frame->cfa_off.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: rebased onto v4: add UNWIND_USER_CFA_REGISTER and cfa_reg to
 struct unwind_user_frame, translate them in kernel/unwind/user_cfi.c,
 and use add_user_off() for overflow/compat-width checking]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/unwind_user_types.h | 6 +++++-
 kernel/unwind/user.c              | 9 +++++++++
 kernel/unwind/user_cfi.c          | 6 ++++--
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/include/linux/unwind_user_types.h b/include/linux/unwind_user_types.h
index 2c0435c90c82..c68e4878f413 100644
--- a/include/linux/unwind_user_types.h
+++ b/include/linux/unwind_user_types.h
@@ -55,6 +55,7 @@ struct unwind_stacktrace {
  * @UNWIND_USER_CFA_FP: CFA = FP + @cfa_off.
  * @UNWIND_USER_CFA_FP_INDIRECT: CFA = *(FP + @cfa_off) (DRAP frame).
  * @UNWIND_USER_CFA_SP_INDIRECT: CFA = *(SP + @cfa_off) (sigframe).
+ * @UNWIND_USER_CFA_REGISTER: CFA = reg(@cfa_reg) + @cfa_off.
  */
 enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_UNDEFINED = 0,
@@ -62,6 +63,7 @@ enum unwind_user_cfa_rule {
 	UNWIND_USER_CFA_FP,
 	UNWIND_USER_CFA_FP_INDIRECT,
 	UNWIND_USER_CFA_SP_INDIRECT,
+	UNWIND_USER_CFA_REGISTER,
 };
 
 /**
@@ -88,11 +90,12 @@ enum unwind_user_reg_rule {
 
 /**
  * struct unwind_user_frame - Evaluated unwind rule for stepping one user frame
- * @cfa_off: Byte offset added to the CFA base register (SP or FP) to form CFA.
+ * @cfa_off: Byte offset added to the CFA base register to form CFA.
  * @sp_off: Byte offset used to recover SP when @sp_rule is an offset rule.
  * @fp_off: Byte offset used to load saved FP when @fp_rule is an offset rule.
  * @ra_off: Byte offset used to load saved RA when @ra_rule is an offset rule.
  * @cfa_rule: CFA computation mode (&enum unwind_user_cfa_rule).
+ * @cfa_reg: DWARF register number when @cfa_rule is %UNWIND_USER_CFA_REGISTER.
  * @sp_rule: Recovery rule for SP (&enum unwind_user_reg_rule).
  * @sp_reg: DWARF register number holding saved SP when @sp_rule is
  *          %UNWIND_USER_REG_REGISTER.
@@ -110,6 +113,7 @@ struct unwind_user_frame {
 	s32 fp_off;
 	s32 ra_off;
 	u8 cfa_rule;
+	u8 cfa_reg;
 	u8 sp_rule;
 	u8 sp_reg;
 	u8 fp_rule;
diff --git a/kernel/unwind/user.c b/kernel/unwind/user.c
index 23555d599f51..634de5c2a092 100644
--- a/kernel/unwind/user.c
+++ b/kernel/unwind/user.c
@@ -158,6 +158,15 @@ static int unwind_user_next_common(struct unwind_user_state *state,
 		    get_user_word(&cfa, state->fp, frame->cfa_off, state->ws))
 			return -EINVAL;
 		break;
+	case UNWIND_USER_CFA_REGISTER: {
+		unsigned long reg;
+
+		if (!state->regs_valid ||
+		    unwind_user_get_reg(state, &reg, frame->cfa_reg) ||
+		    !add_user_off(reg, frame->cfa_off, state->ws, &cfa))
+			return -EINVAL;
+		break;
+	}
 	default:
 		return -EINVAL;
 	}
diff --git a/kernel/unwind/user_cfi.c b/kernel/unwind/user_cfi.c
index 31c74f408193..7de39771772e 100644
--- a/kernel/unwind/user_cfi.c
+++ b/kernel/unwind/user_cfi.c
@@ -451,6 +451,8 @@ static enum unwind_user_cfa_rule cfi_to_user_cfa_rule(u8 cfa_rule)
 		return UNWIND_USER_CFA_FP_INDIRECT;
 	case DWARF_CFI_CFA_SP_INDIRECT:
 		return UNWIND_USER_CFA_SP_INDIRECT;
+	case DWARF_CFI_CFA_REGISTER:
+		return UNWIND_USER_CFA_REGISTER;
 	default:
 		return UNWIND_USER_CFA_UNDEFINED;
 	}
@@ -560,13 +562,12 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 
 	/*
 	 * Reject unsupported CFA, SP, and RA rules so callers may fall back to
-	 * FP. Register rules for SP, FP, and RA are forwarded to
+	 * FP. Register-based CFA and SP/FP/RA register rules are forwarded to
 	 * unwind_user_next_common(), which resolves them via
 	 * unwind_user_get_reg() when state->regs_valid is set (and degrades
 	 * unresolvable FP register rules to fp = 0).
 	 */
 	if (row.cfa_rule == DWARF_CFI_CFA_UNDEFINED ||
-	    row.cfa_rule == DWARF_CFI_CFA_REGISTER ||
 	    row.sp_rule == DWARF_CFI_RULE_UNDEFINED ||
 	    row.ra_rule == DWARF_CFI_RULE_VAL_OFFSET)
 		return -EINVAL;
@@ -577,6 +578,7 @@ int unwind_user_next_cfi(struct unwind_user_state *state,
 		.fp_off		= row.fp_off,
 		.ra_off		= row.ra_off,
 		.cfa_rule	= cfi_to_user_cfa_rule(row.cfa_rule),
+		.cfa_reg	= row.cfa_reg,
 		.sp_rule	= cfi_to_user_reg_rule(row.sp_rule),
 		.sp_reg		= row.sp_reg,
 		.fp_rule	= cfi_to_user_reg_rule(row.fp_rule),
-- 
2.56.1.987.g2ec0ab4260-goog

