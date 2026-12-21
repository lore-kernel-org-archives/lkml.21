Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822487;
	b=IY00ygbbk4c0B3UdVOG3lik7oVMfWOMel11qNtRM9aA3JqG2qt533bn0I0nYjL80rNNe
	 zI0+NpXjy76c/BPQK7Dcsv4bKAeIg9mknwzOdgqF72rl+C3oioMSLxYFOON0QGXIb/stk
	 7cny99c3U0s8n9BbxqKIUAIism15sMWGj6/z1a+//Dh4KEp5Ei0QBNS7KM3sSsb4Fy9fK
	 efSR2oLvs7HeJnqGt68US8DCq6RJzAalDc6i7mI3wdJggisTCS7ZI+q+qkVxT05xEcXfu
	 A+/4khQDxsh+Sy/9uoSBsjrymvfmGKMQsHHibmyQw64Dyo1oFC5JQtSFaD8HvuAU+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
	b=4YIVDbkum7hwsawIyRRjisu/n8SVj6LuN46Fc5vvG6/Fye3sumVIErpO27ob7iQg4T5e
	 Bs8uEKYuJnutoHBbnVRlzEPNymmHyYSEAuQpq28jFml+T3dr/ADJp16QgK9M4WqzXu/LQ
	 SMiWKK9x8IERtXIPP/J63Kbq3s5/StXcEOaoEOrpNsxynGu1HXVTyNVvm8Mka2IaoGjpb
	 9kDCWnrhQErz0Y1MiXenj9jzMdKGY/94B9tZkHNsQPaZXOz3+FQyGYkDhiEOAjzZBortN
	 LM7BSkBT4EIIGZLMK/9VGIlQwvrdhtQbIcmipShiYv0ukWsgv3VFuju2Xx4IQq22Gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9rxvham;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2AE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9rxvham
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b903d98bf6so3066737b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822486; x=1798427286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=o9rxvhamVBmFNwa54yl29+TfKwlnPDTCXdg0UUrPtihf2ytWT3ysa4CRltOooPXqee
         ff0iT/3hROfMCEyXcFoG9hOvajxrc/hIVqWqFFHnRI1CqKr3hNuK5QPnRcNPxUBPaXSs
         3txzfQhOwa7KhfpuOKUn7LKeBEEBgsAs2ta8kBunDitTLeOgPWGlBwee/iLHl/yO0X6o
         K8WHpRE2miJ6TWC5lPxyOijMjOVB/xny8flLwcA3HHsQTg17h/OQFuhaE9tmeCBl5jV4
         ErOOPLhqiD5cuiVJ6HyQ0z+nmBO8gsZ6bLSkT1y/2fwK2FNPsebOXfh9kqqL68sd7JHM
         fHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822486; x=1798427286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sl0d6F3Fgmh4Xih5pcdXoVg3Yi9aYR/z4G780UUzhXw=;
        b=w89vMFcwqIrQTJVGm87Kryn/mpnqz57A+jEuIWfwJe1oINIlcSNpUfw6rTy2Ls00Wq
         bD9gPPzSw/cD7aVq+4NSENCPyaexoEwjTzqGH+HyhHCQ1jgB+F5jLeO2zb7jUG4iss/y
         nvs9mehhATxC6PcsmXIkrGmUojN0s2d59tWprV2/jdWMjPFNjgCgx00fGiHhav89U9/v
         XBg7q8kXMTjsSrf0X9M4b6utKnuoObtE3ZzIfMuIlQHGikS+gl7KITilrPOkpmYJFUAF
         g/dbG0VW4vsoo8upnkNx8BTDGoe5ZLnfKNwo3OIrVMMAWLE6Fe9HjloRjOkbCHhIZ/KC
         cM0Q==
X-Forwarded-Encrypted: i=1; AL+hErHz+C+XZgR7IUA12GyJ02fmGfNFT9ROx5CYe+HDtiTvUPJhPrghTEYIIgqoE8O9TKFIoaKV7Lfppc4fU2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8fDectgVCFV+YkZpHG/AVKLitUzpqUzaYTM0zChtabfDqcFRs
	j+Iwu2fIkDF0m4VKyj3NkbK6Gnc57z2RGxYb5Lsl1DVG8YHDUYPZFIof
X-Gm-Gg: AZFdTZfMpC6izQf4OXlnRfGfxXlvKIYVLNChghn//z25fPCTkYARm742NM0TYhAntte
	hNbK8yuFwMTKlerAuBg2pE+rK3KzYUcbp35PhHtOmWUrcO3wYriq/issq0vDXdqtS0WhuBE6AJK
	O+C8tIQgT4hV5JbrbmZIlrXz3M6n2ZDOzR+ST+Wa+iwTNDp+Sj6gHRCokSPhsUBqnS8cAdZBvBk
	brbXRBttiP51GJRUGLNxSZFgzEcCXQkdDaBZKfzXeGBZwg0lJb3FklvQZCm3yki+H8IeQ9P3vhL
	170ZYDk6Nsp0FIP43HRsyCABshsTRU42X4W64JpAuUaQGs72t1vL5vtalGmJu3onI6K8GREBmda
	vPJK6QxDtdkgtUNZ1MMXtR01wisTbSPS22ysrQLG9EFgjHTME4faCX0YI5aTE8hCswCxmbmDucs
	ZLzMZCAnvstUkY2F0k3jJ4PGL9/SL0PfJ/kPkcPVzHgOLXw92R44NseCKlnRQneC/4ZyxuZTD/N
	46q/RppHXaW4rjoHr73GSyhOR85D8ALTKSrS6cP222gmD9ONKOKC34Edo6zV7+PSGouD0Ha4747
	b4t8BeiTThTei3rQOZU5h2jRPJAN8VXvPD1w9P08QZpnoWeGIUZinMpMc95cCSd8nwGd8yMvDyU
	+1UrCTA==
X-Received: by 2002:a05:690c:a401:10b0:8b8:fd84:4e59 with SMTP id 00721157ae682-8b8fd84532bmr3778767b3.51.1797822486490;
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e84891sm28032177b3.16.2026.12.20.19.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:06 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] virtio-pci: Return -EINVAL for a reserved admin command status
Date: Mon, 21 Dec 2026 03:08:05 +0000
Message-ID: <20261221030805.2622669-1-jameswidner2@gmail.com>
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

vp_modern_admin_cmd_exec() returns -status for an admin command that
completes with a status other than VIRTIO_ADMIN_STATUS_OK. The status
is a 16-bit value chosen by the device, here the PF that owns the admin
virtqueue, and above MAX_ERRNO -status is not an error code.

The virtio VFIO migration driver passes it to ERR_PTR(). With status
0x8000 for VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE, IS_ERR() is false and
virtiovf_pci_step_device_state_locked() uses ERR_PTR(-0x8000) as a
pointer in the VFIO_DEVICE_FEATURE ioctl that moves the VF from STOP to
RESUMING:

  BUG: unable to handle page fault for address: ffffffffffff8000

Only reserved values above 4095 fault. By reading, a reserved value
from 1 to 4095 comes back as an error code with the wrong meaning.

Return the matching errno for the six statuses the specification
defines, using new uapi names with the specification's numbers (on
Alpha, EAGAIN is 35), and -EINVAL for every other value, as the
specification requires for a reserved status.

Status 0x8000 faulted the mainline head of 19 December 2026 in a QEMU
guest with an emulated PF/VF and a test device model, and returned
EINVAL with this patch; status 22 returned EINVAL on both. Not run on
hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 92792ac752aa ("virtio-pci: Introduce admin command sending function")
Cc: stable@vger.kernel.org # 6.8+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Not tested: status values other than 0x8000 and 22; the save and
mode-set transitions, which by reading pass the value to ERR_PTR() in
the same way; a build for Alpha. The runs were on mainline
a7074f67f842; the two files changed here are the same there as on
f9a8dc781b30.

Stable: the negated status is returned from v6.8 on; the page fault
needs the migration driver, in v6.13 and later.

This patch is independent of the series "virtio: Do not trust the
admin command result length" and applies with or without it.

The test code and the logs are available on request.

 drivers/virtio/virtio_pci_modern.c | 28 +++++++++++++++++++++++++++-
 include/uapi/linux/virtio_pci.h    |  6 ++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130..5b3a4fd77 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -123,6 +123,32 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
 	return -EIO;
 }
 
+/*
+ * The device chooses the status. The virtio specification fixes the numbers of
+ * its error statuses; they match the generic errno values, but errno values
+ * differ between architectures, so translate each one. A reserved value must
+ * be handled like VIRTIO_ADMIN_STATUS_EINVAL, and callers turn the result into
+ * an ERR_PTR(), so never return a value outside the errno range.
+ */
+static int vp_admin_status_to_errno(u16 status)
+{
+	switch (status) {
+	case VIRTIO_ADMIN_STATUS_ENXIO:
+		return -ENXIO;
+	case VIRTIO_ADMIN_STATUS_EAGAIN:
+		return -EAGAIN;
+	case VIRTIO_ADMIN_STATUS_ENOMEM:
+		return -ENOMEM;
+	case VIRTIO_ADMIN_STATUS_EBUSY:
+		return -EBUSY;
+	case VIRTIO_ADMIN_STATUS_ENOSPC:
+		return -ENOSPC;
+	case VIRTIO_ADMIN_STATUS_EINVAL:
+	default:
+		return -EINVAL;
+	}
+}
+
 int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 			     struct virtio_admin_cmd *cmd)
 {
@@ -185,7 +211,7 @@ int vp_modern_admin_cmd_exec(struct virtio_device *vdev,
 		dev_err(&vdev->dev,
 			"admin command error: status(%#x) qualifier(%#x)\n",
 			status, le16_to_cpu(va_status->status_qualifier));
-		ret = -status;
+		ret = vp_admin_status_to_errno(status);
 	}
 
 err_cmd_exec:
diff --git a/include/uapi/linux/virtio_pci.h b/include/uapi/linux/virtio_pci.h
index e732e3456..88dab3db0 100644
--- a/include/uapi/linux/virtio_pci.h
+++ b/include/uapi/linux/virtio_pci.h
@@ -240,6 +240,12 @@ struct virtio_pci_cfg_cap {
 
 /* Admin command status. */
 #define VIRTIO_ADMIN_STATUS_OK		0
+#define VIRTIO_ADMIN_STATUS_ENXIO	6
+#define VIRTIO_ADMIN_STATUS_EAGAIN	11
+#define VIRTIO_ADMIN_STATUS_ENOMEM	12
+#define VIRTIO_ADMIN_STATUS_EBUSY	16
+#define VIRTIO_ADMIN_STATUS_EINVAL	22
+#define VIRTIO_ADMIN_STATUS_ENOSPC	28
 
 /* Admin command opcode. */
 #define VIRTIO_ADMIN_CMD_LIST_QUERY	0x0

base-commit: f9a8dc781b306222ea9e46d9128d067befdded7b
-- 
2.43.0

