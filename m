Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441162;
	b=eCVuUaLpP0dAuqSOhZt8k5E9V63N6AUtnSgjEA6EBiZ+DpwOgY67sBHNWqf8p4hI4ZqL
	 pBF2TjDSgbG5VGSCZz2TdD6UgTNcEW+ExHLPzsMntMQNokhhLyuWUL7PDceMD8gi+xINJ
	 BtFKz3tQnJJjbmW/SFnUyRx+aawxVwo5ZDBAWfJBx43COwgQhq5qlVXWidn5ra0FFZgy3
	 dl7tzV5xuAHiIyjtcvjQ/HfV3sLaNgQ69DWhaLwAe0lVXAv/OpS1GDAjfxQe5Y9XFBPrA
	 YFH5a+/gvR4QsXnn0J5r60XvXxRRr3F+sSO99FZa0iGps9FzmCqs2Hdez4ssoJrsyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
	b=W5tamCw4N9PtUXXBZYSqtcX+9WG8BmXz3IXQkxm38YBS+qJ7WmhalwX1fmUs+ooxgpC1
	 6sSNlMP/P3u7QMYC4NGxxV68KwVedULMFDiz8fogswZcn1DsUIPsh3G6NOYVharIYNGQk
	 cHZniP/15DAIXjpSKRuF92r/ZKJJJrh8BiL9c7OYOnAIcSskEL+wclHYW0N/ZpoSKlBV9
	 Rc1zgZfn5p6erPP9vrKwcDqmD//bhrbu1rwsy+Rb3/RJPrm/+UY0ml1rgyaLHhNYypyVM
	 2ojB66B6cpRqsVoVNJfus/dyfDJGWaFRf7LZ6s1ZjM0ZMi5UjQDrZqmhVy2KlRje6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7376860A3818
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7376860A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hPTfC1wq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so19048695e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441161; x=1798045961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=hPTfC1wqmGNwCS7LopXb4j7mp7kEG+5enuWSF9ZdruyVgSb3qXpoS4cMnRZb3/Plsu
         QkmxXR2EV1Y2vbRcEx0CcwaDtjd8qo14eh2rWyIdf11R8Cr9TcS67OUbeaKPetOrL4B+
         qG2VQsXYOoXSDYRHGzOlyfvTu9tjN39Map+5CIo5pwalUkbYQm0CbnQR02ZyJhqez7ut
         C0LyI4bE9Ddef3x7vwG8laFCd1clByy1CbRbG7TfqdSqrrRv1AeyOTejU/cCr36Qsraa
         50B0Z17/IrIr5BMW1D0a6pMZXu6x8gqwiEmbxVvodAutzLTqYNBYFu+0qw1reZam1d3m
         w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441161; x=1798045961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XAHwc+0N2GKr05vtxfqGdaXpX6k4sVrPAuXYmP2SRK4=;
        b=DN4tOFbFZ47oYyi+cPW9FGoQ8/5wp+caeH95mszWvUIXr0zTXDYB9qeYAXqXWpDTVg
         frh4TQyXgZdSmrZc2heTLKLNK1fyXGOc9ZdUd3rqXWFjlKy23SA54Az2sHbIwPImCW92
         hvSPgFyvzd0QpzrV7kf50ZrQAGuuPKUqucOmU2MAqt8ALIZn9Uop3Euopc+ZTP70Vukf
         7KDVa95zVjSCEYXH8QVf7i88qnPCmd/gSEfKW+z0jsQzdE7/kVFcYDNSlEDHbqpbQRys
         9zpoofeP6BHlI5UhwnwB3EPPtnqCt4D80Sv8fcv6nkX/145e/CkPjkSPcw+l3++HB8Cx
         XflQ==
X-Forwarded-Encrypted: i=1; AL+hErHgYWEP4b43TfClbh23iBi14foLSiPcb4vmN8/3T2st7lSjxS94yIfBDDtSkXxJqwFKvKjnEwlWNOf0Xms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLf2KTC3o1mkSCaRI55LSb5FZr9WtyG2rBk+b3Uw07EybUFl05
	7T+yNcPRDumXSTc0nU2Wu+2Iel2se48Mu83MvIMJvoJZfhUQ9RuDE5x0mXIQr22zr+8=
X-Gm-Gg: AZFdTZcSdNI7yyi60MpxjEOeYStJOlqHbWxxyOFzcQothsx95hbYiBiGxPNczdB1p4z
	4/z+OTkEdhFrcO7bxgTQgOHk763o9IPXjBZXNpEjTxf5MIqVOi5CxceqI9APHrg3TsAnwisEmbM
	RFzcKq2SAr8EePwQNl9OIOUTpwiylEguABAL6b6xaEbgybxDPz82LKJa6jzfbQavKoRZsGKfqZn
	oi8USziDQeK2ioOo50GAGfSw3tpbUUFB9/xmmpbOJWaSKstGDvLEzfJWJwujGIFve2Oo2gN1Jkn
	HiLVLxgoHt+Fmz9/nYaH+70uWWvyGHsL73kIZMPoUJprRHn1Z0s5gB+BLZlnkWHhNHCFrTI1Jr1
	7K03VOC3ofKCFXr8SJoO6zH+xvIqkWXX38SD1osePaXGarjr3liCYOaIxApppb5l42xHhb6DJWO
	BfQVtHfgqERuvqBtW5MCeUmmza62fH0r6FlEndfhab8qT289o91PrmDmVMUcNBFYLWSljwC7ODQ
	9eL6dPAtXNxNNhXt6+jQ9iBz4cXsMEQlo3oSy8NuZwGH2YLywaQAGmWJxMc7EQG7rdnm+BRjgvi
	GfLJqU766/zf9b1NSCFDdCchZyDugZxsCIYBcQ6qXEUTWDqQKC53ukEvIIFuttEa3NNoMgboelQ
	kdVdTBuITCLYn7oUCYlq4bsRjwOcFYpcKqbUDBgM5QJxMMvkmyQ==
X-Received: by 2002:a05:600d:2:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bd936d124emr49108135e9.27.1797441160875;
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 08/16] ceph: don't wait for closing sessions when the client is fenced
Date: Wed, 16 Dec 2026 18:12:16 +0100
Message-ID: <20261216171224.1546604-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 16e30179505d..12f7711b0e9c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6936,11 +6936,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

