Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578604;
	b=HtoM58oR9j1JOLthYmEI3ZkAQv+uczYLnLOQxLK38hyT0FwzEAoeq6I1A0XX8F1GiVFf
	 I3gBlQFUousPhZX5WwxMwrqSeVOw3skxsA4F2mQKQDGrgmTOx8mzgsiINCVohLZ+h2FXs
	 TdVhEiDZn77/kfLu3sn3v2cf0rouWHeVW3gHu2lY16Mn6DVYo8DxW2cN47q8GJZsA1+3O
	 KnbvJ1Gs0TqKq+F3POvE176OTH/IRKR/tvlqhrbkLVCFmXKNU/agSznzaKeH9/0thl3V3
	 dERaQr/YgvNuypqWzIDraG2p8ogV0qwf5z98KWLdn/IKP2FR2S7sfQsz5hSylRGJmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N0+3D13UGuLrsHxHyQtBnueTuCmk7eoIun306a9cVHY=;
	b=34nWK1HWi2HkYWpyvdSFusCN1MqE3MwEsTiMlp3RxT+AtM82hf+aT1wMwXy4UhFkdVni
	 csJm/zL0uefeRT2T1vkTBtns0ZWCYHADNarl0DgGdqWpAmna9bLXARJFHyTI+SxgcqudF
	 LWiKD6vpHOnzKWEifUUHiChxOkhKFtfzJ8ZjwdGhfmpiSfeO/BdgLfWefHnNtAVUs3UGs
	 bxg0l7bVJ4DFVhn6/qFOeO0/3Y7QOk34bSRlYxTq/HxyhCUGcRMieUKUQs6NA6go/l+/A
	 aLVjIRWFouXUtdkpaHytZnWFd+OUIcf2teX+NV1AI4rwiRPNSkLqqSv6qoCztk/aC/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpElZUOX;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04053606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04053606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpElZUOX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so918815a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578603; x=1798183403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N0+3D13UGuLrsHxHyQtBnueTuCmk7eoIun306a9cVHY=;
        b=vpElZUOXTfRGzLmN4iPTd8Iv9NUoa1kf0gCOzfJfHpAa6HGb9U1ix2Cp7nV7SZxCSO
         qoDhSYUmbvYDtfB2zYUQ4mpMlXof9zYDlFS9VvPzVCr7MTGQbH48hbd/BCOl3fYXk4Iw
         H/9cXtHUuWduuVV4DMNBZ7L1zyxFyVTzvTbYfBaPrab1307mLcooBC7cydWI6CyJz1nb
         +MYkEP/hSLHQdmlC9Ibus7imjNg9odqR1aJO1QzwhKv+GF1guENKltYUoyehWlj14+60
         qcIsulnR8OIJeZozpTmd1fKy+SZziGt4fFci/sw+lDz3ApIDmZS1TbQVYjyEaV7Yj4TP
         m/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578603; x=1798183403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0+3D13UGuLrsHxHyQtBnueTuCmk7eoIun306a9cVHY=;
        b=zSMev+j+q5TEkmtOBUj36aSdMcRTM6Pt1EbTk7HM5GxR1GDWn6Dsg9k849qbcmjeFx
         ZKTKc2unFlzuXgNuYenA+msPu2mhBJYX7gc+U8Z5+9632RhwYN/SO5FqcTRl7w1iBsqF
         HBpxnv+hBQAHA27giPV8MjrQExhZQJme5mGj+6Py6ahkKKA873U4l1N7K8ltdqAvaMru
         fJcQsFki+356wo9Fn1wuuqOpr6EvCyO+q1V5aOabuPOBu75uNM2ZzTQalG7WChPMPSHb
         T46ZvG4B1NDoWpaPYW3zzcKWN0JXrJ/QjtW7tC/vTDqjAp7ZzHs2O/QvUh5HCBId026i
         YBWA==
X-Gm-Message-State: AB4q+uEyQKU0ae66iWMWfOI/H4AQvpqVwp+xizOmWrqG9Xu5/Jefq+Wj
	GCTYEnmvMtnR9KXbuKXYbmtZmBRJa45OIYZ44KG/kJzfbw2Te/T6VeZcnQDa2Y1tLww=
X-Gm-Gg: AZFdTZc8QBgGfVz/AAdLdidA2N6mVZwQngUdDxKcZI3pUMPgI1H9ZEkNsZamb/A509t
	d9qyYNtHLxLsAQbiYNAY4IBb0jvKGJXy66qQQzzRxljMuHiV8TEFNwUOCMp+XhVvfWFgpTW4Kvf
	C+FOEA42anoQBwbZ81howoXOA3aEVfzLFU1YsmMMBxP8RX+UDJt32Nh2aNtNZ4HZ08GsYrYDhLX
	CxFmPPfonpBm+3z3TCUSjD1bLkJT76mo/nU/+A3tYlQdmioymtesP+zshrEbwMel2MPtfOx2qEH
	Di0vtDMzt+/f0w5V8QTr4NYxAqq7G0kSE0VpZYQDc2VXKwB7uOrwwy+l7uQHII0E7beSLD9Gziy
	b2e8HWcqFjBaKXRkfbeR7VGigNk736SGO4yO8a6J9+il2Fdw+s+CYYbTErKhfCORN8OrF/9G+tG
	NNnK5tjt1Dm1YNIT7dMvRP4A0JRQmBmBFYCxkEH64PVpi5nB54uBtFRPVkp6dSMnQD1jvm0jKqS
	atd1eUDkOl0QYYfkf2lHDBhxwT/GQSG5qRb4sjrdhvNlrQ61bNahm4kVuDSUBCFoaVpUTLc+Omp
	SQRqeG16+WX3VFLIzFoaP9fH2Q3I+JPUMOuacAG1V9h4eJ/hVK99+666mQF3EECMfTQqE3eWvSQ
	bHxIV67VDL8TAsghJdizWRCjVq2FRYipuKp6N1ftlzJlQ4KLmH697N6mldZQk9jhJVldrH2quD7
	e5CUlUqhmUvkwRuQ==
X-Received: by 2002:a17:90b:562f:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3b9701712c0mr3669468a91.28.1797578603112;
        Thu, 17 Dec 2026 23:23:23 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm19466009a91.17.2026.12.17.23.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:22 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Dave Penkler <dpenkler@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] gpib: protect default board handle and fix is_board refcounting
Date: Fri, 18 Dec 2026 15:23:18 +0800
Message-Id: <20261218072318.3168442-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

init_gpib_file_private() allocates descriptors[0] as the permanent
default board descriptor (is_board = 1, pad = 0, sad = -1) without
taking a board->device_list reference.  Both autospoll_ioctl() and
ibclose() rely on descriptors[0] remaining valid until
cleanup_open_devices(), and cleanup_open_devices() only calls
decrement_open_device_count() when desc->is_board == 0.

However, close_dev_ioctl() neither rejects handle 0 nor checks
desc->is_board before calling decrement_open_device_count().  Closing
handle 0 frees descriptors[0] (causing a NULL dereference in
autospoll_ioctl() and broken autospoller accounting in ibclose()) and
spuriously decrements the reference count for (pad = 0, sad = -1).
When another handle has (0, -1) open and is sleeping in ibwait() after
releasing board->big_gpib_mutex, closing handle 0 frees the active
gpib_status_queue and triggers a slab-use-after-free in
num_status_bytes() / general_ibstatus().

Symmetrically, open_dev_ioctl() has three bugs: it searches from slot 0,
unconditionally increments board->device_list even when is_board is
non-zero (leaking a reference if closed via ibclose(), while assigning
the raw __u32 into the 1-bit is_board field also truncates even non-zero
values to 0), and publishes file_priv->descriptors[i] before
increment_open_device_count() and copy_to_user() without rolling back on
error.

A previous proposal guarded the NULL descriptor in autospoll_ioctl(),
but did not prevent IBCLOSEDEV(0) from removing the permanent board
handle or spuriously decrementing board->device_list references.  This
patch fixes the underlying handle ownership and reference-counting
rules.

Reject handle 0 in close_dev_ioctl(), start open_dev_ioctl() slot
allocation at handle 1, normalize is_board with !!open_dev_cmd.is_board,
maintain the invariant that board->device_list is refcounted if and only
if !desc->is_board across both ioctls, and hold
file_priv->descriptors_mutex across slot selection, refcounting,
copy_to_user(), and publication (rolling back on error) so the
descriptor-table invariant is self-contained under descriptors_mutex.

Fixes: 9dde4559e939 ("staging: gpib: Add GPIB common core driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 KCFLAGS="-Werror" on x86_64 and arm64.  No
physical GPIB hardware is available; tested in x86_64 QEMU
(KASAN + lockdep) loading real gpib_common.ko with a virtual board
driver and /dev/gpib0 userspace ioctls:
- unpatched reproduces KASAN slab-use-after-free in num_status_bytes()
  and logs "Unexpected null gpib_descriptor" on close;
- patched rejects IBCLOSEDEV(0) with -EINVAL, preserves IBAUTOSPOLL,
  verifies is_board=1/2 symmetry, copy_to_user() -EFAULT rollback
  (20 rounds, zero slot/refcount leaks), a demand-paged COW fault in
  copy_to_user() under descriptors_mutex with lockdep enabled, 50-round
  IBWAIT stress, and 4-thread shared-fd concurrent open/wait/close
  stress with 0 KASAN, 0 lockdep, and 0 unexpected warnings (an
  unrelated pre-existing gpib0_autospoll __might_sleep warning appears
  in both unpatched and patched runs).
Prior autospoll_ioctl() proposal reference:
https://lore.kernel.org/r/20261116074839.3393-1-25031212351@stu.xidian.edu.cn
Note: ibioctl() already serializes IBOPENDEV/IBCLOSEDEV via
board->big_gpib_mutex; keeping file_priv->descriptors_mutex held across
open_dev_ioctl() ensures the descriptor-table invariant does not rely
on that outer lock.
Independent of my earlier pad_ioctl/sad_ioctl patch (applies cleanly
both standalone and on top of it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the
author.

 drivers/gpib/common/gpib_os.c | 67 ++++++++++++++++++++++-------------
 1 file changed, 42 insertions(+), 25 deletions(-)

diff --git a/drivers/gpib/common/gpib_os.c b/drivers/gpib/common/gpib_os.c
index 384800e6bf975..111ae1ade1bda 100644
--- a/drivers/gpib/common/gpib_os.c
+++ b/drivers/gpib/common/gpib_os.c
@@ -1243,37 +1243,51 @@ static int open_dev_ioctl(struct file *filep, struct gpib_board *board, unsigned
 	struct gpib_open_dev_ioctl open_dev_cmd;
 	int retval;
 	struct gpib_file_private *file_priv = filep->private_data;
+	struct gpib_descriptor *desc;
 	int i;
 
 	retval = copy_from_user(&open_dev_cmd, (void __user *)arg, sizeof(open_dev_cmd));
 	if (retval)
 		return -EFAULT;
 
-	if (mutex_lock_interruptible(&file_priv->descriptors_mutex))
+	desc = kmalloc_obj(struct gpib_descriptor);
+	if (!desc)
+		return -ENOMEM;
+	init_gpib_descriptor(desc);
+	desc->pad = open_dev_cmd.pad;
+	desc->sad = open_dev_cmd.sad;
+	desc->is_board = !!open_dev_cmd.is_board;
+
+	if (mutex_lock_interruptible(&file_priv->descriptors_mutex)) {
+		kfree(desc);
 		return -ERESTARTSYS;
-	for (i = 0; i < GPIB_MAX_NUM_DESCRIPTORS; i++)
+	}
+	for (i = 1; i < GPIB_MAX_NUM_DESCRIPTORS; i++)
 		if (!file_priv->descriptors[i])
 			break;
 	if (i == GPIB_MAX_NUM_DESCRIPTORS) {
-		mutex_unlock(&file_priv->descriptors_mutex);
-		return -ERANGE;
+		retval = -ERANGE;
+		goto err_unlock_free;
 	}
-	file_priv->descriptors[i] = kmalloc_obj(struct gpib_descriptor);
-	if (!file_priv->descriptors[i]) {
-		mutex_unlock(&file_priv->descriptors_mutex);
-		return -ENOMEM;
+
+	if (!desc->is_board) {
+		retval = increment_open_device_count(board, &board->device_list,
+						     desc->pad, desc->sad);
+		if (retval < 0)
+			goto err_unlock_free;
 	}
-	init_gpib_descriptor(file_priv->descriptors[i]);
 
-	file_priv->descriptors[i]->pad = open_dev_cmd.pad;
-	file_priv->descriptors[i]->sad = open_dev_cmd.sad;
-	file_priv->descriptors[i]->is_board = open_dev_cmd.is_board;
-	mutex_unlock(&file_priv->descriptors_mutex);
+	open_dev_cmd.handle = i;
+	if (copy_to_user((void __user *)arg, &open_dev_cmd, sizeof(open_dev_cmd))) {
+		if (!desc->is_board)
+			decrement_open_device_count(board, &board->device_list,
+						    desc->pad, desc->sad);
+		retval = -EFAULT;
+		goto err_unlock_free;
+	}
 
-	retval = increment_open_device_count(board, &board->device_list, open_dev_cmd.pad,
-					     open_dev_cmd.sad);
-	if (retval < 0)
-		return retval;
+	file_priv->descriptors[i] = desc;
+	mutex_unlock(&file_priv->descriptors_mutex);
 
 	/*
 	 * clear stuck srq state, since we may be able to find service request on
@@ -1281,12 +1295,12 @@ static int open_dev_ioctl(struct file *filep, struct gpib_board *board, unsigned
 	 */
 	atomic_set(&board->stuck_srq, 0);
 
-	open_dev_cmd.handle = i;
-	retval = copy_to_user((void __user *)arg, &open_dev_cmd, sizeof(open_dev_cmd));
-	if (retval)
-		return -EFAULT;
-
 	return 0;
+
+err_unlock_free:
+	mutex_unlock(&file_priv->descriptors_mutex);
+	kfree(desc);
+	return retval;
 }
 
 static int close_dev_ioctl(struct file *filep, struct gpib_board *board, unsigned long arg)
@@ -1296,13 +1310,14 @@ static int close_dev_ioctl(struct file *filep, struct gpib_board *board, unsigne
 	struct gpib_descriptor *desc;
 	unsigned int pad;
 	int sad;
-	int retval;
+	bool is_board;
+	int retval = 0;
 
 	retval = copy_from_user(&cmd, (void __user *)arg, sizeof(cmd));
 	if (retval)
 		return -EFAULT;
 
-	if (cmd.handle >= GPIB_MAX_NUM_DESCRIPTORS)
+	if (cmd.handle == 0 || cmd.handle >= GPIB_MAX_NUM_DESCRIPTORS)
 		return -EINVAL;
 
 	mutex_lock(&file_priv->descriptors_mutex);
@@ -1319,9 +1334,11 @@ static int close_dev_ioctl(struct file *filep, struct gpib_board *board, unsigne
 	file_priv->descriptors[cmd.handle] = NULL;
 	pad = desc->pad;
 	sad = desc->sad;
+	is_board = desc->is_board;
 	mutex_unlock(&file_priv->descriptors_mutex);
 
-	retval = decrement_open_device_count(board, &board->device_list, pad, sad);
+	if (!is_board)
+		retval = decrement_open_device_count(board, &board->device_list, pad, sad);
 
 	kfree(desc);
 	return retval;
-- 
2.34.1

