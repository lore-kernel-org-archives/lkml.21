Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528779;
	b=3Jy6qIhXlVlcmuZukbgAZQffoDm9Q1MzxXROb4uWC0wWaZK1V7kJ5MoTxPFFyHp7pSre
	 v6gqShJC1m+9DpZqn06J7pwFqCnweMiBsK59QzIVcCpI3+f37PvVkwVqhkZMBD3SUJsFT
	 CDlFtdl71U9YQrGJOVL4DjCOv1I0w8yAdsTj15zKLkBKIAmnb5O2rt08Jh3LwIK/ASPci
	 RCL1HqnmftMOPOZd/UQvLvD5ZwcX4ARmR5UugfbEIjC496946zHDON1lbbMcWNMKWhAwc
	 gf7NqK0AjlegGDhhUPrKQ2HcerjXSzOLQI1HOnjkPAvgBm+56u9iIAmyT0LDTHqKe3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ExvFOAGZj4KVqB13l039WpZhwsLBY37YXDKho4QJyDc=;
	b=mqHljcijBSzwvpb+QaeNdTR7FwdHJWn7TxVoQ2w7j47H4miIl4ao3YznFz0hHWOePGkA
	 uYwyAXluWDX6i1z1Mr9gW9kS8n81YplSFjnVYXlcl7f2cUnwJAH0NJWZOkxMPE0vjF5BP
	 V5xK7qjBtMfOsGF/VbcJf+sEIr5r01qQYItZ1i4ey1iV54DmoH8pHhcw4uMLqz/yjphpB
	 GyRYeAk5SNd+BfG4+7udkgWiuSzp2PZJSWXlzgD4ZxQjiKs9XWkrijh8C0tk89L1ix+Ze
	 Wdvic+B7apvxIiOlMobz3tr1qz54cVEFBtAsavaAz0V9JgCDhHfgc7GYa8fBodtPRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cn+A12CV;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9C7606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cn+A12CV
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso368733a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528778; x=1797133578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ExvFOAGZj4KVqB13l039WpZhwsLBY37YXDKho4QJyDc=;
        b=cn+A12CV+8dQO8iJxUNuwlujNe6UdIYwi4Ll6/mHcTp6aT10sEHrWKpL3t842NTWPz
         1cWgXKxOAu8o/iRqu9wv0WDI8UB74srenGkykDPDNBn1DXViOwqwUQxdb7wOQ3QdfDYF
         qrImTXU3XnuY/tV0JrPc1ZB5pACLtdu2XP7NvR6hB7Ohd97LyEd+kaFpcwhDFv7T0Zkc
         3AZ4V+G9ljH06kbkVeYw4ZiEiJnNvcj+euRRDq4GVmvdvUW9PqjydIS1SECjuaxkwaYH
         UDTOLI1Jwfltch5DHTzrl5mu1QptW912yETmL8n+ez5/U8sytS3FbfQ5BhpEPRFX79o8
         uRdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528778; x=1797133578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExvFOAGZj4KVqB13l039WpZhwsLBY37YXDKho4QJyDc=;
        b=mlCgKWXzsb0K3xcwpU8Tq8ajxTx0gp1yShX6t3U5SpxP9sDVz6xc1H4wW6/T4cIKIt
         nfr+iLxLpatHMTeP8CUgs5jPAVK8QR7TgvZ6MGKaMcjDYnpuza6FzxkjxhPRvwyS1GwI
         D8GUlrAsgNqydGMdT/bwymf9OIPE8i2ZZ8tSsUDeayyzBBTT6w/2HPF4PjctpwSokJCe
         fb5TfwraVDT1ZOxBMhUFyNFyiS/Oc7TYIqvYXAEXMZDePXbDb+ASIqyhqY1Q0uI6+nID
         +4pPM/K3iPM5CxJt1qcLaZ6IAeEEMyVodcTLcXJTPNfrVtut7LLgduxy7i9PUm4gE3Ok
         vwVw==
X-Forwarded-Encrypted: i=1; AL+hErESmayfudn7ShV0wMpefMmD5k+SJlZOm0tPjudHS223psHIF1sM17uelTgNelBe6kxaw8i0vrYiyK+49iM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfmPsmaQvGgeuAyfgek8Weu3mVClzGF3vvkqDHugzct0E19psv
	ysVEFllyYHKuoiV+hL4zufzmswtJolx/+vr4pUtBAM86VLYnCQt13jhsGOd6qw==
X-Gm-Gg: AZFdTZf08kt0x//NRnDL0a4EHlLCXkzqia9mMsqzl+mP5w5wPXah7CVEDUQHqTkIgHG
	ftOS0BprHE8KZXYknP8AF2D/0db1gJXor78s4me/r/58Qe1GtDDas3wdW5VkwJ4aDBoW/9BBNuu
	URfa3azA66x9StVuGG19fLYweXeD9q4kGHEwItLzoP4LAZniVg4KLsU4Na77sDzmruZywXVYyLc
	YjO50CVortLuppwOti9MGp8Uy6Aiq2uE+DyynOvM1a0kPZQvyXfym7mNzdoTpQ+Rr2QddPCJ0WQ
	yo1Ygr1FExgRdqoWww7Tl1o3W5k4mlx2zEEFosz6hihZfx6/RhZaHN0hUoOXX2OTln7A4pIpTsM
	uiWVYgPACNo+ska0kP5/HmQsh/lvK/HZ00U7MfhUXJWKOrWGVPLA58QtRECtcNsEBzL2DyTDzAm
	XDtmyq7HxYj6zKoM5ZzgxFUpjBaaog7C87W8mukd9e/om+3Zy4sSZoLN5u40w8oQ/PRAYXJjiOm
	6yulsgDl1fGEcQH2+rIcGzlIIflWb2bMjrxbFubORFsMAPl5WeH0bu8bVwYYghefhXnrkbo+7ov
	F/dwAP9CL/c3MQ7TM/0mBFzaeg==
X-Received: by 2002:a17:90b:3889:b0:3a4:c895:570 with SMTP id 98e67ed59e1d1-3b61177fc20mr7543591a91.4.1796528778217;
        Sat, 05 Dec 2026 19:46:18 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm10710410a91.11.2026.12.05.19.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:17 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: intel-xe@lists.freedesktop.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] drm/xe: Lock BO in xe_bo_dma_unmap_pinned()
Date: Sun,  6 Dec 2026 11:46:13 +0800
Message-ID: <20261206034613.558542-1-wirsbf@gmail.com>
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

xe_bo_dma_unmap_pinned() is invoked via xe_bo_apply_to_pinned() during
PCI device removal (xe_bo_pci_dev_remove_pinned()) and driver teardown
(xe_bo_pinned_fini()). xe_bo_apply_to_pinned() drops xe->pinned.lock
before calling the callback without holding the BO reservation lock, so
every other xe_bo_*_pinned() callback acquires the BO lock internally.

xe_bo_dma_unmap_pinned() omits xe_bo_lock():

- For pinned external BOs on xe->pinned.late.external (pinned via
  xe_dma_buf_pin() -> xe_bo_pin_external()), reading ttm_bo->ttm and
  freeing xe_tt->sg without the BO lock races with concurrent TTM
  unpopulate/destroy paths (xe_ttm_tt_unpopulate() -> xe_tt_unmap_sg()
  and xe_ttm_tt_destroy()), leading to double-unmap, double-free of
  xe_tt->sg, or use-after-free of tt.
- In the ttm_bo_type_sg branch, calling dma_buf_unmap_sgt() without
  holding the BO reservation lock (aliasing import_attach->dmabuf->resv)
  violates dma_resv_assert_held().

Acquire xe_bo_lock(bo, false) before reading ttm_bo->ttm and unlock
afterwards, matching xe_bo_restore_pinned() and
xe_bo_notifier_unprepare_pinned().

Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b50..febfda241 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -1878,7 +1878,10 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
 int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 {
 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
-	struct ttm_tt *tt = ttm_bo->ttm;
+	struct ttm_tt *tt;
+
+	xe_bo_lock(bo, false);
+	tt = ttm_bo->ttm;
 
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
@@ -1897,6 +1900,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 			xe_tt->sg = NULL;
 		}
 	}
+	xe_bo_unlock(bo);
 
 	return 0;
 }
-- 
2.56.1

