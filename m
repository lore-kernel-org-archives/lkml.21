Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636447;
	b=AetJKOrTi4bpfVNILA3fpoRosSsPCELygJ0ry/AytpDPOhyKOMazhZGo2TJWA43YpQkL
	 Ivyd7cArI11sr6+41Wm+BzrOsZCgpl3eF37k0an82Smu5P6Ojgs+z5u9zksOV5MQumGJz
	 gP/XM0Aw9EGa+qfwFABc5g5EUKMqaZP4/LNzw0qwJyNgVdnobcMX+wSwbLNRP+6/WOZod
	 EtcWmvEj8tqQDubzVFy/6ZFkj1rSs5QigmZiYs1lBsX78BT1BOkg7GDc7m7cjwJsHY4dI
	 foDldsiu28PT610q+AM4wMWLJGcvraQmT+fSahgXwle1Z+qGzjeg/ZrHDkVvYNOuOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636447;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=;
	b=OOHP45ZFyPqW6upw1tFUo3LR5uoN1nAuMXRzofsSBkhlhm9g9eEcy720x+78UTFJgyJj
	 B1zuZQcF9uHOYv6DIcGyPyV9FTNXaF9z2bkmDJlLPkwsRCjrnxyz2Dy1iuPl3n+5dAcf8
	 YNzepRlr+mKkF2r6RTWVQ5g6hG+3k4GIhw/uzIEKYKme13NjUJ1b7WASAa30xfBmsNnsP
	 9BweZ37JbfOMbKMOdqScTy6yisCUKwC5TwkfGT/sHavvy9RP6onJvLYwmSYBUMQvwM2kM
	 vLvukF1fPQ9POicq3/F6fRgA064wfL+IzmcxLoEbmKV5fIeczFDgSJ9f370IWu0S9hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2IJk8ctW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/5lbgjF6";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BF7606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2IJk8ctW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/5lbgjF6
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796636444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=;
	b=2IJk8ctWmueQuYTj9uqkjQhbZWhr57OwPHHR5XpOp2j6UvTVtJEAVFZM+R3AOuZgokrXeo
	XIlA8RQq8dM39iREH9CzolwDVTTu+hdY8Yy8U8cWBcMbjqQM76hunwuXovbU66KI24ttSg
	+Yz6KLAtU3TpKmXGQVjZ/w/B3XSLgDJHugHbcJuXh3cNAqVXVNk0/Qi2OxR+v1yfk7R0Zd
	ZQ4F6Hmgq2K0j8OrdgYTtlpFfvdO0HQcGSogvjjLVeliWPhu4MAmN+T4BcdAPZMHbVqqX6
	hgRFk22bWIF8+x1m+822Qpx9d7GaTNmppfo/EsjFwY1j6WrYYz7CHQ6Kq8bNFA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796636444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=MZXB3HXalt2z4N/8nEiK/Gix3AiE+qUhUUv/otNRhm8=;
	b=/5lbgjF6ahMRToVkKCHZXsxzitk4QHDpfWCFD7XaOBK2bWM65YkTEkcLZKgRRF+SkAVD2P
	92CnYkl+GOIhw7Aw==
Date: Mon, 07 Dec 2026 10:40:42 +0100
Subject: [PATCH] arm64/vdso: Drop the special compat vgettimeofday.o
 handling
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NzQqDMBAGX0X23AUT0ih9ldLDatb2A//IWimI7
 27ocQ4zc5Bphho9qoOy7jAscwF3q6j/yPxWRipMvvbR+brhPdnCkqcYuPtiTGyY1hEDetmKy+4
 ubdNGH0MQKpU164Df//B8necF+DQAEXEAAAA=
X-Change-ID: 20261207-vdso-arm64-build-simplification-15a87862644a
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796636442; l=2662;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=fbe3RSgSIbAkJFaPGbXuUG4Flrn2OK0yB6WSailwXZc=;
 b=bLUCL4SvkiU2+qbr3qqeMFdw7syJgW9DfsdQiBg8ilbtLWkFtqTta8nCUHKKOspadM+U90xfx
 VgabZrr/3fBAHjzUkSXqYnqA690FCGuRWwHgUsWY6J7tKe/lOX7X5uS
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

With the removal of VDSO_CFLAGS_gettimeofday_o, the special build
command has become become unnecessary.

Build the compat vgettimeofday.o object with the generic rules.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Intended for the tip/timers/vdso tree.
Follow-up to https://lore.kernel.org/lkml/20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de/
---
 arch/arm64/kernel/vdso32/Makefile | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/kernel/vdso32/Makefile b/arch/arm64/kernel/vdso32/Makefile
index f521d5e4b5cd..6455a0241983 100644
--- a/arch/arm64/kernel/vdso32/Makefile
+++ b/arch/arm64/kernel/vdso32/Makefile
@@ -92,17 +92,15 @@ VDSO_LDFLAGS += --orphan-handling=$(CONFIG_LD_ORPHAN_WARN_LEVEL)
 munge := ../../../arm/vdso/vdsomunge
 hostprogs := $(munge)
 
-c-obj-vdso := note.o
-c-obj-vdso-gettimeofday := vgettimeofday.o
+c-obj-vdso := note.o vgettimeofday.o
 
 VDSO_CFLAGS_REMOVE_vgettimeofday.o = $(CC_FLAGS_FTRACE) -Os
 
 # Build rules
-targets := $(c-obj-vdso) $(c-obj-vdso-gettimeofday) $(asm-obj-vdso) vdso.so vdso32.so.dbg vdso.so.raw
+targets := $(c-obj-vdso) $(asm-obj-vdso) vdso.so vdso32.so.dbg vdso.so.raw
 c-obj-vdso := $(addprefix $(obj)/, $(c-obj-vdso))
-c-obj-vdso-gettimeofday := $(addprefix $(obj)/, $(c-obj-vdso-gettimeofday))
 asm-obj-vdso := $(addprefix $(obj)/, $(asm-obj-vdso))
-obj-vdso := $(c-obj-vdso) $(c-obj-vdso-gettimeofday) $(asm-obj-vdso)
+obj-vdso := $(c-obj-vdso) $(asm-obj-vdso)
 
 targets += vdso.lds
 CPPFLAGS_vdso.lds += -P -C -U$(ARCH)
@@ -122,8 +120,6 @@ $(obj)/vdso.so.raw: $(obj)/vdso.lds $(obj-vdso) FORCE
 # Compilation rules for the vDSO sources
 $(c-obj-vdso): %.o: %.c FORCE
 	$(call if_changed_dep,vdsocc)
-$(c-obj-vdso-gettimeofday): %.o: %.c FORCE
-	$(call if_changed_dep,vdsocc_gettimeofday)
 $(asm-obj-vdso): %.o: %.S FORCE
 	$(call if_changed_dep,vdsoas)
 
@@ -136,8 +132,6 @@ quiet_cmd_vdsold = LD32    $@
                    -T $(filter %.lds,$^) $(filter %.o,$^) -o $@
 quiet_cmd_vdsocc = CC32    $@
       cmd_vdsocc = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_CFLAGS) -c -o $@ $<
-quiet_cmd_vdsocc_gettimeofday = CC32    $@
-      cmd_vdsocc_gettimeofday = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_CFLAGS) $(VDSO_CFLAGS_gettimeofday_o) -c -o $@ $<
 quiet_cmd_vdsoas = AS32    $@
       cmd_vdsoas = $(CC_COMPAT) -Wp,-MD,$(depfile) $(VDSO_AFLAGS) -c -o $@ $<
 

---
base-commit: 0ef5df43c14cb696be5c22964a8e01ea7c6feaa9
change-id: 20261207-vdso-arm64-build-simplification-15a87862644a

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

