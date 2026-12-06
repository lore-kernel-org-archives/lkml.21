Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598317;
	b=Of/0O7+P1De4YLHVHC/MuzKP+LKXldzkI+TUxSu6UtAA7lJRe9cK4jdCSopR3Z6Sf5Db
	 D2PelnmyoEEt9yqx/RaXtaUfDtaYwLHV6DaO4hDuHpT3aP4RIa8ufCr7Y8wS2ElKDIncD
	 r10tr/3dijnNMs/Px1KDwOSPYxt4/Q67rU7qZelbz5UyGczJU6dbe/rDuOK7FkNSRky6O
	 5nYdRQw9/FS/cquuIhXsi1c/vACn8TXWl1ugAX0NnXRH/lXu04xVTDzrTMXvWuyjaC9rx
	 JV5GOLwwUchEXJQ2/aDikGyFuHv/K10AQIFy0pladn6jZIJchJmaYAvEReMNcDeJNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
	b=hz5mEMyKw8gmH04B4zEeyUBXamoQN5JSUHX8nt8Yjnu6q8riVONPRnLP+sEyeupbQ7JR
	 bTGhnBCv0WnjUYfHVWirefWxqQmlIxRIuqHgCQkRmTgUNNpXzX8ElU9EZAyfyTPwzJ2bp
	 fpONaRI1yNA50J+jDnoSAEfVjJFfD2VJCp+l7lAqpjdbV42/6rh+/a+YT/M/ghr6jH0Mu
	 8N1TbdUNWXOGyGYw7gmizDGqvb4d2HZ1odem/BTwF3LlBdk2vIm7VSSgToGcYorbnaPET
	 KWc94Q3JC9Ucj560bzzWorSO7+1VA0W3W15s56o3LV4wc46Dzk1NSOuHCGovcUhB+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Bzv/D7nB";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAB960A3810
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAB960A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bzv/D7nB
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a574bffso426535166b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598315; x=1797203115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
        b=Bzv/D7nB+hPqquxx2qQkbm9WjfSlKK08pxwE+6UzkzS5nmDaHDFpy8yZ0hP5cog+xA
         si3qEPaxydoOywvfKbnb0VfxqEbIaiTl+B5js2bpSeM/Sd8T3+G42J1mavTyEsyhFgLC
         xQ2TBsoCe4K3vRMZiXAdGnjaKqcSow9hfvLzQde29tPBMLtvJ9AhHKo9uFCt5VA7ix1M
         D9r0SJm8itcrWiua3DsYdO7eWpncDFJuS6AT4n7YdGrk7is5Pv2xVWrgMPPQXyFZtwe7
         f6ew14pxak0CamVeJvoNgvGPjVhcYmLe5gQlyfl43SaEZK43P0W4sltxKKCAhdeytmDP
         AMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598315; x=1797203115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
        b=h1ryqlnoppdo4Fo+D0QFbWQRVAQcEl3XCZ5x7guV5Et8bPl0Uv+4RwxnvsL1LOlHN+
         5LXEwT0tkzSNjk4PmMn2TThMnkTjlRqonttkf1dlxDzmyMOnj8YhOwffXelLUcrEQNW5
         RvmyXt8qrqeH6PmhnHmOM3UZz+rL4Gdoc3KByCiHEQwz6ioUedlPeli+VTZTeHwUPiTl
         FkbXJ40BZOe6PTkupYYO+DV5naEoRfFawDI47/MoHZYVipdw0WaWKB9Ny4nOhSo9K0Ap
         kWOWEd8lkgWTCvUr+rPXdIVv5dOuk2jF1IAn8Xn1XRfJpCDLcgmks9OrOICs7O5OQZJ0
         T+lA==
X-Forwarded-Encrypted: i=1; AL+hErEo9DMS565uYuQ7V/dArFsdM9jYt2hNTj/BNdLCLPncfhXGQN5C4MNGcPexctr7aXWiD5MrOsHHpIZGKP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFb5Cpg/TEWHdGa3if4aVjfYK7pqUZt7mEVUe35BX63A583Sv
	/dn4CmnaquovSLC8FujfGYg8uzk26MszKI/RLqDFdY12KzW4dBzeOcIsbFW0TgriDw==
X-Gm-Gg: AZFdTZf9LdqW/ga7x7ak3H5YhsZF4p50RrvvymtBo1p1IKLqLxE4UPD+KtUle9qqZzH
	DH0sSwvzOFGzateV1BhdfOHCTZAv1Qd9nUN7dWVNf/7aC23PPhU6iuFL/75YEMPYPjFB5ze/QTc
	QFlPHdY2PJjAo+4Os8f3vusrz0E6eJ/ROu3kBC44O+8JxdGL1PQdzgwzda2zq12V9SptGYfCSBL
	jYwdbXwyABFdmj+riAOVfxNzJR2XKIw+TaxH72cdo1FJAax66zEIsm/w8K1mdxWobyjxCGeuMKB
	I+0LP4L7T5ka6LGrXNS1z5LOCIw0IuLhYdjBHVLMuTnajTnuCHj+y1lvZUHHWOG4Km1gE50phSE
	7s0GbZxGAoK4cmIAT2DMtNNWIDk6HYNH9FmWMNsDi6I2R0ysv+Q+h/irA8OD3DTs0VjLjvzVlA/
	8By8TCkEMtVVL4Kn7kpPMwEoCJ+AMHtGPIduNo7Sq693236LEIXZ8iLcOKdq0FyPweO6T+sUtnG
	t00oGblpa25++RVKa/j8p9w0TR4DHg+ey102oxX5GTboHakfy4bJnTBKKQoQTSGPNDK69x5CR40
	jrrc32eBYCs7Q7USihzOdEFy99pLshDT0rZHy5aZg7dTn37p28vC6ABDrnjCZVq+jUD9tmakqMu
	M4YZnE1w0TkjJfAqbEyJKjJk55Ask5XZZyPnNFwEWpsf/k8ZeaaARlGh7Su15XT51aO1ALvUkoP
	LQxgt4xh6gMj0O3XjkvWL5PZah+OpsQxVxljY6oaGybMv/gbqEo9xfCLAkaWHswOA9gajJng7gX
	h/GNi3y/I+h843RpZGPFJNsjsWUdVvHsoeCNtXWWSGfvNgnaCHEBxSezy4Xo9TZFyMHCEPQ+PoA
	NQGbfM5lygcGlBoBfr9wjiJe6FbCzPvtgvRM5DvkfUQ=
X-Received: by 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c52622084famr500497066b.25.1796598315462;
        Sun, 06 Dec 2026 15:05:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm368829966b.43.2026.12.06.15.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	stephen@networkplumber.org,
	gregkh@linuxfoundation.org,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs setup fails
Date: Mon,  7 Dec 2026 00:05:14 +0100
Message-ID: <20261206230514.631151-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The channel is freed by the release callback of its kobject, which
vmbus_add_channel_kobj() initializes. When kobject_init_and_add() or
sysfs_create_group() fails there, it calls kobject_put(), which frees
the channel (kfree_rcu()). Its callers then use the channel and free it
again: vmbus_add_channel_work() unlinks and unmaps it under
channel_mutex and calls free_channel(), which puts the kobject a second
time, and vmbus_device_register() unregisters a device whose driver may
still close the channel.

On the other error paths of vmbus_add_channel_work(), where the kobject
was never initialized, free_channel() puts an uninitialized kobject:
the kobject core warns and the channel is never freed.

When vmbus_device_register() fails, putting the device runs
vmbus_device_release(), which passes the channel to
hv_process_channel_removal(). For a channel the host has not rescinded
that hits BUG_ON(!channel->rescind); for one it has, the channel is
unlinked and freed there and then again by vmbus_add_channel_work().

Initialize the kobject when the channel is allocated, so that it holds
the reference that free_channel() drops on every path, and leave that
reference to the caller when adding it fails. Remove the attribute group
only from a channel that is in sysfs. Detach the channel from the
device before vmbus_device_register() puts it on failure, so that
vmbus_add_channel_work() alone frees the channel.

Fixes: c2e5df616e1a ("vmbus: add per-channel sysfs info")
Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while reading the sub channel offer path for a netvsc fix; every
path it changes needs an allocation failure (kobject_add(),
sysfs_create_group(), kset_create_and_add() or device_register()) to be
reached. Built with W=1 (x86_64), clean.

I used Claude (Anthropic) to help write these patches.

 drivers/hv/channel_mgmt.c |  8 +++----
 drivers/hv/hyperv_vmbus.h |  2 ++
 drivers/hv/vmbus_drv.c    | 49 +++++++++++++++++++++++++--------------
 3 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04ac417..25814dbeb17d3 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -368,6 +368,8 @@ static struct vmbus_channel *alloc_channel(void)
 
 	hv_ringbuffer_pre_init(channel);
 
+	vmbus_init_channel_kobj(channel);
+
 	return channel;
 }
 
@@ -662,11 +664,7 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
 		if (newchannel->offermsg.offer.sub_channel_index == 0) {
 			mutex_unlock(&vmbus_connection.channel_mutex);
 			cpus_read_unlock();
-			/*
-			 * Don't call free_channel(), because newchannel->kobj
-			 * is not initialized yet.
-			 */
-			kfree(newchannel);
+			free_channel(newchannel);
 			WARN_ON_ONCE(1);
 			return;
 		}
diff --git a/drivers/hv/hyperv_vmbus.h b/drivers/hv/hyperv_vmbus.h
index 33923621a5a3f..9ae5138065df6 100644
--- a/drivers/hv/hyperv_vmbus.h
+++ b/drivers/hv/hyperv_vmbus.h
@@ -413,6 +413,8 @@ int vmbus_add_channel_kobj(struct hv_device *device_obj,
 
 void vmbus_remove_channel_attr_group(struct vmbus_channel *channel);
 
+void vmbus_init_channel_kobj(struct vmbus_channel *channel);
+
 void vmbus_channel_map_relid(struct vmbus_channel *channel);
 void vmbus_channel_unmap_relid(struct vmbus_channel *channel);
 
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb138c..bfdd942caa88d 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -980,9 +980,12 @@ static void vmbus_device_release(struct device *device)
 
 	hv_debug_rm_dev_dir(hv_dev);
 
-	mutex_lock(&vmbus_connection.channel_mutex);
-	hv_process_channel_removal(channel);
-	mutex_unlock(&vmbus_connection.channel_mutex);
+	/* No channel when vmbus_device_register() failed: its caller frees it */
+	if (channel) {
+		mutex_lock(&vmbus_connection.channel_mutex);
+		hv_process_channel_removal(channel);
+		mutex_unlock(&vmbus_connection.channel_mutex);
+	}
 	kfree(hv_dev);
 }
 
@@ -2095,22 +2098,19 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 	u32 relid = channel->offermsg.child_relid;
 	int ret;
 
+	/*
+	 * The kobject holds the reference that keeps the channel alive, taken
+	 * in vmbus_init_channel_kobj(). On failure it stays with the caller,
+	 * which frees the channel with free_channel().
+	 */
 	kobj->kset = dev->channels_kset;
-	ret = kobject_init_and_add(kobj, &vmbus_chan_ktype, NULL,
-				   "%u", relid);
-	if (ret) {
-		kobject_put(kobj);
+	ret = kobject_add(kobj, NULL, "%u", relid);
+	if (ret)
 		return ret;
-	}
 
 	ret = sysfs_create_group(kobj, &vmbus_chan_group);
-
 	if (ret) {
-		/*
-		 * The calling functions' error handling paths will cleanup the
-		 * empty channel directory.
-		 */
-		kobject_put(kobj);
+		kobject_del(kobj);
 		dev_err(device, "Unable to set up channel sysfs files\n");
 		return ret;
 	}
@@ -2125,7 +2125,16 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
  */
 void vmbus_remove_channel_attr_group(struct vmbus_channel *channel)
 {
-	sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+	if (channel->kobj.state_in_sysfs)
+		sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+}
+
+/*
+ * vmbus_init_channel_kobj - initialize the kobject that owns the channel
+ */
+void vmbus_init_channel_kobj(struct vmbus_channel *channel)
+{
+	kobject_init(&channel->kobj, &vmbus_chan_ktype);
 }
 
 /*
@@ -2179,8 +2188,7 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	ret = device_register(&child_device_obj->device);
 	if (ret) {
 		pr_err("Unable to register child device\n");
-		put_device(&child_device_obj->device);
-		return ret;
+		goto err_put_device;
 	}
 
 	/*
@@ -2218,7 +2226,12 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	kset_unregister(child_device_obj->channels_kset);
 
 err_dev_unregister:
-	device_unregister(&child_device_obj->device);
+	device_del(&child_device_obj->device);
+
+err_put_device:
+	/* The caller frees the channel, vmbus_device_release() must not */
+	child_device_obj->channel = NULL;
+	put_device(&child_device_obj->device);
 	return ret;
 }
 

base-commit: d5b89d55a322b632e2b465b392a4c1d9d338db9c
-- 
2.53.0

