Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617440;
	b=uPoIoGjBuEcDMIsFWzujhv8igvxcHeVjBP1H1oJV/CEZB8DeSC33ZfhTw5fTPwzSdRrN
	 Sas4/AOiaWZ95Vzc3QxTPJwh6xjbayntZwdD/ETEjO9SeRQdUxoKRBQu8DPXiaATElcmH
	 Zdnx4MPMuCQtgevt/gJER9coJzIfVFeQsIB500NxeKZfGFp5ZPoTgtMeD/Sktko/X7SSy
	 2unU731TRBBcCGUR0/G9QshoQsxcIGgzxt4/Fu2Q/gGXMIcpjilOF+ABCY3H4q0VNxpa7
	 gkqL4/ctGQ3ETTNOlksENka4rZVXhgiv+iTo5LV1/ikd8jZ2x08JPbzHEo41gHmD3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eJqruEt7Yqm2//wdWWnA+dwSAZ+8n20WLR0oB5tHMz0=;
	b=NejVJKyhtKi8VsFosTWLvqHaXzElizTplRc4OLXwKe0HktrDcmudBXPnG1oGFRuffrsH
	 pkHwNb7fVKiGk76yW3m1LABlrbjEJXB+BZwykprrRHlBwTiLkAErSu5oZWam8RSSzHiGs
	 AAYw9D79VkuiilZRhbWa/MyFwqnSzG+TQxIzXrmkfUsTfs0uziMrWxAPSTgMGHX2xrBjl
	 I6veQIZvsfkrLOPwUx+Ns26r+uRYGdb3vUBFcA3zFI+NBZIR3syR5V3OHFnHipuB4TcOP
	 uirgS+rX+nfQiuNqevD7eUc/rMrnmH/qEsA7d3Moqc55UTrIZN3qZd2GN4KPkWWAf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExvDb3+1;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EBD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EBD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExvDb3+1
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso5645128eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797617439; x=1798222239; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJqruEt7Yqm2//wdWWnA+dwSAZ+8n20WLR0oB5tHMz0=;
        b=ExvDb3+1UjqlxR30Rhpm89EfxvNyHyk3+cpOv9kH47sIx1SKYUdOJA/lp7vr/Fohnd
         q1efG5V7Ji7WAz2DtA41Uy3/AODT3wsRoqnEA8ck2SScnSVegwYUXnEWZCAt01BFEA0O
         O1/QidNsySjzBUafOYSR0J7Z1iJQG5J8XNOt+sqvtxEwdzOrmNbkXQPhgTv00E6iaBde
         5Y+Sr0pcXhhNR+2F1Fzkka2bJMjm3zeofV0WL0rij/aoVF893oTpFKGZTEnpETv0PJZX
         5o7TfS32P/y+nYMQz+oXvCO3q/nuvDTmx5+D33DVe81JdnqIule/aCwZV9wwbU1Nfh6s
         1f9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617439; x=1798222239;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJqruEt7Yqm2//wdWWnA+dwSAZ+8n20WLR0oB5tHMz0=;
        b=DhWI+YUxQjU8JZR164Ct6Sz4z0CQFomJ6PDf4dCGoGirT5q+jVoPPpJ+Y+aMkP2vBp
         ukBZxQ6JnCMRjPMZ9hV+y+w8S/vN7lJ8WpizatasvlPSuNDR7UqG6P5gsi9WT9Eu+ed1
         7kVtD9TQ04E2I5hoSAx0o2lGr4lCJsLdakVPtLn0MxharfqNZzWPjbhHVw2cZ+l+4n1Q
         /rhj4qXVsqA8h5S7QDs+9o39BtUaHDRqVCnTi3+7ffMYadMNWL7K1aQcsMzVVX2hyFna
         pm/d2N7p1G0gBSmSdKRtp4LmTewg84JFZ00jIUeTUUwwB54JR3Iyz+5uOuKAuWVzVfth
         EFKg==
X-Forwarded-Encrypted: i=1; AL+hErFMLTfSukNlUWlD5diQe1OY6AoFsAoLuJVyDK/8o8aI+daP/d0TzapiiHZt2x2CK1a0wVk6DfVIP/uoiQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHroc59LtLqKZzHwapGJKOqthSEzH3Tq1B/ANVYPlS4htP5kcoW
	LO/Or+fCz4YexdodORCkYAwyy2eZPwJFRrzdE3vsBV5UaIYuNgdvKJpiqPMTidhhtEQ275LZF1+
	Rppts
X-Received: from dybnz39.prod.google.com ([2002:a05:7300:e8a7:b0:386:b4f1:dab3])
 (user=yabinc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72c6:b0:377:678:2309
 with SMTP id 5a478bee46e88-38a725c88b5mr8297148eec.15.1797617439102; Fri, 18
 Dec 2026 10:10:39 -0800 (PST)
Date: Fri, 18 Dec 2026 18:10:38 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218181038.2014416-1-yabinc@google.com>
Subject: [PATCH v2] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
From: Yabin Cui <yabinc@google.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Rong Xu <xur@google.com>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yabin Cui <yabinc@google.com>
Content-Type: text/plain; charset="UTF-8"

A special metadata section, .llvm_bb_addr_map, is emitted by the
toolchain when building a Propeller instrumented kernel (along with
corresponding relocation sections and, on arm64, mapping symbols in
.symtab). This section is needed by offline tools like llvm-propeller
to generate profiles from unstripped .ko files, but it is unused at
runtime. On a sample arm64 build across 405 modules, leaving it in
installed modules costs ~4.2 MB (~5.7%) of uncompressed space.

Strip .llvm_bb_addr_map unconditionally from modules by default when
INSTALL_MOD_STRIP=1 to reclaim this space.

Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
Cc: stable@vger.kernel.org
Signed-off-by: Yabin Cui <yabinc@google.com>
---
Changes in v2:
- Pass --remove-section=.llvm_bb_addr_map unconditionally when
  INSTALL_MOD_STRIP=1 instead of gating on CONFIG_PROPELLER_CLANG
  (Nathan Chancellor).
- Condense the commit message and move test verification and tool
  disclosure below '---' (Nathan Chancellor).
- Simplify INSTALL_MOD_STRIP documentation wording in kbuild.rst,
  makefiles.rst, and scripts/Makefile.modinst (Nathan Chancellor).
- Add Cc: stable@vger.kernel.org alongside Fixes: (Nathan Chancellor).
- Drop Reviewed-by: Rong Xu <xur@google.com> from v1 since removing the
  CONFIG_PROPELLER_CLANG guard changes behavior for non-Propeller builds.
- Rebase onto v7.4-rc7 (kbuild-fixes).

Testing (v2 on v7.4-rc7, LLVM=1, CONFIG_DEBUG_INFO=y, CONFIG_MODULE_SIG_ALL=y):
- x86_64 (both llvm-strip and GNU strip 2.47) and arm64 (ThinLTO),
  with both CONFIG_PROPELLER_CLANG=y and CONFIG_PROPELLER_CLANG=n:
  - Unstripped build-tree .ko files retain .debug_*, .llvm_bb_addr_map,
    and .rela.llvm_bb_addr_map.
  - Installed .ko files with INSTALL_MOD_STRIP=1 strip all of those
    sections (and associated arm64 $d symbols) cleanly with zero
    warnings (including when CONFIG_PROPELLER_CLANG=n) while keeping
    valid PKCS#7 appended signatures.
  - Custom INSTALL_MOD_STRIP=--strip-unneeded continues to override the
    default strip options.

Note: Patch revisions, documentation updates, and build/strip
verification were prepared with assistance from Gemini based on the
review feedback.

v1: https://lore.kernel.org/all/20261201230228.579036-1-yabinc@google.com/

 Documentation/kbuild/kbuild.rst    | 7 ++++---
 Documentation/kbuild/makefiles.rst | 8 ++++----
 scripts/Makefile.modinst           | 8 ++++----
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/Documentation/kbuild/kbuild.rst b/Documentation/kbuild/kbuild.rst
index e71a692a559a..c4bcd7653a14 100644
--- a/Documentation/kbuild/kbuild.rst
+++ b/Documentation/kbuild/kbuild.rst
@@ -269,9 +269,10 @@ makefile but the argument can be passed to make if needed.
 INSTALL_MOD_STRIP
 -----------------
 INSTALL_MOD_STRIP, if defined, will cause modules to be
-stripped after they are installed.  If INSTALL_MOD_STRIP is '1', then
-the default option --strip-debug will be used.  Otherwise,
-INSTALL_MOD_STRIP value will be used as the options to the strip command.
+stripped after they are installed.  If INSTALL_MOD_STRIP is '1', debug
+sections and the Propeller metadata section (.llvm_bb_addr_map) are
+stripped.  Otherwise, INSTALL_MOD_STRIP value will be used as the
+options to the strip command.
 
 INSTALL_HDR_PATH
 ----------------
diff --git a/Documentation/kbuild/makefiles.rst b/Documentation/kbuild/makefiles.rst
index 535d30eef59a..5f41f90e4239 100644
--- a/Documentation/kbuild/makefiles.rst
+++ b/Documentation/kbuild/makefiles.rst
@@ -1685,10 +1685,10 @@ INSTALL_MOD_PATH, MODLIB
 
 INSTALL_MOD_STRIP
   If this variable is specified, it will cause modules to be stripped
-  after they are installed.  If INSTALL_MOD_STRIP is "1", then the
-  default option --strip-debug will be used.  Otherwise, the
-  INSTALL_MOD_STRIP value will be used as the option(s) to the strip
-  command.
+  after they are installed.  If INSTALL_MOD_STRIP is "1", debug sections
+  and the Propeller metadata section (.llvm_bb_addr_map) are stripped.
+  Otherwise, the INSTALL_MOD_STRIP value will be used as the option(s)
+  to the strip command.
 
 INSTALL_DTBS_PATH
   This variable specifies a prefix for relocations required by build
diff --git a/scripts/Makefile.modinst b/scripts/Makefile.modinst
index 9ba45e5b32b1..9dc5e00b0bb7 100644
--- a/scripts/Makefile.modinst
+++ b/scripts/Makefile.modinst
@@ -74,13 +74,13 @@ quiet_cmd_install = INSTALL $@
 # Strip
 #
 # INSTALL_MOD_STRIP, if defined, will cause modules to be stripped after they
-# are installed. If INSTALL_MOD_STRIP is '1', then the default option
-# --strip-debug will be used. Otherwise, INSTALL_MOD_STRIP value will be used
-# as the options to the strip command.
+# are installed. If INSTALL_MOD_STRIP is '1', debug sections and the Propeller
+# metadata section (.llvm_bb_addr_map) are stripped. Otherwise,
+# INSTALL_MOD_STRIP value will be used as the options to the strip command.
 ifdef INSTALL_MOD_STRIP
 
 ifeq ($(INSTALL_MOD_STRIP),1)
-strip-option := --strip-debug
+strip-option := --strip-debug --remove-section=.llvm_bb_addr_map
 else
 strip-option := $(INSTALL_MOD_STRIP)
 endif

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc2.307.g244b56dba8-goog

