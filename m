Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617504;
	b=JvrZDEE4Tp8n3xvZw80cV+KIAGaTwTI8vMxM75MazmRSWAHiyAgk1gcJAThUKOzBGFfJ
	 ZQ8munjzT+x9B5ZVp4Zs9bmyLpeB5XgnZyDBLurx9p4Lb/QWsqZaSmhtui++LzmncjQdO
	 Szm5O/3com2yhzXnFVKNVQwo0AS1NRyWEkRMjZuGPatqHIT0MdE6M1M842e9/6xySWhCq
	 u7StlWhURTTHC1WGqQ0Q5R1Kb/IEbKjgtpqNcIaTSJAQN46Et+ZPdGz+YUZv9adH4ayNC
	 OHGcq7KvNI8x3UD1+YEKkWoGicAyZpOCDMLoPdy7hDFnjAXIbvO1YUYsU7jc/tI0X9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
	b=QTgfijXAmZye/NR+jP+3RIiCIaSCj5dL8chUWdBBJQHic7I/3CikAy8makrghDa/dq6a
	 fSHSM0SLWYBNRJm7oeiGZf3qwNBEXtBVJkvVhfeXU55HyVeAjTLXHbTj708RN0RVEc2BY
	 GS6aw1xfoK6IBp7EQvX/KtXhAOn9UemJb0RWMHZZsGnR1wcFplWRpA30kOWoBxGlZ0VnJ
	 oBJOqBN0LIXSGrddh/MjB2K1yvu1XuTQ71jiV63Ql1NzNge8IN+6M4Y+0KNFX3MZNx3bj
	 HssXeGu7EIXM61ip6aODPEHAIvAAaghW79roL65LIyXO9pKnBSrK0WSCCXNLAQK/U2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TpvsbccU;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B3606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42B3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TpvsbccU
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e403so674041d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617503; x=1797222303; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
        b=TpvsbccUceNQl3r2ME+RL5LYfbDCIkt4kPF/mym/iRWwJiOMxk2NFHr5eKEpYmTJkA
         VvPosXn5A9Yp2f3qzn+PoNXgOLWrHQLMAJiJKMyS7KBwXSrGwaJif6+ME72w7NtmqtlC
         0JVOfQOatWuGfODKsGbLzdG/TfBg+jxiEBwn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617503; x=1797222303;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mFU3F9LxtQD0h20SvureohiUS/CWDuovHIEpuYgjts=;
        b=Sv5jJahF4U/IegYBukRyDYmchWqYpp/C8YW2b6hdlcZzvGGetvmO0ZNPDgqoT8VD2t
         WyrCocMANxUideuW6EE4SwfOsDPbQNGbRzqv29F5UP+lV9X4TjK6sN7f16x61ljUrDcu
         hD+tvrQrXEHA7kYjWuDWfo2RJcLnFnm2MVXBuzF3WC261vlRiMDLftNT95gv9aBSegWo
         HCMZqm/u+fqwEKpRiJgM8qfBJs+BY79ig80VYVr1Cl3pN3lnquXpR53CsJjvnf1xOhrG
         qJylgBE9oqgdZ/9PyVcseb8Adti+bwzFCM1l8JoYLlvOmhF5taLnZ8Q6Hus8LqoV7Jiu
         ykBg==
X-Gm-Message-State: AB4q+uGL+YWI1wCapRgiwLrm2f1461BY+uJhHa1+/FvS9a2SBr+rQtQJ
	az/G7IyRF6/WyvJLyt4EaGn9tDkfTUvSdKl1HNmNUicq8MhkOLVZnP37I6n6k+3C0XM=
X-Gm-Gg: AZFdTZdx8JIRp+SD1VNqSqZk3aYp44dvCyEtbqvRwamCxt6P3ZBMcwS/bVFQa1DugqA
	KGQtbZov2fUecMO4JLj9AL9eF9Hq1FpwgSsF5ri+mBkYdogM1MiwmYdAeGF2a0VHB3Ed3zyR9QC
	ATpgC2ItvBhG2yM+fiNGbUMkPIKQ+cyWncvQbQ309pDzsvoct/pnue9H9nuA4wt8VfnG1vibUy4
	tqr+GDAwXXDIChxIn/v8YmIr2qHoH89ojn5LKSEPBOjHTEb6xIKpYBUYmiaRzQvKkD53OiTZoAb
	60KkV4U/4YxJSphpWoLW/8ThoZ1jbLqYw3i7jgqDEDTvv5D+fFATp40LqurlpYgTHPijQ7ucIwM
	EYmOOTPdX9NU4n1+qndYYoP+Sy4RBnbKY76PsToigP+5Q/dQbdPfvOyVQ+7zvDN7sHOE6CBtqhL
	wwtZX3ominKEjmJrwt0EIv1k0daqUcIVlr7uAcA28XobgPtnJsIGaK3OQjrqhOMMrSZrM9yZnU/
	2ajYy5M2fECzzDvD8kqAk5uWNBF/8QspehgTW8gvMsHk1e1I4fxVOTHFetH5CiIoQDKVHvmnVQw
	tOaT3HgqTRpqhtzEtUaC3920DRTdWGEtBhS6NskPdIDx97WbIXzLkzrwvyQ363r/pIKui9upkHw
	qEKVdzCkbWECLd0U7/ItErIi5WlpTsqEhb8aSv9MhLs9ZXk7F9B1g74VSTMP0P1y8LAeDyxsiZ9
	bhEhT9VNgwsVmrPYCWg8QI1UzfTW3naOoE6gS4cMXQ9ACwh9MFTa9fleQjx1ByJnAmGC5yFfkbS
	NzGedobFCYfYRRpn6D6BCR65yMsmi2RkO/jp3KDYpZg
X-Received: by 2002:a05:690e:1487:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-67f6a39a895mr4686120d50.6.1796617502883;
        Sun, 06 Dec 2026 20:25:02 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4030444d50.2.2026.12.06.20.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:01 -0800 (PST)
Date: Sun, 06 Dec 2026 20:24:58 -0800
Message-ID: <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 01/18] printk: console: Add a sysfs class device for each
 console
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

There is currently nowhere in sysfs to put attributes that belong to a
single console. The per-console loglevels later in this series need
somewhere like that, and so do other per-console controls that have
been proposed since, like replaying the log on a single console [0].

So, let's add a console class, and register a device in it for each
console at /sys/class/console/<name><index>/. There are no attributes
of our own in there yet, because those come with the patches that need
them.

In terms of technical implementation, we embed a device pointer in the
console struct, and register each console using it so we can expose
attributes in sysfs. Consoles which are registered before the class
exists get their device from printk_late_init().

console_list_lock is what makes that hand-off safe. register_console()
adds the console to the list and then tests console_class_registered
while it still holds the lock, and console_setup_class() sets the flag
and walks the list under the same lock. A console is thus either on the
list when it is walked, or it sees the flag set, so it gets exactly one
device. If the flag were set outside the lock, a console could be
missed, or get a device from both paths and trip WARN_ON(con->classdev).

The lifecycle of this classdev looks like this on registration:

    register_console(con)/printk_late_init()
      console_register_device(con)
        device_initialize(con->classdev) # kref_init: refcount = 1
        device_add(con->classdev)
          get_device(con->classdev)      # temporary: refcount++ (to 2)
          ...
          put_device(con->classdev)      # drop temporary refcount-- (to 1)

At steady state the class device holds a single persistent reference.

Unregistration:

    unregister_console_locked(con)
      struct device *dev = console->classdev;
      console->classdev = NULL;
      device_unregister(dev)
        device_del(dev)
          device_remove_class_symlinks(dev)
          device_remove_file(dev, &dev_attr_uevent)
            sysfs_remove_file_ns()
              kernfs_remove_by_name_ns()
                __kernfs_remove()
                  kernfs_drain() # waits for running show()/store()
          device_remove_attrs(dev) # same for the class's attributes
          ...
          kobject_del(&dev->kobj) # removes the directory from sysfs
        put_device(dev)           # final kref_put: refcount-- (1 -> 0)
          kobject_release()
            kobject_cleanup()
              device_release()
                console_classdev_release(dev)
                  kfree(dev)

kernfs_drain() waits for show() and store() calls which are already
running, and not for open files to be closed. So once
device_unregister() returns, none of the device's attribute callbacks is
running and none can start, while an open file doesn't hold up
unregister_console().

No attribute callback added to this class may ever take
console_list_lock, because unregister_console_locked() calls
device_unregister() with that lock held and waits there for running
callbacks, so one which took the lock would deadlock.

Link: https://lore.kernel.org/r/87fqxskdpl.fsf@jogness.linutronix.de [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-console |   6 +
 MAINTAINERS                                   |   1 +
 include/linux/console.h                       |   5 +
 kernel/printk/Makefile                        |   2 +-
 kernel/printk/internal.h                      |   6 +
 kernel/printk/printk.c                        |  11 ++
 kernel/printk/sysfs.c                         | 124 ++++++++++++++++++
 7 files changed, 154 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-console
 create mode 100644 kernel/printk/sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-class-console b/Documentation/ABI/testing/sysfs-class-console
new file mode 100644
index 000000000000..81595a2152dd
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-console
@@ -0,0 +1,6 @@
+What:		/sys/class/console/
+Date:		November 2026
+Contact:	Chris Down <chris@chrisdown.name>
+Description:	Interface for viewing and setting per-console attributes. Each
+		registered console has a directory here, named after the
+		console and its index (for example, ttyS0).
diff --git a/MAINTAINERS b/MAINTAINERS
index 72372c52e804..724e4406c9aa 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21967,6 +21967,7 @@ R:	Sergey Senozhatsky <senozhatsky@chromium.org>
 L:	printk@lists.linux.dev
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git
+F:	Documentation/ABI/testing/sysfs-class-console
 F:	Documentation/core-api/printk-basics.rst
 F:	include/linux/printk.h
 F:	kernel/printk/
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..20b431e66cdd 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -16,6 +16,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bits.h>
+#include <linux/device.h>
 #include <linux/irq_work.h>
 #include <linux/rculist.h>
 #include <linux/rcuwait.h>
@@ -325,6 +326,9 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @classdev:		sysfs class device for this console, used to expose
+ *			per-console controls in
+ *			/sys/class/console/<name><index>/
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +357,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	struct device		*classdev;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/Makefile b/kernel/printk/Makefile
index f8004ac3983d..19e4919a13a7 100644
--- a/kernel/printk/Makefile
+++ b/kernel/printk/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-y	= printk.o
-obj-$(CONFIG_PRINTK)	+= printk_safe.o nbcon.o
+obj-$(CONFIG_PRINTK)	+= sysfs.o printk_safe.o nbcon.o
 obj-$(CONFIG_A11Y_BRAILLE_CONSOLE)	+= braille.o
 obj-$(CONFIG_PRINTK_INDEX)	+= index.o
 
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe..183f237212e6 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -35,6 +35,9 @@ int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
 
 #ifdef CONFIG_PRINTK
 
+void console_register_device(struct console *new);
+void console_setup_class(void);
+
 #ifdef CONFIG_PRINTK_CALLER
 #define PRINTK_PREFIX_MAX	48
 #else
@@ -162,6 +165,9 @@ static inline bool nbcon_legacy_emit_next_record(struct console *con, bool *hand
 static inline void nbcon_kthread_wake(struct console *con) { }
 static inline void nbcon_kthreads_wake(void) { }
 
+static inline void console_register_device(struct console *new) { }
+static inline void console_setup_class(void) { }
+
 #endif /* CONFIG_PRINTK */
 
 extern bool have_boot_console;
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..284c1824db22 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -4209,6 +4209,7 @@ void register_console(struct console *newcon)
 	if (use_device_lock)
 		newcon->device_unlock(newcon, flags);
 
+	console_register_device(newcon);
 	console_sysfs_notify();
 
 	/*
@@ -4337,6 +4338,13 @@ static int unregister_console_locked(struct console *console)
 	if (console->flags & CON_NBCON)
 		nbcon_free(console);
 
+	if (console->classdev) {
+		struct device *dev = console->classdev;
+
+		console->classdev = NULL;
+		device_unregister(dev);
+	}
+
 	console_sysfs_notify();
 
 	if (console->exit)
@@ -4507,6 +4515,9 @@ static int __init printk_late_init(void)
 					console_cpu_notify, NULL);
 	WARN_ON(ret < 0);
 	printk_sysctl_init();
+
+	console_setup_class();
+
 	return 0;
 }
 late_initcall(printk_late_init);
diff --git a/kernel/printk/sysfs.c b/kernel/printk/sysfs.c
new file mode 100644
index 000000000000..f593b9eee830
--- /dev/null
+++ b/kernel/printk/sysfs.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/kernel.h>
+#include <linux/console.h>
+#include <linux/device.h>
+#include <linux/printk.h>
+#include <linux/slab.h>
+#include "internal.h"
+
+static const struct class console_class = {
+	.name = "console",
+};
+
+static bool console_class_registered;
+
+/**
+ * console_classdev_release - Release callback for console class devices
+ *
+ * @dev:	The device being released
+ *
+ * Called when the last reference to a console class device is dropped.
+ * Frees the memory allocated for the device structure.
+ */
+static void console_classdev_release(struct device *dev)
+{
+	kfree(dev);
+}
+
+/**
+ * console_register_device - Register a console's sysfs class device
+ *
+ * @con:	The console to register
+ *
+ * Creates a sysfs class device for the given console under /sys/class/console/.
+ * This enables userspace access to per-console attributes.
+ *
+ * If called before the console class is registered (during early boot),
+ * this function returns early and the device will be registered later
+ * by console_setup_class().
+ */
+void console_register_device(struct console *con)
+{
+	/*
+	 * We might be called from register_console() before the class is
+	 * registered. If that happens, we'll take care of it in
+	 * printk_late_init.
+	 */
+	if (!console_class_registered)
+		return;
+
+	if (WARN_ON(con->classdev))
+		return;
+
+	con->classdev = kzalloc_obj(*con->classdev);
+	if (!con->classdev)
+		return;
+
+	device_initialize(con->classdev);
+	con->classdev->release = console_classdev_release;
+	con->classdev->class = &console_class;
+	dev_set_drvdata(con->classdev, con);
+	if (dev_set_name(con->classdev, "%s%d", con->name, con->index)) {
+		put_device(con->classdev);
+		con->classdev = NULL;
+		return;
+	}
+
+	/*
+	 * This class device exists solely to expose attributes and does not
+	 * control physical power states. Power is managed by the
+	 * underlying hardware device. Disable PM entirely to prevent the
+	 * creation of confusing and unused power sysfs attributes.
+	 */
+	device_set_pm_not_required(con->classdev);
+
+	if (device_add(con->classdev)) {
+		put_device(con->classdev);
+		con->classdev = NULL;
+	}
+}
+
+/**
+ * console_setup_class - Initialize the console sysfs class
+ *
+ * Registers the console class with sysfs and creates class devices for all
+ * currently registered consoles. Called during late init after sysfs is
+ * available.
+ *
+ * Consoles registered before this function is called will have their class
+ * devices created here. Consoles registered afterwards will have their
+ * devices created by console_register_device() during register_console().
+ */
+void console_setup_class(void)
+{
+	struct console *con;
+	int cookie;
+	int err;
+
+	/*
+	 * printk exists for the lifetime of the kernel, it cannot be unloaded,
+	 * so we should never end up back in here.
+	 */
+	if (WARN_ON(console_class_registered))
+		return;
+
+	err = class_register(&console_class);
+	if (err) {
+		pr_err("console: failed to register class: %pe\n", ERR_PTR(err));
+		return;
+	}
+
+	/*
+	 * Set the flag and walk the list under console_list_lock().
+	 * register_console() adds a console to the list and tests the flag
+	 * under the same lock, so each console gets its device either from the
+	 * walk below or from register_console().
+	 */
+	console_list_lock();
+	console_class_registered = true;
+	cookie = console_srcu_read_lock();
+	for_each_console_srcu(con)
+		console_register_device(con);
+	console_srcu_read_unlock(cookie);
+	console_list_unlock();
+}
-- 
2.56.1

