Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441158;
	b=nwme+nclvuvnAeCq2lLyXkZD2dytgvPPrAyDL6Q9Sum0qG1BK6YXqRMECgrOL+bj++/h
	 LyWI8Z8lUMoXunO3HgUFae1R+4hHYsPwAcwZtiOwmAbR8feXVJoK6zaFfyoLQOPt9nx6E
	 BAFGgb8vddSeYfDAd+wxOPCMqtsbkZBSQYfgBlgic7bdOunjKvWeh6b5b1PKWxCQ9cNPp
	 uZy4qYGCo5hxl4YLgMOlgVsAHZOjzSWDAWluj55ODYELUTIlskMt1h+UKzUOydZA5SVV1
	 ycQliy+6zpd1AHnb6vqVOTeEpndqdT9WXu2zbQ/0wiUsWtuGeTUavjahGuP5SzaPj8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
	b=zuvqdmYWi0wpVCwp5ZmhCQ5KEXhzTBmABvXxRq4pRYrhOKDNHzgYAohwr0IpZjMoLd0K
	 lF3h/b0Io3L29TFdCoBhuqH52ZnDVH5DLm/SEeSu3swUd7ORdPV5mZNC3TlA2DsPCZIWF
	 DknMIDNKhnAfm6hkidCCkKF+OCk+OM6Ia9Hjt9VwbAggkspRN3k66O6ZpQ6iD9jEJTArO
	 RLPTSg14ZiJwGDIT48s3GyWlLiITdUlkV5Hb0Fx0Tlp9ZpjDSOoYWot+Z78uUKUoWnfdi
	 kBCCfcgNrAPJbkZqAurZr86xmfNU66VYhCzITX+msakjyY3Qzpj+mf48890QxN2gF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A977606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A977606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso14387215e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=bnirDDxUqOpKa+kJARHRJ9kQwlvLghedqSeTPZOHIZMYCaokwAGbHTMc5CSDSKidCv
         SGK2ko3ygdn9+A8YZ1fR3qlwmn+DqqNyufEqv9sIkOdBlpbJvhkc1uS4MX5x6bzUmG2W
         JIdzUitfDbcy3O64FKDwhi6xj9bkKWHTHrgY6lXrd8Y8Z2OkQ5m8N4VA0AwukxsxWdwD
         H2XX/MkjDalicnjqBvmDrRjyzbFRySPDO08yb8JolNgDPq/nBc59Y3JW8ALfb1pcWs5L
         2JIWOthQveLhhpwKwKtA6/KjXK+nW+3ydRmiINwC/CbsFlAN32DIvGlB/MpFWbzycohb
         C1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=irE9ln3UiZrctEZuogJpNwwb5/WUAWs7eUiS6rKeMIEsnH2c5Pv3KEva3TYmgRLDKJ
         IALCPnM3flZYwlHHHhCycJxwQuss8WkOQKejJ2dZNcA6d1GVfqiPUPxyz5/sUgwjiSwZ
         JlenpvcaIUPe54EGRDM8FdkOnEzf2HW9I2muQaRWMSTgGdV9uwKetmi5KnJ3uxX4wfCp
         sbAlNj1azFo/TmwtThtT5nzcmASn+a46xXvYb0jHqieeHMnJ8ey2TWguIDh07oPBwi51
         duGMOw7Hc6gTTwQ463+cBOvfbRDHx8tNlG4+u/B8wAA8EN0g4LqIOJYejzHFi8XF6Bta
         en1Q==
X-Forwarded-Encrypted: i=1; AL+hErFAxoRcwzpz14jMrzyM3Zg45Hj3LN/zf7otDewcfmAXgzgee29IvKEy/VUY1e7tDVLMnChzjWA2z1bKTfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrU/SISZO4Nfp4CmDC7lIxfWUlvaPcVJYnmwcIOZfw6WLTJBss
	zkrvbRgK3XgjgJWvk370n6mtYD30OC2q8nSwuh/OYPNU7pyOqcm8P+e37U3wuXZG2Nw=
X-Gm-Gg: AZFdTZd2W9k5TJs32oKzBB3i+xFYdqkzUDLs2DT+U3cG7TmOasevatcIlaUbz7PF8sn
	zxxAnJmyWF6cbe5EnTggSM3if+lmpL2KZSpGDrqyBrtmThXOnOP+fdDBxlhtQcLlmsLvRUIYIeQ
	msyx6gMSVZjsaWO9+JCDwyFPtdLGIZqzKTIYp+Lwn2yaaqBZdtmdJI3ic0o68IGkgvTYBrH6PR9
	7IvFXm3zjbMRlEs0/O2gYUVeHGdltOgP9/inIn57cDr48x6nmt4weyehPynioo0yaPqN3pxI0ic
	G+ql8O2tzFzJoU5n2Io7byLCmIzZaB9zRe1IQhSNK400tDZR4RjJeGiz7Ntz9Ujzl55/5ce2+7d
	IaQvTshxvma988DAH8tnKgbHFgelx3455wmLf2C3WKRYbByZwKbYHICsFOkSPMkTCEA/X/ICPXB
	DUyURsIPztHRgUW/yocRgmkhd/LFWcObB42wh2lyUY3A9oDfCE4OYTDogsTqOPaI+FEiFvfxuZ6
	5/x7+8fYpkWhvJ5EBLtnCZ4RtwH/q89m5JtKDbHBJYzwmnrW/pfE6Dvfc4/6Nf6NpTq18+fdWqB
	t/SJ//KQcyT1fzUFAtJATiTO2uwlilkxDUDgmAalVC93a8co0Flha5JTSe+hnV+vBj5ZspTYqcj
	JYXicOPKjvn0j/M6oG2rh83rYVxBPK9L60iJn9IdFmrwRaZV+KQ==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd92c72b39mr66106025e9.1.1797441156541;
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 03/16] ceph: wake unmount when the last request is unregistered
Date: Wed, 16 Dec 2026 18:12:11 +0100
Message-ID: <20261216171224.1546604-4-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c2c408ba41ea..59ae0f4397e6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1368,6 +1368,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4233,10 +4237,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

