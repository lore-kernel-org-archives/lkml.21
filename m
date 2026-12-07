Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671237;
	b=nWswewpB3IRWmWIsvt4G4pymgYnl8uc3AG7VHrkoTum9OQkCGPkIjrPy8t1TjPtS7FEl
	 LZkJCY1LzmjZ3YDKGDZWVv3XFput3uJbP8Y7bzhURb6lX5XqdCZiKb9hXM87iEG2IaBsD
	 1cnBMChHSB6mkX6axt5d2nYbr8ns3JApuSOw6+ZNO6wBbeWrKvp+zpBSvt21QrX9fAhqQ
	 iCrBg8EmgZbSV7yHric5xu95Id880fDNbvclUHuFDyBLTJY7VSOg/Iv/WsUkS8u9k2UJy
	 0gZPLXxr27xDlarN8NDKMlCly7xmNIUlxMqOUdyf5it9CCDGOQMeeIhZxOMKaT81gpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
	b=29FtrFpFpzpSZgp5h74/iMV8GAGIHNjpWCL+ZGExoRI1Ca3cjTGxklgwXUs7gSY8RO7S
	 fCCJ84CRCRsaPLI9Qo+UIxrd0wx6UQg+kCrPLOWtLIeW5OaJES+6SeNbhZPIKI3rm2uJk
	 cP5WJM0RionHnPQc/z0CVNLJ9Q3CjVbP9rcQ+2c2Yb0G4TXVIUYC2cZTWLZwxUNY++Lk+
	 TXbITc4kppzrLi7o06v9HVV6gKlANTw8VOPn9dJAIPnRCY9FXJnGNJQWR1r1v1/6e/U8d
	 XAkGleHJeyWwOY4NKN1K7+PFlyO+vhEv6xycOFWpLOG3XfHxnBioMBiI9YUPTyIL3qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZs6JMjH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D66E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D66E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZs6JMjH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so1845235e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671235; x=1797276035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=rZs6JMjHzaUhDVf+Hr2VADZCfeb+tObdWG2DRu4fP1oSUkKM9KrVREsv5WdE7P2fTl
         nkvixWxDcbZLTbykawMvzuiYFkfzd6pJOKdcu2KB9mJR0HOGCmED9Q8oOBA042Tb5KXk
         xZUPMy0gH/UCCMhdw+suCOQHQogytnvOJu70XO2DEvFCSXkFxcmdV5EuSXSlx85+ohiP
         KIg1RESS/SUiRfDTeh29lUCxYv1tzfslPlK4LMyR/nCkCfzHLUP3jtINolCFTdVd8jPs
         tKxTleYzj00AQMg7RA8gcEDlqWF2cxDJd2bUM6pSz+VelLQf4yDXDstvZIpcF5AC+FZw
         +ibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671235; x=1797276035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7E4UUF/AK7BjOI6YC/WOHb6Rr9vShQv5ReHxUFH0+WA=;
        b=vT00z7CXi3XwB5tvCD/2D982CxdG8oJrUgxRbjcsSJQ2WKnLGULHVxPbtzB953DaIk
         6vH6jv0C5iM1Lmwa2cXSFRi0u/zVA3wuBYZIWMNfenGEngqr6ocKKaZp3AoXOFI2eA+i
         Yr3wLVOa8OP/fUaZmTsQnVDR5krgVg9q4cghq9KbBmuxtDTHp1vMrF99RuEgp3K3RBe3
         GZAePd4Bkna2T7+WJxSJGM3np9+6/aG5as4+zCTYHdlzG3xPdLaHqSx4ryogsXouoDNn
         Fx+uM6JdIMic24NFklZbpV6V/Wfk5oylAEBHSRhYJgku7wQlfYJGs2iRUH6go8tN4rL5
         XIIg==
X-Forwarded-Encrypted: i=1; AL+hErG9no/hOYtu6W+4XCANIV6RBe5A/y4Kyf6qQ9U5pBU2C4EGdksiKX7dz+aULUnG5M0Jh2MmAwyB/z9rBtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1L5ixeHWlLS57b2He0Z7eNTbkL4/D+pIWCBefhYiFMWxSAiyD
	NQGr4RhjJQ412+JIM2IUnY5xGzt/8BGzZa0J6S0XWZlasXPbgyqstsxW
X-Gm-Gg: AZFdTZe8rMnUY1vT5J9yfODUSnhg+H+Yy1HC2SMA+Ew3TRv65vydm5Ld9dklXweg0Mq
	lpIVu5VawI6HWMmoiQEemZ04OAHzadkS8M9oEsyrroXikB0RsVy7NOxSAu3gar+6+rBPWnBUg2D
	64Ans8bylzE/Ka7xnQJRLhsaKb+h7TmFi57pcpVScUEPdZZsHIU3MWsYpnxzlZWNpS3U0NnkSO4
	SgtdDmQLzxTPRIAqopFxd4GDT463Ppdu23ykv9LEi7uB3Q29NSieyWFvX4sOdF8NMJwBgCpe0Wj
	g2TtmUpX2KfJS2XYp+AoSLfsaeRVIe9jDUomWXrNf7oVrrtSt34V1Cp4e2m627XS/+WizYRLLp1
	HobCUcr8DFBBiV2u5I9vKkIcI5mESG6KPJ3sNOZz6mqzg3REyYY1t8F9zdYLvB8s+rnp8dFYjG3
	EILpoDiQDRiPjEDBxl+ZiCGvGAIhsq9q2UdQIXvUfqWRGznFl2/LCtdLQgc4AQleQcg3lPiG6+o
	XiURJylzMZLbhtzMnsh8ni/WX0lUWB0BJ9cbIXfVHVca+VukDMHRJ3dFbzwzrOOlBHwhS7YkTCf
	0c3iCfa+KZlXdLFPTvgQ4QjE0dysI979e6TdzWtsRjuvYO1oPialYS8=
X-Received: by 2002:a7b:cc12:0:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc06bd69f2mr7141825e9.15.1796671234595;
        Mon, 07 Dec 2026 11:20:34 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc072a3e84sm3523685e9.2.2026.12.07.11.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:20:33 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev,
	Orgad Shaneh <orgads@gmail.com>
Subject: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Mon,  7 Dec 2026 19:20:32 +0000
Message-ID: <20261207192032.1839464-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207081122.1626801-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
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

cfi_amdstd_point() hands out map->virt, an __iomem mapping, as a plain
pointer, and sparse warns about the address space. The warning is
right: the caller reads the pointer as memory, and a linear map with
the simple accessors does not make that safe. Those accessors read
map->virt with memcpy_fromio(); only map->cached is read with
memcpy(). On arm64, physmap maps the flash as device memory, where the
unaligned loads of a plain memcpy() fault; on sparc64, sun_uflash's
of_ioremap() returns a physical address. Both pass the current test
and probe AMD-style chips, so a jffs2 mount there now faults where it
used to read through mtd_read().

Offer point() only when the map driver set map->cached, and point into
that mapping. That also leaves no __iomem pointer to cast.

Fixes: 4e5457fcbc14 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205041615.AeQIjiTP-lkp@intel.com/
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
v2: point only through map->cached instead of casting the __iomem
    pointer (sashiko). The Octeon map sets map->cached in the MIPS
    patch that goes to Thomas; until then Octeon is in the same state
    as the other maps. cfi_cmdset_0001 has the same gap since long
    before; not touched here.
v1: https://lore.kernel.org/all/20261207081122.1626801-1-orgads@gmail.com/

 drivers/mtd/chips/cfi_cmdset_0002.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/chips/cfi_cmdset_0002.c b/drivers/mtd/chips/cfi_cmdset_0002.c
index 5b5a7811e..03cc022b8 100644
--- a/drivers/mtd/chips/cfi_cmdset_0002.c
+++ b/drivers/mtd/chips/cfi_cmdset_0002.c
@@ -518,13 +518,17 @@ static struct cfi_fixup jedec_fixup_table[] = {
  * Let jffs2 scan a linearly mapped flash in place, as cfi_cmdset_0001
  * does: without point() its mount copies every used eraseblock. Only
  * for maps read through the simple accessors - a pointer bypasses any
- * byte swapping or bus locking a map driver does in its own.
+ * byte swapping or bus locking a map driver does in its own - and only
+ * through map->cached: the caller reads the pointer as memory, and an
+ * __iomem mapping may not be read that way (unaligned loads fault on
+ * arm64 device memory, sparc64 hands out a physical address).
  */
 static void fixup_use_point(struct mtd_info *mtd)
 {
 	struct map_info *map = mtd->priv;
 
-	if (!mtd->_point && map_is_linear(map) && map_is_simple(map)) {
+	if (!mtd->_point && map->cached && map_is_linear(map) &&
+	    map_is_simple(map)) {
 		mtd->_point   = cfi_amdstd_point;
 		mtd->_unpoint = cfi_amdstd_unpoint;
 	}
@@ -1280,14 +1284,14 @@ static int cfi_amdstd_point(struct mtd_info *mtd, loff_t from, size_t len,
 	int chipnum;
 	int ret = -EINVAL;
 
-	if (!map->virt)
+	if (!map->cached)
 		return -EINVAL;
 
 	/* ofs: offset within the first chip that the first read should start */
 	chipnum = (from >> cfi->chipshift);
 	ofs = from - (chipnum << cfi->chipshift);
 
-	*virt = map->virt + cfi->chips[chipnum].start + ofs;
+	*virt = map->cached + cfi->chips[chipnum].start + ofs;
 	if (phys)
 		*phys = map->phys + cfi->chips[chipnum].start + ofs;
 
-- 
2.53.0

