Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363865;
	b=XaedsEtBhdq+TL1bAxE4JNlXompPB3kv/dV06VDSXtqJhC8frFnWCUwUQS8O+dkyoxEp
	 id/mvniNr/WjSzuMJl03QqQfLdDLkMIoMvSAp/C9nUipT+XsWGYrR8s5UhO7jmfHe8x3c
	 7znzku3fmi9BsO6YHOkTdqX/6IzSSGNP7fJNQr25E0daGXKpH/tvT4nXLgFmnP0+TBpCy
	 SVoFikLiQpO5fZcfuDjqK4gS3H4AZmIssBKiwcykpjyKRMop6UtbJcoA8H/2zTYYqD5Ew
	 9qVdVU66QH45Cht0zU4acqft9dsxBsM/gAmGbgZZN0CmLPVkgABheecgroSyLFdRjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
	b=sYkRsiCDjFeEK1Of71NstT7WLAfhjD4Pxn0KZ96EHfIZ9Mm+K/lcb0BSEX50NdiMNvPR
	 zGLCbS7sHq73r6ZTDQDAJi7s7CqAxorUSUSPumpM79sIHwNACZ7U8ay/vqaiks8vfvB/k
	 nvyaNBalUnJqQYDNaeh5Xp0us0/NkIIZbqtvvZ9lHyRIw9NNfTGVf4swOSQAP4USPfemQ
	 PowFmNMK9K8pF5CqkIivgJ9ezZseu60puh16j3AAMwVqiJ+/9c9wdrxf4Og0mMPbmy2Ww
	 IAWjdyeyjDf/x0tKrVkJQXzPrOHHc4eQ1nerXlS9wlBW56MlIZ6whZMSkvnGFql3a9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7782606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7782606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qVrb10M7
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10729035e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363863; x=1797968663; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=qVrb10M7lGsmdB7ippexB4Rm2wk5ar2asPMMj6XlWT7VBJRTMeOjScT5hjrUERRgwu
         IAmMbf/n4BQ8JyfpKDDaRpnTfWoQlON6OCF37DAMiQbgApit1DnMLX53yGDj7Jl7egaN
         MLgGP7nEyrJIXuTx5LgF9bZ/dLy718PHq+c3Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363863; x=1797968663;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LYgaLFftgc1AKd0fjF6FsUqg/isjn13IJzQ9k8lipA=;
        b=fuiZzsLxi9h2a3X5GXWDFywkRzbcdXYt/JBFh4fOBEZmXlQmFeO/AnwQefzsICwES0
         XJKm8/0Zw8dB2j7UB1h+i3hce6n7KW36pOFTZjSkB+Cdu+x+0+YoHrwUrfsNTUvHUvkH
         QtmY6jMlcXyqv+2YEoEKcWXRANusaNdlbz6EZ1+zoJELyEG6pWIxfyQyTlr0fMT3WnBH
         HUF618yxBqWP9fkOnKcgeoKqmjodglB4zo9Ooe8KLkQVjivQfAsBo6F0hzxkgVB67Pzw
         77mI0dGygNWd0piVrzxBS24ULyLRBoORaDwe/Xvi5QzGlLUEHngDKqEQb1t9pR1PCg9P
         zIKQ==
X-Forwarded-Encrypted: i=1; AL+hErG9uAsoZLrhitMUvYIPIITMBdnlaxPL8JTiZtemcCAgsXpqBumXtWrHzoTlJLKiOKx19d5QF2hhBBn0G8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrDfZ9SeTyjUnDrh5E8fYrgXeyC5xzrHEVNcs950i6dHjPcGZr
	WKjSk9ZfsoAg78uD+2n+tp9YA6QC4GQ8jRUIS9FhDc4zGZhwvtWFP946FNVd3ggMH9I=
X-Gm-Gg: AZFdTZcu484mlNXujkMY/8f48ly5ar++AHpfo+8mDmuLJPSalTa1VC1nZvmBYVCpW5P
	I2zED9A33B3jXLWPChayWTri7ZfOvIZOtUfdTc4g8xLKjx5lLMdnZ1tQMCgcHDa3FZng902Q2UA
	vgyNOSTfAgxMJO0mrAoCyCv7b/T26snpsIPPgMM40+38zb/7+z7T19uJJ7+3iKw/PrgCtujhufz
	n9MA5BjWZLahPShNksv+ss/Su8uoTZGcoLpJDVlANS/1CQrnICxnRu6qdV45O1gDFglLQ4TW1jv
	yxOCBkpPDtDRXM2Qq7/nT0UIMfu+/dSzLL4c+E7a8JZJPDh4IeHMigZb/mZTNuF0jY1/hQ5aZhS
	dggvRhEzpohSo2y9wAHJ1IKa2ZIxByaXxlYDN+6J8DTAi1QTYkDihQ+1ac8JYRnwOixnHkX011Y
	aE3zRgrD8SHYbD8IV/gny/XFTJWQSBP5WN8N5BNElfQ6Pwak3lXGGFBh9XLhE6rxrFhXIBegaz5
	KedoBt68cARIiCuRDjcUp/8d0/CQFSSGJ1/urSn3bcVEY5cupNZjv447KRnIJADKHba6RPjrReZ
	8Gvf8WDrf5r+VlytR8Skb85pVlw2nHzho9wpeMr9VwMmTp3CMvExkJoclUJbFVEhmBt44mFhgbP
	VkOqEY6a6+DZAmKRKDa1+RqfYl9/pMbxdCRoxMK5/PcSJ1sWJHP0L/LBMFs732jHlgbWOQ2pNVW
	SDHNS6Q7LJBp0xCLSkpvEG8+ZBWxgmnA3+AZ46Rti1NSkHpfbDtViyhvUugVwVAFtEo/n8sjx4H
	rfzE38aOcatzEvU6D1fge3hDvNcZszSGgTM8X1uy7l7obwsYOvZ4PVPHuyGbUR0mg==
X-Received: by 2002:a05:600c:3e8d:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd936aa2e3mr458665e9.9.1797363862679;
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm514640f8f.21.2026.12.15.11.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:22 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:19 +0000
Message-ID: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <cover.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 1/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

This becomes a real problem once something is keyed by the name. The
per-console loglevel series [0] adds /sys/class/console/<name><index>
for each console, which is also where the replay trigger for
netconsole is expected to go [1]. With that series applied, enabling
target_beta prints a stack trace with

    sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'

and the target gets no directory there, so its loglevel can't be set.

The name of a console can only ever hold part of the target name, so
let's leave the target name out of it. Every console is now called
netcons_, and its index comes from an IDA which all targets share. The
targets above become netcons_0 and netcons_1 and, with that series
applied, get a directory each in /sys/class/console. The targets from
netconsole= are created first, so cmdline<N> still has index N.

The index is allocated when the target is created, so the console keeps
its name if the target is disabled and enabled again.

A target's console can no longer be guessed from the target's name, so
the next patch shows it in configfs.

The netconsole selftests still pass.

Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name [0]
Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
Fixes: 0d97bae9abbe ("netconsole: register one console per target")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/net/netconsole.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/net/netconsole.c b/drivers/net/netconsole.c
index 4b546194f717..54b70ff256c6 100644
--- a/drivers/net/netconsole.c
+++ b/drivers/net/netconsole.c
@@ -44,6 +44,7 @@
 #include <linux/configfs.h>
 #include <linux/etherdevice.h>
 #include <linux/hex.h>
+#include <linux/idr.h>
 #include <linux/u64_stats_sync.h>
 #include <linux/utsname.h>
 #include <linux/rtnetlink.h>
@@ -124,6 +125,8 @@ static DEFINE_MUTEX(target_cleanup_list_lock);
 
 static struct workqueue_struct *netconsole_wq;
 
+static DEFINE_IDA(console_index_ida);
+
 struct netconsole_target_stats  {
 	u64_stats_t xmit_drop_count;
 	u64_stats_t enomem_count;
@@ -731,10 +734,19 @@ out_unlock:
 static struct netconsole_target *alloc_and_init(void)
 {
 	struct netconsole_target *nt;
+	int index;
 
 	nt = kzalloc_obj(*nt);
 	if (!nt)
-		return nt;
+		return ERR_PTR(-ENOMEM);
+
+	index = ida_alloc_max(&console_index_ida, SHRT_MAX, GFP_KERNEL);
+	if (index < 0) {
+		kfree(nt);
+		return ERR_PTR(index);
+	}
+	strscpy(nt->console.name, "netcons_");
+	nt->console.index = index;
 
 	if (IS_ENABLED(CONFIG_NETCONSOLE_EXTENDED_LOG))
 		nt->extended = true;
@@ -1811,6 +1823,7 @@ static void netconsole_target_release(struct config_item *item)
 	struct netconsole_target *nt = to_target(item);
 
 	kfree(rcu_access_pointer(nt->userdata));
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
@@ -1874,14 +1887,11 @@ static struct config_group *make_netconsole_target(struct config_group *group,
 	}
 
 	nt = alloc_and_init();
-	if (!nt)
-		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(nt))
+		return ERR_CAST(nt);
 
 	/* Initialize the config_group member */
 	init_target_config_group(nt, name);
-	/* The index stays 0, printk shows the console as netcons_<name>0 */
-	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
-		 name);
 
 	/* Adding, but it is disabled */
 	spin_lock_irqsave(&target_list_lock, flags);
@@ -2729,10 +2739,8 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 	int err;
 
 	nt = alloc_and_init();
-	if (!nt) {
-		err = -ENOMEM;
-		goto fail;
-	}
+	if (IS_ERR(nt))
+		return nt;
 
 	if (*target_config == '+') {
 		nt->extended = true;
@@ -2772,14 +2780,12 @@ static struct netconsole_target *alloc_param_target(char *target_config,
 			 */
 			goto fail;
 	}
-	/* netcons_cmdline<N> does not fit, printk shows the index after it */
-	strscpy(nt->console.name, "netcons_" NETCONSOLE_PARAM_TARGET_PREFIX);
-	nt->console.index = cmdline_count;
 	populate_configfs_item(nt, cmdline_count);
 
 	return nt;
 
 fail:
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 	return ERR_PTR(err);
 }
@@ -2795,6 +2801,7 @@ static void free_param_target(struct netconsole_target *nt)
 #ifdef	CONFIG_NETCONSOLE_DYNAMIC
 	kfree(rcu_access_pointer(nt->userdata));
 #endif
+	ida_free(&console_index_ida, nt->console.index);
 	kfree(nt);
 }
 
-- 
2.56.1

