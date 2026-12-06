Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592880;
	b=PpSa0t+kIRARxCmVN0OxJBmqmUGOeB9skbqMIYziaJL4stzv4ztiEOKYw/cxEt5PDgpK
	 F7lk/MEfGuYRl9gPJC2q6PKF4ikqWYlGDlttSz2L9MIZEtjK800FckdAu68mPxGeY+oQ9
	 igts6PVdofS2JkVjG1M0rYJwRmlgD5te2uuZznXmPCq7vh1X+snrKvVtd2s0rWUUOXBWM
	 qcH5JYUwXw1rs7HZeuvjHgR3W5Nlh8SgQJiSfNVBFrWvYrycPJQVrRbdBFla7BY0FdQoo
	 uaOeq5XzxWJtqVomhzo0mTgl/gcuhOLnErVeHBFgNV973kG3lZmMcp2wBVJqgynkHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
	b=3ewQUJfARR8SN93GhEzC7RXzDq1fnbp1pMd/SKLTLAIynyRPwz4SFFduL1OLfsCNWI0F
	 PcCBk4UA6ZV4QYyKtkX4vagZ1s/hYDAfkixHPEplcqZ5KLkPMtE5Y0MW0HZtHqK0nTZV9
	 47n8cgumXEjw6auEghWxFHbGuCmItnvP+0dTzFdQ/JuNHRCucoZfL1G5kehVbsmm9levO
	 kDVPTVKnPc8zmZNXopp38F/hSNpvpvv/dzOz1diDf5Z93rEaVRrmsZ3/TdycEFgw1ONtQ
	 4ydFwkL1NXshSaEUJXjUe/XYGdw4vf0HlWUxMwJXxJ6FJQLSx8/uvHbrGiq23iJZong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b0YOueQ+;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD429606A691
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD429606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b0YOueQ+
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2907227a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592878; x=1797197678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=b0YOueQ+MlSWiZWh56zNNMTfbEBG5+aLyOltrzFKSvGaeJ0sD0ixWYt7MMbofsPODf
         FOR4XoXmrhO4TrXpFTlnCl7w4yjHcA/Z4XgvlyPncSQG4mfjH/Fcu3vAAsqPY4uDZ0Fo
         KImRIWZrloT4Ixjh2GBYGYvbhY/JzWjQRAkipNzXeETPWifNMmh0DDismPxJIORGPArI
         DmZ6LJgpC0/CIOBFsz3QjmnoWvepVG3u86LWthpYrUje6tZs4a7bxUz6d8H0dQz2d5X8
         wt+VLMUduoI5QP/I3QbNfoajXAEejBIw1Wz4BsDYKIxNq5ECpEpMDeCmecE5dl73xQDY
         RMig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592878; x=1797197678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=cHJbmTJ64F+MyagBES+hzXekpNxbQWdmhMEsceMmKVNPg7DlzokFuSVfKIE0jGVmRG
         7oDwOkCobmlTYBCtR362l8+LzW+P+RU2DnYTnjkKs6+U1Lx55iiKXWl51KejNw6ymJoT
         DN7J0OtNJJKNOI5cpHj1AX99QLiKcv74ue+hVkU9a51aYQhjYFkD4ySeLfDbigCAQHr8
         1P30tHYaw3QDcTrV1fXn0mHPlDxtUyIMYhh14oj8pk7qmqjj1YvCNxhd8wlgY9AvA6f2
         9x0peMfpogHFpAt8mPXHxrgncHNwEdP3s/dec0gpEc2/YHeXx3PIC75dLWVefIQ24RyH
         cFhw==
X-Forwarded-Encrypted: i=1; AL+hErH5BOjqfU6mMR09ErikjgpjPxFUXVpi/Sq9zgfKWGNilj9hOXf9Jydm3Wx7vUHMo2L2ypmeaJ96bLBRqHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGASAdo6p75Dfa1MGPKmPiPrEFAMRNE45nbSlPDTLBPrfWc8Bk9
	lsJXWpP3l4r0IGvwkAL32N5NyxbtzU6pQED4OwKlLMzWMFCEvYWa4Hjki7QxZf8Ihw==
X-Gm-Gg: AZFdTZdLOPEgFo4MwQwEfKbzvbmjDAVXWMDrbXQRGvcBYxeljIJD23Zh20u1iGUwtme
	yt04HskAvTPuuhnJCtACELju025qvqbq+Hv/1iW6I/Fm/66AxgdcZ3AQpqh1uZbwJDcLtEAbjzj
	skQCBr22s/+Kt5uRO4XeAWlMLE/iBdPnKLGDJCtuORAMwCRfIbnQPQxTJ8Wx0oW2icv8i9sykG6
	lBGiBa1/N51d50MlEIOF0hJ4ZLBCO7uYIhb9BMA1C/1G4vxBbely1B9g4IUZcm6WE5XECFY/GY4
	32L0AlKjhBJby7QdmzSgaXZgbM4dGshTVIGqGiRlVjcCusuZgn9hgmVHgUd7q3UYBAhDFXPJsdy
	iILhxRh+EyXxm+UJvvDzMmeU0WxrCldq40Rxd09n5RkUzendyd43CiHiLz07PN05qA8hWpYcDpV
	wtSn1lI3dF1wN0SuWogAX25ylxWAcLqWYx4yIG54ru2lBssYcbkQWEhp3oLBsWnpqZKvKj02yXZ
	PTEjOp+SxTmRhA/2qn6NpzVVKmls4NR+Mwux/JyC2IA+9+5hX1Jic8tz4MxBJZoEXGZ1B4v2Oaj
	IB5l4lZZnEoJKdTUMTIS/mpWlylivZjRjeCtZf+Tk3XIwS4epjzqo5FdeLxAojsdxoEJkOnlOKD
	9hjSqu5rjvMK/VU4GQ9x8NCXQRKw4GnW4n41zY1i/X8gP9NzEo1DM4nmm5n9thdJpsJTgQxd//6
	eqYBe3gVTFp2mTe++/yEBc66UOCH+h/5HWsPRxtirs2gRJExlBSDeqsKF6u+M6aDyv+7PQVIEse
	ZllPconV/XEahwaN5PSRRtkf7B+2yH9T0bvRcGmxkQ3PLi7QnnIBQEO17CmcZSdMQAbwE/GrR6I
	lG9VI3QW6i8ed6aUSJBJIlIB6DqINhDFJNJJFWWIRoZRMP68l6twFXOt+0bYkl7c
X-Received: by 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6bcc2142432mr4099455a12.30.1796592878270;
        Sun, 06 Dec 2026 13:34:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sun,  6 Dec 2026 22:34:28 +0100
Message-ID: <20261206213433.2093409-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ba16096fea3a6 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0

