Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606891;
	b=aqdGT4QhKvfWMFURyBlomjZm0SWFQXqq2LdpnvIklv2aBLADCB0a/2on9U80Xme4qN72
	 IsBXRqt19woI87WE0WUe9/T7nQNNCkuGdR/JSJy7DDr3M5e44yLnEPCsQ9LGuU0kfFMHZ
	 CY2t4sieSQVo/DaOLUv+L4KK7K+oYxQcIK/5tHiYNBB5sPmAcD0budWZBfGVkGFarzu9p
	 XbIdfQ/uKJSl1C7tmZTwEIcyyvA+5nI72wnzrMXmKmzCdMspc7CUC4rsfOBaPozMWS/k2
	 IVHuBjtb8fFjIBTbV1VYXZJn9BhABIGzvMsrL6RfB8FbPyikbzcyLuie3rvgZsRc9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W1+AVE3BWIlDYSZ3kqazwQS3WfXelwMSgXh6wRtgwu0=;
	b=UXTLX6q1tEXenEGwU3QjCZtWh9ELwMYncZEbEnX4PDBHIc3KPbH08mvisBx3JzaCgus5
	 idjreWrrRzBmGbehTGw0LYxNQu3aWRZ0jxJnFjxbwE0Q6zGdglKLfwUiqFFNTMy7BKxyg
	 GWS4fzbNp3Mle9VxyfrlMZ+nx8IJ1hINzqvTTZhZ4S0abdScNsAnQ2ATFIBKfSKnoBGPY
	 HYgQqyzLL2dnDt1yBS8qeW5shhLk0Xe4fpxItcrLrcIO8vOj4NZMYSmHgDJePmcPoVLra
	 Q67Z9zhbgZE/Ha6c+0dB2cRsccsahQaOBU3BlN769UEs8jSLAmKuzMItprgafMpDmVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMMZbHXn;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6324160A2602
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6324160A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMMZbHXn
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so6717175ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606891; x=1798211691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W1+AVE3BWIlDYSZ3kqazwQS3WfXelwMSgXh6wRtgwu0=;
        b=cMMZbHXnbcYOlIGiksF0xXNQ3PFqIF9Hbm/s/HMcNUSHmaBS3cln0gqApB2xNCBi9a
         K63xvoAzTROgdbwq/a+KzKrxk/ye29bTLIIn0hG7r2yvIq36VQ3XbS9AOw/FzOMc3WWE
         Y2e8aVKi1JDAziyGrRZcw6PP92e1zExAxi7EojXbrYILqgrs11CJjkXeb0N8vpQYvE80
         lSfk8eummIl9rJWc6JE9RKpkxrkj4WzWBKSHXP4DVqgJuo5acpv+sN5BvcldrvT3Voej
         Vq0XeA0x+DZz94TpgHkhCGh5sxGtXLIwGOqqK/0Duh6p0r5YretA0SoYpGfoIA8xiTgF
         ClJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606891; x=1798211691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W1+AVE3BWIlDYSZ3kqazwQS3WfXelwMSgXh6wRtgwu0=;
        b=gwletzcrZ2Lm07fTGijX1MAD0M4H30ldu1xvkKg6vbOFG5XfU1EBI0CBxXQ96t7dfY
         LQt9PXuZj9aF5i7N0pfRurMyQiBjZ5/ztZ9OIk6vymYgrprjC77uFJ6xSKSzAhblrk+L
         tlR1oXfDrRPtuaUEKOyTiHazjXrmU4TOYUB5hbQYshgcjZc2TgFiTGPCl42Y3unQ2J2T
         hibkJLurcY8t3OE6gusSOOs9kiAGFBZ16gQTK4HdvceXXsmKdC/aK/xqa5BtccZjbjRZ
         eB9REuWznKlZEwwN0lh+oKdcBqmlUA7sa1GvcSd8PdUVsIv3MDQaa6xQalqsJg+o2tsH
         Acxw==
X-Forwarded-Encrypted: i=1; AL+hErEYEl1M9fB6SpU+3QoIVuDL56FTG5vntUd5S1hsSmz8x+1Jk+QN/ZzQm7ymLl+NI5bhL7IQYoxyso2wysk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP//CGnszriO0zlTiYKXOLSkRyVp4TjENGqNeavyA71lFnjKrJ
	DGH+z0Wo/K0kEhjddiwD/TB12SBF2vnGb0pXiXH/g3TYwIRagKiPH6FL
X-Gm-Gg: AZFdTZflMH88yLHxT+Bw714C7jQ2D/RSET1mMckQJc3LTjq3SNfKTSRdTl/oW0hwlnV
	shIgH/vfPyzNlFSoVPEssbZ4sQmDCPTN99eOMF/YyvbMHJ/OoESvob+LwFhh0Wu4LQu6xi9szX4
	tCbS2VWn331qA9WS8aWydkw2SjlzumQidf9DIy9yTZJ9hmanaBspw9nyDQfcBQhZX7RX5s/JCi3
	5sZaK/GLTXrEZXQXYOoVkgcbZqRiEBUlbvN+6YMVQsiTnfl/yFNsCgpXQFtUOeWzNVuAOsJc0mi
	1iB3AZoPGqCOP4uQn754eX8vlyoUi/YUrNHwteoZEg3rxCUYkzxf/LNEv8s0vd5JFL9A2/T1IgR
	hWDZF9+CIcmGw3Jbfmdp/kLjF/4NNhm1LnswE4kegGbrY49vcsnV9UP/rGCyVlPoYFARkGwGQZS
	MSMPBbxNeIXb9CHqqGajdxIhEeBBniGEl+iHJF8Wk/7WAuzvPTI+T1xWPsLsKviLsGBb5DY/fLN
	ULKanGWpIqxgu6eJBcPCejR4sCuNeF1G332M5WDFtTqD8p9y1jgkU0COGlMJPfoi2iPFr3cI5F5
	Wde5GEyWpCnjuHh3OwBcMpjVhs/sdL9fuTRI77B7JrEMSyBb0YdbaXye7GnUZfHXvJ+6IVil2H6
	aRk8a90Y=
X-Received: by 2002:a17:902:eccf:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f5492732b8mr59313335ad.51.1797606890497;
        Fri, 18 Dec 2026 07:14:50 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm99352055ad.33.2026.12.18.07.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:14:50 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Alexander Aring <alex.aring@gmail.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] filelock: avoid int overflow in lease-break-time conversion
Date: Fri, 18 Dec 2026 23:14:36 +0800
Message-ID: <20261218151436.838464-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__break_lease() converts fs.lease-break-time to jiffies with
lease_break_time * HZ, which is computed in int. The sysctl is a plain
proc_dointvec, so any value above INT_MAX / HZ seconds (2147483 with
HZ=1000, a little under 25 days) overflows, and the product wraps to a
negative or much smaller value. A negative one sets the break time in
the past: the wait in __break_lease() gets a negative timeout,
schedule_timeout() prints "wrong timeout value" with a stack dump, and
the lease is removed right away instead of the holder getting the
configured time to release it.

On x86-64 with HZ=1000, a process held an F_WRLCK lease, got SIGIO when
another process opened the file for writing and released the lease
250 ms later. With lease-break-time set to 1, 2147483 or -1 the open
waited for that release. With 2147484 and 2147483647 it returned after
0.5 and 2.8 ms, the lease had already been removed, and the holder's
F_SETLEASE F_UNLCK failed with EAGAIN.

Add lease_break_jiffies(), which does the multiplication in unsigned
long and caps the result at MAX_JIFFY_OFFSET, and use it both for the
initial break time and when an expired break time is re-armed on
restart. It returns 0 for zero and negative values, like the existing
check before the initial break time. On 32-bit, values above
MAX_JIFFY_OFFSET / HZ seconds (1073741 with HZ=1000, about 12.4 days)
are capped there.

On 64-bit every int value now converts exactly, so the remaining time
returned by wait_event_interruptible_timeout() can exceed INT_MAX. Keep
it in a long: truncated to int it can turn negative, and __break_lease()
would return that value as its error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on x86-64 (HZ=1000, KASAN) in QEMU on top of 93204efc930b with
a small program that takes an F_WRLCK lease on a tmpfs file, opens the
file O_WRONLY from a child and releases the lease 250 ms after SIGIO.
With the patch all five values above (1, 2147483, 2147484, 2147483647
and -1) waited about 250 ms for the release, F_UNLCK succeeded and
nothing was logged. With the conversion fixed but the result still kept
in an int, 2147484 oopsed in fd_install() on the open path. Also built
fs/locks.o for i386 (HZ=1000) and x86-64 with W=1.

 fs/locks.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 9a32eecb5da5..3772660fb3f6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1659,6 +1659,18 @@ first_visible_lease(struct inode *inode, struct file_lease *new_fl, unsigned int
 	return NULL;
 }
 
+/*
+ * lease-break-time can be any int. Multiply in unsigned long and cap the
+ * result at MAX_JIFFY_OFFSET so that it stays a valid timeout.
+ */
+static unsigned long lease_break_jiffies(void)
+{
+	int secs = READ_ONCE(lease_break_time);
+
+	if (secs <= 0)
+		return 0;
+	return min_t(unsigned long, secs, MAX_JIFFY_OFFSET / HZ) * HZ;
+}
 
 /**
  * __break_lease	-	revoke all outstanding leases on file
@@ -1681,7 +1693,7 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	unsigned int type;
 	LIST_HEAD(dispose);
 	bool want_write = !(flags & LEASE_BREAK_OPEN_RDONLY);
-	int error = 0;
+	long error = 0;
 
 	trace_break_lease(inode, flags);
 
@@ -1708,9 +1720,9 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	if (!first_visible_lease(inode, new_fl, flags))
 		goto out;
 
-	break_time = 0;
-	if (lease_break_time > 0) {
-		break_time = jiffies + lease_break_time * HZ;
+	break_time = lease_break_jiffies();
+	if (break_time) {
+		break_time += jiffies;
 		if (break_time == 0)
 			break_time++;	/* so that 0 means no break time */
 	}
@@ -1749,8 +1761,8 @@ int __break_lease(struct inode *inode, unsigned int flags)
 	break_time = fl->fl_break_time;
 	if (break_time != 0) {
 		if (time_after(jiffies, break_time)) {
-			fl->fl_break_time = jiffies + lease_break_time * HZ;
-			break_time = lease_break_time * HZ;
+			break_time = lease_break_jiffies();
+			fl->fl_break_time = jiffies + break_time;
 		} else
 			break_time -= jiffies;
 	} else

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

