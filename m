Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951207;
	b=p0C2dLTZAlo0mlXfqFBeoO9yg4bjF/4zRtW7+dSKVDZiKvKZVjTgH8nLYxlOGNI7Z8zb
	 nTWX6xpgtZGkUsSzD05/9Lm36XsceHWaApOR5tw6mNoI8F3DDFgMZzKFmwoBU4wA/2SZy
	 xhOpg9YSmu3tupUoc7XRQgNz+KzLmB8Fce+CMxjs6Mofvnoi3i+A1RPU7ChZKnzKiaaXT
	 kYLIfMuv7nrW9BfiPX8h0BAr/YqIZffHgq6uvBaAQAMbzG92DAxG7GyDGlo4hsouppyxW
	 lwsrQ27Md5jwS5KLxSLpvYXyqiy+qNyJ8d0OE0TR1MdRJjBvjb1pUY1/w4GTDmJDuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
	b=Y7+HToSuFN3uuQboqIgCI34a/9K3eqBCuIW0sCxkKaqx6fQEH1so1msUICO6SD5aIljG
	 UpwGjFcPivRU9C5ON05SORN2c4tPJgCb04FLVcEodWeGFl7gXhrFwJfrBrZbaNITsGib1
	 OflVTTyb5jKNYWUVUImVw/ipgr/Dkp9IzVyWrzmwYyz5MhuFn5QrnOcwDFOuA84tufhPU
	 FrCQrKmj6fbp9OJa41wVkfXMiBPfzsyw7nNU2S6b0pWBaVBk6FplGVO5UhVMA2a3fiPfD
	 BjZuH4KERlinRog0nmObPNddxPStHX4qrJUT0qNDvceyvcEf/vMM6XEsSAWHTtF5mCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBB6606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBB6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WX3EvMdz
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4c2da74c0so3480517b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951206; x=1797556006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=WX3EvMdz6C0cuStaTeb/REL9kT1fofMgJconxxqZC1OyTR8z6Wa+shY7icPMALwO70
         wRsQzaQRKkqTmv3J/DCvWNt2lqibO+IcYpJidufzg2B/BrEFJrhWEdhQsk5gABiKwoZq
         uO/YR1TabaPMBO+vHE6UvfwquMFPzudeOSIGSngLqGP1cjRLbYQzuDCFSw66JwlpgIz8
         sHhUAYT1zC+xMu+fpb7iEikViiWUDSoluUNYKgRGrGMqY0GzMRu43aeLcOMQZ6WAvKc7
         Gqi3BPLYy8IGqlhL4qT2YqbanTai4b0bVKEMUe4GYlTqN/bgP0vHcXslOlTwMNzS4qeN
         gcfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951206; x=1797556006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pA+XWSzDk7V8ybBzf+vRu1QtsAqthOh+kM79MyHMMc=;
        b=CHBiISC3+zeBqUDHIXo0TA4bnX6yseZSnmEADmRDbXH5FlQlKu2FdllsK81i/yBdH9
         r0N2bwTRfpZOu4j/stX5V4U3xQ54rnSSY4leIK3q8qm9ADZhXJXKl7PQK257QEMVx6FK
         LOSw3qqyKfPqK+zHBOvQxBZWW7jRgWpMNPhdWgwr9ratJrCxL/iTegEgXIQiHZ8x27ac
         WSxhkOhEtSDivrHDB7ym0aNVObRoFzKQOC/A3D1RqXQZvLypkKdrR/I/Juz0gY69TvsX
         bv+huw52/nlVQlKNGK3cjaBQv8ztrFma2WxxMJB/rXYwQ9ceQFbax/PQXOd3wiFWPoPL
         8xXg==
X-Forwarded-Encrypted: i=1; AL+hErFHchLEIx5spUlPRWESVf+kVMvGq2Utk8veDR58RLaI+pHcOvUpBHSGuTuYJZ8+OeFIt/2jgfAvdNuTyn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/k7HR0V+vA0voN5OP+vXKZpPUDjPFlAiexFwtSTBU60KsEpiRe
	2a+GF8bGKGbh6npWAMicgPCGRVPnC5+sw0MZoKGP/oUdLoPyLqxj86y5U0F6X4C39yo=
X-Gm-Gg: AZFdTZducXhkvjzqd+RsEYwHkBDLSf4uXlMRGKXdT74cTIll0oYm0c1p8JS9axIw+wm
	JjcWAR7LYc7jlzKylcfj3UlR5Wk0KdsqnAxSW3v9g2FkHFQmJvEoaApxGp6zHCB/Xv7XoigtZQe
	4FM+8fQHXlfbNoW4FTUigqiN14LiuzWYvPb3+f/n33okjC4pC4z2Vz8l8cV/HG0tTsn+/KblPZG
	yUKkCj4o/iQFkNBjeCjpkjBF4x3GemtnPSM7py+iqh1s2On4EXJhvHRFUoxtk3NhM16Cs9e3+bc
	WR25paNV7zho1tLgyzLnwv+/Avcl1lqDOImT7c6txrPP503uNiOCnsuevrN9zLhyZcFcxsIIhrM
	HHL1b6W4/Ypd3BCx9N2LCFxEf+KlSANc5oGHX3zyNe7DS9iWMLZugkxp0FCucd2kBNvVvFZx8Y4
	o/+l3Y0H+wbu7GZC33wLm0x5QM3VE1Ur5KdyLstRJfRCSXvxhZkD5B55Afgbcsb9lZeMta0haW8
	rj1iR9XnaplQP6LLc2Q8wTVOd80LwZQESRtZ2pf2x7zmSN6KKjvoVDljrBffCe/2N5YfTWpBtgN
	6nUheNX4anRtA4u13sudIC9tso1KMFAf44r5U/JogK2E6YLgWr2tMuJ4rQCbnEftSN1vvd3Pq5k
	Mm62wbElmdBWaNI4u03OnXEYO3+nmQCRxJ8wiQpHir36dopKzv7zeomXyE7R8+Lb2M5zI/Lf7KD
	k893ioMHG1l7v9xvXY
X-Received: by 2002:a05:690c:e21a:10b0:8b1:8aba:b011 with SMTP id 00721157ae682-8b75eb02f90mr3101747b3.48.1796951206371;
        Thu, 10 Dec 2026 17:06:46 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:45 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
Date: Thu, 10 Dec 2026 17:06:23 -0800
Message-ID: <20261211010633.502503-2-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

Several file systems implement an almost identical ->end_io callback
for direct writes: if the write succeeded and went beyond the current
end-of-file, update i_size and mark the inode dirty (for example,
ext2_dio_write_end_io()). Add a generic iomap_dio_end_io()
helper for this case, so that file systems don't need to open-code it.

The helper updates i_size without any locking of its own, so it can be
used only by file systems that issue all direct writes extending i_size
under inode_lock() and wait for them in the submitting context, for
example with IOMAP_DIO_FORCE_WAIT. In this case iomap_dio_rw() runs
->end_io in the caller's context, which still holds i_rwsem, so assert
that with lockdep_assert_held_write() before i_size is updated.

The helper is exported from fs/iomap/direct-io.c rather than defined
as a static inline in the header, since it is used through a function
pointer in struct iomap_dio_ops.

The first user will be HFS+.

cc: Christian Brauner <brauner@kernel.org>
cc: Christoph Hellwig <hch@lst.de>
cc: Darrick J. Wong <djwong@kernel.org>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-xfs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/iomap/direct-io.c  | 28 ++++++++++++++++++++++++++++
 include/linux/iomap.h |  2 ++
 2 files changed, 30 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index ad041ac3252a..6b8497b47879 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -111,6 +111,34 @@ static inline bool should_report_dio_fserror(int error)
 	}
 }
 
+/*
+ * If the direct write succeeded and ended beyond i_size, set i_size to
+ * the end of the write and mark the inode dirty.
+ *
+ * i_size is updated without any locking of its own, so a file system may
+ * use this as its ->end_io only if every direct write that extends i_size
+ * is issued under inode_lock() and waited for in the submitting context,
+ * for example with IOMAP_DIO_FORCE_WAIT.  The completion then runs with
+ * i_rwsem still held, which is asserted when i_size is updated.
+ */
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+
+	if (error)
+		return error;
+
+	if (size && i_size_read(inode) < iocb->ki_pos + size) {
+		lockdep_assert_held_write(&inode->i_rwsem);
+		i_size_write(inode, iocb->ki_pos + size);
+		mark_inode_dirty(inode);
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(iomap_dio_end_io);
+
 ssize_t iomap_dio_complete(struct iomap_dio *dio)
 {
 	const struct iomap_dio_ops *dops = dio->dops;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 5254430844b2..fd34caf59270 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -717,6 +717,8 @@ struct iomap_dio *__iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		const struct iomap_ops *ops, const struct iomap_dio_ops *dops,
 		unsigned int dio_flags, void *private, size_t done_before);
 ssize_t iomap_dio_complete(struct iomap_dio *dio);
+int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
+		     unsigned int flags);
 void iomap_dio_bio_end_io(struct bio *bio);
 
 /*
-- 
2.53.0

