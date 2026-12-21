Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859196;
	b=PdzddkZcYjYR8jDYHwsq7ZkkeDtmHsZ1xRRLGPx0lXxxKSPPkuCvQrHaYbcnMNWHJ2lS
	 lYTRzcJ45OiYZT81XLT27GJY06nh3K/eRio6ggwSEFdvp/vkC27wOfZvyGoR+Hmbbnza+
	 CQYEoHQq7XjWYFGBWsNvbKcWOd6MqZnXm6L8zibC3MnaPldKPBHbrym1LRrZ+i0bLuCSY
	 sb79T4D40RFou8Pzirrlsi9+5ZR203IbmNC6XZmPG1chwt68WhENhnHH+I9PTTpg2gTNz
	 UIdO7NFxHB2O7nQ+ewwajIUocC+DrIZIUH6y7w2ZlMN57UtHm3tNnmBiPNAAxMsMbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
	b=cJVg7CJDhWOM4nB6JAporBEh+z4Eh08h3wetLctFZ7Ez3SzgyxYpOyyd2ae1VZTj8CUD
	 MIPeMmaIEb80gTo170WbQTQvrrVr6VdneTP9JtK9F0aDrFSTW9l2VTEaPVjmfKaG+uPS4
	 nOFTZ7q0e/p4/lYwHOYnG6/PK7obGxPI949svIh8vhJ3YFYyHbkkICepUoJPi4+84J2B0
	 frmdLvrmVcrxGycGMZNfr57melMAaOmaTs2kFbpBrVwfxii+zt6XRVcil7PKKO6xme8AB
	 lY9QDHZSsO076rpP4W3V+sB+m2KYovpPJPmsYmbEzB7Hku0IGA9LJKCPmS1NO48M+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KylDLg2x;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EE1606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EE1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KylDLg2x
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so5083385e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859194; x=1798463994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
        b=KylDLg2xKPsSWwM1XrxZ7k5RAaGMrt1f7GQN7OY20WmrKHgBvEjTGVd76OsGKP8esq
         2Fy2igX92q2wLy4hb64psgWzBzBwM/6erHvEPZbcxAmzGlJDiT8gNUukWROclrVhEJRl
         4e9ML2c0axoaiE8puyo1lJYjWiSYVCf9wxgklAKoFGa60MKEqPltkLBClAkyh92qwpCm
         Wn42bb52rfdDhlTo/KbRajxaAzQGrQhx6ZsC5A1iepKSvlHeMdrCn8MPxPQ0UCC5HvlK
         5I3GXiRgrxeBM/WNyaiM4S30Nu04R4AZ7N7NL+bMPTmoMHJkQyf+1D/u3U+/X4jgpLX+
         YwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859194; x=1798463994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPB+wL09u2cTU8+WzNKWeLguxVg2mBxkW/vCeNmtkRo=;
        b=u32Zk1kkLZeNgwrKxHDtOak48XGDjANSPc2KEdfSDRHyDNfBYuBpFY1QOVwm7A56Wm
         c5XuDrjW3w2hikw3dr8NRNZi5LxHfDy4xKgbhdIRaj+4xuiObWrmcFw5NHNbMnJCDW0N
         /p3/Ur4tV0+NUmO0NBZB2kKXrRiM+jj3HNWcl2u7RLjFbePjAOd6eHPNHR5J/dSFFESE
         Kt2DExeKHA2wmc/KmWG4sZxah+aGZZ1RIT2bTjAVWWh5TurPPpIEFWAGLTLYeuiZtyK0
         L1dHm81pnrRI977ue387oAx8UIMDfrKhWplyCEPrWa8DgplXWRMuG0v0DI7UKwcI8ZsG
         7tew==
X-Forwarded-Encrypted: i=1; AL+hErFa0owGvbP06p8qgwMqhmHT9NOgRAbC7EKbIIiTGuKptzV3N6E2A0EOHSEtpKR1s9NDKHJbbMNc0RhVyzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECmD3isGercSfy5ZnAZBHBaPNKQLL4Xq9l2gKF+GoKbigMyA7K
	cva5Ks5kPIkEK8szxgZ9ZcE1rTkzI7o1u6jhNeQQ0CqBPCMGbCrHWyVmnTyINGWkZv4=
X-Gm-Gg: AZFdTZc24249bme2MOlYULrXp26Fc/lV4iSCYripol2HpbUbX2y1n5lPbxwm47Hayc7
	tcQeUEqboKQjdcd3CunWvVCiTK7sFXQ1yKgiIFCU+XSCubT12Mta3sWd/+rxuUEtBFgk/yWN6CO
	KTne5hAZ/5IFqxevIHosmZRjL1JfrfK4PxoiS//isTMjSvnklNolWgU1G+Rv1JzOtVc3yT3FLaf
	SXCYyMADUduGCjZUjKn+SS+rs+PuNfjb7cAgz+4hCnx7H3JkhlDF3lI+9uVGAR2vO9YkYqoAxwx
	I+m3x8yjA3wOsl0yJppxIMsfuTdjYAR1jB8cUiNAPeteVRGgfgRJG/nV1fQt0iwZu2HEqzwple0
	/ttyz+P3kkcVLNku40pNfkxZeUigu7fYO7HRm/uF6ANvSM+81arg7G+9tnxexfBgza3kfXOxn7f
	QHwzTu1HkUtNwZdJMNDTPVuDrobNFEQ6B2fi9EfGZ5KPP9Eh2xg7ZiZUmK/UC2JG5zqFSlt/OKe
	Nh/M5lwxXsCt+U29VDWjVACQkMf+0vAIzoERaS3Tc02zEo1X0PCij7D59Awzz9dcsr/DaBuHtIx
	6pu+8Ewj/EfYiZpq4GxZsdrXV6gkP+YMNe+AJ1vnX0DBQGX2oNhb8taf3YLMNB4qxDsJ2ol4gHc
	CvLBOYUlpujWXq7cJ6XPMMTqWFXXRkTLX2mFFxEMw5H0+CdM7aT/skLDmHNpTK+yf58AnF/oP
X-Received: by 2002:a05:600c:37ca:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdb256aa27mr114529075e9.24.1797859194562;
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 2/4] ceph: drop dropbehind folios after unlocking them
Date: Mon, 21 Dec 2026 14:19:48 +0100
Message-ID: <20261221131950.787808-2-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
References: <20261221131950.787808-1-max.kellermann@ionos.com>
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

writepages_finish() ends the writeback of a folio while it still holds
the folio lock, so folio_end_writeback() fails to lock it and never
drops a dropbehind folio from the page cache.

End the writeback with folio_end_writeback_no_dropbehind() and drop the
folio with folio_end_dropbehind() after unlocking it, like NFS does
since commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE flag
on the NFS client").

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/addr.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 6eb1b88c4138..28463872375b 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1322,7 +1322,8 @@ static void writepages_finish(struct ceph_osd_request *req)
 				fsc->write_congested = false;
 
 			ceph_put_snap_context(ceph_folio_detach_snapc(folio));
-			folio_end_writeback(folio);
+			/* still locked: drop a dropbehind folio after unlocking */
+			folio_end_writeback_no_dropbehind(folio);
 
 			if (atomic64_dec_return(&mdsc->dirty_folios) <= 0) {
 				wake_up_all(&mdsc->flush_end_wq);
@@ -1336,6 +1337,7 @@ static void writepages_finish(struct ceph_osd_request *req)
 							  folio);
 
 			folio_unlock(folio);
+			folio_end_dropbehind(folio);
 		}
 		doutc(cl, "%llx.%llx wrote %llu bytes cleaned %d pages\n",
 		      ceph_vinop(inode), osd_data->length,
-- 
2.53.0

