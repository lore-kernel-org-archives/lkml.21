Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868313;
	b=Rn80oVyD0fVygltC1E0JFz79juidX1LZp2AcqvKMAPJ2Bcqtjp8NtNNGew8E7fF2j6sa
	 MxI3jRYS9hCT3yPlU2v5G5dk/Co/Zq01xl8VXjNgXiynE2/TIqVQgM9jQm38GY1zuRExx
	 hmy5VhaEZG3Ok5C0yOrdyiKlU/QzWrDebe//13BTqb7KCgti4ewjIOjj8fw1IqAr9DyOy
	 NJROnggOl/RDtXnD4cms+73wWRBq/Pxr4XJpiFvewQg6t6oDzWH5vUfDg6mZ7Tw2j4SEG
	 a0TCO6uO2xBh35XYf6v+//Ls+ZNaxnTWLCie5AxDRvsKBgvsZGox1vwhhkj0VdjUcHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
	b=YKL/LluLmACoJHA2tIGOkxmaVQKXkum4ag2osjq9gxbXBX3L7NARlM9dQbrvSZXMbnsW
	 7MmS8yplhVyeYJPR00o2+zIkqXmucOaZn7d5Voi2EJrmr8CFHSD0N7neJ4M3o6uX9pZ55
	 2HYVIYdbAqTtWFleVzQb56REv3rtKN63TUPxkPgKjVr1I2cEqXDd5yqS2fgw7fsb4m3nS
	 EgMXlj9/uEGfdotKUFa4KePWD3n+EF/KcogiDGWpCX7El3mml2auF/rLsDwWvbU6GrOrJ
	 XXTDewTEVW8jyTSE5bUUoUsTSI9tEXYMXGKlQurYjURcW/LuTZuq7Ohh1V9j4kZYohA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD4F606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD4F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so46227141fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:51:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868311; cv=none;
        d=google.com; s=arc-20260327;
        b=pQq3m5p1MCFHQQdwwyQR/Ij0dzqC5WqKjFKDgF341geTOWnucXDAtJClA+Ew4f4EGz
         B8fGVe1U4s58TMxFcIpZnkcEHcqASEiG0QBDzY1O7Nzj7W+pM08mSP+9uTwWlnrKjtad
         1cVyDlIzUkds5QCUnqT8VWtJHxgtn8FIRfKRD0yiZE6grrh8it/67DkW+JYI8Wu81/VM
         ZTWJl1e6ExlzbyGCqcJ5wOY25FTiKTwvSYopEzKz//DhNIS6ud/M48GGJt9MyW5z/LZd
         nW3rXdbyqfECSVWQiWsmHTxYBO5bihNfHC19kG46dKbtrUmC1hvJzInLLi5mh3fT3ujj
         DmxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        fh=Uz/7a0Og/BBCaR7ntR1pEGVabqS71M/8HLhLf39QJss=;
        b=B6aM1+fGby/SFcAtDIGWjLkIKtmCjSWivcWji29arcIk+KEdTDEqvPunA2FFSlLfYo
         0/Y+0TJZj8K305wbQOxTwVnn90N+3zJlUJcFuvlHn3tZXAkhvy20JmE0nZ0q1DlUhxXP
         BEGeQhgHOHYv6DcWigwKR7pciK+mxbTQJYv6gkFvjosTexAClYpR1KXFSpE9SUKeHjSM
         FXtqYhUkxYdzWxjq/Zg4ADAYNkeIVDuVsneQ8unNxElsLCuWfg9uvBKbVbIu2w/rFpyo
         +uwNNRxSjrkM6PSksh88liH32orpHtcWYr0xVu8POI7ZrQJaMHsHnn1jdmjNLQ06Sxb3
         4cBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868311; x=1798473111; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=ulT8vj1HqCd4l5f1+NwERTXQA2pTkVxC3h7DRrQFpH18XK/7K0SZcndME7s4YdHWrw
         r3HkQZIfy3YM2Rth3zpczPJjsNUT+9Ip3r/CafNa9L5Pxyg6yQEeL7XSEseSuhtfMNXF
         dlrN07RgtVRlzbeEto6jQgogUOEAkB7JytOrzMKSJ5hkRngnWOivn+jrqD4UPnuYL+/+
         czycvsyOZVDyEgc0QSVw+25atdU42UMoKEZFZHQ3+bRrdy5O+G75WjVXUJPfKwHDKgfT
         LJ/yqfVEt9rEwBE3sep5tk/tHO/U0ZHrDlgdFFTTqshBYhUBETGFyxG9/pakY/QDsuqq
         Br0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868311; x=1798473111;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=qNy312eejJB6Qhqs6rDMNilm4xLq8cJlJKDkk32bteDNrAu/RWDeH1NT13kValMGRQ
         vQkirEf2JEXUwpWPfm6opjAAn5Mi+T7rZ5rmFv7D8Oi9Mi0Kc2Nxd+Uqicj8NUETnmQZ
         R8sMsbQDi+7d9tW9wmM8Yh4uWDwceFT2Wiyuql2uqZ4qj7N+DUEOoiUK/lG/tZk7r0bI
         Jyih0pBX9tImLB8PA2KtNUOGnln7ZQmrdcRGW0ndIz4r9xUZxvbmfI1BgXEfcJSoOTNe
         L6ErSfST3eLBuyuJH35IYY3LeQWbMz4wpP31tK1NpDE7wQW1YQoKdpQwRVC4Bnopv59M
         g0/Q==
X-Forwarded-Encrypted: i=1; AL+hErFhuUAIALoitos+j0IlmR3SnrJG6QxwZrYcabGxKY496IHf9t/r6IQMhCnUxPRHTAC/b/5lDPqpcW5Ia9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmJKcm83vppyDtg7zxCxL98j63MY6PdgYwQyo8jdg76gDhYkeC
	JGdZckMJ57cRjIO6n1cBB0xa4XivCjloBDGaQtesDFZgesBARDrbWNanBecYEspKZmc9XHmA6EJ
	B9tRumWCIpjvimDiC1YNLMEl5fl+qsl4=
X-Gm-Gg: AZFdTZe8jqte5B5yxEEwMF4uOvFN0PYJl7ToTqaqEB7vHmIGME2f4Hw9kfIoh6ODenI
	bDwRcVF7C7smDH8QwwTy4CMv+kcmn6lydfNRhG4Lqh3eW79QVNydrklqpGU2Dzf8CwEaZmPRnMC
	IZX157d7+zW5DYHyMMGIpTpYGmSBZVF1FL4mHhEYethtAcOQUTt4LE68UokxlSY8ggrAn6REuyV
	4FSQ6fWN85ZVRWFhYZRufva21RyfjG09wYvsvN3aZOgckvBaq3UGSqbQife6039U5/WN/Sey5sj
	hibFdkk3jemoHs0J5pxYGRsVcYvhHy4/HZiUhL5FIl7UfedC3ezekW45aaNAqrFXX8CJfw+Xx9v
	K4ymqRrJf14/LVQUqWZ0+V563+3H9Hhx/abl2tGx0apiosS8+MeaVRjGqV7CZ0kLWfua0TC6ftO
	BB5mAMvx+KB00+Mw==
X-Received: by 2002:a05:651c:2128:b0:3b0:3707:1035 with SMTP id
 38308e7fff4ca-3be735d383cmr17085881fa.19.1797868310675; Mon, 21 Dec 2026
 07:51:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:51:39 -0500
X-Gm-Features: Aa3M54pyuPELdKFtSBSKB7mjlKxSMFnXQfn1haE0RhXE-HykFMttE_A8RwLyGOk
Message-ID: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
Subject: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The device reports the length of a DEV_PARTS_GET result. It can report
bytes that it did not write. The VFIO migration save file can then
return old page data or data from an earlier PRE_COPY result.

Clear each new buffer before the command. Clear a reused buffer after
a complete read. After each clear, map and unmap the buffer for
DMA_TO_DEVICE. This step puts the zeros in memory before a
DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
pages. Free final buffers after the read because they cannot be reused.

The submitted scatterlist can be larger than the size in the metadata.
Accept a result if it fits the submitted scatterlist. This lets a VF
grow its state during PRE_COPY. Keep the pointer to the marked last
entry while the driver counts the scatterlist capacity.

The Sashiko review identified the old page data. I built an x86_64
kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
passed. A device result that exceeded the submitted buffer returned
EIO. When the device wrote 16 bytes and reported 6000 bytes, the
remaining 5984 bytes were zero. I did not test physical virtio hardware
or a noncoherent system.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Clear new and reused buffers before the device writes a result.
- Sync zeros for DMA and yield between cleared pages.
- Free final buffers after the read.
- Accept results that fit the submitted scatterlist.
- Keep the marked last entry for the end-mark restore.
---
 drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/virtio/migrate.c
b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..cbe44df73 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -4,6 +4,8 @@
  */

 #include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/highmem.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
@@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        return ERR_PTR(ret);
 }

+/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
invalidates caches. */
+static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
+{
+       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
+       struct sg_page_iter sg_iter;
+       int ret;
+
+       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
+               clear_highpage(sg_page_iter_page(&sg_iter));
+               cond_resched();
+       }
+
+       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
+       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       if (ret)
+               return ret;
+       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       return 0;
+}
+
 static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
 {
+       if (virtiovf_clear_data_buffer(buf)) {
+               virtiovf_free_data_buffer(buf);
+               return;
+       }
+
        guard(mutex)(&buf->migf->list_lock);
        list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
 }
@@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        }
        mutex_unlock(&migf->list_lock);
        buf = virtiovf_alloc_data_buffer(migf, length);
+       if (!IS_ERR(buf)) {
+               int ret = virtiovf_clear_data_buffer(buf);
+
+               if (ret) {
+                       virtiovf_free_data_buffer(buf);
+                       buf = ERR_PTR(ret);
+               }
+       }

 found:
        while ((temp_buf = list_first_entry_or_null(&free_list,
@@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
virtiovf_data_buffer *vhca_buf,
        }

        if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
-               guard(mutex)(&vhca_buf->migf->list_lock);
-               list_del_init(&vhca_buf->buf_elm);
-               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
+               scoped_guard(mutex, &vhca_buf->migf->list_lock)
+                       list_del_init(&vhca_buf->buf_elm);
+               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
+                       virtiovf_free_data_buffer(vhca_buf);
+               else
+                       virtiovf_put_data_buffer(vhca_buf);
        }

        return done;
@@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
        struct virtiovf_data_buffer *header_buf;
        struct virtiovf_data_buffer *buf;
        bool unmark_end = false;
+       struct scatterlist *last_sg;
        struct scatterlist *sg;
+       u64 capacity = 0;
        unsigned int i;
        u32 res_size;
        int nent;
@@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
         */
        for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
                ;
+       last_sg = sg;

        if (!sg_is_last(sg)) {
                unmark_end = true;
                sg_mark_end(sg);
        }

+       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
+               capacity += sg->length;
+
        ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
                                             VIRTIO_RESOURCE_OBJ_DEV_PARTS,
                                             migf->obj_id,

VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
                                             buf->table.sgt.sgl, &res_size);
+
        /* Restore the original SG mark end */
        if (unmark_end)
-               sg_unmark_end(sg);
+               sg_unmark_end(last_sg);
        if (ret)
                goto out;
+       if (res_size > capacity) {
+               ret = -EIO;
+               goto out;
+       }

        buf->length = res_size;
        header_buf = virtiovf_get_data_buffer(migf,
--
2.43.0
