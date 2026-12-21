Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839570;
	b=meraQWFESrerm+HlOTvsliPa3ZdZd9CQ/xu/PiN74OV38ZcFXwHfXw+1XQHxHwFrsL2V
	 S6LEly91xwBYzEYbE0xFWzrMtOux1ryLaUAxBQ1MDYKdr/TdCy5YLlrlnVkOgN3sgtfSo
	 HeB0IpPFU+fBwbl4eTRhqxKTFV4sGhGxovtJPux2zRbBSsk/jYhnSsG44Ry/zwNyYNgM+
	 UzXyffkn4GQ1QDSeyQj3GOVTQnrAUTLzSj3+SJbcwRFjCyPM3zCwIICJN7DnAbtcl0lNE
	 k6RatuvSTFpIDSiyGLt6t2f8rLDfogZLZYHdgLN6LMQrzsBmGIqqK6xrkHHjokQZgAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
	b=Z+61/NQlYjULiXSHMOl/COAgGAGseQmUt0GnbtohgT/31TwnaNT1zZpY0OmYdfUdmPWK
	 ionzma5Aea25jpHY7668BVLQJ/RvzTyYCx8PIMBQEfzLs4JmT5Gj9OOUv1LMBcPfeHQyC
	 5DdQpC/wO81H4t0GQKX030Z/okyHI6WNxk4SCh6B7j5hH0ppLXfe1ukb9B7a9yGRHG8Qw
	 zay/zjlGM5+d9GIFB0ETWfW1vL3g3C0PdgGN8phTri91umCoME4VrT7c3gqrsX+TWVH8D
	 eCVwWQfgEu3TIY8ZQjsg/GTlya5LcrrLdpCBSCs8nuRtFakC6o/aKjdmNhPWGjulJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FD7606EB12
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FD7606EB12
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1693306f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=PGnnLv1ovc7a7ZznQvJLotks4U8jQN3ovZALUuTH/0FLd8muADbTAEXB01M2C7IDRQ
         s1Qh2DMjI3Q8ct52yDLtMmVzvoZRmgb4jpFjl0SJ67IV/VyTONNMfssOc6i2vq788rSn
         02Nv01gjLkyDygSzlosx1rAnmUEcJ3EmNyMVBOlFHYhm65BPSbimNFY7JSyNBXTIABnR
         uwECFMq5NhCntmj9HelBXAZmggwSNlXbkxnv18tjGnlnWOgUSQSUqTnzbPySEak14cXu
         JoYhfaXVBxF57IVrsP7pNcfB9lnnjmOQq711o5odu5t7acfMwdY7zOTGW214c6BVEbuC
         5+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=uOi56iJyogdJxjjQC9NEW5o/tsVmPjewydu5L8demIZeQL433DZfmPqLSMf5/GfrNE
         1fh45tOK4QuWuQY8ltk7cLed3xSvIe1qfkRIS9aq7nBVOlFvlSASdg/D1Cv4P9hhHdx8
         oblj5fZHeB5XqDAYftIoFDXCOk/+dZ/81SGcCf0Dg8pmKIiCBtsyAZnwTrxYn18OWjTL
         ynEwHELfCxS9MI0EtwVVSJIWX0l/iNrED7GQ6lg1+5fLddl7UQuO/SYHjO4zmqJSF34M
         tPuOFO8PslccJcoOBWHvvQUGYG7MOboNJzhbnnDvphyM2dzpTZMK6Uma7ERalK8fglWd
         xZrw==
X-Forwarded-Encrypted: i=1; AL+hErFB35rKNmaA+5kXInYJfiH2DaS0ySVftlLGOFHfJuD0BxBLarXWl7VubkpQuuYvE1D5AqHw/9P79M1HWM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr5567Y+PglUVkGVdSGuI6oSiUQBcDOKS8BBgRvWp4x/M/iVBz
	RNZLqsXYm3/Rsa8ptUrtd9NmcW/uelMgT0ifhovuVTauBzc5EbEdAFYv3H+byNcG+ak=
X-Gm-Gg: AZFdTZdNnizpebCoLkZVwYD3CP/02R/QavjTlnpTkBDDtyYH8TieAME5EIrLFoqCq+M
	tyP5wIqcdVdH9e7PnrofqXcuzrv1cay1qlGwrUIRGrtdXwTPtoIehFaqFcgfAJkZY5rkX/SO8uA
	xX5E2VeuPsGgSib0OFtdlLbmAK2ktRGlk/frmCNDnuYwGq7Hkjq3H6Wx5mA+Qxdz9u6DPouCCzd
	2h4IybcbLiMri9mQd8tHa+/y/2t6ZxgkjIibUvTRXTOjYpPk+D4baFNG5T3Kxt14hdFYqZxD6Qr
	hJWH1kTQCRVS5HiTFJ9U2PH22J0n00Tkf1bmQ4HAyH6TqUpXWWK1CRTakyYieGgZ4voxvQGShzQ
	YQrJjz7YQze7oXwP46ux+5HafBeSZJkAghtfyhR6qPwgfo0U6nFzPMtOLumg0/pjLlZGDypJZW+
	MlTTbN54rkAZyIz3RzdVDSkrKMHXrkqLVRwRQ7CLOq8kP82ZzeVLKojPwuvZxpidJlwv6SYOavk
	KeyWmW1w9POA9jdud4V6a1c7rDu/8BxyM7y6NMm5X/0LQIMevNxYD7qMTjFe+6jyYUHlm/jKA4M
	J1slcZBsgvamVEt3A51YxGPispY1v/ypj4jlPfK+kRaalVt4i+oiL79J/gh7kwdjBFdQgrT/e6E
	rcLdB2nsQi9WnrrzYnwpSfgUYYADxZ99LQ5Nq4hSfPteUbj4/jev6J/Un0fyZVKbl1NgJwQCR
X-Received: by 2002:a05:6000:22ca:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4eee3107366mr9997118f8f.36.1797839567846;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 31/64] ceph: queue no cap release if allocating its cap fails
Date: Mon, 21 Dec 2026 08:51:36 +0100
Message-ID: <20261221075220.308494-32-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_handle_caps() dereferences the cap it gets from
ceph_get_cap(mdsc, NULL) to queue a release, but that returns NULL if
the slab allocation fails and the reservation pool is empty.

Skip the release then; the MDS revokes the cap or the session ends.

Fixes: 745a8e3bccbc ("ceph: don't pre-allocate space for cap release messages")
Fixes: ce72d4e0f179 ("ceph: issue a cap release immediately if no cap exists")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that added the unchecked allocation
---
 fs/ceph/caps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 45a7310ad825..da1f56e62e5b 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5080,8 +5080,9 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 	 * along for the mds (who clearly thinks we still have this
 	 * cap).
 	 */
-	if (do_cap_release) {
+	if (do_cap_release)
 		cap = ceph_get_cap(mdsc, NULL);
+	if (do_cap_release && cap) {
 		cap->cap_ino = vino.ino;
 		cap->queue_release = 1;
 		cap->cap_id = le64_to_cpu(h->cap_id);
-- 
2.53.0

