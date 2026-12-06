Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575023;
	b=taelwLvtMe8Q2llBcfSTgcNiN3nQXF2qEwBEQ5kqqNMC6zkzVUYz7vtvkWZ+14t3ldlI
	 hxY9qX/FJdOrhzuT1FG1Y2aarHcVZNT0cwF0G3e4TMP3H9TSnZlwDkCUV5ZfXjjaxowPH
	 e5BpNcnMvY7S4J0PwO932KkaHoVOrq0uSM2/qrLdMGbfdbZ17n2DIGz+70aPmfH87ae1l
	 pgNXim/1rZvcgV77IZHY8/3AjRlxQy1HagRkRwoGxrRhq6+ltUt/M8qORrJKapwFIzcVt
	 akONeVvQjHx9X/qlP9yXHkK5JZGQfmcoVnm3mrqcDoFyCTmVEmonfzBlRtJiKt9zeSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
	b=hysbkrshnYIm8KeSkCfJgQisjBGaBJSnzaG+nea7p2a5BCxEv3oVQXqYx2GRsZpSizrR
	 q+1nhooA/YjgLLpaU2UEeXjF6EZDlhLT5uS7rbXJxZTW4oiIGCJDGi8HebkWsWaUginxD
	 0qWXZA8LOzIGO4eg5cVMYI36wzyeKxLJ8b94cz/1n400etmJfempk0Ywc/I5fJux6BpXZ
	 pddXz7nyLvwe2514xgVweZNoyOLRsHOtpL6s//6cQKlKAJ1OvpSTqLCighvwUpLxwyWBQ
	 qEcGGldCmX/eZEB05pnk0+73qj0YuCy1KOXhsS7a9VhN1A1f01EqcF/y2pavMw0k3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPhdnq3u;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA09606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA09606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPhdnq3u
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b467581b98so20393115e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575021; x=1797179821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=yPhdnq3uD3UcxRVFLdRpzzkAVpQjEQId3JYieMMFi/iEK49QI0l/mZdYqeSYK8W1tl
         q34k58wTzkgap9I+h2UQyNkAZNxtMKvaJJpUqZWr/+gogMD2eKSj9UpTIIlF49vkhrB8
         LPgXuOyPf/pqE6+ev+fc0tl3bdVQQvF2wORqy6ZiWngemiYpli4BMsB4CQaeJCamhCS+
         wQ0T7H3hcoQ1ouX94SfoLy4TGaZ5yE2Pa4WXqSoTOaFjrgQsZjKNUHkW3XPWlptTsLPi
         DSN9KCmxeslM2JQQo9g++s+hJs4Qlw0nQ6r9jN4tIvg/fZn1NaVxclJVleZwVlbGXSPB
         3TjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575021; x=1797179821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPI2gitWIPSVlP752sNglIVpn//g/8gn0BY4tEN7XLk=;
        b=TuvjzHJ+4fuQHxOetilGwS0N88A5gCytnMqb62hztcVW30AFQ2+dkn7KIiA7BZpcSN
         wPe3FKV00lr64aZAlQLO2bKsRXcQyf3XdcREQacbukjK6MB9h1oYE5er4b+6zBdCUJ/O
         Zh7Uzb/zThHoeBrSK+nB5XWgsz9/IxdFSyEW7wo4T/SyO5r+cGOdS6ds9XWJggbBq8t/
         60jCSeOsvW0iDnkoT/jLKIKvv7/VxMmEs9j9bkHEda/V0eeLHKl6Cs11hsoeLaYkL2h3
         S8GyYQU2/TraEmxnf/0OkQy3XbPLzwDCxce8HACr6mxCH/TKriQpv8mVRqDrYooXvueK
         Nofw==
X-Forwarded-Encrypted: i=1; AL+hErHec8xxx6sFqnJPsqGquuXZ5kqo7JI6DNBa0gu7484WI18IBYqvvWQe7lcYMePQUzCTqn6AKMSM6oiyYYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pWjCOXKc3ezIDlN1asvzZRgTsN6aNjpHUEmikHdvqhaKflaov
	yab18KX2KGIFfiHkHM5ttk80H/IpPliwb1fHOiuxP/c4hyWDVAS0AguQ
X-Gm-Gg: AZFdTZepthwbw2nxC04F9GS98dsutf8gn9Y8wOOqAoM19U0+SmIwQsLD1mOQk+o86fB
	+E7W9D4Jo6j5JcWZvM5ek2swG2EbLBxVszV8JPjZq0UmuDlr60Z9D2NhGkKNs0q4LRnTYv5ty2A
	JuwaL28l+uSkyMO9Y1tORbSPzkNHHC4HkPEAlt+9vGsKtamm2i9tS56ESsFrOpG0aV2dqs/hw1v
	Mh6OlxpVtt2Q9keU/NZv2mui+do9teK8cYAoyXQ7DZkuGeJkDSvsDdyL0W+CrWldwHSbqVS2B5H
	SHBnfPNnxqBZJS3W9yr/w510aDKECEGjPVgVrG11MWkVmpIdwPniEHpB9Y4ybmJyXbbkinQQqmk
	f6eD0yghID6I8o5YH12SUvx5lNPFBL70jJKEdPWRtPorNmiN84YVmNtqLhwtMxM4q1/2i7wSzzP
	2nzBJZIM5LyTWvKlbZ2wbPjpqh+3ffKWrDJJjMLzOaHLAqUNxDq2OvBbq17X149YYAHLoMHnE5P
	GGxk9PifBNgEycok7C/UMEXTzXp+osBeaFR0g8JiSwvJ5mgZvWwJQhoQtpXitzk7ee6/M44cciG
	gLtFjbdwZix46Vf8dS+Vr+NQRj0=
X-Received: by 2002:a05:600c:4444:b0:4bb:781f:6067 with SMTP id 5b1f17b1804b1-4bbeb6fce60mr169415635e9.1.1796575021270;
        Sun, 06 Dec 2026 08:37:01 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:00 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v2 2/2] virtio-mem: use bitmap_all_set() and bitmap_all_clear()
Date: Sun,  6 Dec 2026 17:36:41 +0100
Message-ID: <20261206163641.430682-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163641.430682-1-alessiomaroni0@gmail.com>
References: <20261206163641.430682-1-alessiomaroni0@gmail.com>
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

Replace the open-coded find_next_zero_bit() and find_next_bit() checks
in virtio_mem_sbm_test_sb_plugged() and
virtio_mem_sbm_test_sb_unplugged() with the new bitmap_all_set() and
bitmap_all_clear() helpers, resolving the TODO comments.

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..19362d3107a7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_all_set(vm->sbm.sb_states, bit, count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_all_clear(vm->sbm.sb_states, bit, count);
 }
 
 /*
-- 
2.56.1

