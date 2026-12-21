Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822495;
	b=E0petHIn842uIn16niKzPoBbiCB4nQCtgA90aD/jKWd1pZmj0+LKpeNffoCg6qrhpKIa
	 v3sr+JIOrd696TJk25aI8gAp55bXSqI+2b6hmcVIM9tKJHgbzKozt72lzh4oKO1NmvYj5
	 FJ2/PxKK0e6WnjL7PDldJyv4fnccTCMr1H+qtOiFGaV/LzULP+PTsMKFYJORNcVXAqQOe
	 8LbX60hqydumcrFT24n13eYk24ubhuqfBPdwC/LUif/y55u0ylVtbjJ924DwP+a6La7X0
	 lqtI4phIUCdagKE6Q0eRnbQ0e75Fz5pd5Pe+jZyH0ha9rwZdPZdrPGrEsw3cNdhCb0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
	b=cyiIbqdIJn6ULSCcBjUCrQmfeUd2IThYKdz9EXuXPMbvWk0y2YxyrCKglYiZ1aRrqN8k
	 FG0FYrY6NeCV4eAW5HNU6IhySnUGgwnNFxQcApPWYhx716xJmLdNeF+VG5X95Q+mUa9/e
	 wx5X4wkKXq/mn+9UqxqBaZ6SCFXOW5AjO7YnUQy3ITkTvfXj58ybux6nSZr1BVE/uehFV
	 jT5wHYWHDlJRvX5ZJS5lNP+KhPBydth5jp4sbMA4lFdzjD3r20IoG9i9J6m1w4r8opkju
	 QpO1vXllBtHqlXK/j3oGWm8LRyOLpznUl86oqwW2PP9Vb+zFgtXeMluCJvNcwwDXFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2YUDrE5;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA7606A68F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2YUDrE5
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b8fc7740fcso4691977b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822494; x=1798427294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=a2YUDrE5dOwblOoP41ZqN7OpdlCYDdMFfs0yOGIv1fXlj4UG3JBKJrgG+y8xMsiXin
         +MsAJiLQ3fcMokYq9kga4m4zVEsRslMwBw8ve6Wn1VApNNh7dyZcq7nzguIOgrXGGLYN
         m/n3xYxDgbTz/dkEJ+RTwS5ItDs2VmjIKppQPuj1+WKxHqDBAXerlKVN6NzQyikl1FAT
         wau8y4zeG7DHVkeZM+vEePqFC7l6CkZHHvwbAnFECjV/7qJK2M7cR3ZiKTf/mNOM4B9s
         zbqeMPuPGytw/zztP4d2t7L/936GBsNnRH+mmfMVb1yInLxkJ2m+IJkOhVdf2/T7Slfg
         neaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822494; x=1798427294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2D+Bx8H2Tw8b6kz0b1TNNvwnDfe5dEhG0fYtO2zEqhY=;
        b=Ni12M2zof9Z8qVMXRDjEmonGZq2+dBotMIkJjmKV3XOUszqK0SF9KAZ3zfUBaoIwGF
         c13328QRTqjyBE4CowRwAUeTMjw7pE6YpZpHCO0ucWaS2Fh3U7odOC5+U5EjOAYOKFRp
         fVyz7PqfAbgaVBn3FeIsrwto7qhsbHPezq/w1HLtVtDMzJJquhhzkAfsL2zYLNyxIvLF
         YZVyYh4CVuryERbOr7lYsTn/n4wTNThPQIXeZZXQ+dcuPF+9a3UqF1yPuGRadhaKgDEZ
         yPsfwNCGjoLjMIqRHo6AX8YTd9+LKC/0gtOBaX25/hl02xIm9PTzaTjE3cLlSAOBJvMZ
         awgw==
X-Forwarded-Encrypted: i=1; AL+hErENN+2/jvRoeY4sw5P2Ra1BlQcT8WWgSnq08Cefr6felQHc7KZa/3j2jQUYPx4LqelK9TWsOXk6yEgvucU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn4VgffN4hNpG+5iXv6HNs5rfOrfS080sRDWdWcAIVPKKTrG5T
	fymfohIv6ekGhTKBKZtUojcuKtYI3EaB13JmTPNQGwH5LdBKQ0PVGhvX
X-Gm-Gg: AZFdTZfnDl2tVlrtNrHDKHOTYDVIDUTrLv6rWe9A04ze4bg8QEtJLOopgHcp4kZqecG
	SbSilfbYwAH5AcR/IKAG9oOH/448NUL+AkdBl8fBRf5GR8N/1Ive3yfxP1WZYwlZzPnKdAaFDYl
	uvgFI59X2uTRSisheMpiFAIt10C3YK5SdzloiwVaiqyLLvWx0lfJQoTVsu+fIN+ns4Q00dVnaZ1
	Ydik4RE2+IkrxlYLOIMVoHPJyXZ9zqt0GFWZeO1jZCurqI9cqOLHDdTCgkTa5edyh+tyV5rKXtA
	o8PCoy8KKlsaNqWp2nLjhSV96Hm41KBMUD1icHXqF56DVX7KyDrmcJ1RCZORb7+fy9qp+sx+Wqt
	9byIf1fQR0XXqC/z9P+CLzYMd3ZJowLqAByXfnzOphrJIx+jJewaN36zKCHYJQda4LaYuZOQaDP
	njXAT3wHjvfDl0SR8uBnWromO/e3HpzFnW76il6ajPnCoLMEkMy5FmpSaRu/mWqW3URy1AihMNk
	ock9VAVQ5RP8gid3FVtmGw1YdmP/db0s2dgZ2zoxDTcd4MSq7qYYbCy5XN2+TGPvKG3MbNZxqcl
	xUyu5usvdtZ2OLRPHRa7oiBf8rk7eTJxHmZeYFo37bLZnJ+uhC+m4SgcNKm80DS9CejWw4wJC6m
	kS5NU71/5heLuOcsGi3SvnMIchig=
X-Received: by 2002:a05:690c:7108:b0:8b7:e433:180 with SMTP id 00721157ae682-8b8e4e3a5bbmr16701407b3.48.1797822494071;
        Sun, 20 Dec 2026 19:08:14 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm8437147b3.17.2026.12.20.19.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:13 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET
Date: Mon, 21 Dec 2026 03:08:09 +0000
Message-ID: <20261221030809.2623255-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030809.2623255-1-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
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

virtiovf_read_device_context_chunk() reads the device state with
DEV_PARTS_GET into a buffer that is not cleared and takes the state's
length from the used length the device reports. The pages come from
alloc_pages_bulk() without __GFP_ZERO, and in PRE_COPY a buffer read to
its end goes back to migf->avail_list and is reused as it is. A device
that writes only the start of its result but reports a longer length,
which the specification forbids, therefore makes the driver return to
the reader of the migration data fd the previous contents of newly
allocated pages, or the previous device state when the buffer is
reused. The length is chosen by the PF of the VF being migrated.

Before every DEV_PARTS_GET, clear the first ctx_size bytes, the state
size the device gave, and fail the read with -EIO if the device reports
more. Clearing only at allocation misses the reuse. This is enough on
its own: the previous patch bounds the result only by the submitted
buffers, which can be larger than ctx_size.

The stale page contents were pointed out by the Sashiko automated
review bot (link below).

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: the cost of clearing ctx_size bytes before every
DEV_PARTS_GET. The runs check that old contents are absent, not that
the unwritten bytes are zero. No physical device.

A device that reports more than the size it gave in the metadata now
fails the read with -EIO even if it wrote those bytes. I do not know
whether a correct device can grow its state between
DEV_PARTS_METADATA_GET and DEV_PARTS_GET during PRE_COPY. If it can, I
can clear the whole submitted buffer instead and drop this check.

Stable: this patch does not need the previous one. It applies to 7.3.y
as it is and to 6.18.y with offsets.

The test code and the logs are available on request.

 drivers/vfio/pci/virtio/migrate.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/vfio/pci/virtio/migrate.c b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..9a359c8f7 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -574,16 +574,32 @@ virtiovf_read_device_context_chunk(struct virtiovf_migration_file *migf,
 		sg_mark_end(sg);
 	}
 
+	/*
+	 * A device may write only a prefix while reporting a longer used length.
+	 * Clear every result range before submitting it, including recycled
+	 * buffers, so the unwritten suffix cannot expose prior contents.
+	 */
+	if (sg_zero_buffer(buf->table.sgt.sgl, nent, ctx_size, 0) != ctx_size) {
+		ret = -EIO;
+		goto restore_end;
+	}
+
 	ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
 					     VIRTIO_RESOURCE_OBJ_DEV_PARTS,
 					     migf->obj_id,
 					     VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
 					     buf->table.sgt.sgl, &res_size);
+
+restore_end:
 	/* Restore the original SG mark end */
 	if (unmark_end)
 		sg_unmark_end(sg);
 	if (ret)
 		goto out;
+	if (res_size > ctx_size) {
+		ret = -EIO;
+		goto out;
+	}
 
 	buf->length = res_size;
 	header_buf = virtiovf_get_data_buffer(migf,
-- 
2.43.0

