Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787086;
	b=IdTqxXzZqzeLiAIqv3S+4DYOvR2yKlz+kK5BXbUqTwnNuJ3YB5Qs/JwDYV3Fh/4MEZwc
	 aoyvkXIvwnuL+DQvtOikcrLf24KsOyb/t0Rng+FHGCQc+aC2hqRSfN81tnCzs2sE7Y5VD
	 hvVYmTF7b9szRZplnM1DE+wxuCQayrCTD1caPbMC4EnasE+FGnIjw06Ia/3SNE2PpBiju
	 ot2pbzimBkvXAHP6Zjdcu8ft45E1GDAihIdiRePWr303nzVI0X97lh/03vvGPrClbTb2u
	 /xQcyx85ANfQCzFTcQyQgwIFy4dDIh33h1zI0EK0A2yFV6D874z/jZQorBIBbKNs8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
	b=0mDo0XgRJFCCkJwMvl+ME7+/+7WV4a0hACu52TAstkQ8btNk8yDrf9SOpEzVP+/X3zdz
	 Pt/vk63li4YFuZGjWwuJnTX/azlaK+FQFqjEfJ2Pl/CGpxAIlDV3lHZLoKfzf6jMMDeer
	 Xt+7ROkEcojeI30sjDh1HIg2p3NQt99L6yRxa+zMoN5OTB6YgSrtG4z8Z4GZ1zc5pK5s6
	 H9uEPjdeUoxDM8DcOsnX8AhtNCu8q3KoWndeDONE02YVz0iZ+YocjERaDbBfBsLQMYuin
	 627mzdiMXGHzKXMiOGvJ9o1qJs16oIT0JYuQx047dHtf0yDMsrRz1OMpYgUS806bjXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGHIYD4K;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE312606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE312606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGHIYD4K
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso857502eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787085; x=1797391885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=TGHIYD4KWIKgqwNKasymYCGT14AbnRIoO1A5wvffaRcN/4LEzDO4QmHUVJFYZuXFvx
         TtdjHiwoWjQFo7hqLM5aPIgrIJ5D4L/Jnj8UmO4hnzz1j2W6ueOJ4PfEeFT5A6BX4fwv
         Nf8t16Bvujmu/gEM+NKq4pVRcixuE6kUuyoPZujf2RczJKBoQd77nhpJQrUyt3EjR1Zp
         WxhO1oS6BL9XsPu56j10+wlsgSV+VJelpBzdTHbP99iD/TCeLl9X+zAZ8QyHjrStsds9
         oZlS6rS/1mfifsFioYQuhE49zrAi00bwxOlAMeqetdYh3X40LGi0jSq0Oyx7fjKvEyVL
         xSpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787085; x=1797391885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQHB9u05vaHleQnnY5YKdom2qyRILB9DiF82y8VyVWs=;
        b=yyqLZq4zd8ZD34Zfu3dw3rl+3XF8C33PPQdZSYgHQAuC8/4cLfqC/HIqpiZz80k2XO
         Qmbs7nEXpIeBGGXZovsMmQaWFgy8uowSSUY9JoUGk0TNK9Qs9n9dJ11HPpOC+eduXOFX
         Pi2tV+PcI8fvt/kBsQb+WcHZIRQ8ZUZKGhKjNqOfLv1uxDX7tYBp6p8vtJYtTmYyncnZ
         jRcdsRxF/TAcegZUeoZ/9kxYJ3LnDZ9SxbHXkAKtZYJlxhoDexmz3E20iWFz+plrK2Es
         i6gQEDAB1ldtwwXulqpEyP3hAk33FNbAr6mq0KhabIrYbnVkq+PaXuRyahFEmfKhvEUT
         +xyA==
X-Forwarded-Encrypted: i=1; AL+hErGapwY1a2sbKKm/FGbShhRq+T9vlnJ3PwkFWVOMXBaz3puyviF0+/osaNzeYK7QY5OEQLfCVH8J7XEcnN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIePP0rcvAjD2fi+6T5saSx1SWNTh+J62XcPmZZL33XmTBbw1O
	izvUkI7QxGGW5u21vHZTj0igFaEVzwJFkBAaXzRnUviL9dPBGNKkQvDkRstGcKKTxB8=
X-Gm-Gg: AZFdTZcwkjVwpLE5Sp/D9dS7XoG20xaPNjCMfr2LWCUgR5cckgYkB3p/EuEopv/uyNU
	+6yIlvZWxFQ3CJZejFEd7O1gsHvhXy556Iwlp2+eEBouYyR5wG3rkG853VZFvS40+wHreffbQVz
	P8yUT86DQ4Ide1I4aFpqgE1tk1gCDqlqZFisW7SNGTrZY5W8maV23iD2FHVblp6inucYSlCJ9cy
	9CiNG7JQoRseaI5g82OLmM2htJJPhlA2dsBk+EgeZW46leUaMX+2rmOh5nae9Qx7wm9IcO6RMY5
	OpW/gexhHKwTuhm5DDHC6s0E5WoS4u2biEI7R4EgZYNFfCjnT2ScuWZKr/1ZkiARWcEljgJknDQ
	7QTNPEDFJQNsPDx686yfz1yy1WTkMcTHCDAIGAsj2Qg3h2jLM2XjutKIwgJHwFkWgSL4MwmQz/N
	nTJO0g0qnd1HHmdc3QMmChC0MleVQIRr6HcBVCwFmAArHBy0QKfqYvnkzsnbQjdib3QiuQB5TJ0
	F5FyRAhX4gJHNe0BqfvxreU2TnTxzXYE7ozDeKVeDzuWEI/cqVnbeRDoId43YBbnGPO5A7+Tnlv
	0CqDJyac4LfCG9/fk2rkXAO9tNUOEA==
X-Received: by 2002:a05:693c:310a:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389bc59b3ddmr2185178eec.27.1796787084751;
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2636989eec.19.2026.12.08.19.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:31:24 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Tom Lendacky <thomas.lendacky@amd.com>,
	Dan Williams <djbw@kernel.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] configfs-tsm: Return zero for absent report blobs
Date: Tue,  8 Dec 2026 22:31:20 -0500
Message-ID: <20261209033120.45420-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A regenerated report can omit a previously populated optional blob,
leaving a NULL pointer with a stale nonzero length. Reading the blob
then passes a NULL source to memory_read_from_buffer().

Return zero for a NULL blob before answering the configfs size query.

Fixes: 70e6f7e2b985 ("configfs-tsm: Introduce a shared ABI for attestation reports")
Suggested-by: Tom Lendacky <thomas.lendacky@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v3:
- Check for a NULL blob before the size query and drop the length resets.

 drivers/virt/coco/guest/report.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/virt/coco/guest/report.c b/drivers/virt/coco/guest/report.c
index ad400fb..83f6532 100644
--- a/drivers/virt/coco/guest/report.c
+++ b/drivers/virt/coco/guest/report.c
@@ -250,6 +250,9 @@ static ssize_t __read_report(struct tsm_report *report, void *buf, size_t count,
 		len = report->auxblob_len;
 	}
 
+	if (!out)
+		return 0;
+
 	/*
 	 * Recall that a NULL @buf is configfs requesting the size of
 	 * the buffer.
-- 
2.56.1

