Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802885;
	b=c3WtyhUe4u99JHYh9qaYmqCwo3W/HNE5PyZKXJD9+02xguS93rfgUoj+96y27Xd8huGA
	 /ecdLFxsdcBgfeIPeOrlN5XJi9nbBV2O5Z4VMPcnrT1XMMFp6z4xu7pNAjy67wqFmYmeq
	 IayQziS66kWqJTr6BpQqNKZjQ3KfNURaAT1ieQzzP1LFpbNiDJkKPFBc1ShbqbkJ4TCFr
	 q5skw4Z4Hnnq6ynRAQuuNM3p1lJuV/0ug8kxV+wf1i8s03QPYEILwPNUiqbOOTezH0ahp
	 YnnyyFBO+DL0ITdZkIs7+yCbc38OyFtljtQC+fm47K7GqgkdRfIinZQCKBJSqgYVNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
	b=VLohZSDWYyO4xXBFq0B3leAOn7c5B1wPsCKtoBR0tgv99h0z8q5NIEo+ivR9RK4DyjB9
	 IhI+Y/ZQgGrCII1nbDg33hbbyXkzk+qX3WlNAKXlL4pgxwQWCyjIs06iHB1EK5sqjbUZO
	 XuMThogfrq7XQiGRY7ajMdJ5GCGH3l3kyajWLIjxIodNTjJ3gtCHxtVKkfAjnbpgABd/w
	 eqMigIy9MxVmLX+TbKNYaRRq27BpnSq8KxoReKc9P4iQjpBVIYHJN767XegqYlVuQxHks
	 iGdlLq/BO7NbgNO+97KaaQa2tfq5M8vZgi4ci/GwHS1glv+MtrHeebz61GuYU/VzJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ADzod17m;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74F7606A697
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74F7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ADzod17m
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2038585f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802883; x=1798407683; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=ADzod17moYQFH35g9RUAaeUUT85M5imXR54BouFPN7hSRd3Nwxs/mY3c1V7MqUzWzD
         /lwwdHbxeJ82hZLxXhZk6Lo9sg9WHxHWwqWwD/mWhDDTrt0MCU3IAQmCoCJntQBUCY8x
         rYH1VS2RbUCzLIqXoctv7DS5S6ir9hjZPLsIk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802883; x=1798407683;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=WZSdPOhV7A8Ecxq+aQqFKWSWvpyQ5lbV31YUhwjZuD/cEc349OtAIwQj+pkp+4B+sp
         wXgIBDRvVFfY9jmXOUvyrLJLcaEgO5KyX3YOOkJ3uI5heQ3/qhycLQF1wpqtbBUytVgM
         IZ5Z9A+SSuyQiOfutN+ljfzDhiIhOUAa7ygGOHrQ1HUjdRwowCf/FcvWBezOIcxpSHdM
         c1IT0VSm8QQGVK5u8qq/Hne/lIZAiCl/cv6U98wSCBdAqmPv6Xz3AmcdyZYpHb7NfLjX
         nJm1H+H7f8r8hZ86mGONHSdsotn9Bv1akGe7dQQhwqyaaXIotpCeYR/rIc36K+Geq37t
         eqEQ==
X-Forwarded-Encrypted: i=1; AL+hErGo+tiVxPw1LVW8r+j7rAjZ3Wovstc/6IJMt41e3OK7Pv/UGInu/TSVBsl3CnwMgExslmc6rle1PjeRw4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBcvPQf4TxvbkEWEcysldUwz/PUK5r5aL+aJbnYBPVoCEDm18X
	lcqS26kf2IG2Yn9/YXy3gHgaF1kbLePilVIDIHrqXkqcEezYQKQIyctpQFaaV2wuGjY=
X-Gm-Gg: AZFdTZe49Psefgh+UrWqgOGGHaVshEsfX+g0tNvjCQdcR+wukO4skjTn3lIWA/CEsab
	tq5b4/qh0a8B+Etejv0oum3PiZm6nBaW1cZctuqTYDq0py0alVXTk4rnlCOq0tEOt7qMD4+t5WA
	oVrM6tgxMUitvTt0183e22FHtVgTsT1p9TVRSuDF9ep0I7lRrnF3VPQoA7y4Iw1SZAFTmFXubhE
	bAQQW4NC/h8H3lie74EcoJNrdchD0isQ8QMgp07HS3kBGRdwZXSP8+Jnfc0A8MqDVtDQgRKgH4F
	mkGTlzn6rSRvudtcIlcaDpvgM6mRYD1JCYplOQNqQ4qGNN9IbtH2nVRfq+xIjEWWjCsbz0SMV1T
	8qmqvRR116J2hKp5SQM9Lv1euL7vllVWyQB6U7gA0c5lNyIpfbAJs57XeNs4ATe8pyrzFz/1jxM
	hbBq9s3c00aNZSWTFsk3viem+bVrcSefT6NwoqV5a/0gsJl06OkJVTnUsSnldChXuKWLRYHMax6
	fuLVDRoE+6KJKMQOWGICtLC/BjoFhNEvEvAKaSCZjv4Vu1liyZcIhnTcMdmmEmS3b0ug3CIlHXs
	woDzl+bYIwprVRIJW3/DEq+yx3zJ1jYKiFjZ8m/q0lV+aQ+G8nrdDrvqhW7hEF9tikIjg5N93MD
	PG+R0netxCks6OMCqe886s3h+ZDAVMEugdbOZ2I2LR4NAhQWB2P6e759cWcWqQxex2Flq1qOIMZ
	GcbhcrrWxkLw4HDEKWJllgF6bMkFJng/j0cXZN+5UEteHIagHz/9g1b3qVuHSSn1c9jMvR8fHkv
	6EkxZlY/TMDXLSSQCOxQvfrSbB4IHm7LvCMeNxSVm0=
X-Received: by 2002:a05:6000:2313:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4eee1dc6be6mr11260398f8f.37.1797802883263;
        Sun, 20 Dec 2026 13:41:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm4150785f8f.7.2026.12.20.13.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:21 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:19 -0800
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
Subject: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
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

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail, and it needs to stop
if the new kernel can't give back state that a VMM or service handed
over.

Today only the process that opens /dev/liveupdate learns whether the
incoming sessions could be deserialised. Opening /dev/liveupdate to
check would itself trigger deserialisation on the first open and can get
in the way of the real restorer because the device is exclusive-open.
The collector polls procfs and sysfs, so it needs a result it can read
after the event.

Expose the incoming deserialisation state as
/sys/kernel/liveupdate/incoming/state, so a collector can stop the
rollout on state=failed.

LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
an attribute group, so that the next patch can add directories below it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/luo_core.c                  |  2 +
 kernel/liveupdate/luo_internal.h              | 24 +++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
 7 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..928459c95d81
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -0,0 +1,22 @@
+What:		/sys/kernel/liveupdate/incoming/
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:
+		Incoming Live Update Orchestrator (LUO) state.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of incoming LUO sessions:
+
+		"none"          No sessions were handed over.
+		"pending"       Deserialization has not finished. It
+		                starts on the first open of /dev/liveupdate.
+		"deserialized"  The sessions can be retrieved.
+		"failed"        Deserialization failed. Opening
+		                /dev/liveupdate returns -EIO.
+Users:		system monitoring
diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..875e1f32d5e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index b73e19587f7f..1db58ff72bfb 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -12,6 +12,7 @@ luo-y :=								\
 		luo_core.o						\
 		luo_file.o						\
 		luo_flb.o						\
-		luo_session.o
+		luo_session.o						\
+		luo_sysfs.o
 
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..3519ee3fa201 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming_stats luo_incoming_stats;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..964261c55975 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,30 @@ struct luo_session {
 
 extern struct rw_semaphore luo_register_rwlock;
 
+/**
+ * enum luo_incoming_state - Deserialization state of incoming sessions
+ * @LUO_INCOMING_NONE: No incoming sessions.
+ * @LUO_INCOMING_PENDING: Deserialization has not finished.
+ * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
+ * @LUO_INCOMING_FAILED: Deserialization failed.
+ */
+enum luo_incoming_state {
+	LUO_INCOMING_NONE,
+	LUO_INCOMING_PENDING,
+	LUO_INCOMING_DESERIALIZED,
+	LUO_INCOMING_FAILED,
+};
+
+/**
+ * struct luo_incoming_stats - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming_stats {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming_stats luo_incoming_stats;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..382177c1bc04 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming_stats.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..7774e46de79d
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
+#include "luo_internal.h"
+
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.attrs	= incoming_attrs,
+};
+
+static const struct attribute_group *incoming_groups[] = {
+	&incoming_group,
+	NULL
+};
+
+static int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	if (!liveupdate_enabled())
+		return 0;
+
+	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
+	if (!luo_kobj)
+		return -ENOMEM;
+
+	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
+	if (!incoming_kobj) {
+		err = -ENOMEM;
+		goto err_put_luo;
+	}
+
+	err = sysfs_create_groups(incoming_kobj, incoming_groups);
+	if (err)
+		goto err_put_incoming;
+
+	return 0;
+
+err_put_incoming:
+	kobject_put(incoming_kobj);
+err_put_luo:
+	kobject_put(luo_kobj);
+	return err;
+}
+late_initcall(luo_sysfs_init);
-- 
2.56.1

