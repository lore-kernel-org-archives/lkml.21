Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526832;
	b=f7eJWhoK9s6aO4EHjQOJKBKcokyg9fKt8lBsE7he9nb6JIk01R9TKg0ExJQG7QB1b+fs
	 jSH/LWTDkypTNTVHkqbSkOBe7kgq4NGubKMoBtaQVHNU+5mZpsk+CfzNzXJ85hcucjRHP
	 3l8OKUyPeUpwH4CZSPiUrr2xX27rrJB/W4puRhjb6Eg6TpNtBcxoxwvljXylUPWnwMdf+
	 hcd4rWylBvEyIhAS0HS+EJUAsV/s11/CQUyQcUPqzy3PFZM49BTXVNlPVzTxr59Ee8uel
	 NxlYfxs3AYdeabFg38khofuf9K2fmAyQX8O4H1iPFIdOElr4IqhD31pb4WEWlBCwISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
	b=xp+8EmKc6Pl5dVsMRcZYvh9wQkuK60+/PWBrQeVGL+2T1lrSvpMxuw3ZcCxs6C5Jjhho
	 t9mLM9YztD5GZf07NKx1wSY4uPMMiyrb/ICHV4vCp6gxy/e2XQOJb+airJr1xlJoFupR1
	 bXYByQWH2QyYfCgBuI9u/vf/VkR6/aVrlF35rB2SZa/LRoJWfDPM3E43hweA+B2Csf8bv
	 BG/LKtSnIn5L3FwGdR6bcGhMQZQr8Dj/x1mFXzQy8UHP6mwBWGzNrDBvvs/CkPeQEVvf0
	 IQgmvS5Pq59jgkgNE73abzRyTPWCAN5mOgLs+kI92iUgwzHXsPHdUUwrUAFnJquwwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C1606F903
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C05C1606F903
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso495897f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526830; x=1798131630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=X16r8FfNH24mfrZA9fEaeBJoq6BUgs2dcZJTB0Fxm0hpUUGGIZV9/vITOjinYFG14y
         2upfD4Dnu7DLsH07hvyLUEfZ3N+dRtw/tfd6mmRlMPIgvyBRAPcG3c1x3LIbWJa+Nndg
         NTu6LN/LRJM2rZfKk9DOBggFSMe1hl30uzs8oWBWj2EO0ss6cm0OlWpxkZtJC4e+1Y0X
         nfpQei6VOwtLqQXPoP6HBXdxtvQw/GxUIGXMURnsBMKC94L5io3jDXWe9gwO/p4X3xgl
         8aNcVygjc2nJGGwYxu7ZAgVqnKKfUDBQiqKFdJtC1axUCH5G6TUGf88xEFlzRlFxzaJq
         hJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526830; x=1798131630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=e5FWP2DwNgbDuUeaDOqh2hnNpBTslmiyiE9V0RGNtAfWofSbeZctcp5kWAxAJoUAZT
         +CfyLsbB8M/HiFvVdzzCjyzeuJ91xnj0YnniOM0KpysArRhJ5h/I2SkPS3qQDnsHWhPU
         JGX2Xg9HctOkeiF1mviaVcYZxOgRXvjJlFNu9sZLWAgsMyk39Z5nHEVbtFYaZkn/CzMT
         1YfREzaZ1ucsaU1Y5WhHFqzNFfTtm4bOXNEhf5zeOKvFzLlwL4QBisEgvK+Cl9K+yltF
         GnEqyZekLPaLHP72Ln+XqDKHyD5KAojdRSaW9vN5MDdAvCofhrVGXZsasQTzYkMDbUSi
         FEHg==
X-Forwarded-Encrypted: i=1; AL+hErGfuzNh4wa9xm/Q94JV0HICPv/nZX5PBIPs9B+7Tl/tN41wjpnnEZTG/ujLw56JH1l1DfK20R+SJcpJc14=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6BFkbXWxMsPZSPdFytyu40ZHC8RUkRUuc/jf/KMZWT3ZfBtS/
	bPTqbZvuLPsRcVhtJ4ARkytp0QiVeCbyBjEShHM1pxPxjnxHYFW0d1Bnvmx9k77fliA=
X-Gm-Gg: AZFdTZe3wm6kKES08U1CNxgOWQ2z8tOrgzdyQ28EOwR20C3Hxi+usYsznhy5gnvV+Ny
	bYYBFVi07J5OvNnNI4pCHT0x+DJXICtWJG2b9kWjQQvXy5io2rkZIuFpSUG9E89luXA2r/5V4jH
	CL6aUHUPdX/fJEnFsfmG9a9VKdSWOGiDjWRr4ycYmdCHg3H/rDO4yAIjhSBfeaoeb4kuHAjVx1L
	g4+73X6eBF8hlB9v84kvdKy7uvxjc3QtVMs4kEquhQ1rPBpchRtrV6VJLugYCTDh1CYDO5GKzAF
	0x8FbB8rDhedWcmuijl5vp+3X6C8zBNFwlqA/nkp/flrtDLabYTIBoyQFXpA/hKpyW+jJgyQxKm
	Y77VleECqBiZCc0YWo654VVD9LR5D/Ulh+j3IERDa2ZOj1cgdiqJV01vwLdAC13fDVUQXhL+OJs
	0GS+iQxOktFmHegaS840ZsXIe2ucei2Sr61w+lmnPnpcHVeXF30ssXd64NoqyZ/qAheQwe9TD/6
	Pup8i9HDmhlSAW/NxgfcXvlAuAlXr4SOa4Us5CRh+z4fJpy262OfOUSeY1xmE+QgF+7Z+6jI61W
	A7FDjogMRU2nLZSgvMxbGeIknIySMltfYdZW/YhR9P5p62A4bwyRgRBvVbh4eUTqmRDVQRfpuZ/
	SIIm2/fpHzkV5fo/xAuh2DzKeleVL2kw5U2+DA1gofTkIefjkmFs=
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr20074635e9.6.1797526830236;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 32/43] ceph: don't wait for closing sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:44 +0100
Message-ID: <20261217165956.2732454-33-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index 84dc0bc8d6f4..10bcc614f86c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7075,11 +7075,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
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

