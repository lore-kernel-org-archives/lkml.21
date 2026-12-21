Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839592;
	b=FT6NBCKic7O0ry8hEXN//0jyCt0suKq7VIYEg96QXlsrkwHZX2I2JHmQCvYKzeIJUpru
	 3O91CBNwOSXmEkc17uaKWbUCmG487/7IjRCD2XV+jO+Z+d0oDHpspxX4J0B9Imtib12h4
	 +p7DqKH7CxG3K7aZ4EDgbylezeB3OJFIFdoxA4mkRFIHXPPw7Y8OrPnUsXgjSiDJhZihv
	 XAFgAG67aO89JFUkRpAzesuh9q9oCyfhZBneEzZtSqWUWyQsVCXj1EpfvqSDuP32FFQp9
	 Y8EBq+3vrbXKjjQyCD++4J5AN6b5n7NldRmjPNpISAmA/wyr6HaSlGCrnb5ZuUBZVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
	b=KpJ4O7UNYzyqG1+7zoxC8NGCfxG3asHntR2Mr5ympynhMUaObaqIh9AAf8zIz/f+5T2L
	 INQ8qJuFtrnIxDYdCe2Dh+vzFH1egtDPyK9//BdyahpTU+T8dbPqHRc2+7N8xZAoanG4p
	 essBSjyGGW+BW6y4H4yrb1XpWZy1rh58J7f4MXAXejM7S9D+YtF3sNaYEuWfhTAOXp9EF
	 tNzpgCaXSHXvWqdgVZbU73qP1g3Jg1C85ElRs2efaB9GlZrI4p8XbmkmbEGUWaNeEfmI7
	 7kuXf8kPziaAXBMMhKDmBL+jrBv1grW2/Lz93xzSxQbnJazg7s6HA03WTGhOYyvY25w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84C86076B76
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84C86076B76
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24077105e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=MLtpI5z1QIfoN/l+bqBFEq094tsebzEBNZzmn88hN7ogmO0N9ALQ5FRjHHzr4go9zM
         MA3XKZ+Y9fk+/kkFqUWa4nLMsqHJ67q2Ln8IkxpsWJNo1yepHvNBWo1iNqy+y1pfpdpy
         nWpug7JjEnoUbRYAH7zZLWycyEZsJFwMqq9erayOR5JsRFGh67ZoWxPG0iF2Kth4HvAj
         bvlZpI6lZsFZ4OMaRZ8AcRZYOd5F1QJ6cHdcsjEGJiSkUASzJ7DidHcOONoWWLw9xm7H
         wJklaPnpiHqyDfWReAe8HkQR38kNWGhW3pidfEMaFZRehrbXAN+8iFsH2QOekzpXJ40Q
         42vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=gdYSKxTttCAbvIU4MBnNAUJ245H3hHwh9Cn85O5Q/ls9yQFC65WwlnI7mJTidc6Dm8
         lSZpuE9Ln0EnR2a/Dv22fdhHRqmIWXx3Pc6DkFZ4b/5wm+uCZqSJ64rkW5zJFoVcl3dE
         BHwVptJcK7XGCh2wzu/SF8m6tTvAsrnrVOxb6NDf5Y57Zazbs1snxYMIT3qVkCO8KXmr
         XLcxtyDjrjGoQhEYYrTNzP0EVYhNSamIQYsLZ9othRkI6n/zo4u8t1EjDiPftYy8yUA0
         b5v/BvgvOeVKn4CCA5q1libw0B6YIIFHspQXKhdsIsmAccck/34VHxPQQ4hKzFE3S8hB
         nHDQ==
X-Forwarded-Encrypted: i=1; AL+hErGofUqbgHNQL+zfJrBFfe88NGFqyd3ucXd8NFKC3Cwiv68S0akR45wNslKNTRVCdZshFYEGjHBfO80jdmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS20s/3JFnmTlxl6MnGBdC08sBcBXPnUT913yfO1Bx2yULSyX9
	+rHBGo0z/bBkem6J5X/20VOcU+Uk+F+/bYrGtn1p+i8V1uyMrkhjm39P8zMHrpDYjFc=
X-Gm-Gg: AZFdTZc4OCCanZJznztHQ2gMYe7wlMr/OwaT0/CngL4Qgt6el8eqqq/KiIYFng6LH9K
	SKzYx3ahReictNd0w2iDdgEUafa1vVYaVC8HRZ1mBuPCXdheFhWXYpEFkC1tmu6mYKB+Zb8N6Ge
	RE+KhllQUyBh6I7bz2Fdp4a3sf8qa4AgVac7+j4qhyZIyej/KUwx5ujPozFJ7Y6pp0xcDBhN/1G
	sEQlMcjOdFf62QrkC4xCbQse8V4AY9bkzRh5h7RMBmBigrgCWhWby9Zbx+mg2PCHQ0wxwC7h+Bj
	VWGhbVTdqw191pXjCCQd+nPpe49DttSnVkoROBGXSYb3akR/gCuAPeGqLbZJBd1qBK8a8MS7Zqy
	RLdXgP9g370zqTq4YDcrpd7OnXfth06rflnkDPi6wNY52taz9LCLbv0dC1SUVjT9ttuI+UbZ1D/
	L41AsYN62TtuguwAD5k6e6EdbUv5Jon/lkZb0MNNJcaFZtRRrOFoH1k4Usi+am5OJROIG3Qfp5s
	3W94a9avu+4ayWaRThMQkLsOnKa98PWHUw3U8d8yNIimy6nrMxa5qXwtJyvDUEWN5C7FO5Ngxte
	Y6lu5clTMag3wlL8ZlSkgtBPi2Ih1AM+SfRVwagYR2S/55qh5iKwnfhVLdxHVNAXh6yBK+eQe1c
	XFSxUusqERoQkjFMBg+Bt6HaB2M5xu5ZExUxZymYFuNrvZdfmGOlZ/2Zfj8yoSnwPmh1egjw=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr74893805e9.1.1797839590383;
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 63/64] ceph: put the split realm if the snap trace is bad
Date: Mon, 21 Dec 2026 08:52:08 +0100
Message-ID: <20261221075220.308494-64-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index a8288f2a49c4..9e8823c1b5f3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1183,6 +1183,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

