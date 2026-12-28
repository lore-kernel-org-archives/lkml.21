Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798452458;
	b=Fi67OEN+C639KguXHV/q3bxOr9iHi820nAm+iQ5II8YRwOTkTjjxgVkUtKnccZ2NWgGU
	 3fdoJt2CEAAv60GnqpBd4z3u3YnGhgi/YXCiS9w2XU9kSsszcpDrSO0CbWd7GeOmPv5Sy
	 mpZV4pVZJkyzCSy+vdtll/02k/FqRqyROprDM2oYT3MAhdLPwCdgBm4O/td9w40a5/NBi
	 s0bYp8XOJOTHnrd/XUoGLVwwCQEsxSO5hIzZjzw4+Zzo89zmWZiES0r0NIcxyOtRe8qaJ
	 KXz7NqXEQPvZ7eOD3kAKkHp4DL9D1GL0D5Q/MsinrCpy6YXOZ3dn2KRag2z3DuzSuxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452458;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nQvzgStcRPkI6xGDqcz1mJdpoKt3PLJLqQ5ntDlxN4I=;
	b=ZphRndszNQOAYZlc/iCW+8FPccogwMJY/S6Kz7tufyfN5BCw8RVHLlZtJxckaaJN+2m/
	 c+OtUGIik5B16tTEHWpVYcyOjczeW/BoLOtacjhGg3JZDUfPCASnh26yZcA7e/WJ2XctS
	 n4cQXsfCfG4jX18npYwSr+TlpyuitJONyKlpbGwYCKThzkPqsIv5LkYUjJf62QsgL4U/u
	 VDql9RYOne7khWMC1zOEbPXHPGp3KBBTwWxjqVfs43dlqCCrdHPQ/SVtiidixjwN2u12q
	 CLDq+ZSz+9YIBw7GQgaLnry0ELKoOI2nRt9sUm28kPjfhamc8uDQqv6x09/Og8ubAcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gehealthcare.com;
	spf=pass smtp.mailfrom=gehealthcare.com;
	dkim=pass header.d=gehealthcare.com header.i=@gehealthcare.com header.a=rsa-sha256 header.s=selector1 header.b=ksjgiBvu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.61
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012061.outbound.protection.outlook.com [40.107.209.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8752606A68D;
	Mon, 28 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8752606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gehealthcare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gehealthcare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gehealthcare.com header.i=@gehealthcare.com header.a=rsa-sha256 header.s=selector1 header.b=ksjgiBvu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r2N36UyRfid6gTEEmluCyXd5PcB7/ot+nAmsAQrZ/qBweA/Iqt1NIEOBGBG1Siq+MHpb+Idw8A1u+jvT3K78/7TQt/3Ed5H1RkBdfUwctVdF1Fybq6rbRt1BozydViZyRKgOaEgGGdC1MWivmJ5t58B2FYZNAu0dV39gd7g5tEjSN5/AD8122AMMiAirkThKDzxYqhkDTbX983ZeX31RDYOcZWlUKwACA+K1FAMstP36xNadtDbgHBh00ZH7NvOI0VCd4Z/atYvgZEDiO//D4kcVf8dovLn+eQkfKFQlIYd8Y6S1bAyYC1UTt46Vu+ZiYG+DPS+nZEdkqwWWL/Zoug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nQvzgStcRPkI6xGDqcz1mJdpoKt3PLJLqQ5ntDlxN4I=;
 b=lMse9NQ47VYYTnUDEbMKraBtiVhG4NmUqxnClvOBZ4Su+dgGren6UTmU+AwYs5UBXRRgZBqiFjdfqcs70+08rHqHVXKCSoL4y4q9ZISMUvUGFUvt+7StE67/1GFUZ1xxDs5ycxGiMXXQvvyaG1tmSmxMhMGiMKHFEs96x7pklRrStDaHOItM9LfQd+LWHCnPznKrwynd09EPkcTriUDoIsdyOoYDp0NUzUcYqopAzGGxzjC1PntCzXXaPu5m91//9pixxHJXjB32mjQ6MpuHWdqlKXgoFHen3eorj97CQ/179MGfCNGdAPuOS3YmT8uuUl01Ubr6oqMYtk9fRdOdCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 165.85.157.49) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=gehealthcare.com; dmarc=fail (p=quarantine sp=quarantine
 pct=100) action=quarantine header.from=gehealthcare.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gehealthcare.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nQvzgStcRPkI6xGDqcz1mJdpoKt3PLJLqQ5ntDlxN4I=;
 b=ksjgiBvu/MSP4M+peCaldyo7EHvCp/O4XYbHYAHigc0lozNM8ITsrYZghs7E9olt0W+UK7w4mgWhnQCwiYMDev4LjKr0U/mNoye4wvHW+IDFcFq4GFFEid4Lc8yu8H2Y85TdJVSITSjnFwwgXSiS14c2Vx4Jao1fgFkhQDBZqH7cFJEirEtRRpBp/TTk1Zgtz8ADRTEvCqFySkxe3ar5qqyeSVTgAgseq4dRnI7hjPuxLb00zySZ0lKvKE/f6GpcjtCxjgG5UKvRQMqVltM0JNfpDYopKFOQZTczh8qnqnUolJ2ZbJtRFHeP9Da3ClfSdQSiSy6SBeG383sOlolcYQ==
Received: from LV3P220CA0071.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c5::19)
 by IA3PR22MB5781.namprd22.prod.outlook.com (2603:10b6:208:51c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Mon, 28 Dec
 2026 10:07:34 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:2c5:cafe::68) by LV3P220CA0071.outlook.office365.com
 (2603:10b6:408:2c5::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:07:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 165.85.157.49) smtp.mailfrom=gehealthcare.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=quarantine
 header.from=gehealthcare.com;
Received-SPF: Fail (protection.outlook.com: domain of gehealthcare.com does
 not designate 165.85.157.49 as permitted sender)
 receiver=protection.outlook.com; client-ip=165.85.157.49;
 helo=mkerelay2.compute.ge-healthcare.net;
Received: from mkerelay2.compute.ge-healthcare.net (165.85.157.49) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:07:34 +0000
Received: from zeus (zoo13.fihel.lab.ge-healthcare.net [10.168.174.111])
	by builder1.fihel.lab.ge-healthcare.net (Postfix) with SMTP id 9DF5672A8;
	Mon, 28 Dec 2026 12:07:32 +0200 (EET)
Date: Mon, 28 Dec 2026 12:07:32 +0200
From: Ian Ray <ian.ray@gehealthcare.com>
To: Bingxian Yan <yanbingxian86@gmail.com>
Cc: Peter Senna Tschudin <peter.senna@gmail.com>,
	Martyn Welch <martyn.welch@collabora.co.uk>,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: fix stale DT binding path for MEGACHIPS
 STDPXXXX-GE-B850V3-FW
Message-ID: <azI05PzSRHKTnLVe@zeus>
References: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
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
In-Reply-To: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|IA3PR22MB5781:EE_
X-MS-Office365-Filtering-Correlation-Id: f8679141-78b4-43d2-9446-08df64ca64db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	VR9hLztKb+PnFBskLPkobb13c0DuFFyWXYkJ79JjR7KmQuIaXaQL5vNs0shaGkGN2M/X/ipvepgs8Jxl8OvbA3wA/g2HR6hT+qWWkzeQX4daVrOmvV5oRZcj+rsBopPbHUWx4Zy7w8Fv1z4iOiknBF8ndF3Ph8fYyCuluAc+Fc2XwtvkZSB2X69Hfo9q3rFXYLHi+qxWrrXN4dsft9aFhlI/Ib95m0l4fHasbZ4ytMMd+1RTQEoT5C4Yz8sE+oeyi/w93VlrKAG+hzYYijolbGbZhQXrppdTVS+suD6vTDto7RMcibge8FmV6FwnmArsrn5sK7Lnccc46UCZLzcGzRI6vtERPegXHRHDCYW3lKYcbKTyl8pftPasbp4cj6dVTgsYUfMQsLrC9wCTAshIDd5BiYWvcusJZ01GziL5DQX80EpaCMvGD6o44je2nQML9XulEujN5NJP+829G8W2cK3Cm4zpfWBdTq3U9C9MP7CIo9n0uheDFaV3eOO5q/P7OxmaCu5v6XnPVLMzKBmeP6f20wUNDYSNG2TAF29g/aaluoxaMG216Ox/gD4BsKzyVpaIk7k5+RAT/YTDmyw6GuHpgjIFYjjHcYgpDaSAUI5mUXKGsn8aPl9SJ0F442PnL8p7WLI5y44q3R9QABx7fecl8jC1j0KZIc/U340vKrNc1j8P8pmnA5SagcJOfjDJWFB96tsEP6p8HCQJyzi11Q==
X-Forefront-Antispam-Report:
	CIP:165.85.157.49;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mkerelay2.compute.ge-healthcare.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cc9LPA9DaXjmAgPWZuOGSJ14u7JeIFFwkNCds5vKVc8259jNSuZ1lvZkh+Cx3YMApvu4HRSBeZdHB9NMfKfx5lP3C3ODYLOm2D21s/cvsVnUY8L8VzDL15Jf84OZRnzzdYLCZ6RWwbwPuhiJmo6q/EJ2+RovB93XOcZWVUdBjziNAeT6aoARokbQW4pv/fGUSfy6Lb6oY1Qei4CijA1BlR8zXrrvMD8Xj4Uc8RO0hnsO8nWXl41QhTu6n284QFX/BKGVzuVYWDuVojCF/CuCh4tWl7x2nI1wOIVgzXVokZp4W+i+R1SJbr2Jn29jbBlKYZ7UXqhhC0Y7MOsD2Z0D2KpjxY7e+dYGlsJ1VEW/Ass6N711wJxJEMVpXnWUwj3bPVmOlZs+sJB4b1gUGhqKdx9nz+nMhTRbalrc9xEf0i7eZ+OMaWXurXDqX+6IIrsy
X-OriginatorOrg: gehealthcare.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:07:34.6292
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8679141-78b4-43d2-9446-08df64ca64db
X-MS-Exchange-CrossTenant-Id: 9a309606-d6ec-4188-a28a-298812b4bbbf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=9a309606-d6ec-4188-a28a-298812b4bbbf;Ip=[165.85.157.49];Helo=[mkerelay2.compute.ge-healthcare.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR22MB5781

On Fri, Dec 25, 2026 at 11:01:14PM -0600, Bingxian Yan wrote:
> The binding was converted to YAML in commit 74459b0dacce ("dt-bindings:
> display: bridge: convert megachips-stdpxxxx-ge-b850v3-fw.txt to yaml"),
> but the MAINTAINERS entry still lists the removed .txt file. Update it
> to the current .yaml path.
> 
> Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>

Reviewed--by: Ian Ray <ian.ray@gehealthcare.com>

> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccacbdb..007805c71f0a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17439,7 +17439,7 @@ M:      Peter Senna Tschudin <peter.senna@gmail.com>
>  M:     Ian Ray <ian.ray@gehealthcare.com>
>  M:     Martyn Welch <martyn.welch@collabora.co.uk>
>  S:     Maintained
> -F:     Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
> +F:     Documentation/devicetree/bindings/display/bridge/megachips,stdp2690-ge-b850v3-fw.yaml
>  F:     drivers/gpu/drm/bridge/megachips-stdpxxxx-ge-b850v3-fw.c
> 
>  MEGARAID SCSI/SAS DRIVERS
> --
> 2.56.1
