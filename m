Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900785;
	b=D7QB6wYpLDoPocxowU9Tdd3eSdSlLdUVb/7HCMq/A5VK2Si1B02cwO24pspowd1lOcVl
	 Vwi3X0UdC6t/ZBMf6i4LeAkN0lTHMAHDIiAWspAKlKyMrHQHECWC7Jb+qKqshdZzibN/n
	 YtEjve6Z8uFn+VnUHMco17DRUlvLMayQjNRg4hebzG1zhPGn7nDsD/HXlI/YF22EZsP/X
	 3sr6T6/utl6joYh7WDR+uCcADPzX1Erq6H5ieNr9vQum4GkZqYNO5p15BufXP4hMbFWl3
	 5FYWLb9BEtVueaBV9A6JPddW7TXt0LLEOHiS2N0mDBEnLcIesOifbkNSUJ8dvxii74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kFMW9rnIQJk+daCTDT51Kkl3BETxczuBbrcnQEYu5Gk=;
	b=wDaOopPASP2YhNUcCi5mOl5BoaqIhRth2OxYRL0rydirssR69ck2J6+Niyl5zx4Tr0oq
	 jl0WumUmu1oyooC9OptcBQV4Tnjcq9nqrS+2v85m1w6s2YlRRuhVYR+zXCUrYjnhNj+o8
	 bsmBOSHNbENKLkDHl/Lnql88DRGnIydO2H9zq54TaLehB0GbfOvWOEaq/teB+0+Hv1XDb
	 6go+836FYQa718sXHF/pETpodFBG44y7IaTbAevC1NhYtkKojyaS+lGm1TBBhO2f8Q0AW
	 YV1GnZ6R5B087objCg3jchklY7OPWSNO+jTiFu+O4FCXJ1tZCrc8RJJdyDDQp8hXAbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVD+mwER;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0F8606A68D
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0F8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVD+mwER
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-55650fe1f0dso5129297b6e.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 13:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795900784; x=1796505584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFMW9rnIQJk+daCTDT51Kkl3BETxczuBbrcnQEYu5Gk=;
        b=KVD+mwERjU58MwX3AdmRBJwB1vjDoP3jW5DfPfNsjgtl6ezhwLdyYZ+d/hjPLFq5aC
         smx2eucON93M+3POhrOUqZ9E9uicYT/rKeVIapU3y2jUK8kO686YcBOCEi31UkDVlfvo
         8Ny+INUL9QhZcfUsmHOgvJf/PUJ94AbIO0LZ64uu9epfHTX12ufTiQzy3Rjtvd9yVuog
         YRxAo1RwkquIHMPgEDufAdnrBPnuWtjUiIyHds89ss+mFdV/3B2Y7RG2i3X19zYkAw38
         +vaQ81gM8pTMKm4OPDL+rrxBnCfrCARHp+g1DFqZsURl5gkFfICfu9wRK8sFnRK+Hbhh
         j+2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900784; x=1796505584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFMW9rnIQJk+daCTDT51Kkl3BETxczuBbrcnQEYu5Gk=;
        b=o7w+/8yYDKN8tJvHB/g+u8Q87avnEuc9BxmmRhKsy1UhCYZM/Sf6IUOGC8y7Le3dgE
         NlU3Jjvm1mdwKoCQ2GtyyiGkjXERcOWDtLPXoopDdvXQ8sPzNj/k2WgwQ+sqJcdGW2Au
         r5EY05wa/5cutR2Q0piCYJcLQP6vICnXerLOsj73fAAgF4kA7nuq6k0pp2F7D6VvBpig
         xvBGm5kOPjev9km5hWZjWvtbEqDZ8eXP6cEFgddMXCxibLqLGxbBpaQGERdOI6bOk8Av
         cL0lO+7VMdx8tQgbY3s0MJgAgogFgypcc1VnLSqxtCa0C8OL0+MFj22y+aHu0JV8aXiO
         gIsg==
X-Forwarded-Encrypted: i=1; AL+hErHX5GZlRFBbRjF/cFjvmmNVCxJcdU3/7/nnGv2ZPKwwzyOBYI3zBbQ92Ip84xRefzR4Q3j7Z9kjBKJP/Qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d1aSrX1EwQPqCfHAKlBv/+d2riJ76knNScboh0Hvek/k06ptB
	VdTA6QBCMTelYVdlJ1KwkEy7C4xypEEe+cVmuLAJrJMr1JhNkzfRnD9B
X-Gm-Gg: AZFdTZerU4rhAkpoK6WxNhr2XrTEoTHENEnCb0dvnhqWzMxRC08mCxyfmOHAIU0X9a7
	32HzkJraWwVaYmrE6rhQCMmb8v48dt0BtNAXPBh7hcLvlP29WExEOafzgbecj/WeWUuuhkkhhp7
	gZiAy5CDQRSRu3tC4onSmfTJtA9d6N7b3IPO4/MmoI1JMIIGolrpdd3htsAwCJFHXgGS1mhvot/
	WEYkfUXHrx8jxuwfMQRHbWhlctOk87ukfUSXgkNUm4xrgB+HhtkmfbZ4phgcRkpIVg54+Xvo53F
	oEP4/nuFOMdloGugZ94gvRQ0xsZ0n6qRvUGnZN7KcQccGsLVPQnurPu4GDOvWPa1aCo0jCT3HtL
	ZfLZyiEp6bXk6xm7/BoaQ8yNRzcVH8jCTsoJU7woMC1yv3eHPGlp0+EgGjU9IRnh821wVdcyPY3
	pQhok6MLdHh8W9x2dDA+yeSEOyuwydEi9R7tXX2mw2jHB5gR4DVsBWcqKaMVQfzgUvg91l7rgix
	hF52dtG5uPRhc8sg2QR4pjteK5wmKk5KIswcnbMgMAPvuBEnrolBYUs+Y29om91raEe1of+0f35
	aM0xMYr1ugBcXfa4exm4yzipYM/IQ1PsoobLgQ4drRccTmKlfBP+lNYcuh9IzofbyrsWiLQtjrN
	Hqv/XpSV0QqRlcIG/pALyXRSEFSHr+xtrbkqC/YBWQ23CVVk=
X-Received: by 2002:a05:6808:f13:b0:4e9:df3c:c45c with SMTP id 5614622812f47-57a09c0f808mr27516273b6e.19.1795900784017;
        Sat, 28 Nov 2026 13:19:44 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485a164sm20219780b6e.10.2026.11.28.13.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:19:43 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: Chanho Min <chanho.min@lge.com>,
	Phillip Lougher <phillip@squashfs.org.uk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Wesley Atwell <atwellwea@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] squashfs: free full-cache folio array on read error
Date: Sat, 28 Nov 2026 14:19:24 -0700
Message-ID: <kernel-c7e112cb88bbba76-v1.atwellwea@gmail.com>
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

With CONFIG_SQUASHFS_COMP_CACHE_FULL enabled, SquashFS allocates a
temporary array of folio pointers before reading a compressed block.
If the block read fails, squashfs_bio_read_cached() returns without
freeing that array. It remains allocated after the reader exits and the
filesystem is unmounted.

In an unmodified QEMU guest on the target mainline base, GNU tar made
one archive pass over a valid SquashFS image with 2,048 distinct files.
When the backing device returned EIO, tar reported all 2,048 file-read
errors and exited with status 2, but the kernel retained 4,096 temporary
arrays, occupying 2 MiB of slab objects after unmount. A healthy tar
control archived all files. This is a failed backup on a supported but
opt-in cache configuration under a complete backing-device read failure.

Free the array before returning the I/O error. The normal caching path
and errno are unchanged. With the fix, the same failed tar scan still
reported EIO, but all 4,096 arrays were freed; the healthy control still
archived every file.

OpenAI Codex identified the missing cleanup, drafted the fix and
changelog, and prepared the QEMU archive tests. With the fix, the
kernel freed all 4,096 tracked arrays during the injected read failure,
and GNU tar still reported EIO. The healthy archive contained all
2,048 files.

Fixes: 2e227ff5e272 ("squashfs: add optional full compressed block caching")
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
 fs/squashfs/block.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/squashfs/block.c b/fs/squashfs/block.c
index 2d5850168026..c1dd08aefbcf 100644
--- a/fs/squashfs/block.c
+++ b/fs/squashfs/block.c
@@ -145,8 +145,12 @@ static int squashfs_bio_read_cached(struct bio *fullbio,
 		bio_put(bio);
 	}
 
-	if (err)
+	if (err) {
+#ifdef CONFIG_SQUASHFS_COMP_CACHE_FULL
+		kfree(cache_folios);
+#endif
 		return err;
+	}
 
 	if (head_to_cache) {
 		int ret = filemap_add_folio(cache_mapping, head_to_cache,

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
