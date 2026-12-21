Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896774;
	b=RBsfYW/a63HsxKDFTHvquO6tLcpbc+iGMwGP7YDi7yi6LBojO62rsMKCrpJIPYD9aLEY
	 GkG7QcHThx82SA6NGUq6A+lZSxNS3hxeaVOSM4XpvqONLfuvGtxLnxyyPKszkQw9s89IK
	 Mr2+rUUSre5hWmUfFjM09+8JGems/6HXlUuzYw2fta5pROPZbx7c0cxGGtFOro4GleW2b
	 G4tjplEvNq95oqBoynhmYyMM6uDSKagWP8WEnBzUdKQ+vmYMcAm+ov7WOC7I51DK6Nxur
	 4CZwGyoCJx9Lq2prsNUrxz68NTnxr/mm+oEmPE0wCByGezmbpTZkTSkduh6s3R2rbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
	b=MYJxGZuoIcK5bQZ7a0i0G6g6HfzZUfJUhGmpBLk8euLHtxgoXop+nBOKRPCAnhjWlPDU
	 qnkDcpP4NmnAt8r0CdtJhZ6GwVlWePy1UnV8H9SYYx+4PWkBin60G1wFPpI1EyE7vq+jL
	 GeJJQCufk19WDw1fcAqMZmouV6wJSNywHLHOWWEQosYtMSMgvWYpEkWg+HitkvOo48qEx
	 druJUFNJWnF+8L4+4Nm4LsPFfQm4BT684JWZGFlnWHUOgpXPHcvXedZMPh6soxCp1O68V
	 DSCEhkxgJwnL0XBOGoljWbfNOy16hGmaxKkegYb8okYBcCgiT7x4aokR9dMuYsoVnkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRIVjnym;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE95F606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE95F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QRIVjnym
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5863053fbfdso130225b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896772; x=1798501572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
        b=QRIVjnymmcJn1uVpwARZIKQewqUq0on15VQt+QPZk6+wY+yQlbyCFOoUzcU+QrqP5a
         S4kVyDNiYJxX4hFnQt5NVBws0eU+9iD6E3aHEOScgHgfZQFBx/fk6BpUwYNJieN1cL7A
         klmxcBx9UP39oEtwhu+tYGEbHE5lSvjGWbefnTS2U6cksnAQ+elNxKaa+hbS6TQMlkSO
         4C9gdE5V05y4tYZUgPfL3BH83SM/Jm4C/azSJyfMTujn5ERJP4J58EjPD9QoKvm5x5/Y
         p5lco+S6MYLk8ZRPRb2A3ZgUlGWCs4uRrAODZ4c3n30AUFZcu6XOVvgeFmhN0bSvysn3
         7rRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896772; x=1798501572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nx+qCO7v8Jn2KgkZdi5vh/jhu9eYdAkZSj8iSOv0MX4=;
        b=ocnmpBQnwBxMbldE8bQZQqJM/tJRm1PPnddSZ/R790cpoHjXHzTCf095d88vfspWn2
         dDmMEMRkNY2xicSg3x4NogoZphXf81E1pN0al4+U+43EjXeQesM4vN/HIxGhZujqnVjW
         WghA751LGtBiCCKW+7LF8jruuypQaZkAc37RbAXZIliAfMyZNdwN4cMXRJp+9FW3Kwup
         qDioNZBH7/FWZl32o05+45NmUI/eVrIMzD6xpL94MLyFvWYyxg0MRwFNhMgjGGpABgkQ
         7503YVE5q3WL2PcqaFbaLfkzCWrbqLpyAeqeJGytURJD0BphtxCp/5+yQli10d8w88vW
         z+ag==
X-Forwarded-Encrypted: i=1; AL+hErEL7/piM2iycnC3HyIth3YPAg2FH+k81REclqTr2cNSDdjEx4IpeDy0y6zp+6Cy4AhPrClfiOIpuvcbMDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHb44zb0OWPZHFBLCCTgkYu0IG5+NbMH+vBh8XNWTPSh8RxFq4
	FwBkVdmnDvbccW1MlgWCcBB9UVnZrrkZzHiJ8kuezwOccWjKNJZ0VVq5kPXZv3Nr
X-Gm-Gg: AZFdTZeXShCTVzG307u3Ew/oGo+OVCgjJ3LmpG2OAyUkntQdG++nwgopu82BsyaVIZI
	5CcIoi+jB7YG62AmT/hZeXB0mHDjggLF69g4oILj0f+c2i7wJgX0p7RQsnyrQHtDjl1YHSzPfe5
	mO474ob1KMxT/w6nNmUCZ4HYkpMy17gfynhpRfpgOh0XEvYkAziHAw1Q958QEB+V1vdGFkzhuzI
	pZVrZlmOVPvDlgozQD248sgUriwHPW2ikgdWfv+VrqUQfgjSes0dtk0UcOfRo1V0nGhORcUTRz8
	HD2KO7hBb9sZteQJ61MwfeG+fw/oxgCD3DRdKB3ZlfkggEpUc50hXFaS3xPEVYWsWix5FT1xUdI
	w78m6WUfS/vLoLNZ2ffotQCkK04l/LVHZbeO9DEQZA9x3LZyOKtOFA04I8pnybsr7+EBYuq8Ig1
	jIYEwN4AKNfqoPVvMLgD9uOAMgh9bSypvRhQzKf9zydnpdAjQTnOXpuZZqiVAgTx/y57jk7IcXB
	Od64kwDUQRYi+ISDJuq8pO5MLZhzPvJJ0Htxxxcz7JbQiTvIWziV6+fqP8vmOqQDp+yCzEpEWUQ
	b1VENom/msEi5AJE5wcdmevKojeAZsgmGQi+7WKZXNLWKj7cQx22VNfSpE4MbnRc7XNXxOxAu3T
	VIof8h4wt432oLM+ch4uO0sU7+DgKku5ONScC1lg=
X-Received: by 2002:a05:6808:1310:b0:580:4669:9eed with SMTP id 5614622812f47-5899d8ba5bamr346661b6e.59.1797896771628;
        Mon, 21 Dec 2026 15:46:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm5883376b6e.8.2026.12.21.15.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:46:11 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Thumshirn <jth@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Michael Moese <mmoese@suse.de>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] watchdog: menz069_wdt: release mem region if registration fails
Date: Mon, 21 Dec 2026 23:46:03 +0000
Message-ID: <20261221234603.1012221-1-bailuyao1997@gmail.com>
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

men_z069_probe() requests the IP core's register region with
mcb_request_mem(), which is not device-managed, and releases it on the
devm_ioremap() failure path and in remove(). The result of
watchdog_register_device() is returned directly, though. If the
registration fails, for example because no watchdog id is free or the
character device cannot be added, the region stays requested and every
later probe of the device fails in mcb_request_mem() with -EBUSY.

Release the region when watchdog_register_device() fails.

This was found with an experimental script that looks for probe
functions that return the result of their last registration call
directly although an earlier failure path in the same function releases
a resource. We wrote it for a research project that turns review
feedback on earlier kernel patches into search rules. The hit was then
checked by an AI code review agent, and I confirmed it by reading the
code.

I have no MEN hardware. I tested in a QEMU guest on
v7.4-769-g64d0b2eb8742 with a test module that registers an MCB bus
without hardware behind it and adds a 16z069 device, so that the
unmodified men_z069_probe() runs through the bus core, with the N-th
allocation made to fail (fail-nth), N counting up from 1 until a run no
longer reaches its fault (74 runs). Without this patch,
watchdog_register_device() failed in 40 runs; after each of them the
region was still requested (/proc/iomem: "200000000-200000fff :
z069-wdt") and probing the same device again without a fault returned
-EBUSY. With this patch it failed in 39 runs and the region was free
after each of them; a final probe without a fault bound the driver. Not
tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 81ceed41d0c2 ("watchdog: add driver for the MEN 16z069 IP-Core")
Reviewed-by: Michael Moese <mmoese@suse.de>
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/watchdog/menz69_wdt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

Changes in v2:
- Shorter error path, as suggested by Michael Moese: release the region
  if ret is set and return ret in both cases. No functional change from
  v1. I kept Michael's Reviewed-by because this is the form he proposed.
- The automated review of v1 suggested going to the release_mem label
  instead. That needs the label to return a variable and a change to
  the devm_ioremap() failure path, so I took the smaller change.
- Test rerun with v2 on v7.4-769-g64d0b2eb8742; numbers in the commit
  message updated.

v1: https://lore.kernel.org/r/20261220185415.3912469-1-bailuyao1997@gmail.com

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/watchdog/menz69_wdt.c b/drivers/watchdog/menz69_wdt.c
index 61434604f902..42c3147c0fa8 100644
--- a/drivers/watchdog/menz69_wdt.c
+++ b/drivers/watchdog/menz69_wdt.c
@@ -104,6 +104,7 @@ static int men_z069_probe(struct mcb_device *dev,
 {
 	struct men_z069_drv *drv;
 	struct resource *mem;
+	int ret;
 
 	drv = devm_kzalloc_obj(&dev->dev, struct men_z069_drv);
 	if (!drv)
@@ -130,7 +131,11 @@ static int men_z069_probe(struct mcb_device *dev,
 	drv->wdt.parent = &dev->dev;
 	mcb_set_drvdata(dev, drv);
 
-	return watchdog_register_device(&drv->wdt);
+	ret = watchdog_register_device(&drv->wdt);
+	if (ret)
+		mcb_release_mem(mem);
+
+	return ret;
 
 release_mem:
 	mcb_release_mem(mem);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

