Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399195;
	b=KnNqoVlDH2Da9Sbm+do9jCaK3U0w1bEox55POb8cqxwRk60RDMjTgk7YF7AwSVxrokhe
	 mwN4tLpQTcBn3GUCoEnli/Y22BujPl7IWiUCmoKAPcAiheinNmOtaFCOoo6w+u86+VhTi
	 A0jvqToQK1CHix/UcwyPLmCfJ1YtfKIK/jxHmtH2a0Dt94eTAKxpFoyLUjz6phwnt0L77
	 KhO6GqYQLw+GL+75nqIfHUSfgv9wmU0ggmZ3+tKF22xTEsa1c8R4OyWBUQjJXMsmcQYUU
	 YbsEhYZHpjheyXjl52iHaM1TG9qXrypTCPHEZ1Y5bJiYqCA1XEiAyi4xXcUbulvDbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
	b=UkslKM7DKS3vdla91A6BezsJZ1H0GL3+wFUkPmJHZO/SkJGAKsZ+stKQK5KCH5T1N61i
	 MoGHtsOUHSnUTed28F8NKMJXpiSGJYYATY0+qKorkFBViU9ZnTSQ9x9kkDRJsumLLdDgv
	 snd0n10361mwqlF6FMSUjpfukkXLsQcroIAvSQmdgQnxXFGHglGUFZZfxrKg2Ibuv4KpE
	 YXmTZqYIpun1Vj/tZcIg9gxu1V9m9fBgJCDxJCKc4YApFJSiVrSY1Xw8Fcu7u0janGmDT
	 hZm8y+YGkRFAFbtSE4KrxAnpS/MJs62tUMU91FHP4P9clYPrhzrCgxbRZZXQw9u1cBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DC606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264DC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e4FckVc2
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2654725eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399194; x=1798003994; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=e4FckVc2B69Vofw8JmPSpX7sWHW4f43fFvH/jZgijTrjh3WDOg2MFpXEy6LxsLerTX
         ikjl5I+EiZlHt1CyyCCtZYSSS7bYDmDN01PeDz/IOqMxtagQomtXGL7DdNh3Ez4X029F
         7Gy/QneHO6NXnLpTcCJOQn7EOKljcxwA8LKyvm7kh2o2OvpEWnL7IrVqVnphJpW31CNO
         9cHEMrB/J24VYlkHod5X/PHWdaPLRxpFqOQVeri5k+USDCztws2rSTK16pHKxbkvSJnM
         7qWooxMincxO6uBRJYPMsSqRNKxrIW1a6qhOrPUgC8ab3RQcrKfycfINgF2S8+J0pZkw
         2ebQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399194; x=1798003994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4bUehEpli28AHvHCIacfb9fCr2diu5oHJaEtZwYQxiQ=;
        b=FBKwJbBpnU9ZkPVeKdQGy/lHontHfpgQDVJR6StHZ0PFz9jp3RaPrUKYBGK3HYr7Mh
         CbvGTDcfZUfOI4Wy6sODFbVN1mYC8ercS837QBS9jXQIdAzzVTxirgNFG6XHuyZA/V25
         Voyq8T0KPvBO0jX9rOWGCkvD73bikVwxXT0ysjesQ0kKvJbQ/uzvFZZShwG6q1nFdmg/
         AIOmAZpxMaeyZ/RlhR/YTrtJdTYJTAEKRAc9b2e14Qs6RN4F9DxxL2iZkcU8S6CDxuGl
         qHeqtoklp4+v5lv8SIcmefoaHEtn5+4E35wff/dRBb1XlgIiMF+/0+smvIXTrzicE57I
         weOg==
X-Gm-Message-State: AB4q+uGe/iXLdLWxuNBUg5HkwX+p0AOebOO2zwXnQxN+SsMHrKfh6Oxv
	Oh5/jhUul/vIgjjvx2CLqvU8Xrkg11XN3Mv54P3HxhreB2C0oiff3e7FxJU9KNV7JdiphVZJSHa
	Lmr5c2tnsvpzgHckAY/df2Exbtzw+a5U75V+zYAwXfghbJv4HnnLYzxNR8YTxtnKFp680qBmlIX
	wTyPJtswjlvoiFDZAc0eM7R5eA+LnxM4pjtF3z54PUxuaWqXeQDw==
X-Received: from dycoz6.prod.google.com ([2002:a05:7301:fc86:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:38a:474c:f835
 with SMTP id 5a478bee46e88-38a577f772cmr1304252eec.31.1797399193790; Tue, 15
 Dec 2026 21:33:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:28 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-17-irogers@google.com>
Subject: [RFC PATCH v5 16/16] MAINTAINERS: Add Minimal DWARF CFI stack
 unwinding entry
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a MAINTAINERS entry for Minimal DWARF CFI stack unwinding covering
the core .eh_frame / .eh_frame_hdr bytecode interpreter and KUnit tests,
the user-space PT_GNU_EH_FRAME VMA unwinder, and the deferred user-space
CFI kselftest.

Also add arch/*/include/asm/unwind_user*.h to USERSPACE STACK UNWINDING
so architectural unwind_user headers on x86, arm64, riscv, s390, and
future ports are routed to the user-space unwinding maintainers.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index aa5ea0090cb6..efab106fe510 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9487,6 +9487,16 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
 F:	drivers/media/usb/dvb-usb-v2/dvb_usb*
 F:	drivers/media/usb/dvb-usb-v2/usb_urb.c
 
+DWARF CFI STACK UNWINDING
+M:	Ian Rogers <irogers@google.com>
+L:	linux-trace-kernel@vger.kernel.org
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	include/linux/unwind_dwarf_cfi.h
+F:	kernel/unwind/dwarf_cfi*.c
+F:	kernel/unwind/user_cfi.c
+F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
 M:	Jim Cromie <jim.cromie@gmail.com>
@@ -29280,6 +29290,7 @@ USERSPACE STACK UNWINDING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
 M:	Steven Rostedt <rostedt@goodmis.org>
 S:	Maintained
+F:	arch/*/include/asm/unwind_user*.h
 F:	include/asm-generic/unwind_user*.h
 F:	include/linux/unwind*.h
 F:	kernel/unwind/
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

