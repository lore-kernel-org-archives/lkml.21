Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181348;
	b=jrdrb1V/tK7UU5NBlu68pwLHezyWdv6HKJdIXQUiT5iZtM1i4Vn4bAxsEOHPNoGhS+l1
	 s7+ZrZvRlJ0YrFFe+tx+jsTwMcdb+p18jbi6remg6wqfBWzGBHzL6Z1CudimjKiLOCD0U
	 RLTfaM/thJXMxGYGQulaAb2aJf54L1ALwdmeUClz12zt2pM1RHh85NZxQmdaROFil0rh/
	 ut4kcZ6x0AsuHeCTIbdw1fsQhQwvMts7FvwQuKfW+pT+v4zXHvL690eY+rC7MyvHzyGUU
	 dffVhnFyc5DjnxiOPfkAenDCjYeZujdYf7433GVo2bOMZIoAUA8EOoG2IoSK0WfydtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
	b=ymcBsyrpulopJ8iN9AfsPu8azKTzSD5YvXS3NCbzs660sEs/VnTUKuhAambFF7z6bjYw
	 NmFYeLjGkR1CYNXNeHiCAZYU4vot4ZZfIZKmdBnkwoH5gKeslX5aBpqIi7I6/JOMJ4oUa
	 kHNB0T5dU8+DJOD4wrRBk18+XtkbAwoZYKjB5y7fdwpiU0Y5idYsqXywgAiaKZYqJUXKy
	 3A+xISUfX5/XpFXO3Y+d3dH3cQk4aK8JXCDKw6rNcrGawyiK2PjHs18YLlFGLfW379NoI
	 hj8qasMVV/xSEDK/WNW5N4BhCNqP5e715NRIx2S/grxF+LNeb4II/NSkIQz7wXpoXvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzXhckdr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D214D606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D214D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzXhckdr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so116124025e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181346; x=1796786146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
        b=CzXhckdrMhZpFlkxFajn25VWwBb9M5WjLF79rmxONstgxfc6rCGMSKxrrVK+E1POW/
         L9e7YoMrLMBT55nDRH7CTx2r67m+cTPMo+7P91+wQczmFP89dLiniU+k5kbkLfPIuQ0S
         GVPwE60rKa7ltLcyE9+/NTIqvqmj8pxRGCin9cBVCjIvOzgsUKIDr6y5WJIjJl69dBda
         8lD8LyWkQKZd4M3eWOcIeINiYxTaV2H4sZvsyPf5lbY6uXjcaJmYhyb6tqGreoKA0i8Z
         33pM2TiuFseJ3IotMmOJnY8PZqZhlz7DCoheM4PZ3DQAFPmJ0ev9T10Ic456IpSbi5rw
         HG9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181346; x=1796786146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEVTEauXaRFmHoBY4NDKieh823EWeUmEQ+QkpaW2zQ0=;
        b=a5NP3H5RJ+qP4cNNkk3qmVrZqoDEYauR7cYW9fgE+P1CwcA96TIoEO5b77DNPAP2NC
         MSlx9cB9dknUd+SXRggwKG7Fm1sBciwOdJzuHy/I2b2fiH46GRValXWecCqjMezIQlc5
         zaZkWzmZuF4y3IrXEvBpIwICdDV7PYf2yRSxhh/uvom3BQayT4LG1CrBmptEM2MpOyvM
         cgf5xJWBwr4aG/cmp3rz+h1uxt9N+PSrldfxaBWmeSEmxogDI4B8+YZeo8c2AjzdStwq
         XerDt7d+x5WkZ2rylabQskogTjBcuQCce0vaLVs7C45VBXav7NMcDsFGsSbUwbbuum9p
         ytYg==
X-Gm-Message-State: APuU4Z80utmy2bkHYdOcwBUNusFojMn2gM+BnWoUOLhQTiOq6lIjRLfy
	3zh0pcNAKHZKSCCSe5P3X7MLU0Nkh3FbtDcBwNfZZgY+KjUmrF5Lkimc4POdcKyPCej19u1p
X-Gm-Gg: AZFdTZekYFFTrPat6lwPyrc/5XP4koOxGU4r2ohGVaDHV9tc0Qp2sZqQ2xQlZX2+Akl
	foOBSklkKR0eP0CUEZGoVp9uohN8d3Ktw/Y7mpOOVyvbAW0RKfuse8FP5hUAyvVCQLUm1wQKFKH
	KPzhHAcOd3/DhfLVi/iyZ4ydDu5hcV05FY/iFS7KXUfNkMp8OvHmMiNGbBU+AvXt51fsPmGDJor
	qmYS+oM2OvT/GYJOWL0PR7KkHUxezyveBTeHza1ikQmyFmKZ9z2/x5vgMi0Oub45dsKHEL53yZ6
	XtrDK+f3oESAQbmAkHKrRiMFTlizjboXsH21m9UAh1zO9NGktZ3PmDUiBFbN3Hrf56mBUnRXAVy
	x16y1f80kaqhFqeb8I9dLlmgugPVjWsSmTSw2x2tbywxkndnma8zW6rf+GVAlSTZ6BlVgoFWSBz
	B4dL7lfPCvBRPYBzqLPXFFijxCRYgg4c9YY0/6U3xjjhCN3clsEiCzrI1CGWHN1KZOZ8Fo6sJJ0
	vwRp58hsf6XMykj8RtnXnvWT+Y9OnDpdpZ298w0o4pASRAsEWtUuSUc4kdeeLppcTss2XwIisTV
	AoLyAdARvt0wGg1teaMUfrv7RuU3PBTlqVo0eA==
X-Received: by 2002:a05:600c:45d4:b0:4bb:5df4:685b with SMTP id 5b1f17b1804b1-4bb88926da4mr784344435e9.23.1796181346193;
        Tue, 01 Dec 2026 19:15:46 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:44 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	ntfs3@lists.linux.dev
Subject: [RFC PATCH v2 04/22] ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
Date: Wed,  2 Dec 2026 03:15:07 +0000
Message-ID: <20261202031533.1665444-5-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so PAGE_SIZE >> SECTOR_SHIFT cannot size the bh[] array in
struct ntfs_buffers.

Use MAX_BUF_PER_PAGE_SIZE_MAX, the number of 512-byte buffers in the
largest supported page, which is what the old expression evaluated to
for a fixed page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ntfs3/ntfs_fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 16e7eab3e16d..c742a2b9525b 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -130,7 +130,7 @@ struct runs_tree {
 struct ntfs_buffers {
 	/* Biggest MFT / smallest cluster = 4096 / 512 = 8 */
 	/* Biggest index / smallest cluster = 4096 / 512 = 8 */
-	struct buffer_head *bh[PAGE_SIZE >> SECTOR_SHIFT];
+	struct buffer_head *bh[MAX_BUF_PER_PAGE_SIZE_MAX];
 	u32 bytes;
 	u32 nbufs;
 	u32 off;
