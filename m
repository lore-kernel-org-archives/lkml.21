Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963424;
	b=ubt3LKEdLCOqViyapd6bFlS+sVP22OocUigATDMr33+Zen8BJ+LM7fxIKNxY9o3O1sY0
	 7LaVkpLddzWUTZzv9LcMN48tmcIVDqT7gsbzJXPLQ71ZCH9b8anyzI2LwhEGB0nDayGvq
	 lEZ5bOQuNjR+L/oLq5QUiBCO9vbgoBlQAiSlWsnkr/lsElwDxSXyenBjk4XUk6xxL0K7k
	 O/xn/8HggvYlCUdx0xM0Qzbddg3WajCkRotj/zM1fFa4yhHdgQpWhld3sDS5DsxkO7THn
	 ob5+zgqXvWeZpFd9f+IAxpDwI2BoWpZm7010IHaCV7R6e/x0LG0s41j8YjSSbP4c26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
	b=u07MvUS7894An7kD1VUr5a7j1MPCBnMIlY95yj/TbeYfdHzNiKRLIM5HZHRWpWQ2wyy/
	 1tmxW1aDrFFYbS6v1nr5JPGIoOn55TzlXCvwt5QbM4brTB24Ux0oXQxAyKHv6wMue8yAn
	 dbqm7v63Zw8lKvx6ggOVrgXX5KzzmKl1a8BZRCSLCacldW3BbxHVpgdCGTm70wonENNeF
	 iNu+lQQOT8kSNX0YJH5j6nZ2JKZIdavp6LZz+4APb49yI3O5xOeFfqLQnsz/xwvnDAs2J
	 xBh+/dDdWHBwOhla9+FYrvvULjnD05p9zWuZasmllY+3Z8fDQkTn/z1m9jqsw6Lo1Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gds87T/1";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1F9606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1F9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gds87T/1
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b098d8ce5so75867485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963423; x=1798568223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=gds87T/1m4dHknw/MQO4/DyEYIcb/4IFW9cX38YlSwe70DyKyKRPxQ1Xc7Ha8/SpAv
         yOn2WOPGjwvocFN08PvrvRUWtYPGCMdvhZwXDvZ6PxmwNtf/MK9lOvBvTZc3QFetSWhE
         QyqjX7aCGPen1z5YWpduAhYsX6ey5G30x6HqZ4H1ksl4/sKZVqfrUk4ga2VVsKiocv1w
         dew1LcezpL5aes1PBUM3cUlhlz7joo/cYSWlhOOBdUg9U/56L4zAuFgcuqsY7PCn39Ow
         ZH8qlTDFYhMDE64lsW3JlDWzvOTS9drgm22jGkEJae1h1l4mxbpFa2opml1fUsUMsePT
         Kmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963423; x=1798568223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=ghw2LLbPw3qCCQWUNzizdfRZvvowg3D2lxScJQQWL5qcSADKQ3F+e11lcpBls1FK8j
         R8MTFKV7TkRbCwFTnD0ed5wMM/ROzgPaP6Bva9AdJFwxJ+CXos38BgwFku2sZDHueVh/
         kuy21wodogH4lXTp6xXzPxnb/ZPgmpUEbp/Y0duiODWZ5hHc0MbxYPHiBtGHWXoEpQeY
         KP1H/2J1LDtleezmZlNLnZ/Kyq6WEPCxTMuoa83fcYRDbzhD7OwNZWZixPoZ2WmxpuGo
         IcGAY8n218VEkcIDwUz9xmaftvhzMFnw6ha9YKaHYgLD9+p6LstOMs7WUmCrZOfrdnnQ
         8Dqg==
X-Forwarded-Encrypted: i=1; AL+hErEjrI9gzpkly0x+toP8KFlt8/wl5867C1hH8E1Oc5fDh2tv7Jkgp9BbEt5fIUBpqKXpgIXvekiEa3QMJAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Y12MdVzca4X2X2aqK9cuFyPK9ha5FiujEp49lfOtJ4RFCRzm
	i/nJPVgDYmsOS2T/jffk2pjPRXUI5cki4JcqaKGUD3WYkyLHdXzY89Y7
X-Gm-Gg: AZFdTZf5/7/tT6Wa10+KT2Wm1OTxW3OoTYtVqG4freyoHMRmc/A00w9tjmvSbSUHFGI
	EM2b1UZIHtv7dR6E5f4cSll8IEkcy9eJPz3MqWHOm7ZnzTKLU0qB3+JtJ/rulXCp4s9ZpvabkIo
	EzfX6I4o9tm4ZWjYAEMdrByHtd7etJmMxWPvHq8TSw12u0hy8vYdRNyo0+C9x+4iI8FzQf5+7NK
	v6USamMqoFUZey6NIVPTeHVVwPyc7sYpos2DSiePtj0mi8IUukuTXRpAMfoF2cE+QuqdVcp60I9
	Jm5nug3+MuHY9ljZVdVyMCCUACA7nD3j34BaE0ER9R+vkxsretMoFaP2QAZ5dYwMgi3TYcd1lB4
	eUmHYkKARfHzTPkzqS7FJvTi65hDI9Ass6RlfjrfOrTJk+DQbs2hdDbdyR/wF0l8rp9aGxSfByy
	2mX8fiQ7YyZ8hOk467oYWZtidU8TCSP1HgLq38S9xR4NkaZUPXx+uXXRqDgnbsQHABn1b8+VO6v
	ANhqGgKFK92CC/N6h3rdlgHc9K6kvwje6lKkQvu0Dm6dfQO2Qy9yZZmHzDJ7kiaX5N0LvfV5YfC
	aP24QeDZK3o0EsJ6+PcKwjOi8RiWLWkMwucUZfchKw5w0+HXCk/ob3Co7xCqTmsNYBRUelWak87
	b0Os1TBtKNp/IIijbS2Y01IxQDGzzad6gVQnsaWLeSXE54nc=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr491355685a.26.1797963422899;
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm665904185a.28.2026.12.22.10.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] io_uring/kbuf: fix mmap offset collision for large pbuf bgids
Date: Tue, 22 Dec 2026 21:16:55 +0300
Message-ID: <20261222181655.5280-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
References: <20261222181655.5280-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with
IORING_OFF_MMAP_MASK (0xf8000000).  PBUF_RING offsets are encoded as
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT); the base uses
bit 31 and the type mask covers bits 27..31, so only bits 16..26 remain
for bgid.  For bgid 2048..32767 the mask no longer matches
IORING_OFF_PBUF_RING and mmap() of the just registered ring fails with
-EINVAL; for bgid 32768..34815 bit 15 collides with the base bit; the
decoded id wraps to a lower bgid and mmap() can alias another ring when
that lower ring exists.

Reject IOU_PBUF_RING_MMAP registrations whose bgid exceeds
IORING_OFF_PBUF_MAX_BGID (2047), which also covers 34816..65535 that
previously failed mmap with -EINVAL.  User-backed rings do not use the
kernel-provided mmap offset and keep the full 16-bit bgid range.
Document the 2047 limit in the IOU_PBUF_RING_MMAP UAPI comment.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With this fix bgid 2048, 32767 and 32768 fail
registration with -EINVAL instead of handing out an unrepresentable or
aliasing offset.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..b7503413fc42 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be
+ *			less than 2048 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..2382ad834aaf 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_MAX_BGID)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index e90cbc04ef96..793012402f42 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -10,6 +10,10 @@
 #define IORING_ZCRX_MMAP_MAX_ID		\
 	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
+/* PBUF_RING base uses bit 31; only bits 16..26 remain for bgid. */
+#define IORING_OFF_PBUF_MAX_BGID	\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_PBUF_SHIFT)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

