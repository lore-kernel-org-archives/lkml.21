Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261747;
	b=Sc+XG1XECUOt7uB9BwlIfYdDpKhz2CMmZ/m+5nhcYOaIxGz6BhvXWjNMZv8DZnFhFg/N
	 +oFgcynY6lp3Iu3d1EKQ/U3LP19h0NCKr/cOy1LPvwGYbRw8AASLpliY7aG/GFWl+FVMV
	 DiYwyqA7YxvPY7drNgDJnWllXjpuTCd/Hxu1eauyrbm2+dRl2vHnMM2GmbcvoZwKzwKmP
	 gqp5tNM3xMXUSbiLXZPlYXQs3XvgGAPDiTAsNRuB11gCwK1AI8NhrLTG1MpoBEGUfoEdI
	 4Zb0HEyaEJxWBpdoobk28x+oVuu3EV49xxpUsWk/119BMT2GRDX5aCNGZCsFEp6CKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
	b=fOZFp435W1TH2dJLVL/JQT7v5nsG7pYKzdAmLqg/nyElAPJ0driXny538PhoPyOcEdtO
	 CV/h9vP/H/uyk6q0fVq/n4l0ZVbimqwNS3h6UWAX6uZ4AdMqZHDcGysz1GGrwJB5bhrEf
	 T+lADMzczEitBTTkQtUpx9H6En4/MxKUQWf/ztHUqVN5dr/41FsJpBncT2wWXQmTbgknc
	 PW3kEvjmsmXk77wNU6+bxdrNQglYliUhSGd+MGCXMKTbTD1XUadW+IjvMZ3TFJe55tq+m
	 DbTkxjAXmfwmCgx6LzGpHmmKdphItSpqdEfYejjJRW9dzpcxjpr4RMgSLU3vnV4aVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u81Cw+NO;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53523606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53523606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u81Cw+NO
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso15285464eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261746; x=1796866546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=u81Cw+NOyFP8KZecNvbBGrTi65q5+z37uCDsiq3a40Q7lsK4ZeqS84o8Ch66hICkZI
         8LlEWp9RbAYeelh27kB5bYgbLzGALLYOnEbXhBa7xzKTqwZCx7R5Z9+OXOfQVxLokCSM
         arnGX3sYDd1wfQRDmTCdNupSJB+ov5X7YLgO5xWrvlUtRG0hifWrNuORbTgqpq45013V
         KqqyjbWWUc1/hdrPbPJAfnhzklr9WADtg2OTt4fAN7JmzKBMKBrt4jKUDvVkfkS5mBtz
         Eic8mt7CXjDKzNH6AG5+4umg5rmxS50k3WGnm1fZAoU9A/MTUWPCAUWGqNwdfff/f/cb
         Z6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261746; x=1796866546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psYQWNwUTENNGK40UZb4mgDeMskIL2PEQW8mlkrw3Hg=;
        b=XId0Q/G29wHfxL1cRRc3HtB8pv1irFdDye2Lo/4zMQz1ukrsIFRXBLyACPVUKPnjAe
         nYLaI1InLCiPpYB65SbU70y32mVcXKQG6PWA78eACAAvOUUqPox8aJddtpPgUzTUEqpW
         AWwrR7NhRHntZIP4gE+4wzKWdLY7P7zAi8r1LwXvgTZr0A5NfxwXfGsafhESCj8JLgIf
         h2sHLbSxktqNrtMRJiUhY/2aGlm71JYC0RmBoPvysNMiUvU79ww1EcgKtTORP+Cu7xiw
         dLue0GcjbDL5yvbPVcrlpydF5VA6nn3XHO5PrHidpnQy79ecSVRSOw55O+SO9WlTGUHR
         jG3g==
X-Forwarded-Encrypted: i=1; AL+hErGoAJEtEr1BcuPnlKE9Xyuweld+xVuFiKaoLNZeWaC/NrME8PbhG5OlAHgAt+/QOtmp54LVRfS3lDokwoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PR44CDvq0shCQD41aLlgG3JjuS5p+dG7UZv68AN0lzcwv8xJr
	OiT25DWURLSa2zXsP3urwVVv/BpqCS0slOCnIKVoNJ2pdaKOK/dzYVa1
X-Gm-Gg: AZFdTZex68xobtcDQRVXo7mexEWmw7sQI5x1rx5swLnzTx2jE0Grye+QTLwtOmnu7uj
	XY6FzlXsQw6VUINxPrgIOnHWsQ9S6AUp/0LhrlAKf5J94Nb+ftbO5p+j+cLBXltrtkpGoWj/Xb4
	+GPc3u1x424H5wMYnn1v+EuSYzuozDfDdzNWvGiaEIXbKU6q1HC29j8piGteeefHZ2razdZCus2
	eHMwA9Yr37NE9GMREbmW9+N0lJ0I2htH/t2cnLBhH0sfVXpIenFMZuigrEgfdElS5hMyCyjHJDK
	GRAM31SfMvhEf+gffttgubcxvTkkCre3V9bHZSNxuINgltGVjC62yEJGcUVkyNZv4XIJbb3qlWv
	AJbwvH0YJ2Nlpt4fAXyRYP+rFVdETHmUhjF3S30M/HmwBzJ7LCsp9H47YghjXjd4iyDqmDjzGly
	ryr138dIsy+3HOABOfeamQVVNpP3Th8un8h559/eZVE2qmIfxxt1G2zoNOfqFs3Kme7GMVxKVZE
	66cpbWEIa3QOloJSx35D4AcnxcHqIXVLPIryVabIrLOyYCzZcm7x38rL/XUyr2Ns3RT9NtYNXDh
	aRQUigDHiwgBs1B+UCzwmOKizs5AjjO4vl29K43s2VSUbc35mQCeKc4Zcrx99cBhLwwDLO+GztO
	Xeq8IIgojamWaiIGP
X-Received: by 2002:a05:693c:41c5:20b0:387:44b0:947c with SMTP id 5a478bee46e88-38744b09b1bmr220745eec.42.1796261745997;
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:45 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:50 -0800
Subject: [PATCH 2/3] software node: replace owner pointer with managed
 bitfield
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-swnode-shared-primary-fix-v1-2-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Per-device secondary software node ownership is now tracked uniformly
with DEV_FLAG_SWNODE_ADDED, which also covers shared firmware nodes as
addressed by commit f8623ce59649 ("software node: only let the owner
release a managed node").

Replace the redundant, un-refcounted, never-cleared owner pointer in
struct swnode with a single managed bitfield packed alongside the
existing allocated flag.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/swnode.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
index da36f91f6434..f9ef8f40d760 100644
--- a/drivers/base/swnode.c
+++ b/drivers/base/swnode.c
@@ -29,8 +29,6 @@ struct swnode {
 	struct fwnode_handle fwnode;
 	const struct software_node *node;
 	int id;
-	/* Device the managed node's lifetime is tied to. */
-	struct device *owner;
 
 	/* hierarchy */
 	struct ida child_ids;
@@ -39,6 +37,7 @@ struct swnode {
 	struct swnode *parent;
 
 	unsigned int allocated:1;
+	unsigned int managed:1;
 };
 
 static DEFINE_IDA(swnode_root_ids);
@@ -1148,7 +1147,7 @@ int device_create_managed_software_node(struct device *dev,
 	if (IS_ERR(fwnode))
 		return PTR_ERR(fwnode);
 
-	to_swnode(fwnode)->owner = dev;
+	to_swnode(fwnode)->managed = 1;
 	set_secondary_fwnode(dev, fwnode);
 	dev_set_swnode_added(dev);
 
@@ -1214,7 +1213,7 @@ void software_node_notify_remove(struct device *dev)
 	if (dev_test_and_clear_swnode_notified(dev))
 		swnode_put(swnode);
 
-	if (swnode->owner == dev && dev_test_and_clear_swnode_added(dev)) {
+	if (swnode->managed && dev_test_and_clear_swnode_added(dev)) {
 		set_secondary_fwnode(dev, NULL);
 		swnode_put(swnode);
 	}

-- 
2.56.1.915.g69d5ec7298-goog

