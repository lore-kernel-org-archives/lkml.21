Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=WaOVhdJxPPvdqLOBtCcFqiqLQL7pikFjEdN5vFQLUNg8ZiViQ+uLt108T8lH5oZcDnCQ
	 kv0LwQEqP76xL41NPuslewMcTQAFX3TlWY1587V3PNKwrwZPPULqVGl6OJaJybZAHOMBA
	 QwAXnskv1xZhO5wqpKnf7F2w5mjy/eqDiNag8q5GKugd7tZklxCw3ESCdcsyb5FHgCQ0B
	 fs5HpZ7y+2Yuktld3udG03lha1oHP56iEPgLD9CaDgLVY0tOLBzh5k8BBBlvgcMM7iuSV
	 hm5O5S5NNAPPd1WG+YlLn8NZ+fJCZdC/Of2pqJyOOtzoRUz/vQu6kWavk7kqY/pCg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
	b=a6ajXz0G7RwX/uA0IhlZHO91xC3iDV3Ky5jOObfpmmPDEUtPIwAC/xnRn0hREMNGNWGW
	 xwT+HUQ3+OSUxiTA8Se2fV+b1ZYdCvhLvYR4KsvaSLoJIQ024MIMdlFhcOf/yAsC5MqkL
	 FlNsGDdlRfCOgT4SdO1QlwxGLrsc7bqqUONapqOaKsq4K1Il+FaV3vB4djcE0BIzxSsXX
	 /GP3lBJBqM4LKJbOSdDKENpo1HAuCitfQtZaMZBhJ78/PZsZeQ6zVbUxEuE0jcYRgUsE0
	 5TqScweBuF0z606Aah8/SmQe1Ar4r02GTzjJwF4IyxvHje1268Q3EflOX/M8vgswaww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E8160A263D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E8160A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14201475e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596739; x=1798201539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=Bb5nRsO9m/6Xu0LdYFfAKBHDNG7zlUUTPdwadUBRTzOCDLGjhKs7swt3acgkf7gWHY
         9iAoTyw/1tkrWK9D0VfTWXrJ+2Il6C8FKdT30yi4S10+qStvLCXh/4EHAGdR5YINqcuk
         gJwwZRRUVT6pwELpXQKz0UvxEF9pKQN9FOteNVvz5ejBgNqy17xbNS3uEbkIP7lR4Ffi
         LznzXBsCyZDlcS5Z5MDSRzXGnl0dWQTwlfd2zkwTLCVriORvUxIPGRh1NNOONm6rxQAi
         FrO4x0K8ezwseLt6MjMWL/NEBXd7uVmuaqYFSbZAb+lu3WaIlJb7KT8Ei20XAQtU4cZU
         ETFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596739; x=1798201539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=vmX2eUGgf3DcXciY4l2XjDwsxV6AudxS7bYhQx7Q2QpQmNv3DniTGO9Y+fFFXoANuJ
         rODC0hB+Z1EqpHlAGKcZzjkaXHOYZibLVQSxvsTiRzhDtnzO4q/9QfFIUt57ZkWSiLgD
         M++AsTkjexqNWqSHcY7ru5cOG+sXE7dIwcJcso0T00aBLBuDAyqWEP01MHUiNIGc1iJl
         fIfYsTLnL0X7QbcAuFiosqE+yk0Ffiw0pMiZuXWTJA8o8cjV03VZZBN3SS4oW8hDsb5K
         5GSPmkXrxzJ3TWX78FFrqGYMonjJQgFGENAbRI8baPLBS9VGVRmHL5cXy4AVM/63C/8C
         CLnQ==
X-Forwarded-Encrypted: i=1; AL+hErEv5k1sqF9aBenoAvcj4TuzmhTL529XVI1Ku9MHffDtDKJbJpVoAAGn3UhqtINuIRkrIWJvZ1D5fbGJVr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGzYL0SYgWDLwAdvV8e5VffGOqX85OEjdpZ+MNqItf8BlVJmVq
	BkOLlZOnc80jjyqovPCjqdCf5XBVfGi+OGbzmXFWBc1eDzdE40Kqto1wp4K+nCbYbT4=
X-Gm-Gg: AZFdTZeUlUjqBoZ4yZShmzmwCgZjIlm1PxYF+EHEAqVomPIHrzUAuB8k+NkZlEgG9nA
	2ctFudTbGk+vdi+qwE3wZgOgxHvxivzxMS/36q8RVqW15Ky0ygl+mZfoPj6MDHr8HD94sEVUw49
	0gApU/s/sbSlXOhY6R9B0mRgC+phcuAwZiBWHfv/2GzHQ3RuCqZSpg5G+mpi69P/mS9YupnD7Se
	j1P59mQRBniScIu11VNwps90ZXyt1Nzf035ksbGpqSmLOT2+aOoF751GfiiRDAsi0GarL9N/jvX
	PJw1CfaJKghZDthXuIa5prfQalkExjoqRy1sanOYEJFPyRiyzowm7uleIAuJF0DuS6s6q15DQDO
	WYI2Rtd1eq/ofgB3sAEKjzncJ8xFRo6aucxZzKw5GMRPpG3L9cbQzrKKAWhK4Nn1YcJTJpnHz+n
	mEidqFducGUuQ0CJh1Pf2FOd9EV/fFsDgmJGIjMPpa2NJuF8TV8cjdbXI/eyQ21BIHFbwbzhezU
	uUge26HC3Kz5vYHZlz+RWEhegcKaXWU+hemGvMIpsZvQOzbsay5BbpRNv2EDqpQZVm5of8qgf7r
	wUIs67TqJrg1Q5aJc3jm7UmvIfBfXMlUtj34uMDFHnVmVXWPRh8ufG/joYq2bSHXTy2etf/TIlJ
	B6P2vTeJ+SqJaGkUKg8Yqa2aCzFwvfF1y9Zv5rbz0ATGnqtuvwBCEAUtc8j9xnUMriQt0btNpiw
	==
X-Received: by 2002:a05:600d:6510:10b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd9e116351mr66694125e9.22.1797596739181;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 08/51] ceph: fail new inodes with iget_failed() if filling them fails
Date: Fri, 18 Dec 2026 13:24:42 +0100
Message-ID: <20261218122526.3429257-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index c60e4d8a1908..d01ea72e959e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

