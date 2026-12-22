Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935633;
	b=kJNBPLBh7lFQWTy00UeQHdk8UG3NBM5Q+2TnDY3lxmQIAsYAsOUBAOd02NjFV5rSV8xj
	 bI08m3e/VqG+sfDqGxB6cjFmYLWu9eOQRljYGgr84OC0WRhdJv4t7LvTWiPpYdwnQo4PK
	 TjdbdxSnDwNERpCRkgjDVJjDQxEawLH9v8H9Qgl/aOxHJW9RojiIIhk/hiI2dhPjcASBk
	 4IPjvC5FfClboLEF+La00H4fXrbiNUOKfwAZnXf+9hQf81Bv2RWpZDwZAQipwL0HcX93t
	 Re+inB6yHJLTCK5nt4VweSb16SbYHU7Un1+79boe3FjPWFoXgG0r4M2XUnEKcSNFqaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
	b=acLUtu0mLgmkBk/JvXsbxOouOVlo+czJuql88lPcfBOEzZq7r+SxJZuYhLDD2RFhqfwC
	 Tb+dW+s5r2zQ/CZ7skIpE4/5C0OeWDhFHz30cxTZHLmKl2V0MxWwzNJK+f1MBxruMoql6
	 C6Gt5T8N7GNlrbI27TWpIEkCzJb79wQmaRQ8eSMvtBAwWumCvTmlem2oGsiYAI7IY5zKR
	 lBrEPjZ06ZhXuYRlJWeHgzn9C4LIooZd4GpQicRWx/29bZx8pzOLif0q9kAaH0Hb9FJI1
	 cAYscacYTj7kj0ZrjJaS7yEz7gMvwg//DSHYZKb93gk5NV6odqG1kiy2b50vhD/Dlmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+EU0kWg;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDCD606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+EU0kWg
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so1048685a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935631; x=1798540431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
        b=l+EU0kWg82lh5PuIWiHpu+0nLXJurH/w0mK+JhJd58tYFhYDVpQjywEahs5J2seBy4
         6Qg9AIoKwHgmC9phYSEpkbK+EL1jjvN7bU2Dl3wnVDuc6vI4biTWTHR3Cr5Di8mKwqNz
         wZFoV3rBgp4TBAdfYHEKJU9xX2KcMgZU36ovmE7iySfgdlqO2jwaHuCuuf8W8UcL/KJR
         VCwkkHIy96kvpktHUKBPKfcDGyjywnQmExmUK7lcpWZISihb0WYvAyXbWWGgh3UvNBqv
         fr4tVn+7XhInDPjquftucM1ZIkbPsHfxFjaTUejsCvdju9Oy7Dqfyu+Ua5msE/xqgnVp
         A2sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935631; x=1798540431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/HCAeyQZxkTT+YVSYtBGXXgfTQ/9VRTbGA0GkDmF8gw=;
        b=Had4XicjI+Y5LGZSA5WvRh7k01gH5Bhn+8UsBo1++aWthYc+NB0hnMHiJFhHUPluSO
         EFaPuW4V/PsTxLdiyyOTa35m1kqAX0t4bjQHamihA//R0xSwRSEiX4/tqvkOcp0PRJzl
         mY2LWLwRy/AY5yKe58LFJ4IYOxeuFpU0/M2InycBV2Y6aOwYMClr6BqP2a0dxW+6zNjG
         NTEYFQrvCHBPFlwkyaWMd0Q62c5TgM6R7Y/4LLrpl/7vITbOhlhstT8bkqhcAM8qlu+Y
         IgNyHV89+146hMrEqHAgYzsNq1JRGrTxgB+VxsrmaVdn+jXOOW+z0KUSiu27tpd3F7rb
         ftgw==
X-Forwarded-Encrypted: i=1; AL+hErH7FMOwh659N0E7beuJxDVr8VmtJv/WQ80JP+2uyGUTIZqWxqJ82MUC50jBPNI2TfE/ul/RdYMAUzegbXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFlsrJE15ISNdTIt/36NJxRgqrpXN2TildnFDjmQdCAoHZiLc6
	VV5SOHVdwP026l7jlTU8RoHisaWe5qCzLZk0bEKhZcJ4aaU05ZxblSDV
X-Gm-Gg: AZFdTZdFxd8nwuK0HP4GDl9SjXiCEmNqs0or+eiatQPFKXq9Z2OfnQmiMPkOLJ/Rfdh
	YGLa1H3H3fNAFFdFpME9/j1vSyJx7vga6nTkzfnZpK/5iww23DUT01PItpDmplPpi0/L09caqCu
	v+AFkBljRp7FLQQm+3+LvkPzxqX9YdNfV2PztnQzKj1BS7BZJeo9NoRMx7ukwGY1jE1Mkwsh7YA
	T6IabeV5U4bW06k42NBSmw3g3XGFlp/vFYtawNBNjPh2OAQC3DlVSSnBuuh0CwywnN7xEAYHSOp
	3SCZpIfACK/FIkzkbj6EYASrU3gY5kUXYmN3WzKINZkyLglltdK8sojvsqsn2SiH98OSjgrw8yC
	t0m5KZ17+uyELdwJmU6yQzxEz7rk1dicrxn+iBSF4oC5Ujdfh5RAg1XJkeZXyhI6oRSsQl3bKJI
	hV29I+kpegRwvszdzFVcXNwpge7Jr0hLjyWsxdP8DrQXiAH3Fy2jXvBWSXx1iCDCxOBK0VEEL0i
	3rYjsdwLENVPj7Hp2gCDoMe2DRSxI+gKwRC3iNYKqKK1UV1FHj01ZdmHLSidhWhy/EMuWuPm7Sc
	XrkTdckxiCH6C6V6D0u/EaqUXWI4e92EcQS2kJgfAjKb6/Q1O0b30CtzdkGmCg==
X-Received: by 2002:a05:6402:1e88:b0:6d1:98ef:50f0 with SMTP id 4fb4d7f45d1cf-6d300d11283mr856706a12.36.1797935631286;
        Tue, 22 Dec 2026 02:33:51 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:33:50 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/4] pNFS: Bound GETDEVICEINFO page stream to received payload length
Date: Tue, 22 Dec 2026 18:33:19 +0800
Message-ID: <20261222103322.8260-2-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222103322.8260-1-coderzeng@gmail.com>
References: <20261222103322.8260-1-coderzeng@gmail.com>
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

nfs4_get_device_info() allocates max_pages unzeroed pages with
alloc_page() and sets pdev->pglen to max_resp_sz so
nfs4_xdr_enc_getdeviceinfo() can set up the RPC reply buffer. On reply,
decode_getdeviceinfo() records the wire length of da_addr_body in
pdev->mincount and checks it with xdr_read_pages(), while pdev->pglen
remains equal to max_resp_sz.

The blocklayout, filelayout, and flexfilelayout ->alloc_deviceid_node()
callbacks all pass pdev->pglen to xdr_init_decode_pages(). Because
xdr_stream_remaining() then measures against the full receive buffer
rather than da_addr_body, a truncated GETDEVICEINFO reply lets the
layout decoders read past the received XDR payload into uninitialized
page data.

Set pdev->pglen = pdev->mincount after nfs4_proc_getdeviceinfo()
succeeds, once any RPC retries have finished.

Fixes: 661373b13d04 ("pnfs: factor GETDEVICEINFO implementations")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- None.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-1-coderzeng@gmail.com/

Tested on 7.4.0-rc6 in QEMU over wire OP_GETDEVICEINFO across
flexfilelayout (56B), filelayout (44B), and blocklayout (36B SCSI
volume). Valid replies saw pdev->pglen == pdev->mincount instead of
266240 and decoded normally. Truncated 4-byte replies on all three
drivers and an unaligned 5-byte reply on flexfilelayout (with non-zero
trailing bytes in pdev->pages[0]) read past mincount before this patch
and returned NULL after.

 fs/nfs/pnfs_dev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/nfs/pnfs_dev.c b/fs/nfs/pnfs_dev.c
index e81439779..6515a831f 100644
--- a/fs/nfs/pnfs_dev.c
+++ b/fs/nfs/pnfs_dev.c
@@ -148,6 +148,7 @@ nfs4_get_device_info(struct nfs_server *server,
 	 * Found new device, need to decode it and then add it to the
 	 * list of known devices for this mountpoint.
 	 */
+	pdev->pglen = pdev->mincount;
 	d = server->pnfs_curr_ld->alloc_deviceid_node(server, pdev,
 			gfp_flags);
 	if (d && pdev->nocache)
-- 
2.43.0

