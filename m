Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062341;
	b=AZYcopB+P4xZjYbWh2w/oha1zXPy/620TGG1M4AYGndlnUBefFCl+MvKHnHlxCGrd9QW
	 Zjtd97QpqFw101j83oTdIsEgNqpNRug0qHToEI7vooJIMtNkcezK65htYoHWrnlch5lEI
	 10Hv1SEkZVZWznZxNZe8lIcWfp6dElR7pc32ItseZgeDV2XO+S+4wDpiPoeNKdaK5Mi28
	 VObMNfEJPoWSa/vztptdm3HSoUkqT1lG3FGRmQ/8nc4KBxvDhRrt9OewtwSCxGS1daZW8
	 VyL8wLoodLh0brc/ovsHrzrf5t40PWGvsbQ3bOcK847Y5QA+px4ZtDCKfBDG2L2IuYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062341;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kIdTFM4oM31kcVso963pfjYdbWaaWH8Zmnr2SuZB7q0=;
	b=at30aGzUcTt3wukeqPXeB8PzWru+5z4NSg4m64U2T21l2v55d/LKyu8XksHU2wPmuKrS
	 tkCqwd5+uxJM18kmOqFkv03kzL3uVorJp7VyA9TgiuCUv/DtWSLXMH3p+2zfScXMTzfKn
	 ldrmvULW83AAfROlhUazKjMStK9dKvbqSGx+bA4UaFouxDatJC9JcirLonfz8pmT1E77Q
	 TRpeJbWurChdJ19UCGioDOOfOMoP1LUwbm1+EU+MtjQaktL1yj5URHL2zuPVqTvxVnpNm
	 +DURpNbh+6sl1+qH1UrTz6JVPXKxljCfDpGZ/dByzztWI7/UGYoI9UtpvLsPy5ohl+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3aGueVDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.56
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011056.outbound.protection.outlook.com [52.101.62.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17BD606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3aGueVDx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=acvmdjZ8R1DgtzA+GDKLXFtyitmvza+y+pZtwQfL51/4aDs1xOXHufkbIgxQv7IpcPkVKakQIv5diaXa+MAuhCxcOktcBTEZ29u5dKyOWGj3/oSXVqCuQ/YHareR0DCr2sBu4S2thaGZaNfM7RV81ZV1kfFdL8xqtbL99t6/4T0ExBzcDz28lmo3somUOaHZnFYngCzQCwc4GsOxN5S3fbgNqF+ovStkipYNUTHO4YRhtouUIrsq93F67w52crwGNMJCSPQ3ekeP1+FypXOZonf1+tuE8hzckS1a74G6ar/QNdJFZel+JV7Ul5yzsCCSjOvuUd+AwWypOs8sNyuInA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kIdTFM4oM31kcVso963pfjYdbWaaWH8Zmnr2SuZB7q0=;
 b=gmdilT2dd7Sb2hTM69Q+kYTLz6bbCQE3BBoXX7JBqkrduPqSKRWZYjSYYhHmMRn7Q/1hEq0QV2nu8pWgIwKVGVR6Drojq7vPODYAoNTYYiwrI4e8AdDKX09DSfIPseCsVkaKfY6fhnpXzNiUJHIZEy1/CerrCUU6SCTuOhfUQPsdAuaexOA1DI8er/c4KXgb/WmUm5h0cJYvk8Ls+kLSKGPBEGmSzHWJF/UxXFYXISMRTLgl4jAqA0gQNPQa/GZ1Dvho3LtGYYmMh4GUzMj6ScduuaHB82IVhN9toD7fEf7P74h6H1NBrzTIO3rgBp1fXHkMwf6Kl9nbvcAEVMrsTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kIdTFM4oM31kcVso963pfjYdbWaaWH8Zmnr2SuZB7q0=;
 b=3aGueVDxP3q/i16WcWJ24tswmtzTIU9PwpUlMhL0NYdlFgySXSOGtpdoiX8qtEvh3JmDxac4e3ijtWtLspmbw07ScBwvwbG3E+o0gsopW3wk+W8Dc+6qoEabsgUsGH/BTsBFQ22LIRcoNQGDKrNQDRoEvQ62hgQijY4iizhePFs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15) by PH7PR12MB6443.namprd12.prod.outlook.com
 (2603:10b6:510:1f9::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:12:12 +0000
Received: from EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167]) by EAYPR12MB923140.namprd12.prod.outlook.com
 ([fe80::b986:8b81:beda:c167%4]) with mapi id 15.21.0662.004; Mon, 30 Nov 2026
 18:12:12 +0000
Date: Mon, 30 Nov 2026 13:12:07 -0500
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Cc: Borislav Petkov <bp@alien8.de>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN
 reservation fails
Message-ID: <20261130181207.GB212336@yaz-khff2.amd.com>
References: <20261129181258.GAawxrKj-7W6xvu9Jy@fat_crate.local>
 <20261130172815.18404-1-ilan.bonneauzamon@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130172815.18404-1-ilan.bonneauzamon@gmail.com>
X-ClientProxiedBy: BN0PR10CA0005.namprd10.prod.outlook.com
 (2603:10b6:408:143::19) To EAYPR12MB923140.namprd12.prod.outlook.com
 (2603:10b6:303:2fd::15)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR12MB923140:EE_|PH7PR12MB6443:EE_
X-MS-Office365-Filtering-Correlation-Id: dcd50660-d237-4c46-031b-08df4f0d74dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|6133799003|18002099003|22082099003|4143699003|11063799006|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ubonduVxKamrWw7vabMcfMcqEgrMmQiuL2BpFrwAhnQqkxoG/+kLcRQE/yEWM6W5467RSN2ZWqhqqA+dcBqAb5bU+D0cBCuwu8JqT+x064c05ZYprDSZWY1ZaHFFfUC+irf3r95HAXJSHbT1Y/bgvxPMiB5h3y4E1XdGQDzGXo9LcKMcgqX2Yu+qMyvpDtAOOuWwTBSDk0MansKFoPC/SdtFSTnQqRhUdSW0krcqhxIM+lwqak4ubLFY0+Qx3cfb4pnIh4eAkwzssig6d5bq1Y5pcBwb14QQ906AhYCp1WrD58KeJM4NErpg0NRqYEjq5dkMIIya0ppRmwe4gdrZpUOcS2osLwm94m5XNY85lty/29F2r/ew3atdwUaEq59kF1pz35zWw6kzq9NcXGmEQ3BnQVTP4Bc+xMgHAiA1XQtC9LUES/X1+MmRE9jiNETHGTmJxl1oGsQvK711OUvpgtqc+zUyMbauOqYn6I+Rk28tbMKkT3k2v9pOJDG98tBUDqbnZiETl4Tbp41Wzw0hW8BKYaVSmyVlG8VmeRRUEoVlwKNIzepU0D7z9LU8XfAg8M16qAi+0i8Utk2+pVXMqDwtn8hADEViHWJZ/ddiM3p/G/0n4YVV2jkpeulax9N8hQxc3NQXbhyQTbQNepFuKEuLsv8cEwSU9aJmEgbix4A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EAYPR12MB923140.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(18002099003)(22082099003)(4143699003)(11063799006)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?B4O0arRpXjk1ZvMGniJP+BYNmioWAIAHU3IgZ1RxvANjfYJYN6IAAgb3AVMo?=
 =?us-ascii?Q?qhPeMb3UPQFBvYYyvrCEZAvDHsKTmjUodLArymqX2OD8NUf+v955gTPfyLYx?=
 =?us-ascii?Q?2JOns57B0cnaQgMSA55XXsRtAZb351zKVFuivDo8FUBJGFi3O2ite5BJNEfR?=
 =?us-ascii?Q?c2F0fh10GgYWxd0E/vsA+SxXYZGUWNe4DkmssI9V6lZvxKnmf1+v8epRDWgL?=
 =?us-ascii?Q?PO8CkbYBnqvjRhN4BKUFqCM5t7IrrMH+YOzN6X62KjlpUOZxvXLZojzSmLBi?=
 =?us-ascii?Q?Bwdv0eKmJESm22Qx2Q+K3q1j7pPAqzZDhMKUeQv1dGi5/Dgy0AxE3A0VEwRe?=
 =?us-ascii?Q?kFu+5FhQwdwO/qgDVB9EX4gGOz2J7wjPQoxViRuffMAbboGnDv11tgwGlTm2?=
 =?us-ascii?Q?fo4cRS4HLSesO4BvzH7CPf9D2aJeUl6ul9mqSTuS8V+BL3gYtohC6THkM7kV?=
 =?us-ascii?Q?VaNVF5F7u6Qjs9wUloLlr7vUSJAm91Cgiba6ZdkYhovnBDxfDQFoIBy18fZD?=
 =?us-ascii?Q?vuO1nRG0q4On12SfMYV0kiYuntCcdPUU7pSqtXDXhANRFm7XT7KSquxa+/6d?=
 =?us-ascii?Q?x4YBJ+Q0NEGbnUktk+pS1W2RurfNz/IKW0AI4JS2/FpwJnriKWUF6kPD4qBp?=
 =?us-ascii?Q?aHiIkddb36nbvdaSX7F6CZ45hH78dgVUYR+srP4o9gpsRO4ZGf/scBjUlsdq?=
 =?us-ascii?Q?B4r5yaNmDoKt8GTx6W4JzTNCO/IL5i7ZLKHPFIsdhDP6JGYwMcu7CFq9A4Rj?=
 =?us-ascii?Q?m5wgiTIXWHybcsHb+VIAKO9CwTjnIae1kzHvqNm4SgwwXv7357halv+a6TXn?=
 =?us-ascii?Q?j6XyWzGtAqttjeAA7PnmQ+WQE3zuCEDAIqAwURKgkWldmnttFqpH9t89kiec?=
 =?us-ascii?Q?oE+JQltLdp5zJG0WJjZCv43lBF4XRMbiXL7ox8tChyZN2UABmPzWe6f4ka/q?=
 =?us-ascii?Q?gM5ABaKVvD1Sic+IN56xz6YoZsd16gKQSCVNzIJVJpUeKgFVUzmROOmBchpf?=
 =?us-ascii?Q?vEHAktwqwgM7lgNFfGXtVaI0TGq2VmJMyMePMjVcWPuwdKwfoUbaYPZP3sJb?=
 =?us-ascii?Q?Eeh37Ufq9t/j01np7bZAEPpaTyT3Lx49jEJl+naJCjTbqh6UvtcztBrdRU0z?=
 =?us-ascii?Q?usL2xUKftK1mws+gjtcaGxalo5qFdF1WQjuVz322GyI4DUADDuFj3J8g7Uhk?=
 =?us-ascii?Q?6pq19hSG6JjMHU8y3bjP4ARjsUhscM0mYzwLOCu7jvek3qyjtQv4B6PCrymx?=
 =?us-ascii?Q?YZlHhblqBKoNC1hcQSxAl+U3JrvrjzjT8pR6tO0Y8Nc/Q5qPxBi0phWZ/20D?=
 =?us-ascii?Q?TFkpTDdKXRW5bqbe4FsWMQqc7WKddTOMYNuhQ9rQNHDrWncOjz7jqC+l1KN3?=
 =?us-ascii?Q?utDbYU5fEp0RUtYkG2D304sN46wR9xzfbO2f0aqskA3APrW03rLR9WjpsV59?=
 =?us-ascii?Q?Nzm2U9q+LP73la6b2y04M9J7TaZVCdDRxjtRvCPttr9qhHFNfLPp2QqASd4l?=
 =?us-ascii?Q?HaVb+UCaRz8TxuJMlWuH9UkIzK88DFpQBly337Wycqz/1pLS6kHVAyl6QNfN?=
 =?us-ascii?Q?Dvx2P5S3p3PKEftIwgaWw/UWKldY6ysH7OCPjcftxJhQbBrJOIj3M5KWRIH0?=
 =?us-ascii?Q?RXCgxqKc+nxZpODe6Egk9g4gKexcAvPtZqHtXNOGmGsaWK2hR8lNkhz1XcY+?=
 =?us-ascii?Q?9M/h5zlSvjFT+5gm2n1QW1vi084/cgpxHUvrWRo/IimKMJbr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcd50660-d237-4c46-031b-08df4f0d74dd
X-MS-Exchange-CrossTenant-AuthSource: EAYPR12MB923140.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:12:12.5057
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MrHRSqX2eN/0MMUxghUbixjuTZPJN50N11NJrZ2L57BtsB4IYevHkE7ymgdfht5vw2nrIsWgdJ3K6ISV2lrTXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6443

On Mon, Nov 30, 2026 at 06:28:15PM +0100, Ilan Bonneau-Zamon wrote:
> On multi-root AMD systems, another driver or firmware mechanism may
> already have reserved the PCI config space of a single root device.
> Aborting amd_smn_init() on the first reservation failure needlessly
> prevents initializing and protecting the SMN registers on the remaining
> roots.
> 
> However, if reserving PCI config space fails for every discovered root,
> no SMN protection is in place at all and initialization must still
> fail with -EEXIST.
> 
> Suggested-by: Yazen Ghannam <yazen.ghannam@amd.com>
> Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
> Signed-off-by: Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
> ---
> Changes in v9:
> - Rewrite commit message to focus on why the change is needed rather
>   than describing what the diff does.
> Changes in v8:
> - Track failed reservations and return -EEXIST if all roots fail.
> - Add Suggested-by tag for Mario Limonciello.
> ---
>  arch/x86/kernel/amd_node.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
> index b7926ba3610a..14a97df63ce2 100644
> --- a/arch/x86/kernel/amd_node.c
> +++ b/arch/x86/kernel/amd_node.c
> @@ -250,8 +250,8 @@ __setup("amd_smn_debugfs_enable", amd_smn_enable_dfs);
>  
>  static int __init amd_smn_init(void)
>  {
> -	u16 count, num_roots, roots_per_node, node, num_nodes;
> -	struct pci_dev *root __free(pci_dev_put) = NULL;
> +	u16 count, num_roots = 0, failed = 0, roots_per_node, node, num_nodes;
> +	struct pci_dev *root = NULL;
>  
>  	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
>  		return 0;
> @@ -261,7 +261,6 @@ static int __init amd_smn_init(void)
>  	if (amd_roots)
>  		return 0;
>  
> -	num_roots = 0;
>  	while ((root = get_next_root(root))) {
>  		pci_dbg(root, "Reserving PCI config space\n");
>  

You didn't answer about these changes.

Thanks,
Yazen
