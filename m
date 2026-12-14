Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232437;
	b=G//3NCKOBqAAfuEdhiaK+EhCPzWxW08igTdEfQsk/7nbsZJQxemJyOoAQ4KCi01JDe4K
	 PkSiztG/hUuItdDLckVnWGXOWbl/opY1kBpIkVxpEf73X+vpswJK52EEd4/mY7xkQ6e3Y
	 jCXpo9v4i6lUIcZfVT5tvnO055CZQ/YzdosgB2XMRpvsSlMtwTEeL4hfnQHVGd9eZXE46
	 40akQhyXvsLJ8sUC5wR+73MatF9L5ryM4ZHIaexWaJXu7Wc/X9QGNXRCXgH6OP6kturlw
	 5rtdSKg+u2LhKBW+pFx7dPCbnkn57quuw3N257kU3SoyVUS30/3ALVCdh0ickLl9VwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
	b=iyOsSR5fsq3VkwNCxb5kwcFCr7+JhGYZf6w5XzczYNhxHnHM1gjQ7ScEOFo7CAikxLML
	 EXdvUjnbGevYoGpHUGRnMFud71x9Sm6LaX1awJvwQCistXQouix98R0YYXqokD81mGwv2
	 gnq/BSsuLovvqvjKamlcZz68NJxEOVz4w+Q+TldHMX2pEDmEnERl8yee0SIMNtan24cA8
	 WIuTcmJOdl1/iKv+RhcUcn5bCP8lmjhps7WhUn+1+WOZ41hb6WMXIXUIG1jYUYY2qz3Wt
	 yYVE/lGwelgk2tTIMs3qxdz8SEAXZa86BDi6SGLMVzeBCCjZjmm+idGiaeZRuRoB0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E74606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E74606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUAYv4El
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2078913a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232437; x=1797837237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=xUAYv4ElHciuVjJzOA4OlSrLBpcd1IOonofwGLZnYD7hpZqD0I1DmmTf9mpw4fOxC1
         uy2pn7SwcxFIvrgUHatsqPKSsBvi8eYB05/s0eOuJOlMwVXd2znrZfbmeslVkujQP7F0
         Ep7rafBEP6jeEWFRNUeSPPn8cVbOkrmRJ2h5IvN1oM2D/EccNtLlOOj57Qcmk29Z9zoX
         laKHvpWE3ck+mHae0QJ2K9r6yZ+38Larft9MNNMkHwRSiKAMmqlQL9d81S1oJ01QIZls
         fXC+h9houxVWuuqzZMqjVhdl9O21IJ7FJX7TJSsWdo7fKjmjUKevcpYrED59oCDWQEw0
         otIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232437; x=1797837237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lC1awUuLawY2nI5kYJ5TMP+RhcUBXa+pGSqzpb5spfI=;
        b=KuIKYdfPKa7/dNrF7djNVubFhT+OtbTsozIUQZt6S8K0thsKerb2sEMY1PB06vUhqP
         19wPIRbRLoGjXmerjVavjd63hfzu3HMSi71XDGIcWzKBZsMWitX2HIVGOiBx/mZTFF30
         iX31KjUKHjIJ0CMdT005A+p19cfKz4JBW6yiL8dNuaBm8qx7hHlvoQOER3rlsFkm6WSq
         G1p/SZjM3j5vZ9RLWyH+8oHfp95OVeyit7tgqp24u6FAfzT+Qe0VJ29Z+IW8FR+6duqb
         OSg53D07KZBX2PAhkpZ92oTzcuGQKxTsyY8i1rIguwpA7D76/k1Ed+U+aI3OZurvOE3P
         WogA==
X-Forwarded-Encrypted: i=1; AL+hErH52k9+SKnGVLMZzUR8W2oavC6E+vTALdJp3RPGVL0xFkEuqijLk/96wNk7MP22UNgbq87bIoPvA4UeyAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yFzx82SoBBXE2+Nhg+z33NIUaspx6VXO8oS56XGPkHefP7JuN
	kDEKBjCSTTg4QXd3TO2ueLk3T/cIbjJ4oOGfvvzbjr8qRHerlhYB7TMj2RYMMVtL
X-Gm-Gg: AZFdTZfSPQuzW+d+poJEQJ3B5iXkpQb7wbWOdHg70fQKlvbkYuymgt0r54IJyeYregK
	6tQkr0ch30UxhiUq0id449iS8kMMZzHyFr3xyVwcPRSaLSj8QQtrWLm1M3u+JmBvdfOvAFR/8aG
	oZlMO5pF/wA/mJ0f6HAF1GZrCuTmscCa82XQm1PHXEfcuHzkhdvhVkFTjrF/SMH+trDSucd0Qm0
	hMKmMS8eZJ+ZDRhbxqp79JfMqdzYtb1OaHfXneZ97FlLAbGWfSTc5kkYL/k0kFApy2NGF+IhpJ5
	d97Ez6iozfODyKDA/JzZrJqJjTrD8gJjht6VWKfMFqJg/bbrxHx02M5rPMP317IhSV1Q1zgXAh3
	aYMgBmkHgSvfUYWCjJUtAtQzlqZLkEKdjJS/FUWx2R1Nf3j3TkiOVdg8n0GJHGo+Gcb0IZMwtXb
	W85Ab1SL/PMKqkBYYU30OQHq+v6GeuMOQef2ceX0X0U8/lxL8wwEZ+agRM2KAXNXoZ6qw4wrfMZ
	Aji3+8WbW38XUt4bl2fAVXrkplpEkwcq/IqMUGvZ46N6wKAEDhz4tc1hqjEgl5yRk89upNJMvi/
	O8v9cKMVCeJbVX+BUVJOHDlC/zk=
X-Received: by 2002:a05:6372:45ae:b0:3eb:affa:32c9 with SMTP id adf61e73a8af0-4233b54e7abmr4739786637.0.1797232436226;
        Sun, 13 Dec 2026 23:13:56 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbe43d4sm2546760a12.20.2026.12.13.23.13.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:13:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: avoid empty entries in the bounce SGL
Date: Mon, 14 Dec 2026 07:13:12 +0000
Message-ID: <20261214071312.15129-1-physicalmtea@gmail.com>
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

The misaligned I/O fallback packs data into bounce pages, so it may
need fewer entries than the scatterlist allocated for the guest iovecs.
vhost_scsi_copy_iov_to_sgl() still fills the entire table, allocating
unused pages and passing trailing zero-length entries to the backend.
With iblock, those entries trigger a warning in bio_add_page().

A 512-byte WRITE(10) split across 257 misaligned data descriptors
completed with response 0x00 and triggered:

  WARNING: block/bio.c:1052 at bio_add_page+0x1f8/0x3e0
  Call Trace:
   iblock_execute_rw+0x3f5/0x7d0 [target_core_iblock]
   ...
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   ...
   target_queued_submit_work+0x56/0x160 [target_core_mod]
   ...

When the bounce buffer needs fewer entries, reallocate the SGL to match
its page count before filling it. This also puts the end marker after
the last data entry for target helpers that walk the list with sg_next().

Fixes: 5ced58bfa132 ("vhost-scsi: Fix alignment handling with windows")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..1a8582a3ca41 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1090,10 +1090,26 @@ vhost_scsi_mapal(struct vhost_scsi *vs,
 
 	ret = vhost_scsi_map_iov_to_sgl(cmd, data_iter, &cmd->table,
 					cmd->tvc_sgl_count, false);
-	if (ret == -EINVAL)
+	if (ret == -EINVAL) {
+		unsigned int bounce_sgls =
+			DIV_ROUND_UP(iov_iter_count(data_iter), PAGE_SIZE);
+
+		if (bounce_sgls < cmd->tvc_sgl_count) {
+			sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
+			cmd->table.sgl = cmd->sgl;
+			ret = sg_alloc_table_chained(&cmd->table, bounce_sgls,
+						     cmd->table.sgl,
+						     vs->inline_sg_cnt);
+			if (ret) {
+				cmd->tvc_sgl_count = 0;
+				return ret;
+			}
+			cmd->tvc_sgl_count = bounce_sgls;
+		}
 		ret = vhost_scsi_copy_iov_to_sgl(cmd, data_iter, &cmd->table,
 						 cmd->tvc_sgl_count, data_dir);
+	}
 	if (ret < 0) {
 		sg_free_table_chained(&cmd->table, vs->inline_sg_cnt);
 		cmd->tvc_sgl_count = 0;
 		return ret;
-- 
2.34.1
