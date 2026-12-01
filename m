Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140852;
	b=qAEGGcD17uAXgKHCDDvP1Uudt7u0nz16soruUc0/nxuVzbCK+cOA58m4n7YS2VjHWKqr
	 nRG98hyEqWXSh85d4tbSl4wK15fdnUeCOofnvCGLHd1DRGYSgDii9pazlIs5QsyfzIhgQ
	 kTXmZ6/muPqfyE66UQKEDAEb+xXHQMhUHmK0mD+yw7SY5wA+xPhhiJgq99DHZkzx7fU9j
	 glYom1eIUs6A9kXOO1xzxOFlzFChWkXJwRh10nSCJeGuWJydC6vEGkKCLR4JDlcUcVwRz
	 B6ODRte5C+fGZk/+AQri83Z7e4u5mtp2E/EFy3/54rrzwrdp29IxaRez7ULkzy00quQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140852;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XFIIn0YCMDUZlusM4zQe4qVNKspSoLLsvwp0q6Bgknk=;
	b=LzvOgS7wY+EuyWA2eA6Mi7m+AoUgE/FOFoQSyR5QysMMGzur254L1HPuMtTeRBX7i/zb
	 DlTSWO/c9Ja/Ck+BWdOSiYBXBsjV3gkkG5ODlLs4UIfzSNzTxU8CpVWLj8/6foXNwIhXi
	 Ovt6auna5tRapJssSzdSxfNNBy38jQ8GQX80KUPPaeWZ87Ke5KVy1oVEN0WIVMTySR/5E
	 ecFms6mP1hrIUjMVW1nWMemF0LDEqR1Bdi0VvRxdCOyA/2k+TSzfj1Q9wM31Xh48V6Y8h
	 WbXv8FjiM14qsSpmmcXvmkUY4Od7H+oioHLPCHPF1AHcSBZwmEhecnE3bDz2DbExykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdhcCEoz;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B27606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdhcCEoz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796140853; x=1827676853;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XFIIn0YCMDUZlusM4zQe4qVNKspSoLLsvwp0q6Bgknk=;
  b=LdhcCEozDldsWM6fweCIaguHTKAaTsnV1G9W8Hk8Hy4PHf6iF9A0h6qF
   /YusjdTfvqV6VID/418sEgTlR4unwH2CFd5vh4r+mwd9AUN0ZiCXGppS/
   lHrpIsMqc9vEzUtRldFRIi/43t4fchXV/oSpSR6MvMmO7N8UI6oipMVyw
   RWemQUWTv9xLX8iAObd3faVYvYmTgWlfnGTkJcI/L9e/UKLQV/9v1bZ9G
   tJcH4HW9fuAQNzkTJcdUp2eaSYhMR1I4FsY6gHSUEq7Mhdc3jbhcIGZWY
   rNPckg/0vemw001lfpcITjno8ufkVrKHn0eJN9vkEeYBEcLaO19FCCMQX
   A==;
X-CSE-ConnectionGUID: I47q1pb7SliOg8SqG5udRA==
X-CSE-MsgGUID: fVfuV+u+T6SPdAA7ntXmEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4990404"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4990404"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:00:47 -0800
X-CSE-ConnectionGUID: cuRjFFRRQWiqaIrdtwgfkA==
X-CSE-MsgGUID: eYve4tN8QAiQLqPWnsopsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13264238"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 08:00:37 -0800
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
Subject: [PATCH 08/15] resource: Add KUnit test for release_leaf_resource()
Date: Tue,  1 Dec 2026 17:58:32 +0200
Message-ID: <20261201155844.2278-9-ilpo.jarvinen@linux.intel.com>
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

release_leaf_resource() must not release a resource that has children,
and must leave the resource tree untouched when it refuses to release.

Add a test that checks the -EBUSY case with a child, the release once the
child is gone, and the -EINVAL case for a resource that is not in a tree.
Export release_leaf_resource() for the test when it is built as a module.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 kernel/resource.c       |  3 +++
 kernel/resource_kunit.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/kernel/resource.c b/kernel/resource.c
index d4a4bbc80190..1b64a65fc591 100644
--- a/kernel/resource.c
+++ b/kernel/resource.c
@@ -10,6 +10,8 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <kunit/visibility.h>
+
 #include <linux/export.h>
 #include <linux/errno.h>
 #include <linux/ioport.h>
@@ -345,6 +347,7 @@ int release_leaf_resource(struct resource *old)
 
 	return __release_resource(old, true);
 }
+EXPORT_SYMBOL_IF_KUNIT(release_leaf_resource);
 
 static bool is_type_match(struct resource *p, unsigned long flags, unsigned long desc)
 {
diff --git a/kernel/resource_kunit.c b/kernel/resource_kunit.c
index c8e49f757efa..d24d5e83b734 100644
--- a/kernel/resource_kunit.c
+++ b/kernel/resource_kunit.c
@@ -307,11 +307,38 @@ static void resource_test_release_not_in_tree(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, release_resource(&res), -EINVAL);
 }
 
+static void resource_test_release_leaf(struct kunit *test)
+{
+	struct resource root = DEFINE_RES_MEM_NAMED(0, SZ_64K, "test root");
+	struct resource res = DEFINE_RES_MEM_NAMED(0x1000, 0x1000, "test res");
+	struct resource child = DEFINE_RES_MEM_NAMED(0x1100, 0x100, "test child");
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), -EINVAL);
+
+	KUNIT_ASSERT_EQ(test, request_resource(&root, &res), 0);
+	KUNIT_ASSERT_EQ(test, request_resource(&res, &child), 0);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), -EBUSY);
+	KUNIT_EXPECT_PTR_EQ(test, root.child, &res);
+	KUNIT_EXPECT_PTR_EQ(test, res.parent, &root);
+	KUNIT_EXPECT_PTR_EQ(test, res.child, &child);
+	KUNIT_EXPECT_PTR_EQ(test, child.parent, &res);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&child), 0);
+	KUNIT_EXPECT_NULL(test, child.parent);
+	KUNIT_EXPECT_NULL(test, res.child);
+
+	KUNIT_EXPECT_EQ(test, release_leaf_resource(&res), 0);
+	KUNIT_EXPECT_NULL(test, res.parent);
+	KUNIT_EXPECT_NULL(test, root.child);
+}
+
 static struct kunit_case resource_test_cases[] = {
 	KUNIT_CASE(resource_test_union),
 	KUNIT_CASE(resource_test_intersection),
 	KUNIT_CASE(resource_test_region_intersects),
 	KUNIT_CASE(resource_test_release_not_in_tree),
+	KUNIT_CASE(resource_test_release_leaf),
 	{}
 };
 
@@ -321,5 +348,6 @@ static struct kunit_suite resource_test_suite = {
 };
 kunit_test_suite(resource_test_suite);
 
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
 MODULE_DESCRIPTION("I/O Port & Memory Resource manager unit tests");
 MODULE_LICENSE("GPL");
-- 
2.47.3

