Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232099;
	b=QPAtAobarAUqh8R28P4AR8qEs02Y9XzJV7Xc0poW7YJjbu7VzWJ7E2i8K4zQk32+BCBk
	 hh+vJuAvZ9qkVHanASaPVneSrLgYi15SHNfQNhZYpyiFnTuHnF4cTXW88ZX3FZSOI5+vM
	 uxwbjBlvpgzm/9wOuKuo0Vu+Fp7P5J/Dt98r7w9ihzB0S1UHopTB0zYyLGS9GjkacbKOM
	 h8TzDh2yqJVAAkKTpff3PAqRMBujrA7RueDSV9zQd5nf7FmLvFbYeb6U0w/LyZHU27G8H
	 O1/4a9K5NJAoMfZfgOA5KFS18wIjkUvFM04pIK3YOi8ENah5meALYjhXKSNkdfdyh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
	b=0BJB/jT1z8PQAkMXzD7ZJogjq9hi2lFwzqB6hCbpQ44O1xKhWSojsvSClxbcRwoTf7sM
	 z9LWsV9LVYj+aFY0Sn/ojOd+MtuzaqEt+1xjz2heqR4d0efnwc5f13YX/ugtcvf3Io8vO
	 eewkH8rUNkI32tArvGQgeu+ERD5ebLIp0ZNrfo1UVktj5zRqij0u541HqWSAyoCkcx7Yf
	 /N+bBir26Yw60QPInQv55KjXZeEWJ+fcP6JroQw/RiX5mUW986flQhpmGV8XcziEJ0YC3
	 X11QYNbUuVV+gAzSItgJL++Dy0Hc0hkmwkSG04HUTh0aklXkvzMG2oM8L02S/7dIN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638CE606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638CE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FOue8Vg
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03eeda984so16257805ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232098; x=1797836898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=0FOue8Vg5bnzA5jrSdW13zoFuFA1A46i9hFrEAhldCahNcXfgIt0khda3s7U1GTeLc
         xAtPG8zF5LmghjGVWVURD/rzeW0gMTNdLwVZtPLuuJ0qEf2UCFP6SZlIMUkVQXDss+nr
         cgtXupOwkds06I1eyCQhT39HEmsJNtvnwqX+NfOtQrymjBRttzOHJLQB7Pf6Z5ykzcBb
         RQXY/dDMd7iNJyttgmiGUrSVdShub2zyCVcGAZR+1llA7OI4BoxN+jVjQVnaxZw97nDg
         +yGHrTSMbG75/6wHf0K8fvMT+x/CRNTwElP6Z3bDFl9I29fgAXi1cFx8tAXiKw24W/9q
         5+UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232098; x=1797836898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8HMglPRQwQTo10ynLnlipFCHHpOEPg3I16JgtW9w3s=;
        b=NnuXDheCr1vv+HMSL4BdHct7zlHPueqllcaGhXpa/2Mjri9Ew1OBUIODVPFkpZ2IGG
         mMOM7Wg1o+/xAfwpjspMUMRQtedH+BCOG3KwtDe0tLfh43+Y/Fe+cOWMfvqUdC8PIUPE
         R9dqoLz365xe4us24zAVkb3ed/nlORJmF6m2vKtfFHpiFCYnnINKahsgzlA1axU8uyjQ
         MJrEucsYIdfxmhws39/+ATio8rRTnwDOFGPLHlqlPpC7DhEUJaH46emACBdHZsoWWmBz
         kV6i0QOE78q3iDpZCzoqMuSq+9vUODkWTLsIYQrTZFDSEsBqPH25TR61T7xfCLwJiRb4
         luNw==
X-Forwarded-Encrypted: i=1; AL+hErGmA6SrDBsm1MzXQTHa3RL/eoXWRjimX7WcW98D47T5//2PtLIiO6H/QP+TFj1JJvvstCXYQQweYTc1ia0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKDEGJHBHYHN8yeKzOkQAgdXeesHowAy8LyFCSUM9UBQeuCffZ
	dvzpB28nGXRrIc0sZdLEYPWH3LZHTGlQ9Heh9+semZ0StM/XBJb0ivhU
X-Gm-Gg: AZFdTZenMQWP68h1TUDLCNdEQbRkY4jXq5XhTDsXJT7b8YEs5OvcXfgaGYSkAaace+B
	9Sq2mQgDzJtK6/MiTggPWS45O6zB8VnzxZ0Vt1liDz9/IzYjQy38KdQh6upddpim84K4Vx5RWbT
	LAJeL9Q/0QGRt+4a4X4dge581elzCS8DGexyuYu7i9PnX2V+M4r7XZL9rILhZtGjBoD+KL9anHX
	af41GnE2MO6QH62OdPYrm3R2AvwEQBZ0SS2B1pPcNenrDtIZnEwt0h+JmKJhgGW0ZlbDdbVQdaX
	+EWX9gVZX/QLhNWmkPf6XZ0jtzcKu0ddc6APw9n9byNjGMTZWuVidh5asuuv8mSt2QopguPFf12
	5TP5Qqpu1vRTXtrH5D6Hxjb5zF6SA7MWYgEAnuYiUTvmrtKODtXIm8S21i1wubxppMnCkCwsObF
	WaTWEIhy5oPS4kzj3glZ3VfUXQWq9qvhBYSeT03ezxtrbv73bIFeQ2GnvexFF5QH++M2F/u8Ccb
	Ftfw43k+QXKA5r3QLAt/wwp3KOUMt+zfxZR5+JuErRzBf5LIkgum3TU/Q5WAeujmm7aHELfc6UG
	UPuv0Xd2/nm6Jc+cip8BFIP85g==
X-Received: by 2002:a17:903:289:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f4a929a2efmr45226405ad.14.1797232097234;
        Sun, 13 Dec 2026 23:08:17 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba958sm33761985ad.76.2026.12.13.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:16 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Mike Christie <michael.christie@oracle.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost-scsi: require NUL-terminated vhost_wwpn in endpoint ioctls
Date: Mon, 14 Dec 2026 07:07:32 +0000
Message-ID: <20261214070733.14714-1-physicalmtea@gmail.com>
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

The endpoint ioctls pass vhost_wwpn to strcmp() and string formatting
without checking for a NUL terminator. A name can extend into the
following vhost_tpgt field and match a configfs target name longer than
the vhost_wwpn array. SET_ENDPOINT then saves an unterminated name.

On release, that saved name can fail to match the target, causing
vhost_scsi_clear_endpoint() to return before clearing the TPG's
vhost_scsi pointer. The device is still freed, leaving a dangling
pointer that LUN link and unlink callbacks can dereference.

SET_ENDPOINT accepted a non-NUL 224-byte WWPN. Closing the fd and
linking a LUN then reported:

  BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
    vhost_scsi_port_link
    target_fabric_port_link
    configfs_symlink

During release, t.vhost_tpgt was 0, so cleanup's strcmp() failed to
match the target name.  The object was allocated by vhost_scsi_open()
and freed by vhost_scsi_release().

Reject SET_ENDPOINT and CLEAR_ENDPOINT requests without a NUL byte in
vhost_wwpn. This also ensures the saved name and the copy used during
release are terminated.

Fixes: 057cbf49a1f0 ("tcm_vhost: Initial merge for vhost level target fabric driver")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/vhost/scsi.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7a7..cfba2dc749d7 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2477,6 +2477,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_set_endpoint(vs, &backend);
 	case VHOST_SCSI_CLEAR_ENDPOINT:
@@ -2484,6 +2487,9 @@ vhost_scsi_ioctl(struct file *f,
 			return -EFAULT;
 		if (backend.reserved != 0)
 			return -EOPNOTSUPP;
+		if (!memchr(backend.vhost_wwpn, '\0',
+			    sizeof(backend.vhost_wwpn)))
+			return -EINVAL;
 
 		return vhost_scsi_clear_endpoint(vs, &backend);
 	case VHOST_SCSI_GET_ABI_VERSION:
-- 
2.34.1
