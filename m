Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014957;
	b=PHeIlr4KXeOJnMNUrBkYLay8xATUpybNQkyOWbdNmi7O8xortkRdue1FBtyyTuWRXlV7
	 0FgkxyzabQHCLykZ595Q/oOgJXQLch3YvFULCGSAPaB3rqIphdQmU26kbxcCniLWEPvOL
	 /k5x60ow0sc3UTX+nSdlbOzTbe5Liff2rVZps2wpSETYUIMYAUQDOaZz4CRRf0NvVDK+U
	 LncaFMFjLI88d7IygJyfHNhFhVCADqn10dvljUqqCQa0hE74va3Wkc1p1S4zr1jXXnzKv
	 RbeG+BhVBoyrXxMRo5mXXfZXzT7BnRJiB/aTEEggWMnMtTxWeox7WW49ml8aj52LREg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
	b=CcIRDQUr38PIJk44mBo5IXaF/tqxNgfh/zOxOXTbSUOTVmn3rXjnIEef0UEUw/3Faof7
	 K0MnFeyMTCppDZdTBQHuM+huBfBUbXy9ehgV7qFkvFJPRL6Y5ygUofmW9A/rdd2NwGHnu
	 cJtW7iyE4+eS2Kr6OZwYsNgL25MucbBACiP5ewT45cLznWalOio7SwggN01gcl7hd0/9b
	 /r6GTk/+ctXGm5bDhNLhHDTTEZO96ciapbI54NPQMJklUTTeTmYy5DVLRGX1vL1lnqa9/
	 CWkbQtyTplzbnnIbv6uOj+emmurMx8BEZh8gjrWLckj8zIqNpm6bG0gNdtzIRLx6Row==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X89UiUNY;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF658606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF658606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X89UiUNY
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d0f7f4e85so296165eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014956; x=1798619756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
        b=X89UiUNYe5TtvxQ7a3VeE91hMQukTpEqMCd7qMWkufkTl4vhoYul8NP9ZC5NmAQ7o3
         H2DmR0DW+YULwALGrLKsFMlhxyAczeepwDEGpzu4rMma5JIQmIZQ+aDTYlkWJxEG4zQ3
         VAw9P0TADmA/Y946GNi3LNUQ1kj7xNMsxqVKpSgFk7AAhMNQlleS6tq3jEsZOeiM7AK0
         9DjOPQxewGzHC5n/5oD9A0Lbr87tKRvRduAnnlE7VbS+4cjJP9T8EkdSDmPqbhtHcuXX
         k+qek2VRtNsxRDgBEAEJAmAkUdDPIdbq+ruS53DrMltxydSQIq/yf2/ZS3z1DU5u3Xad
         IBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014956; x=1798619756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yBfKIDrnKzNkOFJ6r6/izlo+griBo9pm5d+9URCWHI=;
        b=xtZu0e2vrgtJ1HMDRFpOxcve3JtCXY+Nk9ZwxbXV29YCXC2g6Hmi009ylyfIYJ3J0Y
         +I8w9xpowmd1ikCDrAN958amsyCHexUqwQzsxyY+RVvQwTWfGL8sRwT36qG903ZpHG6J
         VnyrKtomt31gIcu5IipM4/KT4qmqWAichLDgrGKXp4L6ZM1nyfRqwygEwzWAe6ZvPgEU
         On75EPL1PlMIHC+HcHDuofaHq+51Pht4Nl12egwM6OWyelOflS0R8alMjKbUBri4wUcG
         q0ZRGqhRzKqmR3siMeCBK0JT7g3dzNDmw/+em+uNBG22gCZBta64mmN4xEyE1bkEC8Z7
         dwNQ==
X-Forwarded-Encrypted: i=1; AL+hErESn6mhZkFcDDhu9AFkw0XgTqEfJ6MWvA/OTyif0vPZu3uM5bbn7F4PSASjP+D2BY7LimIuaQRakL5Ti7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF31pf/rZSYCbt7ODnVwnGLZvXe45mf4G3GRWz9OrMrIsekDFoG
	xt1ZR+deRmqTmQhnNBnibNaJTGP+BqyE9rm25LSpmBPoHF7ObEkMBhLm
X-Gm-Gg: AZFdTZfjwfoawxow8l7Ao6UDrK25c+UtXbO2xn2GkFKrJIrJXexPG6R12j3qM6eKCup
	mKmEiI8szF4rapLXvqdIelvk7tBqz3BPB7rsUGQt6gcdeH8CGS+NtQ2Y6zCyGEPWM6HUep3kNpp
	GSyHi/eF0YUC46pMZdHtZGeg2e91nxWUIBMmTgCHhALYbRt3czGekeKp+3ilJFQ+wVFQa3lIPVx
	hTK9zrQJl0q36I+wlpj216oEzp8zREvHqZ4+7YhoYX02Jpv9LU/RFNibnB+14r/XFzRDNL07Ial
	iIPvPwFs/ybLt6nwg0n6GCAMt6m0LIxJSi23qq7Oggw/TgjVy/y/xOZYux/MEFnW7FhwMsxWw/f
	nq0dySZhVlM+Px7yPAxZJr5RioiEtLewW2BIDVkvFYosryWi0aospEVVsLgu0LP91H+fkrMAyQh
	41f+j2zpuwuYij5j0hR3HyYOc7JFS9wZ7VwYjKesfL1LDBdHaPdgwpK5mVaBBwEYQP+tvfxG1ej
	uyl81K7T/obhZPBPOd6Wcb68+O85zy4JpYZKvBmXySl4zw/M37ezrFBFZLiW+4y96/OfSbCL1H+
	RW2P5vxEW6z4i+/bn8ku2Dy/Wo9xXHLBzmMQoeyXxxnFToSq7MkrQb+G6srjuqlZT3du6v5sN55
	5td8Ic6HD
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38b181e7731mr7363647eec.1.1798014955752;
        Wed, 23 Dec 2026 00:35:55 -0800 (PST)
Received: from vps-3062.localdomain ([103.72.56.236])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm41987128eec.19.2026.12.23.00.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:35:55 -0800 (PST)
From: Quynh Anh <quynhanhhh75@gmail.com>
To: mst@redhat.com,
	jasowang@redhat.com,
	xuanzhuo@linux.alibaba.com,
	eperezma@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] virtio_net: validate device-stats reply record stride
Date: Wed, 23 Dec 2026 15:35:46 +0700
Message-Id: <20261223083546.248970-1-quynhanhhh75@gmail.com>
X-Mailer: git-send-email 2.25.1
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

The device-stats reply records come straight from the virtio backend
(QEMU, a vhost-user application, a VDUSE daemon, ...): a malicious or
compromised device controls every byte of the reply buffer, and the
driver parses it without any validation:

	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
		hdr = p;
		qid = le16_to_cpu(hdr->vq_index);
		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
	}

hdr->size is used as the loop stride. A backend returning a record with
size == 0 makes p never advance, so an unprivileged user running
`ethtool -S` (or reading queue stats) spins the CPU inside this loop
forever (soft lockup; no lock is held, the damage is one burned CPU per
call). A stride smaller than the record header desynchronizes the
parse: later iterations then misinterpret arbitrary reply bytes as a
record header, and the header fields themselves can be read past the
end of the reply buffer (p may sit anywhere in
[reply, reply + res_size)).

Validate every record before it is used: the header must fit inside the
reply buffer, the stride must cover at least the header, and the record
must end inside the reply buffer. Any violation ends the parse - the
statistics are simply incomplete, which is how a short reply is already
treated elsewhere.

This patch fixes the DoS and the out-of-bounds read. The out-of-bounds
WRITE reached through an unvalidated vq_index is fixed by the next
patch.

Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 1cd64f9..322d7fa 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5015,7 +5015,27 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 		return ok;
 
 	for (p = reply; p - reply < res_size; p += le16_to_cpu(hdr->size)) {
+		unsigned int size;
+
 		hdr = p;
+
+		/* The reply records come straight from the (untrusted)
+		 * device. A record must contain at least the header and
+		 * must end inside the reply buffer: hdr->size is the loop
+		 * stride, so a stride of zero (or a truncated header)
+		 * never advances p and spins the loop forever, and a
+		 * desynchronized stride makes later iterations read a
+		 * record header from arbitrary reply bytes, possibly past
+		 * the end of the buffer.
+		 */
+		if ((size_t)(res_size - (p - reply)) < sizeof(*hdr))
+			break;
+
+		size = le16_to_cpu(hdr->size);
+		if (size < sizeof(*hdr) ||
+		    (size_t)(p - reply) + size > (size_t)res_size)
+			break;
+
 		qid = le16_to_cpu(hdr->vq_index);
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
-- 
2.47.3


From d3bd5e4e6809d64e28a5d59fdbe4aedf7e7d8d81 Mon Sep 17 00:00:00 2001
From: Quynh Anh <quynhanhhh75@gmail.com>
Date: Wed, 23 Dec 2026 07:22:00 +0000
Subject: [PATCH 2/2] virtio_net: whitelist the vq index in device-stats reply
 records

hdr->vq_index of a device-stats reply record is not checked against the
set of vqs the driver asked statistics for. vq_type() maps every even
qid to an RX queue and every odd qid to a TX queue, without any bound by
curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
queue slot in the output buffer:

	offset += num_cq + num_rx * vi->curr_queue_pairs +
		  num_tx * (qid / 2);
	...
	ctx->data[offset + i] = le64_to_cpu(*v);

The output buffer is sized from the requested statistics
(get_sset_count()), so a backend returning a record with a large
vq_index makes the driver write the 64-bit values read back from the
reply far past the end of the ethtool stats buffer. With all device
stat classes negotiated and curr_queue_pairs = 2, the first write lands
up to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index
up to 0xffff) and the value are fully device-controlled. An
unprivileged guest user triggers it with `ethtool -S`.

Only accept records for vqs the driver actually requested: 0 ..
2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
when control-queue statistics were requested. Records for anything else
end the parse, the same way a malformed record is handled by the
previous patch.

Since the introduction of VIRTIO_NET_F_DEVICE_STATS support (v6.10) the
device reply has been parsed without cross-checking it against the
request, while the same driver carefully validates other device
supplied data (rx buffer length, num_buffers, ...).

Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
---
 drivers/net/virtio_net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 322d7fa..065359d 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5037,6 +5037,21 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
 			break;
 
 		qid = le16_to_cpu(hdr->vq_index);
+
+		/* Ignore records for vqs we did not ask statistics for.
+		 * vq_type() maps every even qid to an RX queue and every
+		 * odd qid to a TX queue without any bound by
+		 * curr_queue_pairs, and virtnet_fill_stats() then uses
+		 * qid / 2 as the queue slot, so an unvalidated vq_index
+		 * writes device-controlled values past the end of the
+		 * output buffer (which is sized from the requested
+		 * statistics).
+		 */
+		if (qid >= vi->curr_queue_pairs * 2 &&
+		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
+		      qid == vi->max_queue_pairs * 2))
+			break;
+
 		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
 	}
 
-- 
2.47.3

