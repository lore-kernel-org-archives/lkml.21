Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849158;
	b=W+Xowok3hPZ0JGNbanqe0q+OpPsh9dwMxpLzP2OXndsODtW9YYQ13CxTJ1libIO3y+L/
	 r6GZ2DwEXRD8HWG5PKPH40jHOMqn5+crjOEjCnoyE9adSs/ptCKWaGrkZ/ERc7xi+fW7X
	 t4UXqLZsmnrQBmhRoomXM63EIRCV7z17Wi0T0j6dU8yEJEla3vB/rjGH5X7cgtE0B4rdC
	 4MkHDNdSrI5C1N5CFQxBOZ0yyDpvv9D/xEBC42ScVX2EcKSUE875Mn5yOY1rn+YzXnzys
	 p7TOMWwjSvBfYqPLigUqgBnP1DdrWDZBRSu93nynbnjKZKrqp0YhwdB3++xu175OW/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849158;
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
	bh=1NKUZ2fY74dzGqN+Rw3IdqbPRKM6Pq2U9on9NhFx2qE=;
	b=DN7PYT0kCI6zyDLY7zXTw/XI8gC0q9q1NImWtaG1ixFjvlro2Bd5pLS82qANnVTYKIiY
	 6od6EpoPRYzC7CoElPV9t6fOyALpxo3bQqE2UvpkQpV1koDsL6QpQ6MIxINa4yHTS+oDt
	 rI2EB0mmz5tYOsAQ2GmGRpUQvZ8kKXnkj4IkOqA+sgCsYkkdQpN4uq1mVH4vVmshANIDL
	 48HIQ4+ectA85KfhGQrz38H3v201Pq+kaHcOkNhgKT6mq6T4eNtyjaWlkqBbPWxuGeN0w
	 YTwY8mKX2n9yx7gvnv0zxSgUFoHsX+BGzoaJkSRrQJuS09syVwPEjmmN32Fj2aAa3Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w+muKCF4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3F3606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3F3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w+muKCF4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EmDtNaVcuCI7Ng0mDynx187dSS+A41bwHIUiIHfcJK+tx1MpFiX0gZapvM+REqXqdjOYOkSflUYynNlvHc4p+eurlUsmRhqciJAZM/N57duXjrxmbEg4QeopzuoRdKvpeV81VwcmK7m8l1YW1iUz+7tu5mCeucrLq2zEfKrt+BGDunre3W1UNo9fAnZ/+vb2/kXPf0xUMd4z7eE/i/AkzvfbdWQT3HXQs/h5gGbuSq6WYbyOrs2YXhuvbulaymP0NTAnvXd52AhpIJxqF7PTMQBhfakRyQE/DZ4fk6CBpfSsF2tHIkKjnbbNn0hN5zn8nV9Cjt+ixm7s2sdrjXfqdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NKUZ2fY74dzGqN+Rw3IdqbPRKM6Pq2U9on9NhFx2qE=;
 b=jEOSCoh/X4xE5vu7QCP2+vsoJb9VlpOkBvQQ2NgoChdR0OXOygGZDLTDRxA1Wg2sc0XSj00FqHesjl3kr4UxA8Con6pdrgtWcLHtRtGSdt3CT/205VSDyORuGi91h9Bj+PttuPBSxOTQH5XPWkYG+spWD2wpEX/vFaCInS0lfIMNX5x/Tz9DA0Cgpz4pRgo1v0WIyLwGVFRmRKJFLM7AVpWFUr8uoZCk8T5YGaKBlDWSYd0WtcIsInL3DYll7QRMD9ylDt3hep5PbtWIDdg/yUuPsEIJHbdjTE9wm+70pVfNVXwyj96laCGbqtU/fOf9Rkd3yy1uDhLKq/EutVobqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NKUZ2fY74dzGqN+Rw3IdqbPRKM6Pq2U9on9NhFx2qE=;
 b=w+muKCF4+wIB16mCU0IYzkJ4ALVFrewmR9A8XbNDj3Rb7RoCfCoOT/Oheo2SMH1uQrb+cvQ50zR/h/4QKJGqKJsEQPK4U23g55xe40z+dsp8s054CDu7AkXpL2ok13JUvATnZbmyupkUCc+JX+M6IYfRUQNUD9hOJKc8DpSklN8=
Received: from SJ0PR03CA0379.namprd03.prod.outlook.com (2603:10b6:a03:3a1::24)
 by CY8PR12MB7730.namprd12.prod.outlook.com (2603:10b6:930:85::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:45:48 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::21) by SJ0PR03CA0379.outlook.office365.com
 (2603:10b6:a03:3a1::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 20:45:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 20:45:44 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 14:45:43 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Wed, 9 Dec 2026 14:45:18 -0600
Subject: [PATCH v2 3/6] drm/i915: report the GPU type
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
Message-ID: <20261209-amd-staging-drm-next-v2-3-8d301401c16b@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
In-Reply-To: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Alex Deucher
	<alexander.deucher@amd.com>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Jani Nikula <jani.nikula@linux.intel.com>,
	"Joonas Lahtinen" <joonas.lahtinen@linux.intel.com>, Rodrigo Vivi
	<rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, "Matthew
 Brost" <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?=
	<thomas.hellstrom@linux.intel.com>, Lyude Paul <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>
CC: <amd-gfx@lists.freedesktop.org>, Mario Limonciello
	<mario.limonciello@amd.com>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
	<intel-xe@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|CY8PR12MB7730:EE_
X-MS-Office365-Filtering-Correlation-Id: 960a75dc-ce82-4453-8022-08df563565bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dM2rt1rYqKifYtTZHVMOZWj2u1tnLNPxnA/arop8W95C8uBJ/l/aBpgzSqVzkNJgtifg69kWR4trLAMgnfLmQG59mCHBYnEJsyG/OBNoQd2RR+Xw0yEbUACGNu2wDtaMfuWSFa/KGBqM9EVuY31sQsPxoNY/3KzH93omZnIDo/K4h51PhTpCvW4OyNHw0JCH5qUccVsiAfj5LralDdc/uaCdsIRBCDsqcOcaaOM1dJ6P8INhQID+0s8hFkkkZJQNUD7UlNlwdsRZaBqB9VYm5nFPfkZloZ+pZ+lVvkCD/dfAvv6l25TN59zmuvc85ad0BsO8MoES6GYzzEJ4IiyoTx8/pRyVOjL3Iru3jzVB/FvH29xunzWTaudB9jDjr5BnntCDF4KnILTdjNWx7D7/ntJgCWwyvRIYOsMT5UKkn5QZoVth6exAgVquWVzH5QgoQuIa2DXY/leI0vSPPdlGf9u9zp5aBT/pxFABFpqIFyXLiRy+FGQdw9PpM5TpjluH+1AqbSF7SFJKg3dE5moWnOoaYNdaprLki92Uwaxw1Afbq76+a//2ykft/6npEzeyjTAfeVb1auDc2nc4yrhDgPYncULgc1w1tq7NG9EAaY1M9GWYuiFS6ATajiTsqmsq8iB8vrZnIA+hzwhTbl1KtFSrGeCLxFYf86+bFTjguxLBwEg7+9UIVvVvmbXOoNDz3hVDicKaLnkR14ZrxFw4ECO8xPJ1feT23fDRMh1gFbicFgGcZKVULt9tkvIGr6sT
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dU7WJ+Fn1FkKS+eE1oW97RqtFtckELcUpmZCdQ/J1A6zbnj9vlCJdMTkz2xym9VbfIJwukBj/zL92wqzI08/yWsX/AG6eEShgVJ0X9hqEPTMci2oJaHrvLH6obOGRDnEViPMB8BwDH2Wojbts5z+p8vLRJ6wSXuV4dgR8K97z7vBrbBBTGJRekZGrDFwIopoZLrautw8w16VNA7/QVgKvL8rN1yEm+M/ENw3HYZFbqSvx0hCSvZ/prtvF+/qzRiTo6eju4MUHWYyJnaN8eBLRI8ZuHz7LLbqxMdfWggNn+3bayVb8yBIZsPtF+igckjCZHI/l3quRB8rLGVQMaDk98X34xrsQXuCnJFVuX5rx9WTgZgf6pMF+UKJMMTtXfcbxEH0r5cT0MEPkfe0sn3K5tkn0Z4tyaoQ66Fhee0PHWjt/vV90pL9Ki2VdqIY9aoY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:45:44.8808
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 960a75dc-ce82-4453-8022-08df563565bb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7730

Set drm_device->gpu_type so that the generic gpu_type sysfs attribute
reports whether the device is discrete or integrated.  The type comes
from IS_DGFX().

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/gpu/drm/i915/i915_driver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index aeb7b24c81c8b..7d8a5d6157073 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -613,6 +613,11 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
 
 	intel_vgpu_register(dev_priv);
 
+	if (IS_DGFX(dev_priv))
+		dev_priv->drm.gpu_type = DRM_GPU_DISCRETE;
+	else
+		dev_priv->drm.gpu_type = DRM_GPU_INTEGRATED;
+
 	/* Reveal our presence to userspace */
 	ret = drm_dev_register(&dev_priv->drm, 0);
 	if (ret) {

-- 
2.43.0

