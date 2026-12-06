Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595461;
	b=Hd2zMY7zYN3WdThfZMLn56A4dLpxxTV6rbPLXSjmH2BKWf2Gc7AQxY39z/W8AlYH7B4R
	 WjfQnJVftim/Z1uCgjk9RueOTd13i1DnqB1NNJKC+EuptZ5cRJG/N1f3HwXyxTiOWZMpB
	 wN1wKzE2K7RptiwqjkvNfp1bbXt67o/Xfr72Kp7AV+2Gn5KfAtu0h0vzldHf+PtuLPEv2
	 dAmFIh9kBuOB3bCBpdcBYJpy0nA5MW1DEOsJp4rC+twPy27AZUVU29oaIlP82C5LKz5IE
	 +W5grbH8s9EXDkh0Db3S320G0YaT3j0cDlVRXRgvnqVqfxt9yRv2xVNZuL+XUg8B4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
	b=MA9T7oGtFd4uaViKlxN2cLQmHNVVWS8hI/n/l8P5FhRfa/5wbWJ0Tg27QTN3N0b5LHJT
	 w7veH3EsH7jvAcZatDYEbvQjecc6GajD+gdm8dEiDrf98umaXCDL6waIoDDhDmQZIyNQZ
	 haZNolSF924L8E0GAu5C5w3bDfzRbzFWqG4qbvUAFj6+DQci4KYvXN/xMVnO4kWnv5Ijm
	 KjLBW5aqqvQflpjQta7Lbd7ExA8BdKwHHHutruT00ucnVTbH82ehjH7HGO19b6DS8bYp0
	 21OfNvHaQx9S/6hgCHBHCC8OsCX40/i7W+apHsJy1Wl5AmftMzpAOv72kBuxm5C4Wow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1636606A33D
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1636606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=coSjFv1O
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b2fc584e77so6249807b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595460; x=1797200260; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=coSjFv1OXVRRlYKZ+Owx0ijYew5R6WDB9k4u4xArLQQFP5v8lZ888o5kjlORObnQ5P
         U6gUaOqJ/ucbnnYDJ2BtVDtEWQh+sMh//zMC80D5FOyiguahMYTjXzUpfB5dWq7ILIeY
         4u+i8sGmfKLE/h6dJ7eEd2ciyp2Khey2pM9WM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595460; x=1797200260;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wCNHEmFQbW5b7Vlo8gaspFpoLHm4XO/dVygdwHuqhFQ=;
        b=Y2DkFcq8PWcY6PblCQPgvTvzanmsrMaku1jQeKzEgVB6DQOWETCUFlTxLFBIBzxFr1
         +PTDnyOLxUd7coMFjwbRuOVmGXGEv6l70Ua947VcJiU4uNQc7xzGdFLtIWw9TB+ccTVq
         ZA2idepEZRMHQnmdV9Ab1iyOfoYj8VeN+ihxT/GhT9ljbZ8zGCWvQ2qK/xX3DXmdwrRt
         FYJXUTXxB6UCLfowT3n6loYfaTFcV6iO74QB5R1w6lJLcLeCgkN2TH8jj4mEN1hcsD+8
         fxjd70Hm0QBixkxaOLnkMwFvVmSZbMDAADA/04kRAkY9FPXgoYRO9dDo3h2XSIFSAf1R
         E3iQ==
X-Forwarded-Encrypted: i=1; AL+hErE0CwBZ0UgQrWOGxLE5CVEmRRxowfDOENa9DAMGQsJ8RXsdHHrf3wiEjw3xWNN/bbza5JZJbrHEr2ku2do=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzn7VKbHa2ovfxNQm5rtEICRf/+AhkZSZ9sxe4ltHR15NPauZ/
	OX9ZAaNS07rQMiyQmLti7bh26ptaOGzCDvLuhMdOt9iumFWJq90adsXZ2YZi2gKc/wA=
X-Gm-Gg: AZFdTZdwTcKlmfj4OpDG0qGDwSzUvAvXaaE606CM96OJ6vVbID+3C7YoJKgo8qh5TRQ
	vC5bye804PGbJ4uQZi+YG5GjDA1U6IdknglOIWuB8CUaWOq16FmWb1VzWShKdBgeDFKjTNxWpx0
	lUAS/exf2s/plo1SGpYGWzLWCZCbC67VyXBG7/8mtwdMnkv9zJmZiOuVb31WsyVCYItj8HKT8BV
	OX1OfUx2bH4Xi1f52qo1JnOFJ+KGQsejYWzaqbd0jzW0uVWeIUuLajE1BBJkscfn5XM+cctEzSW
	plWKJKItpsZT8pTo4OTx6ByI1GMr/IdHPZ+LkwPFMcfG+aHjJxpc+2MYCivzB6wOnBlBfSfR+1Q
	/0Q9QX81hr4IRf1Y1G/RtmyB7sVk5Z4ygin3oCR4fXRg4ysf25+XfiCV2osX2xRw8T3XeF+sr1w
	ZiQrgos8mPH2GQ8DOxwKvkTGwHpgOIjOmsBYK3twCgHOQO3OpdAfnIeAn1A6xMSK+4hLFD5giFa
	9g7xGrmAk+1cyAcXkuMsRAMIcXPgsgJhSl44HQqAmVj0YHhnz6pGyKeNWSpaUqco97TDVh6QZD/
	30SU01JMq4PgV2qXHef7KhSmJKVqvRkjQVNoAbY5rejhRSvWPO24xvm8YuLSIGH4J3XeojsxBU7
	mZ+KGLtfOH6YfXT6qJu0OLuxOo0z3pbYx6/C4DAmUibQ7UwnK/+bIn6u8+AeUOkuIt86rE8txhH
	e+6cgz5k/ZkljV63QlcnKGvi5Hzu8K9ZYhoXp13b5GdA5Ww0rfsKbynTAxDzrnM434DOGIZQvG0
	TsryYwa68ic/mi3Iuj4QQw=
X-Received: by 2002:a05:690c:b91:b0:8b4:fc2d:2fbc with SMTP id 00721157ae682-8b6606521b1mr27180107b3.17.1796595459785;
        Sun, 06 Dec 2026 14:17:39 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm37824647b3.25.2026.12.06.14.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:38 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:36 -0800
Message-ID: <01b287b3d295e2589cd47fb59c814fa3dd870866.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
References: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] netconsole: give the console of each target a unique
 name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

Since commit 0d97bae9abbe ("netconsole: register one console per
target") the console of a target is called netcons_<target name>. Only
15 characters of that fit in the name of a console and a target made
through configfs always has index 0, so targets whose names start with
the same seven characters get consoles with the same name and index.
For example, with targets called target_alpha and target_beta:

    # grep netcons /proc/consoles
    netcons_target_0     -W- (E  N   )
    netcons_target_0     -W- (E  N   )

The targets which netcons_torture.sh creates all register as
netcons_netcons0 in the same way. A target called cmdline5 which was
not set up by netconsole= is cut to netcons_cmdline0 as well, and that
is already the console of the first target from the command line.

That commit said that names could collide, and on its own all this
means is that /proc/consoles can't tell these consoles apart. It
becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied on top,
enabling target_beta above prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target is left without a directory in /sys/class/console, so
there is no way to set its loglevel.

To fix this, let's give a new target the lowest index which no other
target with the same console name has. The targets above become
netcons_target_0 and netcons_target_1. A console name shorter than 15
characters, like netcons_foo, can only belong to one target, so target
foo keeps index 0 and is still netcons_foo0.

The index is chosen when the target is created, and not when its
console is registered, so that the console keeps its name while the
target is disabled and enabled again. Choosing it means looking at
every other target. A target is on target_list or
target_cleanup_list, except while process_resume_target() has taken it
off both, which it does with dynamic_netconsole_mutex held.
make_netconsole_target() thus takes that mutex and
target_cleanup_list_lock as well as target_list_lock.

Numbering all the consoles from one counter would be simpler, but then
target foo is no longer always netcons_foo0, and target a with index
10 would show up under the same name as target a1 with index 0.

I ran into this while testing the per-console loglevel series on top
of net-next, with the two targets above. With this patch they get
different names in /proc/consoles and, with that series applied, a
directory each in /sys/class/console. With 32768 targets sharing a
console name, mkdir of one more fails with ENOSPC until one of them is
removed. The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 65 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..348ae1b7decf 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -25,6 +25,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/mm.h>
+#include <linux/bitmap.h>
 #include <linux/init.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -1850,6 +1851,45 @@ static struct netconsole_target *find_cmdline_target(const char *name)
 	return ret;
 }
 
+/* The index of a console is a short, and printk chooses one itself when it is
+ * given a negative index, so this is how many targets can share a console
+ * name.
+ */
+#define MAX_CONSOLE_INDEXES		(SHRT_MAX + 1)
+
+static void console_indexes_in_use(struct list_head *targets, const char *name,
+				   unsigned long *in_use)
+{
+	struct netconsole_target *nt;
+
+	list_for_each_entry(nt, targets, list) {
+		if (!strcmp(nt->console.name, name))
+			__set_bit(nt->console.index, in_use);
+	}
+}
+
+/* A target is on target_list or on target_cleanup_list, unless
+ * process_resume_target() is resuming it under dynamic_netconsole_mutex, so
+ * the caller holds that mutex and the locks of both lists.
+ */
+static int netconsole_free_console_index(const char *name,
+					 unsigned long *in_use)
+{
+	unsigned long index;
+
+	lockdep_assert_held(&dynamic_netconsole_mutex);
+	lockdep_assert_held(&target_cleanup_list_lock);
+	lockdep_assert_held(&target_list_lock);
+
+	console_indexes_in_use(&target_list, name, in_use);
+	console_indexes_in_use(&target_cleanup_list, name, in_use);
+	index = find_first_zero_bit(in_use, MAX_CONSOLE_INDEXES);
+	if (index == MAX_CONSOLE_INDEXES)
+		return -ENOSPC;
+
+	return index;
+}
+
 /*
  * Group operations and type for netconsole_subsys.
  */
@@ -1858,7 +1898,9 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 						   const char *name)
 {
 	struct netconsole_target *nt;
+	unsigned long *in_use;
 	unsigned long flags;
+	int index;
 
 	/* Checking if a target by this name was created at boot time.  If so,
 	 * attach a configfs entry to that target.  This enables dynamic
@@ -1877,16 +1919,35 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	if (!nt)
 		return ERR_PTR(-ENOMEM);
 
+	in_use = bitmap_zalloc(MAX_CONSOLE_INDEXES, GFP_KERNEL);
+	if (!in_use) {
+		kfree(nt);
+		return ERR_PTR(-ENOMEM);
+	}
+
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
 	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
 		 name);
 
 	/* Adding, but it is disabled */
+	dynamic_netconsole_mutex_lock();
+	mutex_lock(&target_cleanup_list_lock);
 	spin_lock_irqsave(&target_list_lock, flags);
-	list_add(&nt->list, &target_list);
+	index = netconsole_free_console_index(nt->console.name, in_use);
+	if (index >= 0) {
+		nt->console.index = index;
+		list_add(&nt->list, &target_list);
+	}
 	spin_unlock_irqrestore(&target_list_lock, flags);
+	mutex_unlock(&target_cleanup_list_lock);
+	dynamic_netconsole_mutex_unlock();
+	bitmap_free(in_use);
+
+	if (index < 0) {
+		config_group_put(&nt->group);
+		return ERR_PTR(index);
+	}
 
 	return &nt->group;
 }
-- 
2.56.1

