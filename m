Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441167;
	b=Ar+NMPU3pqz0t5Tf1M6CjBXvdu3Tg98e7YTV2HLrVXvDYN2eboL6yL6ukbKSalle112J
	 OhA5zHwEsAm6cKw7O4jo6br/lCUxRW27URpvBgS3WbTsdZ6wTE5ISbT4NDxknIg1j3kI/
	 PjByHDHvB4Qq5LmxNvZ2PdUFJF3svj8K6Q4XbpogH+Z3tzQbA1eZRnQd3gLMMhdeESU0v
	 eBpOUzp/zB48AuXK+T6N4VUZkVx44CDlgfwJaXPMYoz69sXqJjWOpG5krMjRhXBwD1Jof
	 1t6Foycnxytkhsiag/HtI7I4rUj+9HedynJ8vD+NhuiNbe/IDPJIXRSYEjjnflQtoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
	b=A18Hiek6EXj6vN0ImTuJNkssmK6/JMs4ovqhv2m/SnxMbzYR4Bc+29KOZuAP3rw+M3j1
	 4ZtXTpnb3Sfzzqzm/BWPHJ0ak15LJdYjRKmk05M1jdZAZMJCG4bhRN+TQG5GnExagTAr7
	 In0aDfzk0QRKOA+srMi9BWxitMlJCKZ8c4XtFPI5gRHKkxysh//FmGZJ2PUF3ukrakiDH
	 XBFvPM4iw2cnuS0LjRbSkVNVri+3lEWm3DD92Zm+p2Gg9ftqPOWiMw4vwGuszThEVple5
	 S50rtf0ws/U0xaaC1z95vDSil9QUjYOckJ/eHRjaNLWe6rM4GzgM1KfxcnDXH8qlalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E75606B75C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E75606B75C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ijIP+Oaq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so20493495e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=ijIP+OaqnBBFYNm4+VAYWePwqA3QAF8qrgiqKi46I7neHr+HOGdHHansUcrNUGE8CI
         OHzsdfgmzBRheEVvBZnS7BkHwCfPwmFtIyOJPxpn4NbkapWM/J5GBLEA1Ggr4GKMXCVW
         6TR42cNY5kDRtgusu+xKoOZSZBMUtSNwL/JqEK/RWkVr+r9DaHXfMbUI6BaWVILGOaX1
         v9H/KRNf6gRLQDU+/+OfCS5sC4u/nf0PfqwFX354QRMeFze5zk4L/s9QYB9WKPXExoXM
         hWXuUhutlj+nHlKYMlcq+bsXTSwMe60qpToZHm82SNGg78nzi5LOCien1VHrM+6XkA8J
         hM8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsXEV6UnaZSsQi45/UMLk64Bq5NCeVXB9pOcJ4ejGdY=;
        b=dYeWUOU/M+Zo7vHBUVxQtikSaqmr8kwQii0Bo6lYZVMDdMKNyhjBkkIdizWsNNLDCp
         JJuAzvW93PaN6Vjfk0beQvo+kYzEy/Cuv9GqyTsvvT1YaYa5V6yPPK3iV0k82smiB7gG
         vVwPezu5Lxm2MvTxFu06KtHNkUyG0Yipc7HFNS91IFeKIYpRlT3X89f8PkRuCGbU4CwJ
         lslRdrGpNH5WTmOskSS4x1VSaBnSOWyuhBxKv9so1tVkwbK58oW0P5pXSqeUcClgThyA
         MT3017aSpHcQO/sME2YESxfrbUwOOfdo1kQ8tvgreVL4KxtCSdeVNmtnRwvPoFzqb5NR
         9uIg==
X-Forwarded-Encrypted: i=1; AL+hErGf6BeOumPJ0BSawk0jxbzqaVPMl6rFNiU6nsftRYzFtj/mOdk9Tmt9EhCYiSVZapI5I4HxhBUroUXcQSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwopzAs37qF9m18oCvvetvEUavElh5U+Kh3w4IXCuvZx8s5Fas
	1EPSOJ2Pn29yz3YYIxdM1Y2b2vF6pNEXEKxXp3CuT3h1v3gtJhool//GZTOdiy74yRctNKAqcMi
	T2EbOwis=
X-Gm-Gg: AZFdTZczt7PzL2A3cBqZXPdMZS8yi1bwaTLfKLaNTZI4lj1OkbI6UrTDZXhTZf/ht3f
	mklqoNI78RaWP/O8BfN+JGp1Q5tsEmC5vj4R48CyUeCbcYS28mzewYkdI3uN9PlvVtIInL3VdEr
	SQieHNqVcyHEf3XAIkF1m6Zjq0Khe5Km2FVEvazT8GUkuRCq1Rla+JzpW7ZpQA4Olepo6QmH42X
	z98VZZVmfYrKEjehuw5bklv0x4CSrHqxUtRYyNDtfemEX3bPrpU/2cDULvGFsj2Giyx0uUOpG0G
	1MlraQFA2BWMRvi2cDp0+0ifhyGJDJt5L7tryo+LXQRu7qtbctYoIejU2jeqwRjOAhj5PtzC6G3
	xZyuVSOINZxaeKTO9NoMazeED6PT9j0/+DIFADYbwLr1cLQFwe8vi2fYxG60o3QZgb91O2yDkzP
	LBc9k/QuGunQQ+oJCS6jdRCv9leUZnZsv8ujBjZZyB34Z/QgbM/RIG8mkIAU3H0+OaaovQzHAbT
	KSBHGXbPxKf2+mh7K8sv4Wb/zXqSQYyGgzTYlTSZDnD/w0c4sLCSH0cqKf8Vx8++J5p24Xh0foK
	kxSPbxwwrL177oRUrOaUqc8CFLzjcRBT2Y48fld5cNOKWp7PuJjEF8s0kxZY+GrSXOTEZGho5ys
	kTZm71j/PIY78Vq/77Jt6u4PyNYeSesUiv8dQspUqyhAcwa/3rhT7eQkwmpZHgwVhECr5duA=
X-Received: by 2002:a05:600c:8584:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bd936c5d62mr49194035e9.24.1797441165616;
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 15/16] ceph: put the split realm if the snap trace is bad
Date: Wed, 16 Dec 2026 18:12:23 +0100
Message-ID: <20261216171224.1546604-16-max.kellermann@ionos.com>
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
index a3d44b8f38ef..d1fcc06284ac 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1175,6 +1175,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

