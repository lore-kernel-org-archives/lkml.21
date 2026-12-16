Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441166;
	b=kGMVhlb9fC5LEOX+J5kVjFhMTsbUsRqKBbwsvqHUSBt+w+kpVGKMNFd/3gaSTOPzTI5W
	 9HVc7tmarOM612KWsaq1RtW7nMJZFLJZFqhmIm3bC8Ss4UufVGhA9B2pu9RmRUqb6kZB9
	 LFaq/owr/RTopYMFmnEGBpgSQhRIgbPC4NEg/eFmWzilhp2X5PZgdxSHZlAFLmSe6Kf5K
	 IHBbeDSK4mdGfNEhdKZVs4MJ/DVTBEimPM4PtSLKIqbXzdPGE61mwG159bMfNsDZ3s99Q
	 ZmXb8pWP5bWAFz5QWY9/WohKUdgFSXa0RikisayCQ5P+FvDctDdXybYd9idV5+JYGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
	b=inOrqLlBiwvwJ5W03T3bMHemQw8mOZkUDqQ3f7SfNFX3bf3HqyRv9+35dJ71m1U+lzU9
	 46fhCfUjlKG2nVtuudxg2OPCjvM//PWbhcW3HVnSbat1Yp0ewK2QyNDkGvk8/ARQqWYr4
	 KBS3NwyLlNPYGrmLBngeDHr6dvpz7v5bVpiC1VJqm8kqsPjkn4/a5lZQAjcKz7e10WMaf
	 NZ+vEo16IoHQzDnRPTeTc0ByN4xVCQiF1cOU3QNPSYlL6B4LOPoPSTQp0akDyQTYcDiXc
	 iVZms7npIFk2Y6knbZS3tQTTnXTZ02prI5HY6R2wzwzQ2sPBgrnnOHJnCNXs44xtrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7271B60A6F7A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7271B60A6F7A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bQVUSe8w
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so19489125e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441165; x=1798045965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=bQVUSe8weveCFvDZp1OpBIofgwEvv632xzGaYhr/Xds7H8CyTfr8fPKlaZmoE1cyXx
         A7jJIOq4SkXFyWwXKALsBY+Wfim8sna3akVfVgoqMYKF3O/CqBcHvNhMiK9HfPTGGNKQ
         ODjr2ajWliw5gdPGxFBQatQp3eqUMEnHgwe3RB6MuaEohzN/2i3KAWOQF5W/CIz1swgV
         TPkGsfIXFtQuXc/V+FQ+G09RL9xkqrro5oZcqBuGJSfbRNhAFSzC5Ws310lbStjmdYrY
         BYry3IfIyhWo6Q1nKa4KHTn1UlM1H3LWyDuTdv8xv5dkhREUw+1IO7MNJI8mzLvbxHq4
         9AoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441165; x=1798045965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv2g7wdrLA8VOoyK6T+9yZnOxoR2WdFSxilwoEw3aXY=;
        b=XFyMHX3HWtUzaRKkctRhY62OSGNoIxdJmXVPMVxNoEXw8U7lRt1SBtHoPL9WLBoATt
         vA16yXHUe7yoJC5C0AtjmhrYtP6UcNxZx7xeOwYbl/3Y0TW1sAiUv5YNnMLyzAEokNSb
         laRlSx+xsFG+IQJHnr4KAAEAraMdhdwRDpDaQ3JMfiIIk6L5Skg5mDZ2uT+SFK6kfTYE
         F9yBW7MTQwZJr9cIsJ/GDto3jF8ds9d2bcGr0pR3efHq87/ZitSfGpmBB8iX4kJCp9Ov
         +d9Eyz5qM2b3QC8m9xPRHxeQO5sGhcryusVWgRamEWHWJQQ8ui24Med6WfPhrZXHw05I
         odyg==
X-Forwarded-Encrypted: i=1; AL+hErE5deI2PzouqTHYrBe3kLoK86Zwz1KpthYkv+BXuqYpr6z24Hrs0Zl98zLr3qXeJyZ1/eQSqG044BSVr08=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI/uYyLu5SkjW8ow27d/JQgrgnTcnJhzcHqjyJuA5KEvg5Wf1P
	ZWQzfWp7Hjw9aE+3uFuyOLBtRYdjqDMCDPwmnI2YVqQLCgYmle8GEo8GOF3lesq41Q4=
X-Gm-Gg: AZFdTZfi/livSC4EFBwVmzI3oUmEijMv8Srlhq50o/FtMhwJzUOQthxpFKpt+dWtgsG
	UPR+MjmUHevbbcILq7jU35lZmRD0xiqNP/Pvcpp+wMwd/qhv0yF9j4MumRx0FYsL7kVVbDNyHPb
	boVQ681QzvLONY58++D7LTv1dF6ES5Fb3bEefRV+z+0HrvRXgVmaVh90yZzzq4BfXpdckdDIDSb
	5EeEpLLR5ZBQymnljCB79xfC8fHVHQLNRuJDnsRC2kJjJFCVEFJmbNrkYhdTAl6YvqmOHBblGqt
	GDDK92B7n3CSJcT5CcDhtLSPAcmOFx/hda8XALAB9jSUbaanRzcs/QoMpG9MQQmkZXgwGItkuCP
	LZmi6CtSWfzUBw55NOfZgO9x5oyy1n+rIKlkt46lSCRlnVkLpH4rXt6Hf3fAR2amiSYPnNgSLxV
	G08APIo4DL6FISynOFS27i9V6MYi1xtCzBqARKvStWbsFMaaIFZT3aeFNsUW9TAfILqrnJTzDwx
	favay1Sd1sMlrpNWGys75r/9RAk0IprlcAbytLAV3bw8HyhRnEPbbCc8+c0ErfSYFroN4DMHBJ/
	VBJbRLAqPxmegpYIEmAT+Lm8omSudo7Y/2Dga1+tZVHs3OixDuxOjZW2LJoSP7MGkccUyPQh7s1
	guFUVIvAug5Xhke2kv1++9QxZEmzCTvIdwv95WgvGx+/pydEGOw==
X-Received: by 2002:a05:600c:c173:b0:4bd:896c:cad3 with SMTP id 5b1f17b1804b1-4bd936b5210mr51387655e9.10.1797441164960;
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 14/16] ceph: fence the client if a split realm cannot be created
Date: Wed, 16 Dec 2026 18:12:22 +0100
Message-ID: <20261216171224.1546604-15-max.kellermann@ionos.com>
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

If ceph_create_snap_realm() fails, ceph_handle_snap() drops the SPLIT
without fencing the client.  The inodes then stay in the old realm,
and data written after the snapshot shows up in the snapshot.

Fence the client and close the sessions, like ceph_update_snap_trace()
does when it fails to create a realm.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e71843704536..a3d44b8f38ef 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1105,8 +1105,12 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
-			if (IS_ERR(realm))
+			if (IS_ERR(realm)) {
+				/* like ceph_update_snap_trace() */
+				fence_client(mdsc, PTR_ERR(realm));
+				close_sessions = true;
 				goto out;
+			}
 		}
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
-- 
2.53.0

