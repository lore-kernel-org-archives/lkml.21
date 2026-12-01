Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146809;
	b=Fred8vuq77PkL67EkxNWud5PD2xu7dALEzl3zt0YqqvVK605biU8Kd8RQw4RdEjzKqFU
	 dXgmBxoV6eWgXuoKAFDosEFRMnLAzJn1zYW5gUU1zzr+c429Ruzb/EYCC6R0/ggZ46JWf
	 /dHcPDqzF8jUtxw29cyUDG7T8tjRKSODOrE9l4JkrE4pwDq6BGRPuJK00eXSdj4qMJazk
	 yuKWxSk9CxuQ+AEaZ+d3VdrKW0Ms00XdpoBiibAkcMUex9a2owsGiYLlyCQdSc+6eBtmD
	 kZABcKTl+0vd2oP3RSMRhlUxS2ZQT5UfmpgCE5ydmNOSf5Ytb1fmLa69DJDkCvMLYhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146809;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:In-Reply-To:
	 References:Subject:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fZ43FOS4+AcrizSxnqA3IJQY5kURZP3x0ohBeD5qJiA=;
	b=5rsVFZgO27WSA7v59OyOrWI0yqJLnmV+xaOz0K1EbvBNUdN3vrrrbCq37QMDtjWlKLBv
	 JdSTfC8UE6gota82cSMBAG2PESQohqJNHWDcYQUbhaqRgPHRKi0/wxd27fXO5Q/6xldxJ
	 GsuGkA9C4nDelfIXQT/HwjrYyTDlbJiLtwI866KHeTmvSapq98y2OmXUfBZznRK1k+GSx
	 wrxSNl30benTBssIBe70/D4JtDUNFeySh2DBvWSgmhUfnk/ZXdao62fAV26KZwsLAVgYN
	 DdLCOMkJ6RujK/35DvZYaDh1tLz5KTgRoT2EtwSSzsRERROWel0fgHF+pN80twoma8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="IdcLS/95";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oskbJkFC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C870606A31A;
	Tue,  1 Dec 2026 17:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C870606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IdcLS/95;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oskbJkFC
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1G6Z7w270523;
	Tue, 1 Dec 2026 11:39:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=fZ43FOS4+AcrizSxnqA3IJQY5kURZP3x0ohBeD5qJ
	iA=; b=IdcLS/95+9O/yTS05iVn4knEtWVaV9I824vXA4JHyj6rTJl7Slf69Oz39
	LWKqp20qOo98Swf9HjLqSTqXB2rJQBCw6ls8Nhkb21mAmMuIDx8U4UcmHuEyzuJ9
	GApgnMA4PIXw6DCEWXmIZMjoLAAEToFJB4qDf8p1xvPqniGJ3NRq+PET6TK8aGxX
	ZI9UvLsN3h6NbMkFaU0SoN4IZLYIvGb23mYPJEVGFMIiu/yrAKTNJAmXt6qu0JQK
	rJzYB5G2nnrmXKUtwLR4tnpKis1UotygTAvnWfeHEn5xZ03uj8+WzNufmwJrnDLl
	WldCZ4jcmgSx4tkG5IfB6x3f1Ekdg==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013064.outbound.protection.outlook.com [40.93.196.64])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfma8ff-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:39:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gWeM8cTV0XlWw9ThjWl7lVJcwJVbhnDRbc2FUZZj4x/ZoJB9yl07vTLcwOa84Zf2Zuww4ReQwN3WjsHcGXkjPQO9sGvSnjdzDGLIgn6Yat1EeyrfqrL6h4TqkUwZQdJbnSKvL7jGzvYz3w+Qgnqo5mJJh9eQczns0jfgG3UHotmC4dAT7f1lvz5jaJkfQDBsDwDifLSeM08TYUsn/PRYWWsLpZCDG7galITEwZ+nLArIeboIlvJ3FEX0j72bDlRJRS9MZSabM+0mrH+hyfqeNubbDYnqgSZ9FrnPdC0vSH2PuCso698urqTu7V5iaArjGD+eK0KjdrG2Ptydgj5O0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fZ43FOS4+AcrizSxnqA3IJQY5kURZP3x0ohBeD5qJiA=;
 b=Z4UUlmkpaJ3SKGMMSjkPg9DTPZIrwWpJstrtHRi8DyeQTwpYEuCy2EFUZNHE2f+isn9ruDTnC8g/0yBdQKWiF3D1w06A94mk6AjbODwyDIPM7sbWToHGsc0xo4N7VhCeypKxtV31Guz9JrNQTnUqU7IlEOSmH/hg3k3yJV06Af3WdQqn+znJB5LQJ+M3hrqc1uvneMOQgfCXeVAs2w7cAprgnVnORbmiKbEt/M6X8mlNybMBAf7TBeK8h6NBq7kjRPNfdiPwCYcUf4YwyNy2py1fPQGdAxG+ik+DZE6+Sff5NKasKcQxA/gDfGkbrmzCz5u+be8Do4XKaUp7nh5DQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fZ43FOS4+AcrizSxnqA3IJQY5kURZP3x0ohBeD5qJiA=;
 b=oskbJkFC2+ZedrYEU1iAVLMQdQL3kIn2aaWRfsbxUJeuP7w8wxQtF/e9NVJpgJXrhv4Nwxc41Hh/rArV/Ov8m1RfUb19WuxEklJFHQtvINvhZUzDTQqDV2+14YteRrhEDqAagqbiaxrHn1TrD8NyOpQCg6k4xamTRR5XvAnCRVI=
Received: from SJ0PR05CA0190.namprd05.prod.outlook.com (2603:10b6:a03:330::15)
 by PH7PR10MB7850.namprd10.prod.outlook.com (2603:10b6:510:30c::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 17:39:46 +0000
Received: from SJ1PEPF000037A0.namprd04.prod.outlook.com
 (2603:10b6:a03:330:cafe::91) by SJ0PR05CA0190.outlook.office365.com
 (2603:10b6:a03:330::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.0 via Frontend Transport; Tue, 1
 Dec 2026 17:39:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 SJ1PEPF000037A0.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:39:45 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:38:43 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:38:43 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:38:43 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HcesB3875550;
	Tue, 1 Dec 2026 11:38:40 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Francesco Dolcini <francesco@dolcini.it>
CC: Francesco Dolcini <francesco.dolcini@toradex.com>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261103105137.2393416-1-francesco@dolcini.it>
References: <20261103105137.2393416-1-francesco@dolcini.it>
Subject: Re: [PATCH v1 0/2] arm64: dts: ti: k3-am69-aquila: Keep DP_PWR
 always enabled
Message-ID: <179614670263.798392.16289530639928564167.b4-ty@b4>
Date: Tue, 1 Dec 2026 23:08:22 +0530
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
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A0:EE_|PH7PR10MB7850:EE_
X-MS-Office365-Filtering-Correlation-Id: bae0efe4-6a94-43a1-ab50-08df4fd21701
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|56012099006|260925021911599003|260925021311599003|260925022911599003|10067099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	D6Oni0aftiUkFTLnoBye38EO/BVnFZauQkYc1vg93zDVxTyPemw7D7LM/p+2cBVKkAl7YXIVPuZXhAFHmg2Lg5hF92C9jfDWFl/5P5EfuGpXFarBM8rLKM5wDlKuS1GGRNfGrwEp6r0byvh6hJpqdVCkhbzCXOX/sZ4QrTTkeaRXc1oq314AdXEjk3qKWA+DL3PHcw/ouOE3QsMEjN4J0589WAW+TLNwz65vTOQ5cbK/Hvmg5aQPMU+eREmVTH3blg+Lldi19ZKp5MenyYajA7YTmj88tIyGUZfAtVusr8c/P/yzvtZZFr/NPaQ59ugj5JhO/2wp4/bmf8D6Jr0nNb1UJuJt7equAKMWD/m+UfY6sAWKRPB/hhyYaiK8ZpHdWUCoin2Rf/Zvh3TRxoTB3s6jYpf/O2FeC723ik/c+XUwI62opnVSyDa9KVwvK6v13zBwpPV858hyCz3qUCTyVTndQFNdu0npAG4mQ8nyMQWe05V13O6CjpR+zCwxYR6dOVPUsx4NgDZbGW9r5djusNGp3WyUhj0Ez9E/uNi/HLWdR5jN6HEwKN8fLSDKRiHsmdrFEWzD0bK6A2jhA/hNMrJu5iAfLNV/Z6r5f+hkUqOcM01tCAATEginOFopgxfGfrY5byyepNXwG/wNr+HmZQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Du86aHd1coITOOBH1Kve4h8dcrkqtxDb64zts9ytOPyXVmNT0VAGVJXHZGb7SIQ521VHFGYHp0aQRnwIkLQDXhtntDk4z4M+v2TvDpdGYk+qnB4B9ftruYUdoG8vPEEYOtqCZtCbdY10iW78v5aYt5yMeD1ltsaoO54A+IK9E0yQQ6wXw8soEFNNa+A8HPf5Kh2LZqjydAtDplW+5NZcHpx6GGo+9p/q/bg/AzmLUja0usO9lkHKLWNStZcKpfNZTM9q4efYBqWnZX/acCVm7c4PWMP4jEms8G+bCaoYGRm8hGb2Q8RbMWs3fs9/S+QpnkzGasCgp2c5BJ54KeyDd1y856kWxuir4lt9K+Licbla0hb504tUo5Et442yHZJ1IF2K7vbIYtd1fHKdLSSxV35ZYwdyl8d+m1WpYkcQo3wF1PiOmpSoh76vXx+DdWJl
X-Exchange-RoutingPolicyChecked:
	K2jq/7oNR/HRRSN3IGcjK668ZbpXy+7b4PWlIpp0P/fDX1j73m49NmnGZi1u98WMbj6iUF7FTe53EAdKlac5ZKPOzbXtoB3wlqi8OHDyZX8dxY9vhc4oJQtgfCr1nf5TOZnLBWrQUOy7Ssq298W7bclqNQ04HXz7ekL2Bss0qOMNUdUXd9rd6Tx/NJ2mWIWFr+0ss+j0WCelJpK83fCyVGpRGGY2hTyzd3Ys0qIkK7BXOI/O9UmFYGw0V6RWnmqyc6D0Joilg3H4pThw7NAAtJaMjNqbT0VElf2oBiyOCgVbav8F9S4xk0LnKqC/CR4IdxeauoM9tSDPcOeuiCRYlQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:39:45.5494
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bae0efe4-6a94-43a1-ab50-08df4fd21701
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB7850
X-Proofpoint-ORIG-GUID: huWZPK_EbkxeQK0WDMbiV0fT-G1x6gpl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfXxV0ClPYT4sGL
 S7+KIZkVivgtRxtluUk3U+H0M/6ARk2XiPtb0ehmUCh0FmG5QIde8F3u390Zsamq3hEjRHGu6th
 Mp9UyIUkzCoM5/l+4UD15fcBLI4GneE=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0f0668 cx=c_pps
 a=Kac4Oh/pgoirBk7HbaAweA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=m8ToADvmAAAA:8
 a=o1kACPpZKAZCWsj7fAYA:9 a=QEXdDO2ut3YA:10 a=kCrBFHLFDAq2jDEeoMj9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX4lbYa5fzThla
 rNMUie19M5PtLH/PxJKgUeItaK+MQVj4islbTeCZZfE5PicJsVVcI1Q1i8qG73M2re4Z2ZMiB11
 C68tcxLiHrOEaD0C5vTL3rlZOpXU1+xemPR/Ju/19jqI2hoValvKwB4SH1QqyytDTo5zgyyaxek
 URSA5OkRZH9GIdUHwnahpVESsryAQJcA2MnPh+MhYXlOy7oO4LLlGgnzvG2Z9CkruaEtEQJnxow
 tqi2XKkDekd4wTiE0KhOhSMCNILsVpwEzBGOVN4ZV9+7QokXhqT0W30ujm7xFEQxOef2C1BGE1Z
 zCvNt3rWOfAsBlxVhSGHEu9n/cBFMAC7ow1GoEJ3Vp4LwF19oMc6JPSbyjxMa1z/yTZUf+8zLoC
 VlwAODzIDz/lpeLUMley05x/o4TpHOvw9AOh8h2jnqQZVtXN+kvgA6RAFjsq4DLcn3W4+EFioNJ
 oGuTijYSAPbGP44Xf6Q==
X-Proofpoint-GUID: huWZPK_EbkxeQK0WDMbiV0fT-G1x6gpl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Hi Francesco Dolcini,

On Tue, 03 Nov 2026 11:51:34 +0100, Francesco Dolcini wrote:
> arm64: dts: ti: k3-am69-aquila: Keep DP_PWR always enabled
> 
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> DP_PWR on the DisplayPort connector powers active DP cables and
> adapters, which do not work without it. Keep it always enabled, and mark
> it boot-on so that the firmware, e.g. U-Boot, enables it at boot,
> whether or not a display driver is available.
> 
> [...]

I have applied the following to branch ti-k3-dts-fixes on [1].
Thank you!

[1/2] arm64: dts: ti: k3-am69-aquila-dev: Keep DP_PWR always enabled
      commit: 36c19131cf96454627d3007d19624a1dd0332c70
[2/2] arm64: dts: ti: k3-am69-aquila-clover: Keep DP_PWR always enabled
      commit: f1afb43d6811952927b711dfdb4b87a3fc5667f1

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh


