Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097087;
	b=pv1T3TnFbCo/MTM/+UbIhRj1UE7DRYGhjPdzMg1hMWV2F3zU7HviSWVNx8GB+X7NxdfT
	 vEB3zUPQik/x5Gw+Y4PHBBYCF9FfVgMUjXTOKCBXVFvkO5dkDjCfzwnAtRNSxnOFDAUJp
	 Hh9SiS9rslHgLQOKkx4Jv5hV2IVHe6M0FNoPVUQz6w/yyN4dmT6YV7shMiVGPyqdCwCFM
	 7b6Nh5IDkBkNX9jDWDCjgUw3ImsBcpWpgO1/qhzP+/bQyuYjYbQwZ3s6+urlHyMe6salo
	 Dc1veN3ys6vDDHL1SSPvNfBx7Ikpe7+xrbF+im8S1gULPZtHJschWznKMzUrc3M4xhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
	b=vFvmxgvfAYHoqkyCKe4cR5ZJ6cE2Javz0UEAhqJsCnsGpOJUWuIT0wMILoqJCWX3Ljs3
	 NX2grpo4RJKI8fI7it6pD7Py3vaX+3ZYY94jXClOqw/QZLjEMcs6rryhuq11h4USB/Qij
	 AJmfu1CAQVwAvDrL1d9MSWBpOaOowMkrhVOY3PDqPF9GzTc7nMfixVG59wqmk1HmER2m0
	 BCP0Sq4g/dB7jeKvvxaR4OIYPJussYShFy9tZ/rvGFzy20egcvRQhP6eMkV1iOfQkj4pS
	 ka6Nl/0zcMRbKwsbJD60b7dQ9B6msVNxgmJMKVPNl4flkqOu1fnFT1RT+B54GU8WCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2AbHxa8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB5F606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB5F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2AbHxa8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so19007335e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097086; x=1798701886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
        b=m2AbHxa8SWOkrg7xwCInzTfk1lHnIK68/zp4GnhR0xkodanO0OSyjyBMFGGigCM0cW
         bfOv53oB4G6oj9wif7XuUb7WORDfTvGJrELNe44tKNZvnerCN2pWgAzY+fXh/lY3/Kfj
         Sw7u2JrQ85qlmlvJJV6J5r4gl1J1vau7FU9S/p60kl7S2rClRdxyMekZpwKgcIiPB4Cw
         PfobH8f/tImF/Fu8RhU05RoApd56jTa7TJHz9PpWTYAXDVeQ78wcFQm3Lw/S3i3NdafO
         R8AZmYlr2ehxXcDZOGp7pFgvrnhofnJgv9Zlbe0vtJHzsFMJFeVuP0OLhbZZGfsBdy0o
         7hlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097086; x=1798701886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
        b=bUmp+wIfHxr/Ev6Pzsi+FMue1ZlU7/w5yd1ZcOux8GBdvUntQzZrl0PGcaD6L1yeXo
         2LjXGckh9FS6haSQUiNzqKYk0Zi8pSg6dGyrOJ4XsqwdGWDWAyMITftnUP/ebmPXm24x
         vyZvQaXMv8KtGOwnfPR6eeJmx3w0ZtwSs3NigaG9V6bDCq/DvmCCPf8B+3jO/ksp2s3r
         ANLinOE3rgCpaKpNMQ2vcss7h4l1aU1L9AU3jYuFSU8nAgAO+0t4+ZCDe8o3SFnwvjZ4
         LZx+0roppr4REB0ff5xV07VTM3f7aepUoz9vcnQN+GIdXUanm90kuL2MVt8aZYoal+Hj
         wb1A==
X-Forwarded-Encrypted: i=1; AL+hErH+Pb2plOJIG+3pWgKcRbS0kMo6lDtC3/FpxgtfVFuPKeE4EJsY3DNDEIOzwB40NQyvRBaDhNTV/E0l990=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+L84lm2hK5/WVVE6EPQ/pbqaZbo3ux3qri7ngcMSDZln7WneH
	kql+22UteLnxaU7R4x2ce5QyFtY/xt5v/3Nc6TbV9Deggx2hU/T+KnCrdqwa2JsQ
X-Gm-Gg: AZFdTZd6yjnse7XlZX0oCeG2FpSUQwdvhr2TtWUC/LGg4wV4ExKVpMquRI3tRSFASeX
	3xy3pGZzX5JJnEqRIpoMxu8B/ZsVtCRbutTx3JyJRTRW+qZLF5jXksqCvjpn9pdX7GZooYbVI4F
	/G8ItilHMoM8FHIhQvKwJVX36q+nM162VjZF2+P2qOfXsVGAoaMs3Fx52HW+usprmPCKN+UAO1c
	gTFWaSesrK1X4Jn4oqZ+FHLWgS/71mxHQzpBb8xOLEhBynFLNaixiNDE4xGlkT7mMAsHVN2B8iK
	yZB51WUotclIzKhpzW3Q/iFFbuNuOW3utfvWG/gPh8pueKJrQ7jUOaZ/UXgPgcxXMBSVIdFgTrT
	qmyCdQtYbExCmW0YYeKHzLixqTARm87fif+qswsn+p16eMLu+ddR7XL85AXcVYU1ohKmo5i5RJ9
	tAdNLexb5KdLUmIE+ghMMNEMybU/erYbZrS8QhQh7476chpwVNOr1soQj6QpN3hBULsJMJobdq1
	J66NiCKJbUqamhZTBFh0iKQoTRRN3fi4KWNjbKxHYZ/omyfvFrObTZyt6EfpNHrR3fiLWffjx63
	aRHtNzZPUUduVdo1wsbkXmsnhPTep/bowEB62PJZzEbu+ZP6n0/LI6Ud
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id 5b1f17b1804b1-4bdd38b448cmr132874535e9.30.1798097085626;
        Wed, 23 Dec 2026 23:24:45 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:44 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 3/3] fs/nls: make the get_utf16() types mirror put_utf16()
Date: Thu, 24 Dec 2026 08:24:35 +0100
Message-Id: <20261224072435.2834522-4-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224072435.2834522-1-moharaka@gmail.com>
References: <20261224072435.2834522-1-moharaka@gmail.com>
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

put_utf16() takes a CPU-endian unsigned value and stores the
converted result through a wchar_t pointer. get_utf16() is its
counterpart, but takes an unsigned value and returns unsigned long,
although its input is always a wchar_t element and the result is a
single UTF-16 code unit.

Make get_utf16() take a wchar_t. For now, keep the unsigned long to
avoid being intrusive to the calling function, which uses an unsigned
long. A proper fix would be to make the underlying function use a uint32_t.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index e1b013df6ab6..3fc40ad0ded4 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -174,7 +174,7 @@ int utf8s_to_utf16s(const u8 *s, int inlen, enum utf16_endian endian,
 }
 EXPORT_SYMBOL(utf8s_to_utf16s);
 
-static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
+static inline unsigned long get_utf16(wchar_t c, enum utf16_endian endian)
 {
 	switch (endian) {
 	default:
-- 
2.34.1

