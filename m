Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931359;
	b=kWS7xFxZQvJfogKvNiaztVhGIw6VyuOZTwYJMOYXRcjOtD5XDiJOZ2Tzu0zTBn+ky8A9
	 cH4TpJKU64FdwTS+mzlZ5k7Pchm69JHmXXopsLgz8cqYC6alHNrOx0e/cAs6dkx6VPiJh
	 dDVuN5PgRBJId8QPwi2o4ul3S1+1AhHsvZB+p1PecezdAgsf8fvEtgXGM50NdhBza3ySq
	 vAq9OVGK7Qs8JbgpCp5DHu42kRg3gi4Zo5ZZ1sc3zjcpNNfoX2aNVqkUnPpmCmXmRShCh
	 nitkAlR4KoamyE7TIPLfhPGxnM2PGVNR1ngDkgkj3bXihHX2R/4fSCsduVDaiEdKJHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931359;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EMN3VKKAh822wXGlZWfDLeYf3469kOCPnuThtXIpVHg=;
	b=XWg3kVPIgXbqEC6UjXjUCr4k2ckp8LUiKdynnBBF//IeKRQ8mImOkVHp3OSUOCF8KBiq
	 iJbXzRGZhm0scLgXmIKjUvfo0cwqqaK5wSZX8SNvUpOXP+0knepIa0Atgv1PGn/NS9/Ua
	 OY25+MOVTsFCD35u+0tM0keby5SpcryQtUxAo+cPMEv9n2nAP7fknxE1Q6CXO4OEQN2VZ
	 LxBqReGbpvhgemqIIUWHjDaUSWNGoScMid6XS/zUs6msEFtX76F7QFHrmv8KDSNwM9aIn
	 wgC/r+keITWSraefwmAMlf7zBWDQv4y8RRef7+uu1yELhzxpX077k47kHU3hhMyCFUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="J2Q0YH/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.68
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012068.outbound.protection.outlook.com [52.101.43.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097CF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=J2Q0YH/5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VkSq+dNQOHUql15RjRUAwPQHL9CNtXU5uTBMC9Y/pyb/wVl6uULcLc2RVAPNpQ1nNf+hdr89m+0nrHF36PbH5e2vVaYSdAozLIAjYetBWS5f7cawq+Qx2P4752wdRPhPmt5o46dCGP40a8d0dtICaLjMTW1GXt05YQfw3vqyUbdt4mUD64T9HPrUqV0R5w+/4kvC99rwxAkDU4OF019+y40Ur4kHAxWy4EZhX98XBpPm6b4il/vqMM/htddltmpPHFG81B2fd0oW99kZbVCMrlLZeoZOKT/8EkVdXjnpzQYcyw9+rXe6o6zrJrvfexat98QUmqK8YgS3e/Vjp6LLpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EMN3VKKAh822wXGlZWfDLeYf3469kOCPnuThtXIpVHg=;
 b=xxEfwebqQdK18jEzyWsJs++hNC1iAUeayFnIr9/uVCdlcodK8PKbYh2Ht/5e/wTTymzNiqr+71SUqn+vz6WS/2JRp9m+n+Iu5zZ86w/330cptn3o6Q9FFnCSVrskeW+tmMoxUIQ0nkRW5MENSOxKC92ZVrogy1B9YmIUKBykse6e9Aj/hCPSDxnGFJg41KcmZ1jiP+7+YaSW0no8m+KUvisXO85rcHWP90zRrAJrHQEVFDo6lRpxaT1R2E4LL5bfgjPFOca3Ra0zvs3sY/MznUZenaJaKgzC8LZIbvbrkcl+W69kM5TTMMZmcVRr1JDPl6PZRCZYOWnDWY9qfCWIVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EMN3VKKAh822wXGlZWfDLeYf3469kOCPnuThtXIpVHg=;
 b=J2Q0YH/5CaJWgdX0vsZfl3xeNL5PInlDyoePsnUPNKgECsr8wQRBC0hBW6HCfYwviNI2PTLkKsS19VNrSLGgT9n/FO5OVOJNxwrNnhr+nGI8w/uGitbPxa6JbgQxiV6qucAAdOXpsKTUe+8Ic57dp8KtxxBXhfHaYQhFeO1/r8k=
Received: from BN0PR02CA0032.namprd02.prod.outlook.com (2603:10b6:408:e5::7)
 by DS0PR12MB7745.namprd12.prod.outlook.com (2603:10b6:8:13c::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 10 Dec
 2026 19:35:55 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::a7) by BN0PR02CA0032.outlook.office365.com
 (2603:10b6:408:e5::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:35:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:35:55 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 13:35:53 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Thu, 10 Dec 2026 13:35:42 -0600
Subject: [PATCH v3 1/7] drm/sysfs: add a dev_type attribute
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
Content-Transfer-Encoding: 8bit
Message-ID: <20261210-amd-staging-drm-next-v3-1-455f9141ea0b@amd.com>
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
In-Reply-To: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
	<alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
	"Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
	<rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
	<thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, Min Ma <mamin506@gmail.com>, Lizhi Hou
	<lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
	<mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|DS0PR12MB7745:EE_
X-MS-Office365-Filtering-Correlation-Id: af91f168-718e-4def-30e1-08df56f4cec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|82310400026|376014|7416014|36860700016|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|10067099003|56012099006|5023799004|11063799006|6133799003|18002099003|22082099003|921020;
X-Microsoft-Antispam-Message-Info:
	21AFMU5D7CnnLVJwkeQBucTDU786gy8AmqHaqi+Y4BBv/wYjV+lzSXnXM+PaIrjLSCf5lggNqY7lXN/ZR/22748YgXUPWGM5xzxeUcDr7pxyg0u/hswpfV/nTkNdziSWQlaCKpsS4cipkXlnS2U79lp0p0W0GmNd8fkcNH+Dsr1DzwNMBnyEKcTrgWTI56IxJTjk8PaXcz/fj2+ad/VAal9jNLYI0HoSype9waOc1K4zqc9YW5eaCf5sAfgU+YZGuBB/xoMA0xhUVsVCFEsEYhd9fWfheuJzyWk6VCAOccuBo4rMYtTRarqYEJ1MblZAnIt/Et7i9bCXrIlA2ZDeIJ9UPP6GnoNavczk6btNzmZHaHzkE/biw4d5j7J7sf5aBQ+DquD/6SyoQP6JiWkW0jlX6luo0626CnrdgRLfHSQ+W+T6nExvKmyQiaplu3fOKQZPKrK52REjBIg6F7XVOWeXPXq5R6BxDgeGoMxxV9ojTkLVxEeaWYYKREFry1BrQR7PM3YDL4tTQdSPHRL8o9NaSE256bDupdAB9dpFvyaSrm0HTb6m9msQvduRnWxjxMD1kgrXRLraebna5hEw8rmo3bMf0zVqHYxCpp816gRYINowwOY0gHBkIaJ3CvdIQoVvqUwXjbclA7EXSrLD3KIsRkhdsGGLvyzHxeCfI3oVuNM2z5PV3lpNfR1aq7lNKMvT5p4ZajOxmzmsDqwWAsajuH9xrN5Q6MmgouRD5QklHW5KKWUzukMUtKwjLORy
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(82310400026)(376014)(7416014)(36860700016)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003)(56012099006)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(921020);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AtPPc98w0ZC1S85qLywvikYb4S93lnBkf7TV3jXhhza0tv+aIFPtBgRYNB8bhcDkU/xDsZC9j1+2RWXsqoNet6s7UTp/qVlLN/UtZxt2ozX0euub1ng7STjruotKbSEy0gfhK56qzv+ZduDNvKzj4gtvk/Hb9532q3GihjbbGkeWH51PiwVBNdJTH6Xnu0lip79yO41CORqFIG2NtbRqkLammPeOMPU/qhV1c3uSvPFeYk8FfmGW6ploAEFcDisCuLK/vePqROBA5FEPzC+fvz9aDTu3My3X4xRnWwIMhgnMrnZRWKNk78gQLManNkom6uEClRLnHl2AljmCAXrvW6y2u98//V+MWcQj6/FKWZrKWIP+5cYitRM50UeWel9gBh4P91dAFEHaV16RXJO6Beer9+UDHgUIgAdHhktBc2/ZdaD2oj9VAZN4OQ2qrOMM
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:35:55.0347
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af91f168-718e-4def-30e1-08df56f4cec3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7745

Userspace has no generic way to tell whether a DRM device is a
discrete or an integrated one.  A sysfs file can be read directly by
scripts and udev rules, while an IOCTL needs a program to open the
device and issue it.

Add a dev_type enum to struct drm_device that drivers set with
drm_dev_set_dev_type() before registering the device.  Expose it as a
read-only dev_type file on the card, render and accel nodes.  It reads
"integrated" or "discrete".

The file is only present when a driver sets the type, so a driver that
has not been converted does not report a wrong answer.

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>

---
v3: renamed gpu_type to dev_type, added drm_dev_set_dev_type(), and
exposed the file on accel nodes.
---
 Documentation/ABI/testing/sysfs-class-drm | 10 +++++++
 drivers/gpu/drm/drm_sysfs.c               | 44 +++++++++++++++++++++++++++++++
 include/drm/drm_device.h                  | 40 ++++++++++++++++++++++++++++
 3 files changed, 94 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-drm b/Documentation/ABI/testing/sysfs-class-drm
index d23fed5e29a74..bea111a059c87 100644
--- a/Documentation/ABI/testing/sysfs-class-drm
+++ b/Documentation/ABI/testing/sysfs-class-drm
@@ -6,3 +6,13 @@ Description:
 		used to display the boot sequence.  If a display connected to
 		the device was used to display the boot sequence the file will
 		be present and contain "1".
+
+What:		/sys/class/drm/.../dev_type
+What:		/sys/class/accel/.../dev_type
+Date:		December 2026
+Contact:	Linux DRI developers <dri-devel@vger.kernel.org>
+Description:
+		This file indicates whether the device is an integrated or a
+		discrete device.  It contains "integrated" or "discrete".  The
+		file is not present if the driver does not report the device
+		type.
diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
index 7b16d32b6ff65..d2004997bbcb0 100644
--- a/drivers/gpu/drm/drm_sysfs.c
+++ b/drivers/gpu/drm/drm_sysfs.c
@@ -543,8 +543,51 @@ static const struct attribute_group display_attr_group = {
 	.is_visible = boot_display_visible,
 };
 
+static ssize_t dev_type_show(struct device *dev, struct device_attribute *attr,
+			     char *buf)
+{
+	struct drm_minor *minor = dev_get_drvdata(dev);
+
+	switch (minor->dev->dev_type) {
+	case DRM_DEV_TYPE_INTEGRATED:
+		return sysfs_emit(buf, "integrated\n");
+	case DRM_DEV_TYPE_DISCRETE:
+		return sysfs_emit(buf, "discrete\n");
+	default:
+		return -ENODEV;
+	}
+}
+static DEVICE_ATTR_RO(dev_type);
+
+static struct attribute *dev_type_attrs[] = {
+	&dev_attr_dev_type.attr,
+	NULL
+};
+
+static umode_t dev_type_visible(struct kobject *kobj, struct attribute *a,
+				int n)
+{
+	struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
+
+	if (minor->dev->dev_type == DRM_DEV_TYPE_UNKNOWN)
+		return 0;
+
+	return a->mode;
+}
+
+static const struct attribute_group dev_type_attr_group = {
+	.attrs = dev_type_attrs,
+	.is_visible = dev_type_visible,
+};
+
+static const struct attribute_group *accel_dev_groups[] = {
+	&dev_type_attr_group,
+	NULL
+};
+
 static const struct attribute_group *card_dev_groups[] = {
 	&display_attr_group,
+	&dev_type_attr_group,
 	NULL
 };
 
@@ -563,6 +606,7 @@ struct device *drm_sysfs_minor_alloc(struct drm_minor *minor)
 	if (minor->type == DRM_MINOR_ACCEL) {
 		minor_str = "accel%d";
 		accel_set_device_instance_params(kdev, minor->index);
+		kdev->groups = accel_dev_groups;
 	} else {
 		if (minor->type == DRM_MINOR_RENDER)
 			minor_str = "renderD%d";
diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
index 75f030d027ee4..c7976cb76e3c6 100644
--- a/include/drm/drm_device.h
+++ b/include/drm/drm_device.h
@@ -67,6 +67,21 @@ enum switch_power_state {
 	DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
 };
 
+/**
+ * enum drm_dev_type - how the device is integrated into the system
+ */
+enum drm_dev_type {
+	/** @DRM_DEV_TYPE_UNKNOWN: The driver does not report the type. */
+	DRM_DEV_TYPE_UNKNOWN = 0,
+	/**
+	 * @DRM_DEV_TYPE_INTEGRATED: An integrated device, for example a GPU
+	 * or accelerator inside an APU or SoC that shares system memory.
+	 */
+	DRM_DEV_TYPE_INTEGRATED,
+	/** @DRM_DEV_TYPE_DISCRETE: A discrete device. */
+	DRM_DEV_TYPE_DISCRETE,
+};
+
 /**
  * struct drm_device - DRM device structure
  *
@@ -105,6 +120,17 @@ struct drm_device {
 	 */
 	struct device *dma_dev;
 
+	/**
+	 * @dev_type:
+	 *
+	 * Whether the device is discrete or integrated. Drivers that know
+	 * should set this with drm_dev_set_dev_type() before calling
+	 * drm_dev_register(). It is exposed to userspace through the
+	 * "dev_type" sysfs attribute, which is hidden while this is
+	 * %DRM_DEV_TYPE_UNKNOWN.
+	 */
+	enum drm_dev_type dev_type;
+
 	/**
 	 * @managed:
 	 *
@@ -404,4 +430,18 @@ static inline struct device *drm_dev_dma_dev(struct drm_device *dev)
 	return dev->dev;
 }
 
+/**
+ * drm_dev_set_dev_type - set whether the device is discrete or integrated
+ * @dev: DRM device
+ * @type: the device type
+ *
+ * Reports @type to userspace in the "dev_type" sysfs attribute. Call this
+ * before drm_dev_register().
+ */
+static inline void drm_dev_set_dev_type(struct drm_device *dev,
+					enum drm_dev_type type)
+{
+	dev->dev_type = type;
+}
+
 #endif

-- 
2.43.0

