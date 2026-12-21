Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897415;
	b=4goKzGiouQ1r4/tJO4qxt+faWwDwN+AkguM+ACLYZDGjMhRbN6R6aUGawhzz9gmwjLlH
	 TRh76PYEuB3MVg2r3oBuzoqlJyDRGfoSPIxDRdFhxQAEl8b1HbP+yeNCTrXXJaMvntnoz
	 pnhr0Wd6PBbdaMuPwIINOn75KvOrNMaIgOFF3fSXoio8w+8WbCWo9C6g1LiC/QB5GSFMl
	 49T+/YFwP14Lv3BuhNicsmPSMRB+IDcXfYfipsSnde/5GsKXtQ6Bq4cbNZI0MOph13D4V
	 u6pdcKGqwjpXAhZaxGt8j81tr6CmUO0dUMcCWP4YyWsFI+5GKgukTajbwbTaOmDNqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
	b=AWWl9Tn06VMOXmSUrenCYnn7QS+dYu3NwuSOmMxYUHqxuNK/lxZK+AVJfoLOoFWtHJud
	 XAJYWCAgjhH9/P7uKnA0g9M1em4kiwQH12n3nxTQs0yzANdSMZmu3jr+Ch+O6vZew/RrY
	 yjH9AG/72RwzUN0B/IZxxtvr3xBN4Ahjh4yyobjNvvUOm8ZjTGvXp6UcnYjCnaQMbHaA0
	 2yxGZ2oyX9m2+YLOdGRHaSstEpdMpZqq/IMMpY4pqg28a7bbrNQo2LjQcXYF7XEnx12ix
	 4suiwntDJeJA8bz5rY0AmH1lGO6IOI6ztIKHfou8NH1etPKjgT9lGBoxRiRVZXI9GtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4S7Irov;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E49C606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E49C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4S7Irov
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-702fd86d674so297780eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897414; x=1798502214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
        b=V4S7IrovFLXqEjJ9fmEDf6A2OjE76KhLKlE9MVbQ/5vqfgICNa88NVzoN29Qocp9zL
         LETEz9h3dqfcisp1aN2OXv0uK8SAnLI8oDfcSlDij7uRIG1gcqsk5AjOoHC+QBXoihM0
         Il5JlDyhloVZfY3gePz1Ew+ZQ6+gNJ1RFSDktQLGvxMF1BMCPI0Rj15L1crOKBupxpqo
         mVQHReObJ7xs8frAJmHi5IKBDuMkEnWV1Fx8sLD1cCZYLhkp+easM82RIzCqzqlgYEQE
         63VeAERVpU5tIGNFzsrcoLNLNzzAzz/bH3EYnCkwqkPC3jZe8m8eZlBoScxGf4+rHpn3
         hTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897414; x=1798502214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bU8A0xeizFVmchr/emCj4/tlaFoHnySgXO8v/OkWVMM=;
        b=Vai+vSYB3t0ZyCqiUCsVOx9PQdbW1wLobuFPHHVGb5zkA8bR5PHjVNICrJgsSNTnxj
         Z6/WPBmV3Jmat46B+3J0rCtxBbr7NSRpDWfZS1hRJZIqNaTN1Z/pizCfVup2nCGCWDTi
         JNW9V2WNMrK9WNc+NHaUJ6tBX1OKUJGpcF0oBGAlZ1Armk7VAJgXQmakR1kZGqkkGcuT
         1sWu+pT0Gx7oby+fANzv7gqHuUDnx+ZCvYRj2cHmOdFDqgmjNGU+/i/gxy1VyjAgVK/J
         /GqeUJCBR37TNaz6KkSOBWNJOU+TOT3e1VbTNyfdwzNLP8Zo27cWQGeVRSmYDZWhG3a4
         GKIg==
X-Forwarded-Encrypted: i=1; AL+hErFs8wevbLe9SeZ9caeXPMo4jSyxinjwKpK7G2LAOpbn4/B8g0JVtLLra3zyP8EH+k0atG6a9s0E/9/A4M0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsb3HM7OqTFGC8g/Kb1RaVAIVdmlp5SJ0IjuwjqA7iI/0rqIh8
	lhzy5Cu4xtvE7G41zdCBakJgF+78ObL/Jr9pYh7tOA/3CEUBC2Zi/M6I
X-Gm-Gg: AZFdTZfhAf3qpvNsERx9gnLfX1pwP7MMjQxD9eiEb0NzqReq1G3YTlzaGKYTtukd9bm
	+eBKkg6aN9UmONy3wlmZMRuLTDu9Cceyko+TvaghQNMDwfsp1ij+FJ2dgdT7TluZTFOpErrbuH0
	Yl0i7nHebt6f0TK+/+VBE1ELKglAebdOCMXLmwpSGfi9KZ04I36xoPOYgChfATYev2i1NtpPt4Y
	K2bhOSs+NaJoh7gs0PO1geL5rwBKuhWhfmy7qa3HqYz5OW4hJIA7A9jiZ5r8i8gaSQlXOGZXvqR
	DaqMjjVcz9zW4QxHM9WieVbRIxpdhx5NUK6LCebEWhbWOIOQAZAwqcrZrwnKxqc3GTEZ/z9JiJm
	x2uPu+rTydxTolrumzfwxKoWvDznrhMp7RZpn/+6g1v//rudvTFO8bcGor4ztuNoc8mj26B5fDR
	hOa1ilovJSXyxsu3cUnW0g6LC0EvRGunR1uEoz8/g3c0L3TcFEkAqGLJwGgQvOBlUDTuHjRvHXv
	mdtE7VHW8G/eIA20oF5kv4+kRK+qs6/O+tK2YxhFjd7fhHUGs7Tt54F0vZxM4TRYMGhC8pZMprG
	j8shoS9rKchO/4XPRsIw0ujqJuB4kjk/Hc/voVY3UGp8M5mKE4BYVF1vHnQV5rQ9Ey1WdxYPDKg
	yfWXWxR6Cgg3j2/vxdEv2nlLSm+0mPnDokRF4lVY=
X-Received: by 2002:a05:6820:1893:b0:73a:5d51:51e with SMTP id 006d021491bc7-73ac49a4f1bmr289483eaf.33.1797897413997;
        Mon, 21 Dec 2026 15:56:53 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm6567013eaf.2.2026.12.21.15.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:53 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Michael Wu <flamingice@sourmilk.net>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: adm8211: disable the PCI device if requesting regions fails
Date: Mon, 21 Dec 2026 23:56:48 +0000
Message-ID: <20261221235648.1021172-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

adm8211_probe() enables the PCI device and then requests its regions.
Every other failure after pci_enable_device() ends at err_disable_pdev,
but a failure of pci_request_regions() returns directly, with the
comment "someone else grabbed it? don't disable it". pci_enable_device()
and pci_disable_device() are reference counted, so disabling here only
drops the count this probe took, and the two checks just before this
one already do that without asking who else uses the device. Returning
without it leaves the enable count raised: when a driver is bound to
the device later and unbound again, the device is not disabled any more
and stays a bus master.

Go to err_disable_pdev like the other error paths.

This was found with an experimental script that looks for error returns
in the middle of a function that skip the cleanup label used by earlier
failures. We wrote it for a research project that turns review feedback
on earlier kernel patches into search rules. The hit was then checked by
an AI code review agent, and I confirmed it by reading the code.

I have no ADM8211 card. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c by binding the unmodified driver through
new_id to an emulated PCI device whose BAR 0 and BAR 1 are 4 KiB memory
BARs (QEMU's vmxnet3), with a test module that answers the signature
read at configuration offset 0x80 and holds BAR 1 with
request_mem_region(), so that pci_request_regions() fails with -EBUSY.
Without this patch the enable count of the device is 1 after the failed
probe; after the region is released and the driver is bound and unbound,
it is still 1 and the bus master bit is still set. With this patch the
count is 0 after the failed probe and after the unbind, and the bus
master bit is clear. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: cc0b88cf5ecf ("[PATCH] Add adm8211 802.11b wireless driver")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/wireless/admtek/adm8211.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/wireless/admtek/adm8211.c b/drivers/net/wireless/admtek/adm8211.c
index e94a6b180314..cbcfaa23c522 100644
--- a/drivers/net/wireless/admtek/adm8211.c
+++ b/drivers/net/wireless/admtek/adm8211.c
@@ -1818,7 +1818,7 @@ static int adm8211_probe(struct pci_dev *pdev,
 	if (err) {
 		printk(KERN_ERR "%s (adm8211): Cannot obtain PCI resources\n",
 		       pci_name(pdev));
-		return err; /* someone else grabbed it? don't disable it */
+		goto err_disable_pdev;
 	}
 
 	err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

