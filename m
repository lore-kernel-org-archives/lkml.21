Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140821;
	b=GO3Ii8nVT2exmDzB3dFNLfkBu/dYuZYZDHTUrr0TXpDQ0stmoA6KdvjK6JdpqcewcS6I
	 cItaOUdUWRFnzPG0UPQDDFSgIj3/ey5dk1eEqDPBXVo4QdVM1yNIdIH2OTUWUbHid6NqX
	 KxYRo+iqxw3xcHFtqzJGfKBpxvDZ430lsHcN2dwVBXlYTXQFgkRWj0jb+Zm89MDUhGnTs
	 nov3GCwPEJ9Q1Lbrz6MlHsRkHFiIAgH2FsPj7HKRENG+qYWZOnhU3qpLNqfinPP12IMxU
	 ebmVcjU2Ar45/jnz1ag1Rif++PKT/ybdVuHJ9htBd9LBBC4z4RW/KVPrIPdLF+afkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140821;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
	b=CbSEBzSzr27icwaCv/qLMDHzcdCJmN8hCIVnYQbtRxYkDU9qWO3XrMMKmo1U9OnTbL3r
	 UQsTlsHnY1fF/qps1XYeBXn7waO+t3PUgnkOyYrHZ6mEAA069sJzIkN9mSZgHoLKsEzK7
	 vxZzxP3bYiVD04Ms6Qkn6wfgC/7j/eFLBLlVXiVA5/aBo68uyERpR7AKGibuZnbkwa4f6
	 W1paxV1FoQJE6krSTL7IKzRmYlU9fu1Xkhf/KCzQZYRa9RyJphZ+D5Rfw3MN/U/v7lVXc
	 Y69SKcZHusfU+OEpxO9LMxiMBK4ytT2x0W+Yo5w5MkcVmYjJbgbyi5tlmCvHhxE2GjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+Q1tdYd;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B2E606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l+Q1tdYd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796140821; x=1827676821;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
  b=l+Q1tdYd1ro2dvI2cqOr9tAr9cA43JgpJ9ihDDlKvNn0ZtiYV2QZFa+I
   9mbTNYUiUu0hQVYbGiZj0CFbCNiY0OB8XxdI9BW6PJ7CR1p6DYA+NknKA
   U+HpKkjlDFLokFty/AXADJ3z+z5FMveBaKweRhD2qEyG6QNp40hCKnUGW
   Cl8tSBIs1F7shWL2B/9dbNEn0LwJM+pX+M6vTnu+lp8NDFmz2JoZ79PIC
   m1tb35hbIwUzzfRsLdmupLQahqR1kRb0zg5THpQMUXinvruvUF2VUOIWP
   IUkvbhGniwhF+Nehe+4eMFB7UPdsAmAerT9CjLc85IwFzgottqASCXeSA
   Q==;
X-CSE-ConnectionGUID: EdglC5VVSx+RUHU0LAPwKg==
X-CSE-MsgGUID: 5JYqoegnRU2M62fbbwzz9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5028293"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5028293"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:00:20 -0800
X-CSE-ConnectionGUID: saEexu1KRKGMII0m1dIEKA==
X-CSE-MsgGUID: h5jMK63pQlOGzXTOnWV8BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13251254"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:00:13 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 06/15] resource: Add KUnit test for releasing a resource not in the tree
Date: Tue,  1 Dec 2026 17:58:30 +0200
Message-ID: <20261201155844.2278-7-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
References: <20261201155844.2278-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release_resource() returns -EINVAL for a resource that has no parent
instead of dereferencing the NULL parent pointer.

Add a test that releases a resource before it is inserted into a tree,
and releases it a second time after inserting and releasing it once.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index 9eeb2b1a85c0..c8e49f757efa 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -292,10 +292,26 @@ static void resource_test_region_intersects(struct kunit *test)
 					  IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE));
 }
 
+static void resource_test_release_not_in_tree(struct kunit *test)
+{
+	struct resource root = DEFINE_RES_MEM_NAMED(0, SZ_64K, "test root");
+	struct resource res = DEFINE_RES_MEM_NAMED(0x1000, 0x100, "test res");
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+
+	KUNIT_ASSERT_EQ(test, request_resource(&root, &res), 0);
+	KUNIT_EXPECT_EQ(test, release_resource(&res), 0);
+	KUNIT_EXPECT_NULL(test, res.parent);
+	KUNIT_EXPECT_NULL(test, root.child);
+
+	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
+}
+
 static struct kunit_case resource_test_cases[] = {
 	KUNIT_CASE(resource_test_union),
 	KUNIT_CASE(resource_test_intersection),
 	KUNIT_CASE(resource_test_region_intersects),
+	KUNIT_CASE(resource_test_release_not_in_tree),
 	{}
 };
 
-- 
2.47.3

