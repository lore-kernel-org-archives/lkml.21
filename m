Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001840;
	b=sgHzNs3D36NdkgSKx4nHQfCOmBJ6HO+UcOSMZwEhv16+6Ioluvv+9juxGsYAolUMeagW
	 d/ANavyO99m/mxwJqOf96LQRztxd1hQu2HZb+exF1D/IV6gFp/mNR7KIteEQxiVp38Cht
	 QvTbBjEhckm8LXyk+vlfCVHmAEVVwa1wd5XO+q/iiWgNGyjMAw2ECSTbNjZcvNgf3KvDo
	 wkNKq95NN5KUx2uV/oawEK8p1Ld0ur0x2FopXm/bceJmgOyIRFx18EybxfBsx/RXlVU2j
	 c4o5jHwFBwI/pl6Q9YCilpydMMG+dtkaHiRHC3/Nykkmu+9N8QEx2N0NwAQKv7S/ZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
	b=iJZ80CPRXUoAGM/WaalkdHhiNJaoZ53/iopfKZAx5VZOcOSHenpGW3LK7N1G6J2R6kEd
	 duaphMss1/I6mDa6JhHtIxFbKjPO7zT/sf1LOlrzFYwUUbAz6ps3TQVmgrbxnumf/C0n6
	 J2rg/iqcG49KEg34DZjLSAglK4JYYSgE8R8W+h7qFrz2RI5t8oB3ppHs9NMFIQfnSQJLx
	 8uRvHTgiHOVezBW8eyhhgEfEjqQSvKa/ljhZtEqtVFKKO48GOlusl/0pxLeId9imncDUH
	 Cz9xUfKyGWSNIPEnx+hbDHw0OzNK30F0XWJ3Gw6b9ObpCjPO5ynBlmErd1MQVg5Y2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lof3ljuO;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87275606A6B3
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87275606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lof3ljuO
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso9052200a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001839; x=1796606639; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=lof3ljuONI5sOCeDe8BLSUVuG5Vc/a2cJuXMrYL6lAa/lonExYx34YlQ+hKA/UCdSH
         Pgfz3DO9Gyisei2Db/ivqmXBAdoRVZ9Smq5nNm0C4rNFP/WdBU+t1ZVZNWYAAdi1G3qn
         zpowbANQHTWNa0S8/X2NHEgPTQdhX/DAK5J/cSU6zNf4XDOciwpyc+r/InVLs5j5LIPu
         99ht+TFH7xRJvLk+GsynwquWXBWWlzf8UfkW6BajwtEuRME8lytXu69BQU4G5EcDAWUj
         5ddnp1qfTkPKeMD8B8EQ3dqMUBTX7r62X762dZt5F9OewlUsbgO0seVPD07VG1fJSM9E
         g/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001839; x=1796606639;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbglymmccX8FLzPcK+y2BXFnYZmtUB5/w1+tn4vJJSc=;
        b=cqIPxKCwDo6aNmn3S0LlZgGH71vcL1VIlbnh3DMX0LigcJkCs/56Z5Fwv7Q0gXs4mF
         DkNjxBpQl27mCjvBGu2MiWQH0eWtsthDcIAhE9YejDVopqqpTAdmyBak/Us2eRTMsd32
         Eet+Q+QJitcx0BuWpbb3mI1JkwQeMWib0oRbEvF0vdjPvI2Keow92DWxoYcbLKzkAa5z
         pUuFz6TpqqfMDPF2WQgBhrJLTsCb2mQRrBVTGHh2EL8EDFEfuHqdwiwwbJtfJvAFVOjs
         pgRh9wD72ej+sbLHyQIdw8geULNdiTbnW+6lJj0rsDtpjH1N8A1m/MEUfnSFyOvn1UHZ
         A5/A==
X-Forwarded-Encrypted: i=1; AL+hErFl++/ylabnnXOckOp+ZX4ouYqqDAm03M+VzbQTjx9rq8WNlGBnehq7Bqykyv+rafP+F9MhjVKSH26qFoU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rYsLrJGchMJhJvtrvu8YIH80L7HLK/RDHZBXaJq7ppIYKABoR
	dAM2D5L6v+E4hqWcHKmrhH0FMEZdSfMdDZ4nzhGQ3Y9g8LWxiwmT/kLGj7cq/zHkL8HxVuvJQDc
	dKkYi4cfPcrhX/D3Fa/bcnD65uA==
X-Received: from pgbm24-n1.prod.google.com ([2002:a05:6a02:6198:10b0:cd8:bbd8:6e89])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8095:b0:3dd:a196:69e4 with SMTP id adf61e73a8af0-4014d14d2d3mr30286540637.63.1796001838843;
 Sun, 29 Nov 2026 17:23:58 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:52 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-4-souravpanda@google.com>
Subject: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let a character
device through when its driver implements ->fallocate().  All other
character devices keep returning -ENODEV, and since no character device
in the tree implements ->fallocate() today, nothing changes for existing
drivers.

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..0f31caf9e7597 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	/*
+	 * Character devices that implement ->fallocate() (device-dax uses it
+	 * for discard, see drivers/dax/device.c) are allowed through; all other
+	 * character devices keep -ENODEV.
+	 */
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.56.1.839.g22a8290db9-goog

