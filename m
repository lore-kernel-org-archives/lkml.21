Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862558;
	b=qmIIe8cbvkl1kxeJvUb5CLNwuMPMNqnI7JCI4UvJs0aj9SfrzNt4q22X3uihtP2gn7uE
	 JTuhPDFTJXgjLIAo+pOZ1RkZq0AeN9PsV+MYc/WDauzd1nPJZUwEiRGB5PbRUCmL1HME+
	 EDobcEea31FWUX6q/3GyupPs89fCmrW65SOIP12QE7pY1UlckiAUVQvuwrx6Z5qwUlM2T
	 oZStYd9OUJ5teM7yvbxOafBs/42WpAFEVQtb9pW89TPzL8YJvpi+XOeCW7EF/8XSswHLU
	 Fh6CkIVFXaeaGZQmQAcTbWXVQkIliEAMm/S2GkeFrqkapkyJO0L++6iwUGwPcg5KJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
	b=YlUHtJF7cUOJnN1BapyfJgvfyGkFW/5inzEDe7FAeHi1YzvbbGULnt8a3zbHpywu70Z2
	 XTiXYqy2t+Xqvq2kB6GMhHkmhVPnJQazatetdkMlbL6NaR22PPrYY3u3t20+TfV8AVzjQ
	 10DrV2Fz5h4ccyoyIxzI6Wa5RV/DHvaeW+cHBHd1hTQAOB8v17Zso850kg0MJd/scAyVt
	 UpIBuEwbuSoDWHGud2VFLIVl+vAtZvRQobNatJi/phL/jiXamIDHhpq/g7P3X57SI3Q/v
	 m6w8evweuREaERsDnMdg0HZlLXlKEoguzwZA6XCkjpR0Gpi3mVBK67x100j0IHBgObQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq+RkmQR;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC68606A6A9
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC68606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq+RkmQR
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-702fd86d674so166460eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862557; x=1797467357; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=eq+RkmQRYu9vMiKptcezKEH9i7knZN+xGZn7/bD8fMfTCDTWRKbPQFk+eme7sZ3YsK
         aM4Zg2ciGMj1YHKmod0GC59J7vSZseem8MxLzQeMIZJ5z6W34jokDPalreuN9vD4nyj/
         S8gPhdns9CXeLbWM8RFjYDIi0aemLSnFw468T5l1wij9UZ8FtPIe3Iul2UJTxuCC73R1
         gp8oCiwQPG+0FjEYIokeA51BAC6Fh17jPncWRuIiINspQNU1AT1riH7p2H1echy+izaq
         +OAnEELJhd+9w3iCFDGkMXFkoCg4LuGLu7pbMUY7W88NDI/i0zlIIX8q1rFt9gEC4oQx
         QuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862557; x=1797467357;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4rFJhjIdw2ujg5PiTyMbAJvxBH9NmMVihh1qrKyEhw=;
        b=Yko40ApoMM5juRSGIR+DFhcWMScNpSB6Hfd5Yss165Fv6ppC5F3qZ+TvwykAZgrkTp
         cZeNRRxuFp4piDST1zdkL2lQ3/X5ohwyPT0TObPWAE7jKKsVWFyHog1o0IfbxtKt6bso
         huswdU/k9Jwhwl/rywRJisCawYyfhwIG4Glbq4UnkoULaTpVyjciHLA7te0RdnmV6jcj
         HaMj0fa2vNUh/b3+mMNWRADerd3yscV4NGbZT/n2PViH8Gg832lfzoYB1QFSRz0GUHJW
         EewPmL4eUF8NRKki9r/Rksts2TeAIPccky76dz3pXw6JDISNqH7BkCl8N2jLXTXRfwsg
         eJlQ==
X-Forwarded-Encrypted: i=1; AL+hErHMN6VfG2i6gPyUHzSQAbev3fB/MqtLGxqZsGCU3Tj1dOiJN1kyn82NXJqEEhDIZhQHQcvim+qsMZ4u10I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vwwVmVB1xyThnamRO+s37Rvl22xzBkwmcQw8CElWZvqb/2ujH
	smEZuym6I1F3ABN9faDBGXALPCFkJU6AZWZqokiIwcfmLVer9X2IntDy
X-Gm-Gg: AZFdTZeW1DGf+lP80LjCU1zp9dHswR1+oGJjXkXUFP6hFK3aanUdVYcyFRufSph7+0r
	y/zyoPOLifTy6VG6JYejranAxdVsjG6sC9YwtE8kBpAi665l2vz9T3bjYAcu6g0CAyBAA4sLgYf
	1ylYs7oZ6diuJAGwjfgY8NY0UANXVd+dqcrVlapp7GpowpXaeafO6WBwWpzRupTd1jbBGLv7vLV
	wP4AhI3rQeRAzUleDgTXATRrrP78DfmSMiGeIFV/yOCNbdqjH7jY/dn9AF3IaLxFPE+DVSQ4PuT
	PhsDrCnY2Z8X3haxCKufIdsVm9NFo2f33z/Pnuf+1erEGFxZJrny/K5LsgOOfWEK6p3pBh1IDNx
	nVuQ0v3ujaPlRaPcKxyJpzwbMCHUhC6Z/LT0rSFvflgvThe/UhUXyqhbjZCgocRBsem+hXnuGNo
	giDvV9UIUWRX2ZF5gGd1E5octJ0kRz8/JTGfhs29ypeYj8qhdq9vNCLGpQkJBQKwhTtug22D6CN
	amEkVKlnOluXkoPW4UYQpaKVjAnoAXfb2LLg7SxAFqKch4zi84xh/uqiGaQZKGu5dWipr0JG5Y+
	ocntTmWvBzJ+d3aJ7kNSUsy5yMvlKxKpdaX6R3siqaZIr5wAWxdt/b7dBpgQjKpU7qcaRUSR2J0
	0z8OzENiUTyPYOjb4S5bUmf6aRmPhM96v53+hm+/BoeoajJ+IbflbSIRWZoRhSsjXruU6KtokTt
	/Df6o87HuXi/p70NqyDWLCqqdmxcaRs40KIen4WK9nCcYbRpfUPrk4JS0=
X-Received: by 2002:a05:6820:8599:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71c29bcff88mr2707486eaf.48.1796862556698;
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:08 -0700
Subject: [PATCH v7 5/5] mtdchar: advance OOB-only requests past the pages
 they transfer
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-5-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

An OOB-only MEMREAD of more than erasesize bytes returns the spare areas
of its first pages again in place of later ones. Where OOB-only writes
can span pages, as on SPI-NAND, an OOB-only MEMWRITE of that size
programs its first pages again and never writes the spare areas of
later pages. Both ioctls report success.

The ioctls split a request into chunks of at most erasesize bytes per
buffer and advance the flash offset by the data bytes each chunk
transfers. An OOB-only request transfers no data, so every chunk starts
at the same page. With 2048-byte pages and 64 spare bytes, both 128 KiB
chunks of a 256 KiB MTD_OPS_RAW request at offset 0 cover pages 0-2047,
and pages 2048-4095 are never accessed.

Advance OOB-only requests by the pages whose spare areas each chunk
transferred, and end every chunk except the last on a page boundary, so
that the next chunk starts at the following page. MEMREAD advances a
private offset, so the start it returns to userspace still counts only
the data bytes. The check before the loop rejects spare bytes in a mode
that has none, so every OOB-only chunk covers at least one spare area.

Fixes: 6420ac0af95d ("mtdchar: prevent unbounded allocation in MEMWRITE ioctl")
Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index c4d4d19adaac..35fff3aa5f84 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -665,6 +665,7 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 			.datbuf = datbuf,
 			.oobbuf = oobbuf,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized writes so that
@@ -684,6 +685,14 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		 */
 		adjust_oob_length(mtd, req.start, &ops);
 
+		/*
+		 * An OOB-only write advances by the pages whose OOB it wrote,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
+
 		if (copy_from_user(datbuf, usr_data, ops.len) ||
 		    copy_from_user(oobbuf, usr_oob, ops.ooblen)) {
 			ret = -EFAULT;
@@ -694,7 +703,10 @@ mtdchar_write_ioctl(struct mtd_info *mtd, struct mtd_write_req __user *argp)
 		if (ret)
 			break;
 
-		req.start += ops.retlen;
+		if (usr_data)
+			req.start += ops.retlen;
+		else
+			req.start += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;
 
@@ -718,7 +730,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 	size_t datbuf_len, oobbuf_len;
 	size_t orig_len, orig_ooblen;
 	int ret = 0;
-	u64 end;
+	u64 end, from;
 
 	if (copy_from_user(&req, argp, sizeof(req)))
 		return -EFAULT;
@@ -769,6 +781,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		}
 	}
 
+	from = req.start;
 	while (req.len > 0 || (!usr_data && req.ooblen > 0)) {
 		struct mtd_req_stats stats = {};
 		struct mtd_oob_ops ops = {
@@ -779,6 +792,7 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			.oobbuf = oobbuf,
 			.stats = &stats,
 		};
+		u32 oob_per_page = mtd_oobavail(mtd, &ops);
 
 		/*
 		 * Shorten non-page-aligned, eraseblock-sized reads so that the
@@ -788,12 +802,20 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		 * multiple mtd_read_oob() calls to be completed.
 		 */
 		if (ops.len == mtd->erasesize)
-			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
+			ops.len -= mtd_mod_by_ws(from + ops.len, mtd);
 
 		if (ops.len < req.len)
-			adjust_oob_length(mtd, req.start, &ops);
+			adjust_oob_length(mtd, from, &ops);
+
+		/*
+		 * An OOB-only read advances by the pages whose OOB it read,
+		 * so end one that does not complete the request on a page
+		 * boundary.
+		 */
+		if (!usr_data && ops.ooblen < req.ooblen)
+			ops.ooblen = rounddown(ops.ooblen, oob_per_page);
 
-		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
+		ret = mtd_read_oob(mtd, (loff_t)from, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=
 			stats.uncorrectable_errors;
@@ -810,6 +832,11 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 			break;
 		}
 
+		if (usr_data)
+			from += ops.retlen;
+		else
+			from += (u64)(ops.oobretlen / oob_per_page) * mtd->writesize;
+
 		req.start += ops.retlen;
 		req.len -= ops.retlen;
 		usr_data += ops.retlen;

-- 
2.53.0

