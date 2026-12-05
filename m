Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449781;
	b=nYx8SQmF0hWo1LOxWJn/5vmfKhcsDswvJViuWmxuz1s1lm1zITREkH0C7Awgy2r94GVM
	 tx8GXe1KZPe2ekA+pCkYLSaAoVpicbTk/LtJK+1/nvCPqpoD2p/uNDy4HN1xq2DKV35NR
	 BtYfzJAkKQuSJQHduZD+/3HFqOg0LLTpL8LVOewQVxaQSFYfse+EWUCqhrh8bQt4buqTI
	 0oIMd94EuHq+9rxFovqutFikchejIVvdqdKjlOVLAY6PXAHvSFAK/BXPFZKhZtGJcHo1A
	 cDvqMPuJYhRjNlCB1phMefNTpnHMjquWkR/mfa+FtpzvpJVnEKMGBfXVdXCecawyrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
	b=n3GBexWJ6wzMmSQtMZMNN52bq35w7m0Ue93X+WlI+d5P6mi8Ie6K1JtpQlzgpDhxhU8v
	 FfJbkhiclf5P2MI8f18Rb9jIh1mquXuJi4MRa4PhNk14/L7xLDXvwdnPpZdR3JJ0v6IvU
	 fMhTthnFoulUgkFdqezwCRThKRXMHxw6LwiU34purUzwtQ4MsOZGOJvokyVObxTvwI7BW
	 9A3V4Z78B0QRXzLw42LTwhYGmCsoiwzbi97+rQAroqr0BSXQQuP4BLH1SKx7rsDb7QVML
	 sp1XlHNZFCW06mYoKfZ6QrhSczNl+SRLkK3UJhg3WiL6Prwy43mlqTAZqhZyztdLY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CB6sKChz;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B20606A684
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B20606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CB6sKChz
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843cf077f10so2490921a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 21:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449780; x=1797054580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=CB6sKChzMeBKCF5PoOpSLwYm+DscfhQPVqezIttgE0oeHbk1HF4XAlwsb5eWS6R096
         HXu2NrINWmcMFQYDiBRvDRzunk54OmydiBCMrpoIyzlUUQu5DmyCehkmpRkZ9/vWLwQT
         Gg1W6+R8sfszaoaW1mk3dwcrgraqJ4ddl5VNwy2XIlqTLmVz+zUxGNhyN4btuJGN5No8
         svnTlIPAABLVqbk3IJSzbIK5KNMkPQI88nmJ3s2aXUaRSl43jSgRRjgYzJMdCYZn1Jda
         ZyhwqCSfypv51zXRuxhRChU2snfpx2Kddr9MQjQznkHhdmWfQ1WmRa/yr6w4AOAXcARv
         XyXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449780; x=1797054580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=NG+BVmK38IEH9W3cOEB6U+IElhObktHcDDPEJZOTFj1NgWWWTHy16H76T9s0DdcSxs
         iO/MM7H0f4JY1klGWASeNdmVL43dnpS8ZWjx/jQ/eQ1n0v+9Yrn+Rz6cGggSS8/OeG4J
         i+fLM4oiqVVi8eBu226M+xV3NcOnqCBqCTFevpRmmVQXCIlg8Er1i5bn21aIC+1kQbd5
         4ST9Xh7G81ZXNbrqWNTwXR+JN0dD8nAvZbCuZAEnkFd4BywIrGCwK0MJ0EM/kXNKK11W
         otkBQFKP0rdZE9nDatnLUhM8+5c7akheTvaT3VE/mGj6xd884kXO5uze8lI55B3VAGEp
         I9CQ==
X-Forwarded-Encrypted: i=1; AL+hErHYo3XEbFjZqSSxfX5YNEPUOcNYEBoMM9AAgYKprvuj2XssbKuKzwqb95+z6JbtirzsQ+fJcgwWhS/wavY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fdaRyxqCZ1F/TobunmiBLvSFVpp6koti18Mrp+PmsWbsO0Nue
	s9a0QAcR6oFJPvkCnAEG9b6v4XhvgjZkGfpYXd039HQ3sdcXQ24a0ZSg
X-Gm-Gg: AZFdTZd3CfHQdW+Xfu9p9SxRiKGpE9TQL9SLjk5cOsQEZ5ppOaVaCrFChRX+PxfGTLQ
	VMc52l141bcPCVBaZexKdT7xKXAnCM8N4f7O8pt4+ZkK+2Bkewzap+P8SMcmfbj6s6aPfVxQFYZ
	hZF1ecNKKW5MHqQOSPfEgYSjxmWyyJQF0Kxes7R2E6O48BXbTk8Zx9ACvfVZy1bicgfM+cFBDgs
	wipOIIHBWQPha6XWKrutFAhWqEOCPsF8FC5Ovg5NONsqgG2xob7yc75rh4lfNOW3vO1q8eESki2
	WnfCQUB8n32N6snn3U5Z63LSGsQngx2+BI4f9+3Faz3S8N/r49UsTJGmCoMUNSBygOz+SZj61aU
	PZaSssaaSaIT0GYVmPCK3+xcAjnF0QVgXlj5oCwhBnqvQhCPGixLqmcbq186/58sm4EyixRAtQr
	QQXRb8jGulUxVqI6HsRTwcFeAEkNyHvBS/kdFq4qXEJEMPEGoOZsd6hu0MZi+T6ukSlsC/545ZS
	QybZKB8CARg0uMrcclEEJVBlzCSWHIcqSDpvquadGMTJ2dgiVAZMK+dZQvEHD1WtAtfjJoI2pwc
	N89+2swMttaMQLBbFLSprmM5FUSRZAvl+V0GvY8UyOeiezX2rvpNOME76MppyCHzPE0kbxDZpbv
	qAPGoRB0hnwCJo4Bl7kOAkKa6aQQMEG7QIOJUqJX3a6JWmCevJ79Kv2bbNnJLkxdKDBzO+hDCz0
	kzC+JgzJ0AJbFkbChROkVeJi7Plk9sNG0XZ8QHJKUx+mYQ9/TztvsrgJs=
X-Received: by 2002:a05:6830:2e11:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863f8a1762cmr5401128a34.31.1796449780559;
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:31 -0700
Subject: [PATCH 5/5] mtd: docg3: report the maximum bitflip count across
 read pages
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-5-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A clean last page can hide earlier bitflips in a multi-page read.
doc_read_oob() tracks the maximum number of bitflips in any page, but
sets its return value to zero each time it starts checking another page.
An MTD caller can therefore miss the indication that the read crossed
the device's bitflip threshold.

Return the maximum after the last successful page. Also record it in
the request statistics so a later failing page does not erase it.

Fixes: edbc4540e02c ("mtd: driver _read() returns max_bitflips; mtd_read() returns -EUCLEAN")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index c00693aba84a..051c6f56d59a 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -861,13 +861,13 @@ static bool doc_oob_mode_valid(unsigned int mode)
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
- * @from: the offset from first block and first page, in bytes, aligned on page
- *        size
+ * @from: byte offset in the device
  * @ops: the mtd oob structure
  *
  * Reads flash memory OOB area of pages.
  *
- * Returns 0 if read successful, of -EIO, -EINVAL if an error occurred
+ * Return: The maximum number of bitflips in any page read, or a negative
+ * error code.
  */
 static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			struct mtd_oob_ops *ops)
@@ -960,7 +960,6 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			if (ret > 0) {
 				mtd->ecc_stats.corrected += ret;
 				max_bitflips = max(max_bitflips, ret);
-				ret = max_bitflips;
 			}
 		}
 
@@ -989,6 +988,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
+	if (ret >= 0)
+		ret = max_bitflips;
 
 out:
 	if (ops->stats) {
@@ -996,6 +997,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			mtd->ecc_stats.failed - old_stats.failed;
 		ops->stats->corrected_bitflips +=
 			mtd->ecc_stats.corrected - old_stats.corrected;
+		ops->stats->max_bitflips = max_bitflips;
 	}
 	mutex_unlock(&docg3->cascade->lock);
 	return ret;

-- 
2.53.0

