Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431303;
	b=j1udO330iR0R6SusQeLw6ySwfvrN7pY2z6agq+8dZeZnUmicuhTyZQ5G4ujf28GJtKiw
	 1ZZrzNS9cVSOSHLn03YciuuU2aCKig0pkTH5jBSLrqqTgIeYHGVh8BadK58EROakUWqw4
	 eRP/wINvgn9u7KLBsgLI48iABHHWV05+Z1ozq7giqrL2gyRLkMD2e4WwaI4FCe/KrmySX
	 Vvh3wR7RK1noZjQNXpoH+UISKvGAEKLRm2LSzUsfqR/Gat6W3wwItwMZ3AQhZEFxrv8tL
	 5Fbr9epood8pYxONROvM+iz2gnPqfkSdOusx0S+BxONInmiYDp2omRGJiIwbK57YRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
	b=3LZvTwb7+xpoQCgLQB6FddubxMjQpQHnvQo+fQ/+m2TN02T1qRixcqJ6OpqvOyYqJPWt
	 nOo9jHPYfC22tk4zCWzc8uORjZoAjeH2lKQeYrX1i1k1HTP/DBNuR07MsOWumvIWkNZwf
	 nmqtoErMYEc/bm2LMdfCNiY57WkVyUhkV4b5m4AyMEd5cWmvAkG/VsBs/iMLsZ9Ko7wIM
	 aHOE1XNFaOaWFYMr4qLwEXSZSTCivkgOmZUmqi/KfxStOu4DI2dPWTRp9cJBzT/0yO7Wb
	 azppw+hTvC4DvLxNEQjuOf6S2tHbdwV1EFNqJCcMAeTkXb+PjMbqz5dsN/KifHx8wmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NeqlrBvy;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C31606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NeqlrBvy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796431302; x=1827967302;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4JSctki+kMld+xFcEUKWHZpUohVXypwvrL2wQG6r2lU=;
  b=NeqlrBvyTJiEkkuOgdo3FPMYPCsGMAxyHygV6/RUoi5uQqXxALniAfE/
   +tpYv6nKrzakBR5x41iXesgBWrjVME2Qf2avCG5pLs7U9ZVxN5zSSu3kK
   mNsQt9/P64L0ZK0beCnqRJTh0/C85KL5J/H22q56x/xwn0YYskKgyl/7P
   zTTH0CuYYgmBSgRf7IyADya29bYqzWVRxZHHmgGkmmvTW0Lj6zaQGLsx7
   N5F9lbBXAWgiOQTEIaLPEUYQu741+oeJyvvPuZZfjqw9k/h35bQhqRWAj
   ZbAaAS0oYsx0owhxCXt5FE1xJbjvM/5+H8IcN1ZemOED9LiIn6XLcCvUI
   Q==;
X-CSE-ConnectionGUID: Q41LJYXaTtuon9egSQ2SjQ==
X-CSE-MsgGUID: +lHeKoUsT/2xjvONzOAbVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5308257"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5308257"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:41:32 -0800
X-CSE-ConnectionGUID: /55Ow1eJTwulJIy2h3d9aQ==
X-CSE-MsgGUID: Wk6q35GURZ+zV60IXQFBaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14464542"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:41:25 -0800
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
	Anthony Pighin <anthony.pighin@nokia.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH v2 06/16] resource, kunit: Add test for releasing a resource not in the tree
Date: Sat,  5 Dec 2026 02:39:41 +0200
Message-ID: <20261205003957.3304-7-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
References: <20261205003957.3304-1-ilpo.jarvinen@linux.intel.com>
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

