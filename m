Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231895;
	b=ZaYH9USAbjHC2uccer5qSSIXKsmqjzHb2xOWHD0g7TlpRXqzI0fTjHY/nMkNby9gB8FR
	 X0+P38cafB3AIjLxgAf9hsfiECvfzTtPr6Ne9u8B41+/yBdNxY59GOKgvsUfiw51cXjgZ
	 dgRPEqY93WtIhjOS8c0FvoTv8uL4w36Mdw/B90DvucI2j+Ss699lqTYUw4E6oYAuFRyWU
	 QphZ2BKlDpSloBGqParTARgxJPYeN55W21Z89bXGgD3l46g+BYVWoxrN4dkrH3KBIItvG
	 oECLHvazSwVNkkkxUf04JNtLqpqGIMyJMrddT3IE3f356lonho7JMgjYyI5AiKI5MDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
	b=PDpu7Hsw1YGpLudcMF0p4cqTy+erWlc1untVovhyuPatJTrQK61lCpkprHIIsLQSEV4L
	 Whq3upXCBvxxavdCXziiY/87jW8kwEqiUQTb1sNLjM1l56Zl5Pnq51XSYlR3ezOiALC90
	 5xqNu9eXj5YXh3CSWHMVHdUpZBsuVA9xKnbaes7vCZ2YltNa2QAlQVmICaeqEjIufVphd
	 KdMAjfDFISIx+ro2mQ10Xmb/JgMAjqMygR57JKsxhZkNmTzLexmYnmbyaqZCygVIFI8Z1
	 zBQZPhFZ4Mz5q+eH2Dkb2D5POGFQeQ5uTNp1vZ2qxxB8lOJNjzXDwWx9FteF0hbS6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C41606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C41606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bh+3OIxy
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1360657b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231895; x=1797836695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=Bh+3OIxyJMMt5Bm/Q47J0BZ1KyxE4tKLfv3JUnJYsJkxBLm8Qui/dG1JKXAB8CwOVW
         yWEGIJlCUwPQC5YSREUAhoRrY7iqFI70jvVl0VtJsrZ4g6f1zV7X6oZXQUXmgBMboqqD
         uuZny5CEzzJ4fFV1z016lbgykqkzLv0kX6s+yFsu73NdNrycrO1guipI4Mt4zDVMvkFx
         h8RfhWONAKC7afWV4fvqApTMVBrqwJtdXn2yAEik/U+k7CMuOFI/SkwWl3qfcwfqtl3V
         TVJ5h9gMUDfdzcC1GlKWgbYqmbeSMAuHw04LjJBf8ysNToia/GJQnaCM2IAaKjHWhEAG
         X69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231895; x=1797836695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hT9sThw+AIJadd4+vuegSqoJ6jchB8itQ+nyZBvPxYk=;
        b=PhKDQJXsy9Zv36Sh4UL6CEm/FxbGruEqGFSv9BhYz341uANFle8asX1m8ynU4DnxWy
         wvoqfZnzlaY/7ogQQuUEfpsDe3EjHN8ZXxqgl+D4ZpsiwRAYqTIU3ZfbhbJ0NL/e8b1I
         q2m5kBt5tJSnzsksMkFI+CxLd+IQD8zQhfP/jVg4uRPQtdG40ngRHGTuEePMGNVfo4ak
         hrJsFwu09iDAGoW0op0dKQSaowirjWXtNJgkNKR71uuwxFsa27O8LNtUT/qZhEFSyPOT
         B4MEu/25wJFRgZmkbBOOcgHcHtxPsaCmWbM21fapzEpkd8kya9xY3O14DYrin4lFEXPV
         RUgQ==
X-Forwarded-Encrypted: i=1; AL+hErGT8ELF/tZqSt3oXagRiiJYJc6ADGZop4n0hblO8TyxJaQDN2j9nkc7bCxen5yXTpRoVaOWBKlDTfPHaN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdzhdZpqnvDp0jv6uazZEAmUqJofNgz/i3EzDje7bjsTvvVuba
	kT/uRBd+vXPuL+f4JaQQljqNljK1e1L6Fn3SbIcuuO5p+YKkXE2xHTuE
X-Gm-Gg: AZFdTZcy9WZ8RgNXSwc4cDcjhCp4+vTWFuz508rXvnoKS1xbzZchQygJFQr/AEpVQVj
	3zyXk4IsqNHuNZdhkfApHpfIfMXCfN5EC440G8WydYouPUi1bW1VeGWVP9sMea5WrFUATsllMky
	BYdRasx3TR8HnIdbBdtTqidGauJBURE2OcQ2sqDbZWIEqCWBi3W/lCavkZVM53Ihxb+xfwMQkyp
	/hp1lGNCy9R1M46i78k3fldVc+BbMAo9aWQLKFc3enM4KaDtnxLCtS7x8/SMXNlsRLb5N2OoTLg
	5tIuX41vTeANJrmkuAEdLma4JGjViHHaOpASg6+KCfaJCWM0bvwc4XovSpXZZ6qKKuBM5N6oX85
	Cm0M6Qgh9XIATsKL1m/9lDYYuaY32RtsykpI0zvxOSjxjzbaBYDiECsU+1jUE/LSXD2zr0qwe1h
	4hIEHCxQkFKcSz995yb0YMvnP3EzVj0cIvsqHR4MlG1o9aPTH96rBcTJI2sWl7pB0I6hCbaMdJ3
	9UHmreneFRikkDBu//ynD5YLz15CyOMkgQ0ixNzUe+F3jMCFlkqdV4msBejW3qQ1/veXsLh3vk/
	XP7nrqu6n2O9xyVdyximq0wJkdU0ujiipA+a6VDtX+/CN9g=
X-Received: by 2002:a05:6a00:b47:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e984bdcbdamr3985028b3a.20.1797231894173;
        Sun, 13 Dec 2026 23:04:54 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d93828sm2708449b3a.31.2026.12.13.23.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:04:53 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Asias He <asias@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: reject duplicate tpgt entries
Date: Mon, 14 Dec 2026 07:04:10 +0000
Message-ID: <20261214070410.14505-1-physicalmtea@gmail.com>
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

Different configfs TPG names, such as tpgt_1 and tpgt_01, can resolve
to the same target ID. When both match an endpoint,
vhost_scsi_set_endpoint() overwrites the first TPG in vs_tpg[]. Cleanup
then misses that TPG, leaking its configfs dependency and leaving its
vhost_scsi pointer dangling after the device is released. A later LUN
link or unlink can access the freed device.

Creating tpgt_1 and tpgt_01, setting the endpoint, closing the vhost fd,
and linking a LUN to tpgt_1 reports:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

The object was allocated by vhost_scsi_open() and freed by
vhost_scsi_release().

Reject an occupied slot before taking the new TPG's configfs dependency,
and use the existing rollback path to undo earlier bindings.

Fixes: 4f7f46d32c98 ("tcm_vhost: Use vq->private_data to indicate if the endpoint is setup")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..d2548a7f2f7a 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2121,6 +2121,14 @@ vhost_scsi_set_endpoint(struct vhost_scs
 		tv_tport = tpg->tport;
 
 		if (!strcmp(tv_tport->tport_name, t->vhost_wwpn)) {
+			if (vs_tpg[tpg->tport_tpgt]) {
+				pr_warn("Duplicate vhost-scsi tpgt %u for %s\n",
+					tpg->tport_tpgt, tv_tport->tport_name);
+				mutex_unlock(&tpg->tv_tpg_mutex);
+				mutex_unlock(&vhost_scsi_mutex);
+				ret = -EEXIST;
+				goto undepend;
+			}
 			/*
 			 * In order to ensure individual vhost-scsi configfs
 			 * groups cannot be removed while in use by vhost ioctl,
-- 
2.34.1
