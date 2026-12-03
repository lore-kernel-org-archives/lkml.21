Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261749;
	b=kWueSTLiRzzjasDIulyngter4GDwU84TQQZOMTCAMqXGzIR+4Npj038D5YAe0+2WKT0C
	 fhpkjEP7a3RX0eJbr9wclObq5WnNq91HORslJzCQr9i5IFTpnpNKI/AMuX+dVjgVz+hqo
	 zar+62KeSzHXETZalsoblNAt3zidWqHcyH3d4m4Uc4VtHjB876wsJYCQfYY9w9OZx6O5o
	 43gG95zMeMEU0hWLwBMj/noZhm10xXllrjKkS0kkKyldEDhEqHObFvd9gXx+UqCLvCAMi
	 P+kkFvQzNshXJ0ZTh+EsDYMqy3+vG+RmLg9uBAi0K+8SBO3jB5GCdrLnCtedkldTdbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
	b=KRX5U7hmFhvG0zHGky2TV5xQJhHFGzvfsKyWqS6YgGZFmp+zHljRAhiPuyfpdbTqXCvn
	 9VnYTkpGGKwTtoa9/AhjWJbW3x/5JnzQASZvenWFoJBICC6rDZl5cWa/S1Cc6gqVWhiDf
	 3RdjE1lDqWRPRv540bjnuZpfIPe37d8fbPMSahbpZBNZZxD1rjCZe2IoviU/wTi1nadde
	 MofDMkyjhuaTwJ6Z7WPGXbJNboseSwg5CBMlCGq43M1nWljkyu3LW3iLu2ssN2oV8XQh5
	 YUtU+29BESoSnu3lBapMJyFbldFTNk5VWD68qOPE5dcuILGGdjhq+X6ShAzscJM4ohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvy1UOKU;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F2606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5F2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvy1UOKU
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso542858eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261748; x=1796866548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=wvy1UOKU2LkVtDQF8PsofukRy1QOZAcDYg3rUagff4CMyIBEhItRJeFPG6KT9q25Zw
         TJjlA8996LngRI3l+ZXQnWjSUpK2IjF1M3kCna77zrrK/PFm7aY0qGu/ivHXJH/Qusfy
         vnSd1AXpFG6+4fSGqYZmL7YBVZJ64o8uAbKHzCxhzLQNMmUg5ldKbBi7xG6DyfXFxe92
         jwUTDuLeevkzrl+A7DCIrkWfVc+2DShT2BduE4mVZRXpubpyk793GHv+ki2yT88dCh2H
         6k8zlFgJRMS8OCRId149ABdLbQPNWq/GAHgPJhqq7FH/uQIud1ApdQ2aq47hLi+HQlTc
         dWzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261748; x=1796866548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=u1dtc9VPzVlmP1VM9/qvpnhDijptDgvhdoZjrRYDnLKMfU1qIllliJfHtS8eZIigj2
         tKGZI2XHXZGEpQuM72DuzdrBFeuB4G49Sv+qSbR14nqlxLPx60lLYY35Rx9H/xir1RKo
         b6YYQiWzIntGCCHEvm6vI1Y0yz1Z0pNC/8McxHbHGcqhlcX+QgiQVvzaRQrG15y7dWAu
         SVN7Gpt+/CKERfdhbwSEOSf4wzkBbgiwP8TaW6Azi5qvhFT8884f1hSNY1mwYeW1bQWq
         D/B6EUSbLV780HatGKBudUQwz5Eg1VFElncq/u6UWBDkrVJC3ty34eAf3gIX6UlLN3Bo
         ho2g==
X-Forwarded-Encrypted: i=1; AL+hErEDfJTYHDhDCckIXGN8nm1QgBOfcgIEpgMFYZA+WU2sIFhAQ/aXOof+TgeqrZryLadkCICN7H5k6CK2FBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RYHdv/A8zmwO6WTM1NoH5QYPGCoc+KRlY0n2XbSl5omhSz+jQ
	aRqyiYYQkZoxA5oGeQv4XzNAX5vinAFdHekvV/gMOYSm2c+TfHS20VM0fhZRXw==
X-Gm-Gg: AZFdTZcUZF+mwuDTgzQvSbEFQdHflZiFcUoauxbvF95BbmQpsFuklf2NuaFEcZTGh5U
	3M7nmyHTBYd3jwl3jgdNwVhw1iQrqBHrKdOelz23LSphDuDhTvB3hxYhXJRrn+jfPypTIfosPO0
	YB0hOdUfQfS1gGuVzqm+S49+CpXiPbM6pziuzLeFtah8Or6i8CqIfhldjLFs+Z1/IFxdAnL8Vi+
	Ie/3NEjj7HRzntJ+BOw+HLc2MxacabHzDBg485EIFCs4b4iAbIbBqeNTFNhBBisjXxSf2kpH2ak
	j/TsVL0Pn5aiMrSBc40kxfSVUu7npH3yAy/VlQ0T971cRp9X5KEClCqxTbk8Yh5mtIW4/8yve9r
	pfp15R5op5d8+GKxFzQUUHdJ5sbU47I3JfpMIHvSU7h4o+hU3XUXsJxSd3G20tGtEoKfDJ+8Q9J
	ZLAW1ehLuyx8xb3Q6LezHrfA4EJggPCDrAMhg5GwfHlylSFlsyRA4AosgqAZZHtsy3vqTjvHI+z
	gZzOvuoaAzqqj2w80+eS5Nt9qVykT5xnJjSTsYcnSzHDOHpsPnfutldl75GROd6deYtoDm90p10
	ibTPqwNwJMp7rsqreDQdXcBH95r9pqnu78tF+TSRTzjyvHoE6+tU2zUkEvAHD3R8nIXFbjHprKo
	D61emXNgNk7okr+VR
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr578002eec.1.1796261747411;
        Wed, 02 Dec 2026 17:35:47 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:46 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:51 -0800
Subject: [PATCH 3/3] driver core: platform: tests: add shared primary
 fwnode swnode tests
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
Message-Id: <20261202-swnode-shared-primary-fix-v1-3-7ff23caaa1ed@gmail.com>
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

Add KUnit regression tests covering child platform devices that share a
parent's primary firmware node with a secondary software node, including
both unmanaged and managed software nodes, detachment via
set_primary_fwnode() before release, child-owned secondary software
nodes on a shared primary node, release of unregistered devices with a
managed software node, and removal via device_remove_software_node() on
a registered managed device.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 1 file changed, 328 insertions(+)

diff --git a/drivers/base/test/platform-device-test.c b/drivers/base/test/platform-device-test.c
index b0cc37d166ff..fd4f0e449089 100644
--- a/drivers/base/test/platform-device-test.c
+++ b/drivers/base/test/platform-device-test.c
@@ -421,10 +421,338 @@ static void platform_device_two_swnodes(struct kunit *test)
 			    "Expected errno == -EINVAL, got: %pe", pdev);
 }
 
+/*
+ * Check that unregistering a child platform device sharing its parent's
+ * primary firmware node leaves the parent's secondary software node intact
+ * and its reference count balanced.
+ */
+static void platform_device_swnode_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that detaching a shared primary firmware node via set_primary_fwnode()
+ * before final release of a child device clears the child's fwnode without
+ * promoting or releasing the parent's secondary software node.
+ */
+static void platform_device_swnode_shared_primary_detached(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	/* Keep child alive past device_del() to simulate ACPI unbind before release. */
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that unregistering a child platform device sharing a parent's primary
+ * firmware node with a managed secondary software node leaves the managed node
+ * attached and alive until the parent is unregistered.
+ */
+static void platform_device_managed_swnode_shared_primary(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+	u32 val = 0;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = fwnode->secondary;
+	KUNIT_ASSERT_TRUE(test, is_software_node(swnode));
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	child_info.id = 2;
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	val = 0;
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that a child platform device owning its own secondary software node on
+ * a shared parent primary firmware node detaches and releases that secondary
+ * software node when set_primary_fwnode(..., NULL) is called before release.
+ */
+static void platform_device_swnode_child_owned_on_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that releasing an unregistered platform device with a managed
+ * secondary software node detaches and frees the managed node cleanly.
+ */
+static void platform_device_managed_swnode_unregistered_release(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdev = platform_device_alloc(DEVICE_NAME, PLATFORM_DEVID_NONE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+
+	platform_device_set_fwnode(pdev, fwnode);
+	ret = device_create_managed_software_node(&pdev->dev, properties, NULL);
+	if (ret)
+		platform_device_put(pdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_TRUE(test, is_software_node(fwnode->secondary));
+
+	platform_device_put(pdev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that calling device_remove_software_node() on a registered platform
+ * device with a managed secondary software node detaches the node cleanly and
+ * subsequent unregistration does not double-put it.
+ */
+static void platform_device_managed_swnode_registered_remove(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info pdevinfo;
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdevinfo = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = PLATFORM_DEVID_NONE,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	pdev = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+	KUNIT_ASSERT_TRUE(test, is_software_node(fwnode->secondary));
+
+	device_remove_software_node(&pdev->dev);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+
+	kunit_platform_device_unregister(test, pdev);
+}
+
 static struct kunit_case platform_device_swnode_tests[] = {
 	KUNIT_CASE(platform_device_swnode_add_twice),
 	KUNIT_CASE(platform_device_swnode_as_primary),
 	KUNIT_CASE(platform_device_two_swnodes),
+	KUNIT_CASE(platform_device_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_shared_primary_detached),
+	KUNIT_CASE(platform_device_managed_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_child_owned_on_shared_primary),
+	KUNIT_CASE(platform_device_managed_swnode_unregistered_release),
+	KUNIT_CASE(platform_device_managed_swnode_registered_remove),
 	{}
 };
 

-- 
2.56.1.915.g69d5ec7298-goog

