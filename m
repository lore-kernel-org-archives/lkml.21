Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526838;
	b=j2r1T4iYfcPF4lLNHrsROee77F0cEfHmk1pnvRq1If73A4gq5uoV6bEY5SSQIqFbCLZB
	 gcMi6c7HILS5aM1hnfFi0Jik4QfWCmfYs1C8aGlHdat5qxoCO12OifmRwp8IuRsy1YING
	 bhTVgfw/Hx6D/9kZHLW07hnNxqK3oTcCK2iewcatx5D7jP0v8I29vMRYjEGGWtE+dTo0Q
	 lcrWiLR4Sp9LL6qTpUX95anK5IYa7fL904gRL/xvZeI2SOMxNguq/0wJNWmDv4mwudcH/
	 JforEoA21xbexYG09wYHNuSiSDW6OBjQ0JDl7O9FyErSrRMLwxSKRZZCU8goUW87WsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
	b=F+bM5Gi2i7AwYWuoZOBU2g3BPTBO7V3Zx1x7jaZZT7iUwjjUv4mAZl/VZZ4ER0/JQQq4
	 fYrnMUlWcbMZyUymqB24K5/sSHUXap0KTtHWVcxkbfvvvFlDYMjs5u+BMF4eYq8uUFkF6
	 DPNAlQzEvnlknfauU4UjaY/I2Amt0aLslwQT/9afrNUpRPXDIM7NN6pjJOq1tGUGhLXLh
	 1v3L5BWS2ibTO62J6N+0M9qgW3h8mDGDkaicxOU3KKT6WzQk9WGdyWylUdTRVIitLjIQ3
	 SWUOTUaeecILqYtuTB1yK7aD551FDwWsotNRgY3+agTZEYbcTqjXKU/wV472kGprJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA265607057E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA265607057E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CU9SXNmY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so800569f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526836; x=1798131636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=CU9SXNmYxRpIyH18kEcCqpI58vtBQlIBY8pEosFQLMfRoEMU3p2yB83omlDB++OAfG
         RhAavbhm/zSanVAi8uOTmGv7+0tj8NOwHtuBdqgWgZCbusi/hGGb0uTs6ke17peRjA1H
         i51zp1vXlPKojlR1I/3hy3zg5RoNFg0VuJWSCs4JM+c5DocD7blUfKeLO6SSsxU+fkud
         hs9qFOvth7kCxcDRalWnMqstPDoDece5Dsbowhoq9ZCbk1GZcNbxi1maRFe3SHWvebyZ
         Mommf3EFBNvYZIQdBvXulUPJeJUhDtqzcQeHUtA64bXIYjRfxdxrubfm+qGqEvx85oxc
         fI1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526836; x=1798131636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fctIqy3OpySVDqO7ZjL1g1Yygqo3TJEfBU80SedXoCQ=;
        b=10/ERnrSVJqO9zd6zVdfaf3+6DyUquhSmY9DdaxQrYX9Yd/y9q2OZlE7x7HjR1sZlA
         XKbG8xdTssTJvu8knI8uafED813gVRhwrnLIIjp1vZPQ7f0B2vIODXFcRSKYmxl/lx9x
         cUaQMfguSS/lyzdyFCqBp4ILmjxypbdVj+cJRhxJlKlm0NoW+tXvzfgXMs5V/dthERHp
         i4Owi0SCxooC7T9WGB16Rh4CbNIcc+UrCfTfaMJOKY1MMC+CJ7HCnbyDVjl9qob0DMt3
         1/HkjBcewhHR11AHHI6EcuobYG1PM5pmwacwOBWFf6IsvTD0bQZT6u4HHLuhDvYN51B0
         roNQ==
X-Forwarded-Encrypted: i=1; AL+hErGvEKtGv1VfZDHIgX3t813bzGuwZYANKuGzVnpKN3P6QYCLyR5UqwKLMvd04zF+2+aHh/N5o061gNEV9R0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+KTPT3Ax0ZMM0s5gpal6hemAs8sKpNOxIlpUaNiqd5vsdXxaZ
	a9+mu9LyyGvToPyoRiU67Z9WQdX1BzvbyHq1Hgsmed9QRXy3YOWTkknkBC37HhEmpuQ=
X-Gm-Gg: AZFdTZc+vHwLGK3sGaX558URsPXcGlqwPVhLQEaGH/LGhE23MGKSWMaBA+5MXTCAZCB
	esOhPnTVP/F1vOdS3P8u73MmMODx0bcHRlRexj0pLKbb8QR/3NMlqp9gBmitQlNcG+at/QpUG7J
	JZp3MMOP0HnKDpKF54ruVHcfRSfPPEXmh2Ap7ZF1bTfAB6T3OwYmrzmEF0Fum/hsOxlqlrGs89+
	dCWC1UWeFeW0v5wwd590Sj7g1paL5nlj63dzEUujkhvwTljpvxRjtuyKJUaJw8L9y2iqSGm9P/5
	7ff1tT1iqQXi1G0IHNzypyp8cS864kz98GpT5XrJRYoaaUcNoxq6FFxsQkeFFXoCI2MdbRauA1G
	p5AhVZTnJzlRiTIerUjLVXkF1I0aXFmpQ+7toMxzRxU7m+w3QcOVGynIpSPsqmQIrCC3f1gSifi
	ifAMI++PCNGRxhYmSZ+cWY8Vwb44Nden1e1qT8kpJpIfyJ8G89kujW4mNLOE3TEcx1KMcvknwZK
	9239EAt34+/H+pAr7fc9PHggAwE0D68PpuyQdxHuNQDxKFvaP76uvW5vXM6ypiNoLWVTWgb6H0x
	9pIMa4yrCXXD06IjEdM28qE6hqBBGAq3qs5OlnV3NygOFY46vg5XZ0rJUO36tJkfJoKLcAPM2TT
	qKdKp69ZWG2zYk8Lf0D7CIq1xj11iJVDT28JXje0n4sO5GW7F2jw=
X-Received: by 2002:a5d:5d02:0:b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4ec1f584454mr4355692f8f.15.1797526836183;
        Thu, 17 Dec 2026 09:00:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 41/43] ceph: fence the client if a split realm cannot be created
Date: Thu, 17 Dec 2026 17:59:53 +0100
Message-ID: <20261217165956.2732454-42-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9df597f16bf2..ce9e6597a47d 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1111,8 +1111,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

