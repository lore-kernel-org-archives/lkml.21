Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206641;
	b=3i3HOh12K9RdOKAhvPdDi55zNyStWNfjiLFZ5/wHzSvR1zE5NqkFM9suLM09WCsgtxZi
	 sZrfHfqQ5ruCxxCFuVmj6E0qsdi4h3xYGT6e+Q3yLTwt1f3oWw5U7dtOV7zfmIMNIVKHe
	 KrjMlcCKWVHsG4zPaUYGPnTJu7WbUrY2JO9kuqEJKKK7KJYAFUkEBzYqjLUMRKMYEApno
	 r2BPQvfxvqRRuNhCM0tuVpmLamleHO+VJu1Jh5UMVH/t5B2pze1puDw8UTubB2mQtUQMn
	 aFBD70aZzlz87UIe32vD+ABNhPiZ9fSSzO+hrXWI0KuDrHl3j/Nyv3/hq1FUxWVosbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206641;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=5kuevGjRVQKWfyII8rLIb0sMIv0CPpHU72QWyz4ZFfY=;
	b=g0K5z0uFQulPoxD4Be9S7/5g4nWz6pInv4dU1D1PIbt/6/1w8jyf6YNiwRt7538AToLv
	 s6TAYWff4WUi1CfSMH9kSCzYuMhDTQnjRjjHSc2F18gs9UQP+C4eSB1quEFD9kISSxCpo
	 iX3GsyZXFMH5/5PPUK69sncIRt7vtNPdRXHXOZulPhnVhN+WFZOEpc2Oa2MeScssobpBV
	 ju7qKFfZzPRCCk44nZCVyt2XKfQMc0fCdJIyJv1+n+8S3bPj81Kou7AaD+64yg0Zt9W+e
	 V1jxs6kNdCqv6PbK/aPOWAcKEh86/lGCvdh7WMJiu3DIiRhkENJdcFnPoe1oTvxLwWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="nYVfu/yK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6D8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nYVfu/yK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6OvyMX7GYLVLcoh7HawRZ97iXoqS15ZEkIcLmOliTkKfNyhpO/UMGg0ek8Yz7GvQL/BoGfeM9GSlNyEpvOf8GTHelZKDkM05Bkc2bGFMyZ6EJsIuCyMrXFWC79Ms6YaVnDsFS/ZjzD0ObUbHpnUS28ZiOR4HIi9cqQWN9LNukrXo/c/DYpMeMjtr5mYkQMNStvIHB0dEAqgSaQvh1DZ26y2h6yBsroqQICLmTES1BnpaQ+L/n3bSCjFpbwoAU2mPjFf+EQK99ej002MSU6uZg7HKSQzLeoCopJrdfp0KcYIzjlH9bVPdc/KCtE8O8oRTto7yaunZ3bKOI0RVwfr/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5kuevGjRVQKWfyII8rLIb0sMIv0CPpHU72QWyz4ZFfY=;
 b=kKDhBcAsPE1rzwkzDt6vDXdL9l0lzaUgY6IePxexIsKlsGihQBGy634QaVwdn8uGyMQmRFfM5vuutalMYhKQF9dVI47RVE1j7qcrGcvg3h6YR1CaXooIO+ozPFrzvqbkfOcy+f9ACFlNpOg0IwyhvHGE0N1eXL00EHkBtcwPQcPrv38yhwwB7V4jToa0U4azj3XD4ht52egyPtqNlAFL38hRJ01XicbZdmukoFnD5rdupD9EQ8Zoh/yREafShu9Wac1lflZuIVTUrYkywBFW1hvl4tr2DSzfCdOvMK767FpqHaUH10936ofJM5MQmH1VFJgeH1rZ5ELEkBkOKTKKNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=collabora.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5kuevGjRVQKWfyII8rLIb0sMIv0CPpHU72QWyz4ZFfY=;
 b=nYVfu/yKKig7VG9h03k3PLnDQvQOomonG+/pSuc/qY2PriC1vaRKU53R0TyTIi2wBqsteUWSF/U4rzEDBqufDNDbxmFsA+LJeE2FqmoT9Tz1JVaa+JTsX6gPe2r9ezvTcXnm8FR+6YP7OG1ZVrXzgn0+xAa4Z5eUOjc5X33Hnnc=
Received: from CY8PR12CA0017.namprd12.prod.outlook.com (2603:10b6:930:4e::19)
 by CY5PR12MB6478.namprd12.prod.outlook.com (2603:10b6:930:35::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:17:17 +0000
Received: from CY5PEPF00000E78.namprd02.prod.outlook.com
 (2603:10b6:930:4e:cafe::a6) by CY8PR12CA0017.outlook.office365.com
 (2603:10b6:930:4e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 10:17:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E78.mail.protection.outlook.com (10.167.247.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 10:17:17 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:17:13 -0600
From: Honglei Huang <honghuan@amd.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>, Akihiko Odaki
	<odaki@rsg.ci.i.u-tokyo.ac.jp>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>
CC: Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
	<olvaffe@gmail.com>, Ray Huang <Ray.Huang@amd.com>,
	<dri-devel@lists.freedesktop.org>, <virtualization@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, Honglei Huang <honghuan@amd.com>
Subject: [PATCH v11 1/4] drm/virtio: add VIRTIO_GPU_CAPSET_ROCM capability
Date: Wed, 2 Dec 2026 18:16:55 +0800
Message-ID: <20261202101658.1209083-2-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202101658.1209083-1-honghuan@amd.com>
References: <20261202101658.1209083-1-honghuan@amd.com>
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
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E78:EE_|CY5PR12MB6478:EE_
X-MS-Office365-Filtering-Correlation-Id: 31feaa94-d34c-4f98-851c-08df505d713a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	CuJcc+AfbPE4hBc+hhrsY+ndHEeyzxfyygQa1QysJxRlL3ajCom3k5R1a4GDO5aeQiwnfdaS3uTLCjpbmdIBr9KgRG8IWguxJEUBJOcRMqRT1SRKncXOI0Mx9r81xve9vsoDZ/88YlWxmHWVgyb+hbEtAUlTKVW4XszfErFJ4a+x9L/GJR5cVPr+aIR+G9R8pbu+DnidMV1BDw066x3iq2TUXxB0gn7O8Bzbdmiv8P3y1z2opBsNsvc4dGuWID2dfOK+qXQRJ6YWT/lz+8zh5NHI5bSkoUn/DjfXzw3/q1TVF5CcX7v7AGV0tGzNkdIJ9gAgZLekSbna+7EdbmNeNVhPi+Nd9AXG8VAkU3HoUEQwaBpPopxLJzt+DI3guA5PudBE7MxFfcdivvlTp2/bXtTJbmkZlG0nfBFJi1M2jboca93CNzvqtNpN/BRIaPkarj13wpn4+SyA7NN6seUo5rbQ1z2evwofNlsroTOmnwdXOMMNgwkNsHoZ3TXnC7GzfVNfLjd+nn7b5juwLljyzRaNJwsY+husRZ93irMP5bJ5a1iL1CuUX9MJ9vS4idoxf+6GVODXIMFcAaKDbNEDvFkpa6BYS9k/y37sjYNFTIXeahCsxTiPJrPMbhgDFblAf+PQYy9sVtmxV5mYVBqGPLGP+jymQgk3UqV3soRkTEMbATjmy+jqyPGOrf5gDp6ZjYaWogZbcBQeqDLdiWCHIA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NzXVctZRRqYbExwZ+MqIUKhkVM+XDNgy2d+MBS7ApmVr5jratPslDNNkyUl2SdWCY0iIU/ERHjFoOD5+SRlopj/ah0CQI3C6ouG4cP7qdQXsjBn68QbAuCU+qmCeR6dlKflKDKHJ9zboALbNq8NTpB4BcrA7OzGDItySNFX0wwfV05YHNWmY9QxMyUOf2RljBu++c6MM1Vj3hngeG6Cr6adwxvxcNVG+DZDxoBixqWg+cgZs4duOhHojlUkdhPakaMREzGm8QXunJZ3YyuHRTApLy6eSnlF+fVWw+vHQtnV7IuqGsYWexF0JmBhfohfY6/tbeQ8mwFozAYcRzlz4Fi2GmecUGuU8/AZgFocObFK1ZXLUT/7bKROblAt1LxI+PsCRQfj8i2KnIqJgVl2oB+wueg6cW9pPJaRAouEtUKnhAd4nqKENy4Vpto0YJcdz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:17:17.0865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31feaa94-d34c-4f98-851c-08df505d713a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E78.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6478

Add a new GPU capability set VIRTIO_GPU_CAPSET_ROCM to support ROCm
compute workloads in virtualized environments.

ROCm (Radeon Open Compute) is AMD's open-source software platform for
GPU compute and HPC workloads.

ID 7 is already used by the OpenCL capset (VIRCL), and gfxstream's
rutabaga_gfx has already claimed IDs 7-9 ahead of any spec or kernel
header update, so ROCm uses ID 10 to avoid a further collision. A
matching virtio-gpu specification change is in progress to register this
assignment.

Also add the matching VIRTGPU_DRM_CAPSET_ROCM alias in virtgpu_drm.h for
consistency with the other capability sets exposed through
DRM_IOCTL_VIRTGPU_GET_CAPS.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 include/uapi/drm/virtgpu_drm.h  | 1 +
 include/uapi/linux/virtio_gpu.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/uapi/drm/virtgpu_drm.h b/include/uapi/drm/virtgpu_drm.h
index 95587e12aed..9b886e9772a 100644
--- a/include/uapi/drm/virtgpu_drm.h
+++ b/include/uapi/drm/virtgpu_drm.h
@@ -170,6 +170,7 @@ struct drm_virtgpu_3d_wait {
 #define VIRTGPU_DRM_CAPSET_VENUS 4
 #define VIRTGPU_DRM_CAPSET_CROSS_DOMAIN 5
 #define VIRTGPU_DRM_CAPSET_DRM 6
+#define VIRTGPU_DRM_CAPSET_ROCM 10
 struct drm_virtgpu_get_caps {
 	__u32 cap_set_id;
 	__u32 cap_set_ver;
diff --git a/include/uapi/linux/virtio_gpu.h b/include/uapi/linux/virtio_gpu.h
index 4f530d90058..e22049835e5 100644
--- a/include/uapi/linux/virtio_gpu.h
+++ b/include/uapi/linux/virtio_gpu.h
@@ -321,6 +321,7 @@ struct virtio_gpu_cmd_submit {
 #define VIRTIO_GPU_CAPSET_VENUS 4
 #define VIRTIO_GPU_CAPSET_CROSS_DOMAIN 5
 #define VIRTIO_GPU_CAPSET_DRM 6
+#define VIRTIO_GPU_CAPSET_ROCM 10
 
 /* VIRTIO_GPU_CMD_GET_CAPSET_INFO */
 struct virtio_gpu_get_capset_info {
-- 
2.34.1

