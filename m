Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441157;
	b=BqgNtDOUtPvsHSe1oz+gdDNnyrOy6+Jft7UVUq3xtWZErGuddODFuFJpSagkuciEam6u
	 NDzxltbGR1wVJumHKTz7Dii3H5tx7ASRuQ33W2RiWK7wuoxXDszXwvbNLhCS61LmWQlZA
	 A1L6V1kT4iL5hxJKEXhu0UBWxZoGeFV4VlPOeCzlAK/fuWXFD4FmvsK5+dcsxr59Bj1Dc
	 AVX5m1VH4EOiFvXleC7IlvP0Y40Y1jRxaBYJJIIEgE/SnCo7NtEjrV1kZyGbt41mtwqzA
	 xcY0wBNLhstoXCz74RN9VyazqnX7e4/kCcmOjZ1nbcoQneHIpMHpxkxmXZ7+GYnY+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
	b=H47E5JnTezvSuziHQd4oK9RQorCOMzhWKrH/gQ0Jy9n1J4Pjl9ZkarVGdmiowAxEAU23
	 813VO4WESbNoEGwBJLko66SfMJncJhtq0USY1LpQozEVLOQxRclCpHg9k9UblSdmBrC+K
	 kmitKTlMmIRcck+xVNVWsf6MwUFTywm4qGTb2+g+UYB0HqjJzg4qQd9p5YdmzrCsQBQMt
	 mzguu786Rlf+VYesFHN9GBlzuNfOfCzCMmPXKdK8XFBvSe4prnp7EK3ZDbrMMaFqimBIH
	 UMjH8qtm4koVOyW/X4g79q0IrZpi5aiYpRdAA+LLGJwGvN2Yne+j6jMjwrZomO8Gheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF18606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF18606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=a7A27FLb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc36889656so16316965e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441155; x=1798045955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=a7A27FLbEefkLsp76UYAH/snMU/hrQMLyVJjyca8jL/vTcaz+i3RT8XMGhoDOhc6AP
         hoxdL8Jy24Lv8D1qTXJhqmZiSOmgR2N7Z/HdCa/12ttX0VDADr+1csHpGTORpp+FaJhc
         rZY6qr569DhEC9w3DUFCDvVe0d1ClGM0vGJxHejb6ayUSWuUOlb/viTd94XImRJPKRz1
         XbZufbPNL4ODC5f5DFNLGBO8sZRqSvRIoh0n0MCr0vdPipVGh3auwYLJAc++CRVcU4Oi
         PZX+ahwg/VLvHbHRp+XZrC53dZSJrVyt90Ojad+kuvEhDaxLgWkqBjjvZcwQoBbc2whl
         YIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441155; x=1798045955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rPc1n9SI/rpUQI0DKwaW+RP/O9bjspMOsYLBDfe8I8=;
        b=N69KXr4urAQSNWdFfpNrLH/MdH9JgfdQ4gWB5c5ETnrraFsg2iPl+AjIYQwXQGVQf9
         RdzXwtvbDbSRU/F5gZiTlnjggla03HgR+uLIKLAE0w7gixfqGRbOgU5sUz8uumuUhcgi
         V8nwcdnVWSuStVQO3aEI2SfgebusHGznu80t5lPbQNcwCKTn+GoAOEpQ9bQdWq7SPuxy
         EreuhVdv/IDQR/4rxOUPE+uZ1+6NCdEm4pNUMb84FLavvFLD+UYbHDSL6guqTFiiah94
         YP8In3gEPEou2ZGztkYskc5V8cXeczQwYL8FRB0y+z2bQF/TAoA441LBrwgB7MzPHBc3
         mi5A==
X-Forwarded-Encrypted: i=1; AL+hErHgpSWBniK6opiyHC5Kj32IMQsTTAThPdYeF7/7wgG6weTiLOsEzQRkSr9MFvxUficNw4Y/wwZiWerlYtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGedKW6rVZlCdOunAEwLC2DiFyOMgBbTszsWxrwunrrzKYnTR5B
	gDNXTU1Wxgx6xXIedLEZfwuYhtcGpT+63gL86hLHmQ/d9QGiuUFHvX631ZTO8wE/Tv3dRZIUoKY
	6RoSDObA=
X-Gm-Gg: AZFdTZdGmNCQ7WWgKiMHWQFMJoQ4D1ZGzCwmdKTPiIYpJ6fJjidQ6J288MfUK+rm0yk
	6LPNLA2DRGoJD32iwkDOUessWMb051cwE5gDNJm/SWveQVMEn+e3Vv1EHwu6ITAMjbPDGFFRIF7
	5c3gzwfACbxCg/usxr+UdMGq8i8JfL0KaeIPa+GgY5XYea6/oJ2DMC7R5rgziqRdo39TVAXQTvD
	2wtYgEF9pITt0Igw2OZQWy+0q2biFVtJ3Ux3H98GCZxBbTGRlKUL9yCwaO7mZDw7LOeZY5rxnUI
	hP9m7FDv2zh2IkWk2npPBxZCYRzPyfQVXREIM84r8uD8Hr5WTx+7WhxGspIzECe87wC08JFrD0t
	eKNIoFmF49t8MNIBQSNuEF5I7fODOkhqygaroYkxF1fr1jpt2aHSih9D25HabZ1ObF13XpGQZ53
	DVCu7NbGoBlq1cydqxYN9G+HEH9y/HH2f250+S+qW6k0cTFzvjh9th0pki9pkLvWkEMWsknwl85
	LdS9l7d1UoffRs/kTKIhOhjgqr+ATY+XXWG+wZZ5JwASdPMqeHIIgwOmNutMye3xP9Oa87YC+mC
	C0X2hfAugVQ1i2MQGCzTYU3yHuN85JU6WD3DDrTXMKLI82FHQx8x+4MuHt4k3RTzbiaGLURlNTl
	bICtIz60bx6Lnb/fOW+W6YMHzcQpF7ecgOnq4j7v2WUIrWD1kAg==
X-Received: by 2002:a05:600c:3d90:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bd98d7bd8cmr16223955e9.24.1797441155189;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 01/16] ceph: don't unregister a closed session twice
Date: Wed, 16 Dec 2026 18:12:09 +0100
Message-ID: <20261216171224.1546604-2-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208accd422..af41d9b2a813 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4687,6 +4687,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

