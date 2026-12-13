Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182823;
	b=afPwsROhvtGY4H/2r8GlZYPBqkyI7sp6QkugTel8y8tgraiw8lt6QCL7qe5hLGtL7QA/
	 bwvO9EdQX6Lus8xkD2EbWEDRlh0JTuRwuG2Zvi6cjrwqQzyy3vbDOgZu1iTsTl20nZ9HX
	 288hWChPDeMQSTHl0oAS42ttnaFgY2TZ9oJsPure8yMkglbxXjq5FHogU+naW+TNu1N7/
	 HMaQXsQso67HtN6sQM504WU5C4s5Fzkh4FzJ1oaKF7cqMNNM+2Zhy6+kKvb+9YschU+GL
	 y1fwVH2AxJyTptRijwI6cDMgbZ7eNOP9KC9NrE5IS7hTu7JlZHcF/lZ2pC8or1perkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zK7sa4JD8uuzw5T+3ykQgWJq3xw3LrTKVqIBw5QFWiI=;
	b=TruanrFNe07hHgQjyi6Q2QuARM8KaT18c+kuAlMCqGN/i0Hoj50DuNCo91Lxpgv5OwqK
	 0WjgySWR4iVAztjEgos0PcyVcDYb0VR7w/tsc29Dg0DXRnEt/JB1fmnt7Tz1YGRgT7JmI
	 JQa16qcfWjm9WtAKb0qqza5EBxEtzZ93wWUOoxx8UpSboy8APfiLHfRcH+yXbf3uen2O7
	 YUahxBHn/1U3+ZIddrSXHmt1gBmcDBbsbls1g5/vcRYU0A+GtkeCCd9Di67Gj2y+X0SDv
	 tiEqcEKvNjlgrTEiWsQqilFSuGLte4KjZV6KF7m3t9O4cdQbbzIzkqEz6dS3eiEm2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7MpRn8P;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0DA606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0DA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7MpRn8P
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1283608f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182822; x=1797787622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zK7sa4JD8uuzw5T+3ykQgWJq3xw3LrTKVqIBw5QFWiI=;
        b=i7MpRn8P1QG0xvjp+YTwSClH6Uc8tJBgJoca6rbskFaU6Wnvy27ZqqzMa0uEN5N0iZ
         XdOLR6jmZGLCNumvbgEGaV6319awfY0V3pJEt7Xd/mdCn4iA8plObTnzh2xa6BOtDjIl
         3oTxDeRHpoiwEiBLPQ08a35HZAsjX0LgyXDrhhqTxDYypeUbS8qKkxH1GBy4rRVuyYnA
         6+/n5VpXTCEm/yEsKGP9Mps9UorGTVFzZP40l+r7B6uOycTKZTtXMFgfBvVCs0S9IT2R
         Ug3lJoR7uSq4Tbrb+Xd8CrHsOhJL13G42CJRChbgCwr4uHPSjYcMOBtB58h7JG8f8ana
         uHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182822; x=1797787622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zK7sa4JD8uuzw5T+3ykQgWJq3xw3LrTKVqIBw5QFWiI=;
        b=H2dSS8BSPVcSzH/AuxndtbytBauHTBN7YpH8KXBXpuuNlOTBqgHurPFXbobGRAheN7
         9eT0okQY/jhES13kK+oefVAoWR+IS/6YNxynhQnWz6Eq5x2sf/jgumwgFr5ptiHrTg4B
         gQLSEJSoNCnUljGZcVDOphc6bHZ7OWH4COv0EIVUOtDia5+RJpvCFV46OSNjKxm5Z/5a
         1EL4n69YAj8R2jPU4cQwD8/N5i4qtdfOyFEiHHEPpun9QU2cHDbE2hf8+OPyhFXZD3it
         CeAIJRlAU8Lm0GAP4zchPG+9zDy+88Sh5FSkRJPsqLh++6aQTKbftGIE2oweNzlGojGU
         UquA==
X-Forwarded-Encrypted: i=1; AL+hErHnHQ2/EffwJEaePFa5DjzeRUmFYSuDul1gdMGRp/URM0Qd7UuUM+2wY9XXJGfA1ub7GmrJXqnHoPlAowg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gQkTHb8y3NKpp+M7bmI8D5z1s10Og8jhCwF4hJRNS6NwU8uvI
	BWB0wD0EmcprMYesTlmKuQ168kYAHLZ1sk7d9wc4R5TYZMeqnxXq/HBbOrpR/eqjkQg=
X-Gm-Gg: AZFdTZf/yDOLZnUi/NS1fS0/9ERd8LtBKcSL4yFrbsKtDESnTBKbnUfzTsU/jEeUIYU
	QU7EHjn3WqDN0EZzlpGrlPWOGg00BuswnePhR8wzKEKkd3m+XOhnfVsYI96uPffmAMc7H2mbTYY
	ezbAkh9H+TVAPLL1VPZPI0LUUjP2EQBQAMWcF2dIhhunq0Ry4f4FxPaDKrfWBQokBO7Adg6e8NL
	eMmlIhEJ9bfbwwF6+/prmS/phZql+Hfu1OWdKs592zmgKJAuR5Tfz7h/jcZ3ORpiAgm35KK+ett
	FN9Pz0LaTNvqvH2iZTK5alN6W6bQ0x1VPYOlDnagofA/6LfuZ6fmbI/cRICsYb7ROuamW5pBVuZ
	W01Le9QyeRqP/jreaanF/D+1MYB46+/oRbLE7YblUSMnyeeclQYulLW2uPc/YhIX5rVNNW47egD
	BS7LcJT5zAkmj/MM+xEDI5nWZtoFsVsa/40PecW9fzy+Gukt+DoyPp484R2JClK5fc8Ou6sjmJu
	ogKGYdQIDtCS8BoAgmisLpjvo0vyVkw50q7iLK6Ln+fVeXdnBPw2KuxTmd0t5DlK/5qrNWfPTud
	AvWCdMyWBVCqV3j+/+qYGHlSHvxlApjo9Vopo66ePZ5yvgKcd0bwYBI2VoOwLbBxarUpWpU=
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr85082235e9.23.1797182821475;
        Sun, 13 Dec 2026 09:27:01 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm206177425e9.14.2026.12.13.09.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:27:01 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] modpost: Index modules when reading symbol dumps
Date: Sun, 13 Dec 2026 18:26:39 +0100
Message-ID: <20261213172639.212899-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

read_dump() looks up a module for each exported symbol by walking
the list of modules. With many distinct paths this repeatedly scans
the same entries, even for consecutive symbols from one module.

Keep the previous module for the duration of a single read_dump()
call. On a name change, look up the path in a hash table and compare
both the full module name and the dump filename. Keep the module
list for ordered traversal.

The index adds 8 KiB of BSS and 16 bytes per struct module on the
tested 64-bit host.

On an x86-64 WSL2 host, run modpost -e -i on the Module.symvers
from Ubuntu linux-headers-6.8.0-155-generic (1,233 distinct module
paths). Median elapsed time in ms over 12 runs per variant:

  target / toolchain    original   index   index + cache
  x86-64 GCC             102.425  28.336          26.089
  x86-64 Clang            96.165  21.527          20.374
  arm64 Clang            100.616  22.877          31.392

The middle column uses the same index without the last-module
shortcut. All modpost binaries ran on the host, including the one
built for the arm64 cross-build.

External make M= tests used a provider and consumer. Two additional
workloads imported 16,000 synthetic exports from 1,000 modules,
grouped by module or interleaved. The consumer .ko, .mod.S,
Module.symvers and modules.order matched across all variants.
The x86-64 GCC and arm64 Clang builds used CONFIG_MODVERSIONS.
The x86-64 Clang build disabled it.

AI assistance: At my request, OpenAI Codex implemented the index
and cache, prepared the comparison harness and commit message and
analyzed the WSL measurements.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Tested against kbuild-for-next at
  1fe824029e30e5192eeeee71c4259ad2d8d64b00.

Median external make M= times in ms over 12 rounds on x86-64 GCC:

                           original    index   index + cache
  provider clean            618.974  612.957        613.895
  provider incremental      429.320  439.639        427.538
  grouped clean             745.657  676.292        670.525
  grouped incremental       527.624  489.223        485.978
  interleaved clean         651.523  613.844        622.888
  interleaved incremental   473.018  432.471        435.624

The shortcut beat the index alone in 23 of 48 paired builds with
the extra dumps. The grouped no-op control varied by 5.7% between
the baseline and the patched runs even though modpost did not run.
Would you prefer the index alone given the mixed cache results?

 scripts/mod/modpost.c | 39 +++++++++++++++++++++------------------
 scripts/mod/modpost.h |  2 ++
 2 files changed, 23 insertions(+), 18 deletions(-)

diff --git a/scripts/mod/modpost.c b/scripts/mod/modpost.c
index 811a45b..debd04d 100644
--- a/scripts/mod/modpost.c
+++ b/scripts/mod/modpost.c
@@ -180,18 +180,6 @@ char *get_line(char **stringp)
 /* A list of all modules we processed */
 LIST_HEAD(modules);
 
-static struct module *find_module(const char *filename, const char *modname)
-{
-	struct module *mod;
-
-	list_for_each_entry(mod, &modules, list) {
-		if (!strcmp(mod->dump_file, filename) &&
-		    !strcmp(mod->name, modname))
-			return mod;
-	}
-	return NULL;
-}
-
 static struct module *new_module(const char *name, size_t namelen)
 {
 	struct module *mod;
@@ -2473,12 +2461,31 @@ free:
 	free(buf.p);
 }
 
+static HASHTABLE_DEFINE(dump_modules, 1U << 10);
+
+static struct module *get_dump_module(const char *filename, const char *name)
+{
+	unsigned int key = hash_str(name);
+	struct module *mod;
+
+	hash_for_each_possible(dump_modules, mod, dump_node, key) {
+		if (!strcmp(mod->name, name) && !strcmp(mod->dump_file, filename))
+			return mod;
+	}
+
+	mod = new_module(name, strlen(name));
+	mod->dump_file = filename;
+	hash_add(dump_modules, &mod->dump_node, key);
+	return mod;
+}
+
 /* parse Module.symvers file. line format:
  * 0x12345678<tab>symbol<tab>module<tab>export<tab>namespace
  **/
 static void read_dump(const char *fname)
 {
 	char *buf, *pos, *line;
+	struct module *mod = NULL;
 
 	buf = read_text_file(fname);
 	if (!buf)
@@ -2490,7 +2497,6 @@ static void read_dump(const char *fname)
 	while ((line = get_line(&pos))) {
 		char *symname, *namespace, *modname, *d, *export;
 		unsigned int crc;
-		struct module *mod;
 		struct symbol *s;
 		bool gpl_only;
 
@@ -2520,11 +2526,8 @@ static void read_dump(const char *fname)
 			continue;
 		}
 
-		mod = find_module(fname, modname);
-		if (!mod) {
-			mod = new_module(modname, strlen(modname));
-			mod->dump_file = fname;
-		}
+		if (!mod || strcmp(mod->name, modname))
+			mod = get_dump_module(fname, modname);
 		s = sym_add_exported(symname, mod, gpl_only, namespace);
 		sym_set_crc(s, crc);
 	}
diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
index 7ba64fd..310ade8 100644
--- a/scripts/mod/modpost.h
+++ b/scripts/mod/modpost.h
@@ -111,6 +111,7 @@ struct module_alias {
 /**
  * struct module - represent a module (vmlinux or *.ko)
  *
+ * @dump_node: hash table entry for modules loaded from a symbol dump
  * @dump_file: path to the .symvers file if loaded from a file
  * @aliases: list head for module_aliases
  * @no_trim_symbol: .no_trim_symbol section data
@@ -120,6 +121,7 @@ struct module {
 	struct list_head list;
 	struct list_head exported_symbols;
 	struct list_head unresolved_symbols;
+	struct hlist_node dump_node;
 	const char *dump_file;
 	bool is_gpl_compatible;
 	bool is_vmlinux;
