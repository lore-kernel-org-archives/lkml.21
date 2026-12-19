Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721753;
	b=WUkN9QfoSHidXZ0y0ZtDAT3qqqRElOjgn2aewSiUDAbiXhVvN7TFZvyGHuIM2Fly6saJ
	 EzuvqwekTTRhM5Vgwnd5h0OIWlWmiQ6DBZDwqyx5eLEha5uZv1tj6q9TGfrERUBEkK6f/
	 yDI3/Jbd2X5B/cqDssMMxnASb+rVNUOUFPHtZvI/tuHFao/Q/Z2z7LS2UjNdOgg5fT8v6
	 OiOPJlvox20dUaHGIuXD/LRzGHmbYjQChLA4LY+25ZtaCU0BHqo/P+8K+a5Xnv2XpM3xo
	 v5vNt37EQLZfbD8FiZNSXpzATA8G9U4HgdF8zK/bdKX+xhtgMaeA6qrTG6DhzPkO0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
	b=49LaWQ2Ywc1cIZDyFyeEARpvHNOEnONDFb+fTzXT7jxYz95mePeObRUYrAyYduDtzUiF
	 FSDpS2PAApePPKO/zTQIH0aZOIUZ0+wfIh8fr1ruzMAUYtWabeDA6LlGaAxONL9Rd5C4A
	 7wSfjdnJHqgiXRyRvc8MKt0q5u9wRtQqOV0Rc0/4Gz4M1Ma315QcU0ALb0ls/NNynNLYk
	 jAzvvVw0X/43zQVABeWMf8QCEDS6zwiD/BmbQv4AuWDHWC060kBkdml/4O+Hf+zahhK2w
	 dW4e0hmIvzsAF6umLu83hZRgU8pGfs4ASO/zRXsOXsPBsPEfmVTe9PjmE8U2Kn+po5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E01606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6804a308d57so2777060d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721752; x=1798326552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=WkydVtrskULoRKlE4iZHjBxilxfWlqISY8njVhOyuB72wpZycO+GWSScFxzJSEu76k
         8fp7P2x6J47pAx6muA/ZYto7Q08U3U2Q+78nPjvv2pzVi176FWQ33hZ46akMLL5zCByu
         TKGMz4WlkbPRGKlF4gOo3BDNeGR4fTl15oX+I7/eyTbNJ/IMQDpXCNo5b3etFzD2RbkR
         EHRG8Aex+iFmHbDptde9wAtXMxpPTY4P1uIEqMczM0pFm0ytn9WIJEfNRNxhtVNEiXBW
         j90UutjPVDrXRm9qHuInC8gtAOTtMZrG4IBlzSoP+RLv7V2rmAXYPQ2/Sv/WTONz6uwR
         Al/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721752; x=1798326552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=uR6qt09urd4wC0/vykBPAzrYVaahh/MGdNFxDTIcqBHt74u8V9PBeneRg23zsWsZel
         jfjCx1TSVUvPgaFbQgoMXkEdd/goQpiB5hkls8OIdNjX7a2RMemw+Z72OxerlSFkGp+h
         hb85Cp7OKXgKhrn2YJZ4cXNpJCcTsS54yQrOzmV8XF3Rnx/fyID1Trf/dBdOLIKaY6qU
         eHA59PFcOIMyFdqmfky7I9N/PivZq957CE6c76wMB0CXcgbTLkkl1XGx8W0auXXJYm4V
         wLuW+Aady9/cgL0nj7JK++WtWW24LC7ZhEmizE7Otr1HJFKysV0FUjkYVkhx0L2JU7eG
         MRLQ==
X-Forwarded-Encrypted: i=1; AL+hErElaGhBtN8ji1ONDoA7L/TiPMGC/31J2jo26v1dlSL9cdNpmdclmYpdByu20dfW0mlzxyAGY6BU+b/dXZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiMm/cygncuAgEMaBtEIu7hYJIDtkjhLQ3nNFEGzMiKOJ94u6a
	0JPKHHa6YbrFSeA1eNzgjI12zJSDknCi/p5xm3OFN+NP1T9UVSjCxXCc
X-Gm-Gg: AZFdTZeVMcTZhE4RcBA9tyxF9FWPpMIJEq82rcbvlwU1rIOSk01YhPdnmQy1zg+e/zH
	O3K7kkcGD//BxByzOpaAwFOpnltyLxON/GD/YLmBxkFpwdnWoKdONVyKtZPlISYVsvOi+zbDGzJ
	zrNqF1db1AEEjKjRxjOH92RB2AfDxYQahhDVucWwQsrvAFntF2EXpzQXnMxW4ShCr7k9xLt7col
	9QmQOrgrT5VL6JnX3k7JyVa+wn4OwC9BF7AdRZ/4ZDOjqZV0HlMWO7NK1Qwfex3L+Yrc741yaMN
	pgILGR7X6z3tYKY0U8AOqOTtXVcUcQeq3du6Gos4BOaJ3R43hIav+SY+0AB1nR7gBR2pNTg+mWF
	H1NuxESpUCVHaE47mO5dgWMbVi652ASOcwJ551XFTzIEtVMQfKS4gajUK/dU2LHPOLwjTIcKgZ9
	IPoXj7G78nSgWKzde6cI37xH7G2WabaA+dCuMbIsHVEE1xbZEd4Fpd1P3Ffd+M8oNVfaEJ7P7G9
	xRbUu6Bmti7JsM8yW2Anwa8zMhcE330hjaeAI8+ntdoiLaneEANdmLmgbf1XuZSTjLa4MP8I+pl
	CCkTSlRaaX17D/7jEppfbCbSQORwJ6LctdAu1+KpcNTslWlZkxHpQ277cMTfm3++u8s7
X-Received: by 2002:a05:690e:1202:b0:67c:11c9:2d10 with SMTP id 956f58d0204a3-681d9e7003emr1117755d50.89.1797721752071;
        Sat, 19 Dec 2026 15:09:12 -0800 (PST)
Received: from LinuxMachine.tail28ac97.ts.net ([2600:1700:42df:781f::1005])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1069388d50.13.2026.12.19.15.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:09:11 -0800 (PST)
From: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Garry <john.garry@linux.dev>,
	Jason Yan <yanaijie@huawei.com>,
	Mikael Pettersson <mikpelinux@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: libata: move ATA_FLAG_SAS_HOST out of driver-reserved bits
Date: Sat, 19 Dec 2026 18:08:45 -0500
Message-ID: <20261219230845.568664-1-frankvmacbride@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Bits 24 to 31 of ap->flags are reserved for flags that are private to
the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
that libsas creates, is defined as bit 24. Three drivers use that bit
for a flag of their own:

  sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
  sata_promise  PDC_FLAG_GEN_II          second generation controllers
  sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers

libata therefore treats the ports of these controllers as SAS ports
instead of regular ATA ports.

Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
flags where they are. libsas sets the flag and libata tests it by name
only, so nothing changes for SAS ports.

The collision was found with an LLM-based coding assistant (Claude
Code).

Fixes: 5067c0469c64 ("ata: Add a new flag to destinguish sas controller")
Fixes: 4f1a22ee7b57 ("libata: Improve ATA queued command allocation")
Cc: stable@vger.kernel.org
Reviewed-by: John Garry <john.garry@linux.dev>
Signed-off-by: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
---

Notes:
    Changes in v2:
    - Shortened the commit message as Damien asked. No change to the code.
    - Added John's Reviewed-by.
    
    Thank you both for the quick review.
    
    Understood. I erred on the side of detail because it is a one-line
    change to a shared header; the full description stays in v1 for anyone
    who wants it.
    
    v1, which has the description of the failure (NCQ tag collisions and no
    hotplug on sata_sil24 with SiI3726 port multipliers), the test results
    and how the coding assistant was used:
    https://lore.kernel.org/linux-ide/20261219034111.2047470-1-frankvmacbride@gmail.com/

 include/linux/libata.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/libata.h b/include/linux/libata.h
index f2fd0899c195..14ded0369f12 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -229,6 +229,7 @@ enum {
 					    /* (doesn't imply presence) */
 	ATA_FLAG_SATA		= (1 << 1),
 	ATA_FLAG_NO_LPM		= (1 << 2), /* host not happy with LPM */
+	ATA_FLAG_SAS_HOST	= (1 << 3), /* SAS host */
 	ATA_FLAG_NO_LOG_PAGE	= (1 << 5), /* do not issue log page read */
 	ATA_FLAG_NO_ATAPI	= (1 << 6), /* No ATAPI support */
 	ATA_FLAG_PIO_DMA	= (1 << 7), /* PIO cmds via DMA */
@@ -251,7 +252,6 @@ enum {
 	ATA_FLAG_SW_ACTIVITY	= (1 << 22), /* driver supports sw activity
 					      * led */
 	ATA_FLAG_NO_DIPM	= (1 << 23), /* host not happy with DIPM */
-	ATA_FLAG_SAS_HOST	= (1 << 24), /* SAS host */
 
 	/* bits 24:31 of ap->flags are reserved for LLD specific flags */
 

base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.53.0

