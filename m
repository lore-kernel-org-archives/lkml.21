Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998955;
	b=XvkUx7kAJaBwgAek7sMVLKr3LQiPtsmmjwHm1lo6l7aL7cz6HhTI9OSuFQExGlaFVD74
	 R+Ehm5Atr9ogPO/rp7yEbdHGXd+mI42XU1yRPn+lehTfQ68ZvgN1TyoeZD/6ndNGAC/0o
	 GHeiMyqDpLmEVvtfjyyRvjZaYapnN6YmSSHKynmZ2l+27gvRDQk1DaVabb1cLn742dHXx
	 oK9rfxXaCC/yEQLPT1lH4Lu8uE1us1JQjSX79xSpFmqRBJm1effxzctvhZIB26aWSb6Ak
	 uxpUbJ2JrswOtMmMZDgOyfdpLY0ViSs9xIrrhhqzUBqttK1L5yFRdhSjh1xkBRcZcCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
	b=wXPyUhmEKKQkiWSjiQHEtKlbz2MwIWvlQutGaytodqWlVumm3gcC34D2xMlkcHzbZvYV
	 4JJ4GNyrbM6zObXxnENcusdouU4OlxTtILDE2kj24n2MbitHI/Mgi4p62WgxHWrWluebz
	 DHZEhZWCOIiQ5cZIsH3Xi4Ni+of3dPXscUCbIhmj9MMOQnITVycUkMU4mpgA4NwDSB3so
	 MeuefwHVxk1Nj5pQxvWYztdodzMp5MNRd1ylXu5S8CmaQ81W48v96IlW9o6JWshm2bjaP
	 Cru2kHb+BMXz4wOsPED9LwVdbKftXwRagPivwltbkj+WBtWti1N2wz1fYwtDgoje2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiM1Q5+1;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C09F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C09F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YiM1Q5+1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1001163c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998953; x=1797603753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=YiM1Q5+1Ccwz3/UjBsnI5Iuzmx8TpeR47QGBs4AG/t49xZJdyN2QUymJYsKSBDxNnX
         wpVaRqBDiVjb5aRcKMwqXF6zbaN+e0L/y75EF+EefWcb5VOcgdUgKiW3S+0KE01uKvXJ
         sfnxN4x3ecMjTCR1dIJUvKd9MVaX82wE+0+/F1Q1u/8xX5t4KY4mHIIL6EOEkRimAElU
         gssmWmYrr7fkDnhx3zJlgQjpzk4KE+TP5bFNIl0x1Lqs7/yzqOvIk2YXm0H5BUX87gs6
         ERz9eCc3NPqe/MA020Ra5v5qUcpb0DoXicB+VOZPf71ZXF+z7Egp+KzP469M24fWGJrV
         ANCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998953; x=1797603753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqj0/EIc9wWaSBVtSOVcMK/X+1pIrMlO23DAKzTO+1c=;
        b=irvfKsj5LxgbfFOVkoiprNEgXAl3DIj0xjFbyTuKeM8+Pux2kNgFFlfCXvLoNkQvND
         rmrX420+G7TRto/dRohh2qYIu1SigEXgAlv0gOJceFpcd2Es+RdSYSmHAK2+JnXPTlMR
         4lPdftk0rtBCjJRtLqRSJ+7r33MN4YoVZAhHXx16YFw2+G0vOhZSIbIIqqtgE+68aME/
         nZf6n0IWV5y36Z2P+U0l3gwhZSh+1Ng92Prlkpel0lSWf2un+N8brmEsLUEgx0qGT86w
         uklP4t2Be1FlSNquWRuxskCzf5OG53IbOlwUpwU2vJFUV1P8OuNWsgJvT9KQc7oafprV
         9oQw==
X-Forwarded-Encrypted: i=1; AL+hErHS4lKC7YRR7JjHiseAVUlbTmAHSdRvGAy2EeVwYEfLE4pRxjlyWNyLP266c3jJkl1PBS8JFEnpJdTrMiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LxchUmF9EkBCn0S3tbTOK9yySMox/97evZVBRUoh+Azt/xIPe
	AeVAMDFFR2CEenakyOoCK01JGvLduZJ4DHVvLyA+SSDFHJHsRbAkSr4q
X-Gm-Gg: AZFdTZdoun+S8cZq5aZeDf4673RPLIBA/WvArq3liMObQ9HBD0123oPLXdbqA/t3KO5
	LwgfcSM6KiOXbDe5V3CZ4zbk7mURUFsxbR+IcOEZ6ubCGV7ZavizpwO10TjbQ6CVgIa/v1KR5c1
	LJZ4iWhXN+75Q58lzJ+CVSiTLhG3bMHAvpmLpfBlUxoc4nRDbCKZnNT8t70CISpMhBxD65uUEzb
	ym+miT1++XqjwZJER3f5qVZTnaXbmL4ucyhRGF4v3gTGmofCrIf1K/Msf+7IOpNJm2tY4H+VCxa
	vh7OyhN0KmJGYTTisJIiB2dDbmZ0DiXGEOv+hpRQCoipYadqzwRcMeqp+SgY6wPX8SlirJX0GWx
	CmlAeKKNKV6IJAfbes0i+uNygBf5o1jhUPITjVHCqvdeHsKYxt+fCgHFSrBx+ziNjUDAzwRfcN5
	mFxmHjttix7vyO2WZztF7v1G6iew0GbKG1UIkKu9Cn8GYwRxhKkXoazDe3463ghJapigWIy++yy
	QYOmShV3NBZGwJcVr13DAPW5JS27N8QRhzMggJp26+Ygol8+JBixEz3RAo2KBdCWWpgaAVBMnUO
	jWpTtOpaFNEMzp6Si6zy3rj3yHEB1dkzZT/OAXQrV18W75RrDnU018FjvhCYwYIqiPUaF5qHgJ/
	5Dic0IDEY0vbVBmjc72RoZQk=
X-Received: by 2002:a05:701a:cc91:20b0:1b5:c931:c2e with SMTP id a92af1059eb24-1b614ec2d06mr2312339c88.17.1796998952214;
        Fri, 11 Dec 2026 06:22:32 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm7324374c88.13.2026.12.11.06.22.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:31 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] fs/ntfs3: reject restart table offsets inside the table header
Date: Fri, 11 Dec 2026 11:22:26 -0300
Message-Id: <20261211142226.51573-2-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211142226.51573-1-joasantonio108@gmail.com>
References: <20261211142226.51573-1-joasantonio108@gmail.com>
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

check_log_rec() validates transact_id and target_attr, which are byte
offsets of entries in the transaction and open attribute tables, with

	(off - sizeof(struct RESTART_TABLE)) % entry_size

The subtraction is done in size_t, so for an offset below the 24 byte
table header it wraps around. For 8, 2^64 - 16 is a multiple of 40, so
transact_id = 8 (and target_attr = 8 with 40 byte attribute entries) is
accepted. The offset then points into the RESTART_TABLE header itself:
with an on-disk table that header is treated as an allocated entry and
overwritten through tr, and with the default table
alloc_rsttbl_from_idx() walks the free list starting from a header word.

transact_id = 0 was already rejected; reject every offset below the
header.

Found by code review; build-tested only.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs3/fslog.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index 68a43c389ed9b..0a9a3357af4b1 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -699,10 +699,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 
 	if (bytes < sizeof(struct LOG_REC_HDR))
 		return false;
-	if (!tr)
-		return false;
-
-	if ((tr - sizeof(struct RESTART_TABLE)) %
+	if (tr < sizeof(struct RESTART_TABLE) ||
+	    (tr - sizeof(struct RESTART_TABLE)) %
 	    sizeof(struct TRANSACTION_ENTRY))
 		return false;
 
@@ -726,7 +724,8 @@ static bool check_log_rec(const struct LOG_REC_HDR *lr, u32 bytes, u32 tr,
 		goto check_length;
 
 	t16 = le16_to_cpu(lr->target_attr);
-	if ((t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
+	if (t16 < sizeof(struct RESTART_TABLE) ||
+	    (t16 - sizeof(struct RESTART_TABLE)) % bytes_per_attr_entry)
 		return false;
 
 check_length:
-- 
2.39.5 (Apple Git-154)

