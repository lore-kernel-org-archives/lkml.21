Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828621;
	b=jHShP4qdDcG+Bzp3PbMZZTf+2qcVwqY1D+Y3NtFTOuF07uDDS0cUdy1ZLzQW34BOfrdn
	 jFT1w9W0n98gPzjTpliwnG2gE6BE0j6j8IbXax50G9WtriBiFJopTOpATuF0mjWt86TCo
	 L1I7ibqDx+vLlaB5kH7I+xkkkv8tqSx6ZfWWerIMqgOYbGcxzaVEb5PTDxwFbonYe1c1H
	 6xiLsMKsGa3XyrSHIfXgXlxs58cUl/G3KR9kIvVJxyHpBJRyfwEbb4owhcAF7YndfL7P8
	 qV4aYFHp2wuL5W1CKk++CH8dChmbF0XrypDkJwpEbSFDUeiwG3hwkYJmpeCsogNAFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
	b=ifvdlmRie8R3Fdgmxdk3GMobNIIqrKhulgw0+6GHbE+evorA+2bLnDn5Ke2VmJp88ab7
	 1YrLHv9cxIIGonMcHngJ0gc7LH6ZbKiclqnwZ+Qpf3zVMpxOywVy2Gqy/4d14MY6The7C
	 QPVE2Vq4zm9oUOorXSIJEpmjCf7jXJp9dWB1fsrgPZ4QJPputL44xya2m2YTBqwENGJI4
	 TrPfC2fnSsnFbwhj7kAYeFPrJxvRdnHuydMLJ84J0JKh7V99KXY9AjO1OdgYBZEIYb1Ad
	 lZTyx9aNeCyTo9jkDumUoFnCj8u5rSPz79s6ZnuZJRC6KBwUYFS/GE3HNLW3Q+USoNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470EE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so2926580a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828621; x=1798433421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=CwKhBvFz+38xQYqTkeLo/KGSA56xHn025N2h9JSFE1+ss1HZhcVczm3+v849G0oEyy
         TnCAUA+bw2LjExvWwazmD3P67aygfCeWIysLzKNTm6c0adyvW+LnpRik3UWCaf4u/Tso
         qQT5yXHMlkdNHrBmlhP98DZpe0D8FAyIGvKDiprfOsiXw4Ga2Bc+0aXdu82+cWOi2Mbt
         VV51GtIG3VQcJf2MNKTXbDtbNA7BLQv7Y6AIb8q4F6uH4tBFm5YyjJMc0tmBQ6pBwydM
         huLJ/uCVFhDZNytoE0LweLJJNa6lzJdwlDRHqtU7I1hUF+zLan2Bi7XdWi/Gsri7phTE
         mFBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828621; x=1798433421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=uF3s97e2wZKGzTkIS+YIlLhaJgtKWb5RuAIseIWz6viglYqBSUub6T4ZDASti0Chab
         zoYUxOCJ1z4bV3cErSllIJEGX4qXCO9a6+4rVTrQNTOLYgg1orwHsi05gMV7h4M9m7am
         mCGdesvYoTHAfEySe5+JrH70zJgcG1eWDHbAK/X7A00YzKxe2abheM92txsRaCus4Mt8
         8YqWArrxXd2jcelQVI9IXmduHeYr2zEjoqlCSOWT7VWdDLYzIlPOVLNm4yvY7TrhiHQ8
         D025JmA2ub6oRBNGsbSJUQ+TUUoubrg1K9eiSOwSHuejdjeajctCQLRT1LHVWUnYvANu
         QK/g==
X-Forwarded-Encrypted: i=1; AL+hErGRryDnzKSx0Zciw9Mpqa6/X/lNRYV6yIVTV2USnojGqgXwdzUSqAKpgy+Bz4fC9SEZOxXDL0/4K+y2La4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKv9or1wXzbbHp0snQaUZaAUGQyi82pe/puh8+uAEwa3hQoxkL
	MNlSC4+cU23FPqP6km+iabGAMGVBw3MwGuJkKl0ApyKIJsUx6VSVss3h
X-Gm-Gg: AZFdTZeD1kmQAPeCTRrexLUrAb2O8rEJSi4Moczabd1KG9wAi4kf8ulUSvJVSNnpsge
	p1t68A/n0GvIX0MP/aMu4AaRhSYHLUsLDznVlPkNEUUFAbSfEL/rTqDn9mMM2Kd6ix71yaLVdCG
	OJ6j001CWzJgqANijc5FNm91SWxC6GpKwZ09xt4nEsJuPFGBs4D4t2Ncg8fb87GVWVXfmpGZ7fS
	/nahslnFy9t18BftMKgE5RfBSQ/9r/HnzUqWLp3msObDoRD9geyKRANwZHCd2C7es1p4nIyS2gq
	hne9LkTS6ZaYyNuTzUMImuaGd6sFL1c0A6SwbkKQbTkRzkFDp7jnbGucuUZ5rv/6GL22xaXPENb
	BzjLR01lvVKsJXVlFXgls5szaTkzjsaRSjZW21xErGV2Nsr63/4MUOgHTbcOxfnhjwwQ32ceS3g
	LTMUTv2JRGXzJ9rWjUkwAgGRumoqvC8ZOxmiXwbt0DyRSrf1OuOVEia7M5QIhdvrR0trDk5lvYD
	jQyAeQzkkn69UPxcupv937F8BKigSzQqFHxCcNq+RrYZ3pqIcEbevWtxoKUF4E+vC8nT6acQTKo
	+A0M/PP+xbbwvLoLhgFarXljWseqMi095/bCbhx5FiYuTC3JPqteeXlDCbp+c44BTmPLgErw3HG
	Uy0jEef8mPsvzBel6WFUGBqMcEx+5z22fmqM=
X-Received: by 2002:a05:6a20:a10a:b0:42f:cdd0:a023 with SMTP id adf61e73a8af0-42fcdd0af1amr232474637.19.1797828620491;
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm4322261a12.14.2026.12.20.20.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: coda: Check the payload size in coda_jpeg_check_buffer()
Date: Mon, 21 Dec 2026 13:50:06 +0900
Message-Id: <20261221045006.47263-1-hyeonjunhong330@gmail.com>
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

coda_jpeg_check_buffer() looks for the EOI marker by reading backwards
from the end of the payload, up to 33 bytes from it, without checking
how large the payload is.

The OUTPUT queue sets allow_zero_bytesused and coda_buf_prepare() does
not check the payload, so userspace can queue a buffer with a payload
of 0 to 32 bytes. If the buffer starts with an SOI marker, the search
then reads up to 33 bytes before the start of the buffer. If those bytes
happen to match the EOI marker, the payload is also set to a value
derived from a negative length.

Reject payloads that are too short to hold both markers, and stop the
search before it reaches the SOI marker.

Fixes: edc16cb1159c ("[media] coda: drop JPEG buffers not framed by SOI and EOI markers")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have CODA hardware, so this is not tested on a device. The
function is only reached from the BIT processor JPEG decoder, which as
far as I can see is registered for CODA7541 only.

What I did check:
- A userspace model built from the unchanged function body with ASan
  reports a read before the start of the buffer for payloads of 0, 2, 3
  and 20 bytes, and none with this patch. Buffers that end with an EOI
  marker, with or without trailing bytes, give the same result before
  and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 drivers/media/platform/chips-media/coda/coda-jpeg.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-jpeg.c b/drivers/media/platform/chips-media/coda/coda-jpeg.c
index 835225383aa1..9d97f8bcd43e 100644
--- a/drivers/media/platform/chips-media/coda/coda-jpeg.c
+++ b/drivers/media/platform/chips-media/coda/coda-jpeg.c
@@ -244,13 +244,17 @@ bool coda_jpeg_check_buffer(struct coda_ctx *ctx, struct vb2_buffer *vb)
 	u16 soi, eoi;
 	int len, i;
 
+	len = vb2_get_plane_payload(vb, 0);
+	/* The buffer must at least hold the SOI and EOI markers */
+	if (len < 4)
+		return false;
+
 	soi = be16_to_cpup((__be16 *)vaddr);
 	if (soi != SOI_MARKER)
 		return false;
 
-	len = vb2_get_plane_payload(vb, 0);
 	vaddr += len - 2;
-	for (i = 0; i < 32; i++) {
+	for (i = 0; i < 32 && i <= len - 4; i++) {
 		eoi = be16_to_cpup((__be16 *)(vaddr - i));
 		if (eoi == EOI_MARKER) {
 			if (i > 0)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

