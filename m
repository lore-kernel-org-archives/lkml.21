Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802887;
	b=ewmCepFrqBticppurZuzSnDD0vWGrNt201u0URArpivgl5ULpxz+K0vBGhLs6cJ4FHwt
	 8eFDojVBw0rqIghRb+dAdz+oYncQmsITYrVDz3pSu4oQ3pgIJ5OR8K0Q17AAIiZjcwlMA
	 t2ZaT091P6qteSTzfJfnIb5igxh1W8CZN160ilrfOYY2pRCznFCbqbGfweBC7Fz+KNMof
	 XJy+5/hd8jU1bGi9c/dS/24N/D8JIY5v2b4snOrITj1Yeh2J3+/FMk0A2atIMlQhnQ4wE
	 GFCiR4dt+NI4llWtroaTOrfUBB/fKlyJhZ75PlPMrknxQISC74WyzttZ0VTG+ChcIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
	b=CmroQod6AK8SEaqnAiFz+m0SsDuW5oAWLhu0G2PJbS44Vl62DNNp+RauIJNx3g0YITYA
	 gmlIHGKIa9eQU8CZJ8qy6Gv0EJ6NpM0VTLUGd8Wpr+s0xWoKmO72Hi+BH7GvQZf+lBZHq
	 VgbEw65TAlFZUP3Rq7qliFTdjqg2eDh+FLele8DmqTbvAPTx8/K3VD00BVPZ8q84z3cfP
	 NXaVhAb81heM2gOmYIpr/boGD3/m/0BRv1GNgiuhL39ETlCBPZyQipe5gG1CW7ucMAwcr
	 S9KNIW2/P1hlJ7jV945JUWW5RcMcj+L+sZQsWeQ/pPAPfI/iciMdJEUwTvJK8TflnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wTGygpMs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1DD606A685
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1DD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wTGygpMs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so22262405e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802886; x=1798407686; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=wTGygpMs71NCjsghNtrSI+L+839p7VO+UfjJjCiJekqtPoIMI7ZPrbr2L8Ta1DOwgZ
         /KtxXOeqsugN0feijdYWRkiMk5A57GIqQTra8iGMQ4K7fF9MnP1YpF1eqti3J88BJuxZ
         AtM6kG+rQIAw6RmPj6ILtmM1xmFuV/0Q1MaQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802886; x=1798407686;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=caAwIABmX6qRGZvCAUu1Lmo4F7on0H4Fo5BffBjk6IOe1tjldtOfHciM6ANGxwqtVv
         12mModAyRAscv2BmkTDF+dPhngdAy3kB9cnhu+VMh3WYsJnOWoI10TcKr2RArbWYXItz
         KJiK2kCa61vM9qg7oDoJ3Z2n/0piQn1+Dqaw0GNwCY/g/Xdvy+gnnVrOklIq6xdxgJAt
         GqTUi8iKx90e03d+AV10MRxoPzZatsxd2IO6SJ4Lginf+0azd4YU5UX9fXWIVIqQpmJx
         zO6aZCRMSsaG28uVrBASRM42/u+9hQcZQ81u1rxXX4cVU9L8UWXhd6na4b2PyMsETS1P
         25Dw==
X-Forwarded-Encrypted: i=1; AL+hErGL0vIETH1TYu4MzrhpAWVF3HdOrEf7euMrNdsmA2uQx1xqanmNTwi8G4ZuGrCYaM8z58nHf0bfZorn8dU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMHXNvvh9HSBKEWcJIDYGFrXWMBLFBqpmT7sprsda27QrtlhjO
	flv3jsC3gtiB9xq7JBvj965nP8m1eefm1BHAV2QncBzHmPe0eH8T+r7RSJQU4uMaN5U=
X-Gm-Gg: AZFdTZdz7+fduzRDFCY84MJSNEQuXhegqjO/5ZQKC7ClrVLC/leOMWL2nBbVaJYD8YZ
	SanffKu/h+OhGL7FC0VNheyhTpu8zEkVETzFXG9gYgZFKNj5au9J5QjfT/NgTvnz8thynuPQ5T2
	IKb68B1y4Tp/WcptiOi+Q+zMEaLuhHxW/V3hx4U785XBbQly7a39ZYZbvu8/VpI7Xj+TsYB3Xvi
	OOqEmC8dnh0o9xvk3EzLn0QZU53kWMbLiyZY+93MME1GcNTlU302+AG1jtSo7apBreZo0UWweyl
	iporetLEiZzrkHgfjkhgw2UMf+NIlaspiEIYhtXnQ6S/QQmtTS3AQWiRW6ooQ/FQFvpawQWA+YO
	pq6I4LR1s6JhNc8IRvu1osLJT2V55cvICsVqz1omuXXHnE96v4Ior5k6dMwJjq48ng9UkjyeztC
	MP7m8dWq6dFvNc77FIvWmtYpVfnxCvekvTN3xc7xXdhlM/176l82oOSDwnbjdt0bOix8g22DnAH
	qwB+WAOQdMMX+DZHRoNdGZUZmeNIsnKtaBGcaWBXSoY3GbPU6ptZKtSdpwUtXCfwiyD0Z1D2XBk
	ulaVtcDioIoL6QHjHLDXk3fsyZ3Gf0BMCFSnT+wHDjG0SVy0QKsnp7cK85XTjtUO7dhi5kYVbjZ
	lWAoJa5nZbja5nxecYJFZDlVJU3//NhxUdBcC91LRv1VyCpGB7aoALU2DmaH+vvYnKjy/yT45sF
	fPcTTAjPYYqCo3DX4WoDHGe0Jvmq5g6Dls0/BCBXGP03DH5pOcrqhfc7fEV6V9k9JcTf4JT8BFN
	Cg+CyiotlIQ5ysZ090dJyPkbw3hF6CPclbgxynaODcwrDzFWOVoambyVqy5W9VE
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr89889715e9.0.1797802885666;
        Sun, 20 Dec 2026 13:41:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm145499935e9.0.2026.12.20.13.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:24 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:22 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Our rollout also needs to stop if a file can't be retrieved, and we want
to track files that userspace never asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went
unclaimed.

Add counters for the incoming sessions and files to
/sys/kernel/liveupdate/incoming/, with a directory each for sessions and
files, so either can grow more attributes later:

    sessions/count
    files/count
    files/retrieved
    files/failed
    files/dropped

A collector can stop the rollout on files/failed > 0, and track files
that were dropped or are still held. The session owner already knows
which VM or service it belongs to, so there is no need to expose session
names.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 24 +++++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 16 ++++++-
 kernel/liveupdate/luo_internal.h              | 18 +++++++-
 kernel/liveupdate/luo_session.c               |  4 ++
 kernel/liveupdate/luo_sysfs.c                 | 45 +++++++++++++++++++
 6 files changed, 110 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 928459c95d81..1f9facc38bd8 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
 Date:		Dec 2026
 Contact:	liveupdate@lists.linux.dev
 Description:
-		Incoming Live Update Orchestrator (LUO) state.
+		Incoming Live Update Orchestrator (LUO) state and counters.
 		Present when live update is enabled. Each attribute is read
 		independently.
 Users:		system monitoring
@@ -20,3 +20,25 @@ Description:	read only
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions deserialized and number of files in
+		those sessions, respectively. Counts can be partial while
+		incoming/state is "pending" or after it changes to "failed".
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/files/retrieved
+What:		/sys/kernel/liveupdate/incoming/files/failed
+What:		/sys/kernel/liveupdate/incoming/files/dropped
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Retrieves and failures are
+		counted when they occur.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..d9d7b5f9a39b 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
+and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..441b1494777a 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -545,6 +545,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming_stats.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming_stats.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +623,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +637,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +734,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming_stats.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 964261c55975..41bc1a312d8e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -92,11 +92,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming_stats - Incoming session state
+ * struct luo_incoming_stats - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions deserialized.
+ * @files: File counters.
+ * @files.count: Files in deserialized sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming_stats {
 	enum luo_incoming_state state;
+	struct {
+		atomic_long_t count;
+	} sessions;
+	struct {
+		atomic_long_t count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming_stats luo_incoming_stats;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 382177c1bc04..fd9cd81f4255 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -582,6 +582,10 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
 		return err;
 	}
 
+	atomic_long_inc(&luo_incoming_stats.sessions.count);
+	atomic_long_add(session->file_set.count,
+			&luo_incoming_stats.files.count);
+
 	return 0;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 7774e46de79d..e64c9993d8cc 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
 #include <linux/liveupdate.h>
@@ -31,8 +32,52 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+#define LUO_INCOMING_COUNTER(_dir, _name)				\
+static ssize_t _dir##_##_name##_show(struct kobject *kobj,		\
+				     struct kobj_attribute *attr,	\
+				     char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming_stats._dir._name);	\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute _dir##_##_name##_attr =			\
+	__ATTR(_name, 0444, _dir##_##_name##_show, NULL)
+
+LUO_INCOMING_COUNTER(sessions, count);
+
+static struct attribute *incoming_sessions_attrs[] = {
+	&sessions_count_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_sessions_group = {
+	.name	= "sessions",
+	.attrs	= incoming_sessions_attrs,
+};
+
+LUO_INCOMING_COUNTER(files, count);
+LUO_INCOMING_COUNTER(files, retrieved);
+LUO_INCOMING_COUNTER(files, failed);
+LUO_INCOMING_COUNTER(files, dropped);
+
+static struct attribute *incoming_files_attrs[] = {
+	&files_count_attr.attr,
+	&files_retrieved_attr.attr,
+	&files_failed_attr.attr,
+	&files_dropped_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_files_group = {
+	.name	= "files",
+	.attrs	= incoming_files_attrs,
+};
+
 static const struct attribute_group *incoming_groups[] = {
 	&incoming_group,
+	&incoming_sessions_group,
+	&incoming_files_group,
 	NULL
 };
 
-- 
2.56.1

