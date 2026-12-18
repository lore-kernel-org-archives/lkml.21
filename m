Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=w7KTfvoS86c92F6Xx4MZZaW+UzuoKzilTDflPzxWuhP4n9f4+j2IBwBQvO+ySYfpW9r7
	 7j6dgAwIshDUeGTdfIPdomlGSSvV8mB8W4/mvDhUYEHIdjh7KHh5jAOjTLqGw77eqpV8D
	 CFxJ5HB+XMQyQdBhCj4t0jLuV0sRDcOCNLKI0VgHWK6G1mhMuEf67a4rHiXQ0zfpStyez
	 Virgmmg8tqHwcLu68un/i/CLtj81hCIdJ6S/pxSl9pi9CDosuN1YCK88QvchQ8q1gpWc9
	 LIP79oVpRa6INF2YSW8A5GC/9XDZkHr//l4x6WINXRyLogquBP/fRb4sdNjhUy+B5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
	b=TauolcN1nai901Grbb4DhKC6I+TSYvyFa2+yPl2uVJkbSiVmpSxjAMlq/y8Q3Cidp34i
	 g7c5m+yRP/nGlLgyqlNSv4osF6/CjXC45T8DaDGkty4YmA8S84CpW7dWymevldHlxGEEZ
	 36qjI3/cfMiSmCFwpvOJ4/Bc43S/+pyCI1gwsxAo1mMbxWrCHGAKkjxuP2BdS7O5rxhc+
	 JPGRShxB0m5FkcqrZyWGDsqVfgbzLPL83GfXDC0gTErieEdc7omOGh1v3mYWtlsNcWFc4
	 3alE1BmOhwXXm15TXG+bgXLtlgMQnvRlEfm+gsWvA2yCUl7Viq2IGWUlNSTXeN3dq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E7D60A262C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E7D60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12401135e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=bPgYVs91OJagH7b+xFWvs6Cy1M/V21DObNDJ37K/WoAhv7j6Tv1pouyOHNiLOKgSsa
         7XC5u3O2hNaJd2HiLxyR+uuJiiQM+9axCAi6JdHUJEvlMgKLgKM7Lr7tqGgF3EBF7IWu
         Xv+pA7UbKTBG95q4WWWcbmiNz4mE9RAagrUw8YOcrOnWSCqi/55wrvkv7EKdhULBF0Ij
         MaX0T54tXSK8Erb5MamdtrY5dCyhEqm9hRvggJ/RfySWMsoKNGyapC+mNGNB9sSNuVoV
         EClwFqbeG2tcy4uZULCHYX2SvAWbju2ObwSW3zP3peHVhzxPX3jFU4nt0bmt4nCxuK++
         f9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=BVXncLSXulK9vdVwLSS1Z569W5G7/29h2SlfgCfxFxSIog48ZsP6FKI88LrwoxUChO
         FihrMFnnBnntq1jluNKXmzvXSnYB7wnZ1SXETn79GEZqxg0ktG+A4euvt7n0LkJkO6yt
         z4jbYnKwZPFj02GdYR8Krojc73ut+dG1whDQuXj4CfW6z6lcUWnE+A4eNTncF21iQoZ0
         7Intm6EMmVg4foWnKLBeHcSpj3j6N3Fr9FXEM1NNoKYwEQ8h5IzTePL1b6yfgr/DogFz
         JewAA3zDoKhKpAmNjcrLjIrg/PMNNc+R8B+2KTTfAVxhLqiovpb8Oz7aU4B6GiG9SD/C
         OSuA==
X-Forwarded-Encrypted: i=1; AL+hErEv4c/RYUgyOFzLxm7VgBIsZTezO1Imj3yRZWdEbFeN+8VK/FD8YyU12tFYrto5uU2yxpKDWWWNHQ3iDWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzF+rFvIynqxDZTJCUfmesrbp15Wo7kioVatvS3O0jDDwuwPGs
	KP44jyuD2CVqfo5paL+/v8QAHg5L6OwNatnd0tXdyQ8qs3iQOf+WcT/bMtGQDXzbMb4=
X-Gm-Gg: AZFdTZdyoHn7jLrGwvjqBwpaEoyKjG8UeuYSJRWmsHLi5hKob4F6sNwY3PGeMl6CQe4
	wQv4EGYbHgkNHB8Sq1AsaqvBJg1mJfXbItl29AqlI1KB4bkV2eMW/UZ3J5qaxsK7WHpB4zOvTpG
	qw9ez6RzEOJBjXOK81PgsiSxpjf+a6vGoupnb0mIOSj2iho9kF6XQv9mBJu26PWUkj3KNK1tzUy
	kGm05tpjYLlZPfufDdcRMy4aA4hJ0CZ+KAAu/KDBurewNqfPVDf4N4Q4SE2VP+SYvJxaeI/FO2T
	MpvM/+q04YLqlS1r0IdFw9N1T6KJWoF3ld61VpWhwnXo9jG+tGz8truXDP1ZWdnndCj+Yv04ZnZ
	40EnpoVckALIGlxNPDWIlI2CjHevaAIE5UvZX+ymCR1HS4tZuVME9FMtJ5Sq3EfEdJVbSBRdTlb
	E1h5s05cYPWn3gbGe3o/YZ7J+n/QP8ucAjSxO04q2bzMmFIUeSekjMW5tkY9/02FyKZSD2rfijI
	hOr7+lF8Du4i1KAqlGza4NbS0lp7dI5yugsAu81CNiwZYvyvOaHawVzESeP+GFhZI6K6IlY7dIE
	dRB3wvIn0t2IU63QYL9wSD+sRlNqiRfxgO0ZTkEl9vP6/yqCXTVPjeoMwrKp5zPcdeHrskNpNHl
	C+rqLZoI2Hkfz6880SIbvIRnpxywySIEOEdJo7ttIJRlYgOPKbHU=
X-Received: by 2002:a05:600c:4ecd:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bd9e0eeb4emr93237945e9.35.1797596748773;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 21/51] ceph: don't export caps when the client is fenced
Date: Fri, 18 Dec 2026 13:24:55 +0100
Message-ID: <20261218122526.3429257-22-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- move the helper to super.h for the reconnect checks
---
 fs/ceph/caps.c  |  8 ++++++++
 fs/ceph/super.h | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..7519fdf7e2a7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4592,7 +4592,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_sessions_torn_down(mdsc->fsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index a7f8af3674cb..499197d5cbbe 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1286,6 +1286,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
 	return (flags & CEPH_I_SHUTDOWN) || state >= CEPH_MOUNT_SHUTDOWN;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static inline bool ceph_sessions_torn_down(struct ceph_fs_client *fsc)
+{
+	int state = READ_ONCE(fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /* xattr.c */
 int __ceph_setxattr(struct inode *, const char *, const void *, size_t, int);
 int ceph_do_getvxattr(struct inode *inode, const char *name, void *value, size_t size);
-- 
2.53.0

