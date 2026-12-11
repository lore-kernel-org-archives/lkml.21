Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006873;
	b=Vl7tnViDdqAzg/x6pK5m4/0yGPb8u6YTxbt4sBE8emnbRY42IR7fD2yQ4ZLrAvzBzQPp
	 kMAZQwFWd6hBNNvkMnpc3LlmCZSywPoGpl4D6G7azn3rg44RrVWIl+MfVhxIpgnwhmhMK
	 2tW5zvauURSrs+9rMW3gfNCCPD+he2JgEiVa7zHMV87gO28xsC1NLZ2p+/axHMdRHuE/E
	 xLgZyxSAI9xzwcmXPQgJCMpC57T++WvS/vb/bzMzBT/Qz4AssI+YP7uivfdizpkmVHD5F
	 /0SvSkkEyYt4t1xEgSNiYSqf8FVGku3KjEknT+FQmBYQCKaEn9DeN9Qx/PuON3WvtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
	b=sZJ8LV5+OaTDRxXrfm26DB+CKRvAjjAEjTHjwjY7jN9AdYVZeclml0e2rzSpG9GLpx+I
	 nMpUfON5llC29hGxmSVCEk4jfJ+ENAQxdBz/rEM2WWqgfd29qMzolYq1sGdawMQGUcruF
	 rx5lQWkfU2PD9+4kZ8yTERcagMgoibpmsBamFHP7OzJiFan2fcmBrweSFfJ8ZiEYFg0A1
	 FlbY9a7oi+s+z6HcQ6GzHK4vDiW3sw9yqaJGN+jgeKWXnrePNhxu1cyF9HoXY9lZr7eny
	 gl80c+uCEcAAcp1OtHPq/ugouk1O36xKQkv+snDAPGQ/WOpdodURL4rISHAylLUdpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7Gn+Y32;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F376606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F376606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7Gn+Y32
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so4086795ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006872; x=1797611672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
        b=v7Gn+Y32ns2oNV2vCQYlKeN+zvC67k++lfk34HuL0w6ZPjDx+SUDnF78WpL0G/eOnU
         Bbp12ldJtBamN8U2G4/4bBLWXBJ2l0a9kqPYEp7zO/IWI2xDPjVFWbaZeRwQJGHirTig
         ccrEigHq2NfYb4sMCo7wY7xk1imJHB5oZzuIXBhQ1TKalloLnth0poOaWsEtQoQnIQyx
         3PJlyUZDon3eBUVgiAeOkmKo5CVfJlxqm4BthumHM4hzyINrU46U3xnU8xOCZuXABus0
         xQB0AHtBzwfkLiEhApHoeOMjPGoFIQYOtjRMQ987mnBGrya3oAAy5PBUPD+GvGyvcX5B
         irJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006872; x=1797611672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3SaUMPeVoVPiXqAsu4C/s6w3Dql1UWfR9qAgJjx09g=;
        b=DlhwGihw9pS3ts+yi+lKsmi1hYZrmf/w13VU2ydvJJ1jJfGpM5RGX2mslq1/6C/fSa
         g803sL1rbrWdNHXZeWJTgDH0B8od7e3X88Bis3lWS1kfcNt369A2cQ2aVOjutoVZLkGh
         jwRdFup14r04C6dOJlhTq069R/XXP0bd/zhm/b0zNE6d+4M4dlqeXu0kJBeX6CSGGIwK
         urfVUKuMtB9pNTsNDoXkFm6cWJb+AVQ8hEX1T1lxnaq7J4Jt6PgroQmILYqCv8Jkh6XS
         kzHVANcnAs8g1woFw0H54AUKw0kFbtGG3qUEj3/iP12pwNa+d3HeMk5g/z22cWVXKwaI
         KmGQ==
X-Forwarded-Encrypted: i=1; AL+hErEgqekg35AFvMCgMId3/ejTmwIJEy+gKFqox46ok5wBpFp4uDyTFMJzTUFqyUX44ZuRE12GBaFXiZjw/iI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtFTqA1alT6vAGLkPmbWov+USf1HhMwADg2CbWX4z2uN66Y84S
	p14DyI1bE1F99XI/bW3B21czggOi0h+olHB+zCcxqmy0B6D1udQBLYag
X-Gm-Gg: AZFdTZfvL0DDKIYEpBu+PBGm9Yqd4B6roG3SUkhPEfSKxKznVX8Ta7Xn2drrYQ8rHUb
	eO/YgVRjO855FhdxeKHpD5mqtHjNwGQHs6UxB0+Ihj7ryVQ6K+eM9Ky1Vq/0esmreOsYMwtm8rz
	vMCJvrHPfF+3r63nQuANjo9UmOKt3XiSyqmGzRXtYhF9t4DoCkdFuit2FpxSrcRSCHBI95WliEB
	3am1L39JmijsQdgirwikSxuud8gsKVthyxrOCPLgq3VUivoc3RZ343kv70tIaKA0hyfpIsAeAwY
	uvqoIH66+WyRazEZ1CFpl6sZpA2gNx2SnkMQoWgmLsojbiyR5E/s46Jvix3LweeX5k1U/oUQCde
	lJdjBKm+uC3EI5QmIqjHwKBayLeJvMBUv0VDQ9//R55W4xDx04++RHdyG+a7ZIhQf4TLsO7gE+B
	DM353i6h0lN63apadJqaqCsJ583MBko9CI7T2hFr32hyjXZTqZynxkaex6keoh7RQlP+o5sNCgg
	l3ZXkQ3xTjnxXUM+5b3XNp6hLYaF7+tALT/pIuCKrqYNfxOXT6r/cCxfGOtMGRG4xqWewis7rFP
	MuoCxdZegZqR0mNwzEeEQBnTK9Boprlndza9FA==
X-Received: by 2002:a17:902:c944:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f47bc65c22mr33030255ad.47.1797006871694;
        Fri, 11 Dec 2026 08:34:31 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a9524sm21613205ad.56.2026.12.11.08.34.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:34:31 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ljs@kernel.org
Subject: [PATCH] kallsyms: skip collecting symbols for standalone System.map
Date: Sat, 12 Dec 2026 00:34:14 +0800
Message-ID: <20261211163414.54241-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The final vmlinux link invokes kallsyms with --sysmap and no binary
output. After writing System.map, read_elf() still collects symbols
for compression even though the command then exits.

Collect symbols for compression only when binary output is requested.

An arm64 build and relink on kbuild-for-next produced byte-identical
System.map, vmlinux and Image files. Across 30 alternating pairs using
the same arm64 vmlinux, standalone System.map generation went from a
median of 11.14 ms to 9.58 ms, a paired median reduction of 13.5%.

Codex helped identify the redundant work, implement the change and
verify the outputs.

Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 scripts/kallsyms.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/scripts/kallsyms.c b/scripts/kallsyms.c
index ecb444078..4ddab9ae3 100644
--- a/scripts/kallsyms.c
+++ b/scripts/kallsyms.c
@@ -287,10 +287,11 @@ static bool file_is_empty(const char *path)
 }
 
 /*
- * Read the symbols from vmlinux, writing System.map if asked to. The first
- * link has no symbols yet: an empty file gives an empty table.
+ * Read the symbols from vmlinux, writing System.map if asked to. Build the
+ * kallsyms input table only when needed. The first link has no symbols yet:
+ * an empty file gives an empty table.
  */
-static void read_elf(const char *path, FILE *sysmap_out)
+static void read_elf(const char *path, FILE *sysmap_out, bool collect_symbols)
 {
 	struct sysmap *map;
 	size_t i;
@@ -301,6 +302,8 @@ static void read_elf(const char *path, FILE *sysmap_out)
 	map = sysmap_read(path);
 	if (sysmap_out)
 		sysmap_write(map, sysmap_out);
+	if (!collect_symbols)
+		goto out_free;
 
 	for (i = 0; i < map->nr_syms; i++) {
 		const struct sysmap_symbol *s = &map->syms[i];
@@ -310,6 +313,7 @@ static void read_elf(const char *path, FILE *sysmap_out)
 			add_table_entry(sym);
 	}
 
+out_free:
 	sysmap_free(map);
 }
 
@@ -858,7 +862,7 @@ int main(int argc, char **argv)
 	}
 
 	if (optind + 1 == argc) {
-		read_elf(in, sysmap_out);
+		read_elf(in, sysmap_out, false);
 		if (ferror(sysmap_out) || fclose(sysmap_out)) {
 			perror(sysmap);
 			exit(EXIT_FAILURE);
@@ -873,7 +877,7 @@ int main(int argc, char **argv)
 		exit(EXIT_FAILURE);
 	}
 
-	read_elf(in, sysmap_out);
+	read_elf(in, sysmap_out, true);
 	if (sysmap_out && (ferror(sysmap_out) || fclose(sysmap_out))) {
 		perror(sysmap);
 		exit(EXIT_FAILURE);

base-commit: 1fe824029e30e5192eeeee71c4259ad2d8d64b00
-- 
2.50.1 (Apple Git-155)

