Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270024;
	b=V4UhNugWHMYcSGeiGt6Iu9DznyP01L0kg4RPf0PuLWIgKDRWrL+oI//dd8tM+YEyLNOm
	 gD9CFbVl7+zHV5A4KKEgu1ajth3zw5X57UbUvylbsta0RTtN+E5p6DWESx+q7KGN30hpf
	 aJrMcGMnf0nX/RC2TGMKrXeFVYvKGfBZqFZhB9OyeQdYmtECyxtV1UM89ai+zLoQ6+YSB
	 Ch5IKtVefJy3AnXM+cP6XlR+CIvNvcWEr7JdVFQuyJ/zL0nE0q79hk/pIv2Nq4g2JscVT
	 XNUwpAOp3RNV6vH1imVxtQglUly9YmA5MkxOkMG6G1i0WTwjoRfxJ3/z7grEgYsNM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
	b=pRNNM0KqD40Kh1YEFnB3Jee5N5+vGcRy+BnkLn+Kwc/6oHTXkt7NusLoDULu8hLo40/Y
	 Mo6LQd0exrjIzGqDcihhy9jn7XrSZJdJZJRDPwvMM1dQCxT9KDE8zyxqPH9WI4OfWQ0ts
	 1MqR3xuQA6Ro3r2YIHAvDNpz25EQRylEvwe95LFWFuWFhNjqi8XZUcoqaOFSvgB2+vh3R
	 zgCKH+M7QS5DdSb4SdfMi0IVf6MpdJ/k2cNNsLjCQuWdExKEJtfZ7cjKL2mTrQ3lzJiNO
	 OT2TvmFMMqlLNWOiKAzFA+4difhJv1fAuxMOGYmmk7S+V2LIuD0eFqUDNY6X9U2v93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYyBlIOf;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3BA606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYyBlIOf
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so8914839eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270023; x=1797874823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=nYyBlIOfYYoIxqeZd5AV1Q6/g9SHJk/Xn4kV3u7QiiflyFOEbjknNy/ZlOfZYCEJdS
         3Pk7MULwoO7fapkxw4mLVLZy3BVb5uG548Ri7qgAHu7sRGUjzAtzD7QOSYD3T+eI9aSl
         qtz95gg1jZjtKvU187r4jfBX+fK7hGIwnuXjwVYhmvksVey2XJy1LvqfnOpVZpLw/9kj
         iJIUp7ueJahXfJasOAxX+Uldbd3uqNbv786t1R0HbRxMuJHRrFF9cyftUHD5rZRDBBZw
         iLCrsADr+/ULARO+SQ9QjITPujO0GH+V92vR2dZ6CPFixPVtKGBxwkCMtlHpVQ9LyHz6
         KHOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270023; x=1797874823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ut+WkfBeuTORIDp8yp7wZ+Aw4MXDYUKrao73zFYi91Q=;
        b=WGlPdwZVxd/NIiRXxhN59rI320U+knRLoCgulVRYv+Q9my5Be9qtFmf0hgmbeH7O5x
         VYfGS2jljBQvDv8g8HAomRPO/N3BMBGXqeUZAGqAxBTdHAORGBroUC9N5HAAXWvDqcaL
         J+NxlAOeFYG4PCf422PQQwx9b82iZ0PRh7JxzLUUYg3cbhemCtVZs+tAuP+of6IEJ79x
         j8jHYqDmaiIT3Ov1OKWZDzZBrGcFZkrFUfpvyKFtH6gkpn0zZ5HfsduDKUN7VhqTifpZ
         Jx2JP7eSPhtOz9lzFg7/jhSACmCcyziOEBOmlgT6NmLXHxASEowibhyzOCPVhe3oMQ4j
         uWGA==
X-Forwarded-Encrypted: i=1; AL+hErFD3LlzHG58STXU245Ru2TAtQsw4OnAYHUTzuDwsiKrim5oUsVcMoKMbCeqXOZPf7rWukrr2/TdoQccWtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdYzLZ2ny6w5c+z3EoTUpNnvUTsYjc7emHzs/gUIbbmNiknvxM
	K5hyV7/V3GzF0XzkvCQ3hkDQVvKyEkYAAqDFF92tvj2v7FU0fArYwijo
X-Gm-Gg: AZFdTZdOVDXd3m5e+Ppm7s46NPn7DpAUM8dwDk7POZH0DGzBctOTRNy0A9LijrVx1rc
	0ZXvWLmjYWxPYSE+0raxuLOds7zBibrujbK1zW0eVXb/Vv6PL8oOnByoQ/BMqTCR+pJb2V/AVDa
	Rhhsh2cFNOLCcf+JbUVGDsCgPpoUEAoVfSSHS5zZDewPiyQ1OFQQ7h+kXGMp5O43RtfG/cmdGRl
	62q5Bs2RDnxynqAeL7fy2G5HczPBoNQvaYIHX2Ef4tCHLq+hraIKhoHuZhZMuHzlyF4IzrVijqM
	6NkK5c9MXsIJMM5wDHinT0YTkPEwAN/jfbRRIE8brNfGckIgd3v5/BXgfAG4eXLrPbfEpcAA3cc
	nAus3+654lU+psz7JRQhzefioqgVLs47IGuq+/nhkBgUcmVBe1R1Wk86s2OHFrDjfEAj8Nk0zFM
	0IP9OPMprLFVYK6jkMKYjnUHlYOnRtV+M+ASsC5iraiS2VTZgwORKi7rYZmUHSXmu6uvjXIUuB7
	5GCEo4dOkI3pC55S4zPGatnicwEydBAJnK+5DUE5b/7YPB7+FMZ64CpKeqt6GPSiHk8yRYiSk0N
	SXpblFugJ9ePZ7VAPKqWtERfc0TN7HGnTaCGt//NCTlHI7WRKlUj9tf4v8xJXLm1lgFgBxq/PqN
	4y5fAn9dtcHzxHSLhSFhe8uylcuLKoXSsKg==
X-Received: by 2002:a05:7300:4305:b0:389:fbcc:cde1 with SMTP id 5a478bee46e88-389fc99ada9mr7846197eec.39.1797270023363;
        Mon, 14 Dec 2026 09:40:23 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm26716819eec.20.2026.12.14.09.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:40:22 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Frank van der Linden <fvdl@google.com>,
	Jiri Bohac <jbohac@suse.cz>,
	kexec@lists.infradead.org,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Date: Tue, 15 Dec 2026 02:39:02 +0900
Message-ID: <20261214174009.95841-3-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214174009.95841-1-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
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

reserve_crashkernel_cma() prints the requested size, but the reserved
area is rounded up to CMA_MIN_ALIGNMENT_BYTES.

For example, crashkernel=128M,cma on arm64 with 64K pages prints
"crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.

So print the size of the reserved area instead of the requested size.

Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
 kernel/crash_reserve.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index eee37a11380c..84b8d31cfc55 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
 			crashk_cma_ranges[crashk_cma_cnt].start +
 			cma_get_size(res) - 1;
 		++crashk_cma_cnt;
-		reserved_size += request_size;
+		reserved_size += cma_get_size(res);
 	}
 
 	if (cma_size > reserved_size)
-- 
2.53.0

