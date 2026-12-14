Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270060;
	b=GEqdsky+oUZHIYPabgtVgFG9UnlYt8QlqlEaxNQhm3nhFBzPe2du7ak8m7DZwl3wP6HS
	 SAQWvaLgZwbg5MNKnwZ18gtU1vdfi45rA8YwNgOYdS7dsWRocsEwliNAUfpmq0RV013On
	 7b0TNlZDPkqURbMKPifHbIyaScloOq/rmqchG8/IKLyPYLstQH5agTIsaDjdhudqekPcS
	 jCbR9fY+RK07FC32uNB5bBZCcpjXXaN9fzGJfPU1Lo5Ed2CFeK3Xosf+V/O37LArbv+Ke
	 j4gQz2P+RDaHwKhltZ+GHWjxtcML9SHaqjt8LuRuwB4VUlQjHEYZJ/Yunxk6IgrDYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vdeX7f5mNbIlB/tRgvWpX0IK4P9+vnI80VSB5HnvY8U=;
	b=VdE8dVDlJmBvHq+Ae0bLFiAykjDBw9jYRWiHK4DXP14sjB1QZkWEC/4x4kJXW8A3QIlQ
	 GX9BtpDO9h/a9YRO47EH4iiFusUnqTwz1vqiRnW7wJHxpLxT5IYE3uUCIzUQjLn1KL0G9
	 n8LAXzcWMPoDIAtnqRcvOP7R5Jkbm+RrDW0vJ5RgNSgltfbexkmLMkP08OI5vEOasWBth
	 0ihLqi8AjfSYAQwxXflKEkmjT3IKe4U9kK9wvLWk2LmXjzFnhr8I3ecxBFI32u78Ir762
	 KNCWtqnRSeoX+jotf7rF5V5E4QsyJ8MiIDyCVgn2ZqDefahHXb97JSaCBPJJF834yFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc6cfJWI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBB8606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc6cfJWI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so270834eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270060; x=1797874860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vdeX7f5mNbIlB/tRgvWpX0IK4P9+vnI80VSB5HnvY8U=;
        b=nc6cfJWI8wkqoS150LTPC/2GUE4JZKSPcB2DhPKF2HGghGkQwlphRyvH+aBwTAZrrf
         XndfK5aG0kH1tGDhXV7tT47JkNBK2dJ/mGEPLLdBqtOtHGEh6gbMa3NmX5TVKHhzupdm
         JddDonFOkNNRjQmvWQAOPW1jZsUa60OsrfQ9LlnD90Bg8gfRGS2Fe0IZ0QovjoZ7yoGC
         GV4W3Gw1SiNU24nLnLGF634AkzfUcdTj7M7yTNS5sRPWVk85X2/hSKDww9rRCsLlFvy4
         CJlO44mMGBBGxmaR0RVgZ8DSqS2+CrnRY4aoDGxEzsohP7LkJWlDcIPYLcmqpt34r5nN
         boQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270060; x=1797874860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdeX7f5mNbIlB/tRgvWpX0IK4P9+vnI80VSB5HnvY8U=;
        b=MzDZ7HesU5GfEg4cQ9IjgS+3BmzFh/RpVI4Q7u+4iizzEX/K+vFV9s+hIH8Bjew4vT
         g4ApGPZMYieUVVNfpI7tgC5spH0iCvfZ8GP5hTwb6s7WlPI7iTGETGQWA91GL38MlXez
         mERlFGrM2y4hDJu3zlTNjREkTJ5lIBPLDVxfmcFMaadPtSP4tnMvaW/MTglc4kAaZFdC
         lEN6tt03MDrnnFnmkYX8rTiXV2YYY+i2epQtlRKAKsBTqG8+zcv1NjZK9EB094sD9cvF
         Z2WlE92Tj10CcTMpLnHJqpndX/C+LGiUAJoWlzLBEK34dl+xIZMBYn0mxgoEGplFHkfC
         UD4Q==
X-Gm-Message-State: AB4q+uFQx1AsPLXcBa99N10aqtdTJJ34jdwz5WZ+U72x2eTZ98pF/la5
	sFbu2yY3ka8MfS95JnpBeMkn2v50LXuNZDgyXIWLBIW0VpYnaVQO9OsrkDonLg==
X-Gm-Gg: AZFdTZefJX+YsOffyaEbGXB/KwkVnr4maFJSR/ype8hLiZzFp47sarYdEt89Xb4WXX+
	WDC4o7Jk0kR0fZ2fSankVrN6fwRHXF2Qe7xhqEFGVYkGglT2zWXd9lJEYl/cH6CeUcs5ICYNSuc
	4rpiu4BvvU+pPDCDsYAdpCpZxIb2zeDAMWWwAZGF9dJbYpsQmJYNscUyMUyI0oWoNFUGMHxT0D1
	ouSTbs+lVUzrM3kRnN46EtmBSHtchbrcC/xUhi6e8fi4KAd8Lpum44yk9J2Wn9NX4czXDfRH21D
	OFJg2vsC4NoGUxwZjZtadwQgQzq7avSCwB3XyCc5Og3Wiyp1EvmsA09WjpfPL8B3NZr1bAA0I3J
	UBNjTIbNH57umZMqRg4MuSLoCniAXgdOKnpxYTpoJlc67A0RGrs9jmTJY6Gebcf45fESY61O5aM
	VP+aN7zUGcWUU3ZTw8LHdQf/jMysrmbNOLyswYkbswbJlooPzEYhzGEPjMpiA42sgVF4vyVydY5
	NQwznw7LEH+WxjRsCpvt+FlxVas3W823Glb6oR2j47qxsKATnRRJSgvKbCpuE6l6nNnI0/gy4Y2
	hIb8ub2wSw==
X-Received: by 2002:a05:7301:7bcb:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389f6313cefmr8631449eec.7.1797270059396;
        Mon, 14 Dec 2026 09:40:59 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm29719637eec.3.2026.12.14.09.40.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:58 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH] lib/decompress_inflate: Try a larger gzip output buffer
Date: Mon, 14 Dec 2026 09:40:51 -0800
Message-ID: <20261214174052.4180022-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When gunzip streams output to a flush callback, it gives inflate
32 KiB at a time. Inflate can copy the last 32 KiB of output into
its history window each time it returns. For a gzip-compressed
initramfs this can mean copying nearly the entire archive again.

Try a 256 KiB buffer so that each history copy covers more output
and the unpacker receives fewer callbacks. On a Cobalt Qube2 this
reduces the number of flushes from 457 to 58.

The larger buffer costs up to 224 KiB of additional temporary
memory. Use __GFP_NORETRY and __GFP_NOWARN for the speculative
allocations and halve the request on failure. Fall back to the
original 32 KiB allocation with its usual reclaim policy. Keep the
preboot allocator and direct-to-buffer decompression unchanged.

Measure elapsed time around unpack_to_rootfs() for the built-in
gzip archive. The numbers below are medians of three boots per
build with matching archives and event tracing enabled. All test
systems obtained the 256 KiB buffer.

CPU                                 Before      After  Reduction
BCM4708 Cortex-A9 (SR400AC)       523.5 ms   480.7 ms       8.2%
A20 Cortex-A7 (Lamobo R1)         768.1 ms   695.9 ms       9.4%
Feroceon 88FR131 (EA4500)        1583.5 ms  1605.7 ms      -1.4%
Alchemy Au1500 (MTX-1)           2428.6 ms  2143.7 ms      11.7%
JZ4780 XBurst (CI20)             1406.9 ms  1397.8 ms       0.6%
BCM1250 SB1 (Sentosa, 32-bit)     537.7 ms   528.8 ms       1.6%
BCM1250 SB1 (Sentosa, 64-bit)     652.6 ms   643.6 ms       1.4%
RM52xx (Qube2)                   3814.6 ms  2975.0 ms      22.0%
Cortex-A72 (Pi 4B, 32-bit)       4954.8 ms  4783.1 ms       3.5%
Cortex-A72 (Pi 4B, 64-bit)        819.2 ms   794.6 ms       3.0%

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 lib/decompress_inflate.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/lib/decompress_inflate.c b/lib/decompress_inflate.c
index e19199f4a684..38dd6ec164a4 100644
--- a/lib/decompress_inflate.c
+++ b/lib/decompress_inflate.c
@@ -32,12 +32,33 @@
 #include <linux/decompress/mm.h>
 
 #define GZIP_IOBUF_SIZE (16*1024)
+#define GZIP_OUTBUF_MIN (32 * 1024)
+#define GZIP_OUTBUF_MAX (256 * 1024)
 
 static long INIT nofill(void *buffer, unsigned long len)
 {
 	return -1;
 }
 
+static u8 *INIT gzip_alloc_output_buffer(long *size)
+{
+#ifndef PREBOOT
+	u8 *buf;
+
+	/*
+	 * Inflate saves up to 32 KiB of history on each return. Amortize
+	 * that copy over more output when a larger buffer is available.
+	 */
+	for (*size = GZIP_OUTBUF_MAX; *size > GZIP_OUTBUF_MIN; *size >>= 1) {
+		buf = kmalloc(*size, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN);
+		if (buf)
+			return buf;
+	}
+#endif
+	*size = GZIP_OUTBUF_MIN;
+	return malloc(*size);
+}
+
 /* Included from initramfs et al code */
 static int INIT __gunzip(unsigned char *buf, long len,
 		       long (*fill)(void*, unsigned long),
@@ -51,8 +72,7 @@ static int INIT __gunzip(unsigned char *buf, long len,
 
 	rc = -1;
 	if (flush) {
-		out_len = 0x8000; /* 32 K */
-		out_buf = malloc(out_len);
+		out_buf = gzip_alloc_output_buffer(&out_len);
 	} else {
 		if (!out_len)
 			out_len = ((size_t)~0) - (size_t)out_buf; /* no limit */
-- 
2.53.0

