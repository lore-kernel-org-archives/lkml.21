Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570616;
	b=0xiwDDElbFZ9QcPeg3rTOoiHw3WJN0wvLL+twAsKeQhVfJrweWFXDj/vAvAmwjpmbLrh
	 ZvweHwKWxNN2AD6BfLuPn+4IPYen6KVU34Ju8Y95mdupZ6eEa+d85jQrX65J8J2AZr1Ce
	 jyYKGTee/julnlm+rsP14kSWRBAh3a9JAAZWX198IAXBBE/vhRTBSnrGo6BC2z8zsQTMk
	 ZjO5W0SBCoXH/+yWtSyHgBt43x9H3wua8sSGMBZ6B+Htwyx5i+kUKTIuLmfuaOLiwA2Rk
	 SAAlOPzPO3R23O6/VM+aKkQ9S0kvoBMlvpzlrynC1i9be8ONfeBB12LWgywf1axggqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
	b=ujv/2AtD3GcqFop5QHkWEWxTz7ENYKJztBe9VQWgPBLzNeeipz5v+saTeOBGLsFHTzvy
	 EogTto3l+hrGJtvu4/xUGWm62bV+Fd98rTYrQRmGyiqpPoWwaIeKSWc6nxI6ndaqxazQ8
	 ZsGDGej8XbBe9WY3lkpBWhKUhhhRPY4JuxHriYtOMqRa9PJhZGGcCvhzuCTRZGH06XRmQ
	 zVwRjwVTV+X0j9zCBn2kNsAVhMHx47y5UqcGUk6z4GhsRJxnvlUQPsW/JWvTdaWWFnGQk
	 kZdWEZferE+8BpaYq95xKOs8XgpUZ+eP4DJa20AOfP5VkRrtok4LJVTaMg4TSOIR7Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDvvEFLq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7547F606A68C
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7547F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDvvEFLq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso60800095e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570614; x=1799175414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
        b=MDvvEFLqb+2A4rA0/vFlBuLrdL6Lhw33tC/Gouam+qriSPQrAgMIv68Bz31nu0oUE7
         3Mro5ieQOyGC9xBmPFU60avEXLBpOThAcZmhTcKc8KWF9GWz1zymdkxbNpDI0NRAqP7t
         YruF3Le9rHyIIUZFOcV+0kHpXdAN8Zdiks6kyUDFVpOzYEfd4gLHK+b7qGrXbzJ1jYc6
         UDFl0kJucW/RmuJWHe7Q9tFGiXKH1QKx64fOiZCBvpkrN0j2lLpIE1PyUgvnCCAOTtmR
         e5FpPrnzn3oKRlYB6VMioDb166T62PgWi2eBwvX/ztEcd/fNUcBrPM8nq5gLmLN6ROlD
         jJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570614; x=1799175414;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQ0Rotx3Mrvx/6lCjvy2l2yr+X/bNkNholKURI39J5Q=;
        b=Zq4Yq/ykhe4uGONDvjbxmECb8YI9qN6/0o+JthyYAo2BcUCogYzMmmk1ygVqjdHQnj
         DEdIzsoHKoupXS+/nBQuil8Y56wjguvs6VhkJ1mTk9JhY6z+5LLGix7nNnb2DKqoAOIU
         bvYuw8uLx2LaASfqpA8fKZkufZykmkDmsE38jtDQ12xFLbkOEG3Dh4plKJ7H1++NOuPL
         thzUKc5CrUIZaFb8cTB9SRwdjX60TqZtR8FyEF+4JiDy6VHQjDW/+T5FhPzzFWwork1O
         YK1TkymmIj6LtdM+JMr5iqQ6mz3Mv//a45oSLFPjXhMo6GAs9F2GfbSMOhhl8F67dNXY
         t0Kg==
X-Forwarded-Encrypted: i=1; AL+hErGOKGfWZzeD0dL3rTuS0wXT8jJ2nKathAqSk1T019smAA7iYf5aEsyGbfoktJXCIn13O7s+C/q/GDXBrH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFokkyFto7jvMpV+OkU5/DRB6wmtybpsBRkg5FjJlkq0iKH6HcX
	V0NYgVbISHC0iLPEjXezzflUHs6SG+VZAjyUwbj2umokh7dTFxuQa0xP
X-Gm-Gg: AZFdTZeYpD7k9U7yE9c/wk6f6hCbIxumV7vDwHkqHT9QilgUk0r0dhtd6bpAvptatAX
	hvEibF0hooxS88gC3abOax2QYJF25kHFzfjGjwTtiAsQ7Wb3UDx/rJjtTt+R30s5sz6NzlknnCK
	yaCQ0pRYa5sJ9hapqrBjcM03QdTWV67VFM0dSgT3JyhRFuqVlxkroO43j7wYmqSAwgNVFTHs93/
	GxPMfp6j+Pi4zH6Ml6e17O/jLhIWTdeWgD7Rz6fyvw9ibm7YM1HkgG2eK2f94U/jXMoqPvjSVJq
	tDnfZDuL38+8dXfXrH38LdxZKJ51jncrrxlRxBKbXxu4BmhjFr6MrFNhwqsIwGPGDH3STJZQU7y
	gF8mMcmEKnP6mwW1KzV+OrpH7G2dLUB/rkX8MGhMau23lfNcIXWugQU5av/Vk7tYl2TThSs7XfS
	bEHS/mkxwcZviQBBR3KDAMafuQnpxX+ottyZyWnu7YcBBcWLYQDVatgcqqG41nFKWHJ/wyNakWt
	nYSLy8nvI970Lt+3pQOv8H5EvvUrrx9h5NHgEazvze76fkldIu/3bJgotNNeyBCJYUdMfVZqNlT
	vpmX2UvgG4zjEg3kYAiv6NgYv8ovcsAWLLbc4Ko9P9bO7kYxNijwCckomhEzovg7AwemEoUHN5V
	EwgZM/G2vZXDejLOmm8HVjKK/doNrfkKt
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr359186735e9.25.1798570613747;
        Tue, 29 Dec 2026 10:56:53 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:53 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] fs/ntfs3: honour nocase when removing a name
Date: Tue, 29 Dec 2026 21:56:41 +0300
Message-ID: <20261229185643.78326-4-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229185643.78326-1-eyupcanakman@gmail.com>
References: <20261229185643.78326-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a nocase mount, rm, rmdir and mv fail with ENOENT when the file was
looked up with a name that differs in case from the one on disk.

ni_remove_name() gets the $FILE_NAME attribute to remove from
ni_fname_name(), which only accepts an exact match. If there is none and
nocase is set, search again with the upcase table. The exact name still
comes first, because an inode can have two hard links in a directory that
differ only by case.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: a3a956c78efa ("fs/ntfs3: Add option "nocase"")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6..89be42459 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1643,6 +1643,8 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **le)
 {
+	struct ntfs_sb_info *sbi = ni->mi.sbi;
+	const u16 *upcase = NULL;
 	struct ATTRIB *attr = NULL;
 	struct ATTR_FILE_NAME *fname;
 
@@ -1653,8 +1655,16 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	/* Enumerate all names. */
 next:
 	attr = ni_find_attr(ni, attr, le, ATTR_NAME, NULL, 0, NULL, mi);
-	if (!attr)
-		return NULL;
+	if (!attr) {
+		if (!uni || upcase || !sbi->options->nocase)
+			return NULL;
+
+		/* No exact match. Try again ignoring case. */
+		upcase = sbi->upcase;
+		if (le)
+			*le = NULL;
+		goto next;
+	}
 
 	fname = resident_data_ex(attr, SIZEOF_ATTRIBUTE_FILENAME);
 	if (!fname)
@@ -1669,7 +1679,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 	if (uni->len != fname->name_len)
 		goto next;
 
-	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, NULL,
+	if (ntfs_cmp_names(uni->name, uni->len, fname->name, uni->len, upcase,
 			   false))
 		goto next;
 	return fname;
-- 
2.47.3

