Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596769;
	b=MoPbST8Wf3OpUrQFWkNUjkLBkCMq6MdyKFfBECZ6JxOwD4bLFeVc8pUJrmesp9UXdNVt
	 fY/36QQYCQzZPNjQsjFDPzkOq9pYzHLzj5Hyk68/VCwzBcndeCUgxDelAt6ovCtYgOXzr
	 e5FURCUZOMe9aolvO1ufw2h/Jl4DEJFZP7M6KRdI7fjeK0u/e32hG6MUjEHwZMV2Tppwc
	 ihif1+0ODRadJqCfFtiLVqDrCsIRez+MUNtRS0V3udnQxrWQBTuIB/XqVzJ3tWCLCAY0X
	 hRjBm33r9dH4FXBRY3fuRn92p3kcDauW3AzbKrb+sWsaPDDnnE95WBuyEYRjgde4ZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=TdeUQyd8UcXo+yrBY7jnmns0c0qv3DK1zHgfBr2BOEApNSJY3DGI8D1EbQxhDyiB9aOW
	 FhWYXi1IYbgUhFxTpAIZcpq0QoBcKXJIQJlUaieSmGi8JQ0T48MJt5QvcY+ZnBOmkD5i1
	 Ccy6FolJKaQuiYZjEx6s00MFlteKKVwASjEXRscvChoFM9AhB6cIvfKtNbQTKx2I/za8a
	 +D0fiRwvyoeAbdM9utT9+1qwyzODtPTdl/FbNqmQ5NIPnzFWZOWH4SdVkesTAGc4032Mz
	 lsF5HWQY+Ot0leP1B0sLoJ/JY2dJwI+x+mf17HtsDno3+oOnk4tqGmkGZZqr8ajvfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1A46073345
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1A46073345
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12402835e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596767; x=1798201567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=MLPlJCQwoT1PvZLyc1//YGD5Yy53I+mqqjK5n6XNe3su3PppUOKTxYeh0VUuO/ISnv
         wu/h1z2+eVUTZSeJMZobWqGWJReGkklU35ZTx4t3Lw/fCMbpeVqJQ1Qv9leuDTSD+HXP
         aCZON0Yti90wddj9G5b20Lsx16G3hH51lGdbxfcN0yeIZytWOV/ejsWCnQS7aD5X+30l
         q9eje7sPo+3UlNRMQTcZnLJpeK7q3p9MHDa1w+DOjL1J1uEUbneb+7CoB5zQ4H2Dr4t+
         AG9wJLDht/Mn58iXj6lEPtftIH0/3YqOe3N3/7KXLF535uojE/zwCtC4ah80jHo5Mlmz
         VzHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596767; x=1798201567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=ZTXb9V/QmkKQjNg6+hgz6IrS9zhUaU5iF9HqYBaZoOjSkx1aia7gn36OZa58e1n3LY
         mZUrDPkxBg3ezJmiX4Y5DZJd79nDNwSnCzQxxNjs+egaQqTp4PnwJvApNL9u8GjCFA2F
         iyegpx3sYiXLKdNXynwo/9y9caAdjh1FVdxpDGRjIPuEHqz/NpDcSrR/bSrYH6YquJQc
         R4sV42j/IxSdWZk88dqHo8hT63WwrC3iz/4SCK10Cf+sN9TLx79nkXYio6HJgFylPqxe
         jCBywNRXnATbn/M9qUPLWCErlSA/Jd9xq7FnW4QIT4gasWKtlTdZvuaozVUPzcRhPOrm
         CHhA==
X-Forwarded-Encrypted: i=1; AL+hErH36Z08MZIdPRrE4Jh8uhpBVoRsgX4s7qrFYFbrGWgFM9rr1n/C8Ylv7z0efiUFM90EYMifkfh32gwWazE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuqOYU/UCXZvVxPYOj54cFFYmJGE8Be74ycBpO3Od9guZLsec/
	3lMm1PS/TC1s9iYHafKZrpZOmbZVa3vQpUSRgaQZQS/smZMKCuGHo0hZaQeumV1Kt/c=
X-Gm-Gg: AZFdTZfD2/PquOSkojGhzDDnFNusqd6QTDCrfnDXCJhoYMEfjTZp3lrSbZUpJw3zmzQ
	j1gQCVWzQz0Xzq5D913SI+SZZzShXomFhNQgV58GiYZDGuAvbHkk4u2sT1V9KKjWSFx8ydNUi4g
	Gl0PpY6BOPb7W8kN/3P3HM3v3HQ2Nt+5et8fyIgo3AHL1MPbGZfT4lljOEf3wajiNWKsls00lVk
	Heu5JF46q92Qm5qL64KjBZqGFA4Zi07hcIsJXRPNEhrop5rP+ip6NHsYwVUszGtSewxQv9LOhOz
	+jcQ+EGnd0HFqt4IIWDVGJHaQlMKGvxUtJQ+la2zPu27FmgZ4J6uzgYbJfyGjtQHVcuXr5Y1oe6
	zPkx+wX2M/ao7lIXMwvz65GzJLN1OglJUdLVmhLATIEFvKyFc0XPTohf7EmIR4xQfdT9+Jm0lqd
	ov3B1kBUwKolPlkmyA0JrNljl1u/+09sMK+ri3Jhu99zyEJPKEoaHAS56nY9OxuZXw+zBq2qwfH
	a3GhABI+n4JNCqvPKdiwc2xaVD70UALreIX7HvTeWgiiFkYJRfHkSlCIH202FtZ9PNHt3gwT81W
	y5SKMqaxwNrBLC16STnJP0d+2jK2w0H0OsgdZNmvSIpsmcpUAMB4HS0cRimpSTXHgA+KcuVAAP+
	UlxrUozQr2gJ+D6itGPJxmj0UGHbjx9Mw0F8jslkEHrp7q50t4Sg=
X-Received: by 2002:a05:600c:37c9:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd9e0ddc26mr79389485e9.28.1797596767176;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 48/51] ceph: check the trace length of snap messages
Date: Fri, 18 Dec 2026 13:25:22 +0100
Message-ID: <20261218122526.3429257-49-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

