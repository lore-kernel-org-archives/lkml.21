Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596750;
	b=y99b3VhFYUVA43HRJN8uB3aqthzzOUe/atYTmG7/dQ2M1v3ek2IXs9BTCjmYx9Pffw0U
	 QDvzK2LqYymXUPsZ1PFgq2B5zWECkOr8dkpx/YskTBHubyPTJZAKIgtTWCyplntU64m8p
	 zgcZOlnlS9UFk+9omWody+i8AMZrK4rYmW1qTKCfdasoU5vbKPQ7ePBvsYIVU9ce6vQkC
	 8JhwTrcUs6QLi9D+m9B0VAAfLpnsQ0JvpMQs7NGaepMMBIl8salQPHhrnVmIZqeIJ3kq9
	 6D2B09/OkQ2mFmFuaMYV+hOppLhAQ8wA+q5a4apBHhz57Z28gho3m4hZv22PY/nPLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
	b=2BhgVWjoHLNICACezBBBwNzz4wAeU5vTVOFmXrmnF68p75y0Y8JR5atpMl25QRshk3Qi
	 kZOPGrgqgM/RgxKzeX7lbMPBxIVkOxFwZUJ5ooTRIOfytkuzHt1LJ7F7CiSyhKaDCVWfQ
	 gIwV7OpnvwH3slsO+3KFzSNln8rHrB6xiHV1xEo7cZhM8BOUvnQ6AhMZvZubz6+kLWfpe
	 x+G/IoAs6zDwnP3GkApC4mwSgonpwISC5ofvyao1MKwPmFbqlr1N6elKdfy01t+Hy9Z7y
	 01+C8ermKclzc4zMesrCNlihsQc8a69O8l1sE7LQddPtrqa6JiaIy8S5yph6NZ9ZSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC5B606B8B7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AC5B606B8B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GKqPMzYm
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd999df950so14076615e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596748; x=1798201548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=GKqPMzYmGA6bQRLUMU6yJOZCIJuTuIVy7Q3pdGEtHqXpc5ziNkTBDK6XAhqmr34nfv
         Uv/9c/Nt+M3wvbn0lB4ICZquAmRmP44ee0cMlQOV5aTa6rHn2AdZpEfmma/nFxgGbhIt
         FbScck792WJD1yUkhaDA266IvwpftMSa+iNb2MTx07G5QL28P+qjJ9q7mgRu2POGfP96
         ixS8qA/ueiw+TtBbK7UucaUc2v5DFsIFaGEaxjpm6b9/5PRJRrwjNPaPGlhLpoiDIhhJ
         uiOMZ83ok1hw940QvMRV1gVKsZsoKG9zq1LSRZLpL+Z46p7l4ngyuwUun0+fpYLRkvEw
         fqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596748; x=1798201548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7BX7Ntwi5O43oXvhBoXNrAbrxTnPS10NFtehO7swY8=;
        b=O69LyhiRuwBVS9nAgMYH7vDj76sMfnsvF+mK27WW9+qrvSqD/CDuIAbVvq7JNeLa1j
         DNfepH6LkHOczQXo8xckhMLgwv63AH1prdMBmM0opszj4EVpHSHNMbV6/eKpIMlANkXD
         in2BzzdL50YCknBB/oAYWyX9d8y0LIMcPaihCy4ldNuGSxLH7+KWPkgu6rH2wZ8ks6k+
         qpMOzfthzlghhEf2g6jxvAHVRG/saTsLs4DirWfftxC0CO5dD+mJSOibXw/E4Opnn0pT
         dZK2UXNY2911ShVh/Vu807XfcSfW0STr0qPuxP92Zu0S18IkJ0bsmw9C2aO0X8EBjhwo
         23Ug==
X-Forwarded-Encrypted: i=1; AL+hErETFO82kOymAqsXy8WwD6Uu1/AvzbOKYnIMYz4U/mM3GqIqAfomXgtWM90ypZoDR2EMH0oZQGriXzelY/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqYir4fv9kmF3TsNEmOG9FS/43hGiM/BvhdUU5FEeKtjPTOoFM
	/+ZwD6zNyN5gK4q4imU+uKGnd0QvS+Xtaux8W8Zfax3srZtgCjCQz0ggQXiSkrgYU7k=
X-Gm-Gg: AZFdTZfJjvW+gD+C5038zgVCP5psbaXJax09MIPT6RbgWO0RO4Tq2Zl95HsXclnkKCm
	iTtqZsUJCGMgikp/GYQNoVSW7MvA6KmCzVxS54xqX2bhtz8hpUj3/BJugsC3Nf8HtR8Dj2X100z
	LBMz4YW/Uj+5Gb6uoWQtoW3UFtJxSvlC3DTpaKCsQGn8gCX2Np78MDwLyqfkhe+JGRwZhocW8BV
	M/FgHfmihTccFD3xkxZvYbgRq+7hOgf7EmEkdUrFUC43KUzwJPBap+NWy2GOHNFpx9eZ7mrTheR
	GpYdgkpVrmsqeGxZxmw8tWwABsbPpswam5jkdBIWHVxiRwlW3UalPtHhf56m3cQ9/ZFYgQDA1/n
	ejTm4tPaYGINQZC0zzvERxhBmMh3PImdR51Z4Bb1FYrsYXWEcUQC9h81eUzLB6jP2+FqGVYWYxQ
	+KWCAo4BQPPbBpUHYcVqEAgI9izrKVJF865Fy1hBi3NT4Tyd+SRTeUzv5tSVnMf6SoX7GrH3GJz
	mqzq5gXTI7kexHltykaDgXZ8lTHoW1vA2wiIbUKYjEjd87liBePu2im8IPdYocT+fJBfAAkXIE9
	+gFoTHkxYrqiTXVISdYGVi3Ve8X5nj/w04+ffDkONrdZ46wj+2633oGaEIElNeKW/awAIqZ9vAG
	U9BxtE5QFZpnKmoV29iPmWHpUDpnp3cxbYcEb36uoY/DrojWhpb4=
X-Received: by 2002:a05:600c:4686:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bd9e0b0472mr92677085e9.11.1797596748051;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 20/51] ceph: don't let session recovery override fencing
Date: Fri, 18 Dec 2026 13:24:54 +0100
Message-ID: <20261218122526.3429257-21-max.kellermann@ionos.com>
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

maybe_recover_session() checks that the client is mounted before
ceph_force_reconnect() sets CEPH_MOUNT_RECOVER, and the latter sets
CEPH_MOUNT_MOUNTED when it is done.  If the client gets fenced in
between, CEPH_MOUNT_FENCE_IO is overwritten: requests and I/O that
should fail go on, and the fencing checks before reconnecting sessions
and exporting caps pass.  The CEPH_MOUNT_SHUTDOWN of a forced unmount
is overwritten the same way.

Change the mount state with cmpxchg(), so that recovery starts only if
the client is mounted and does not override a state that was set
meanwhile.

If the state was changed during recovery, abort the OSD requests again,
as a forced unmount may have done that before recovery cleared the abort
error, and skip the rest of the recovery.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

