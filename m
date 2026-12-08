Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762236;
	b=Lqr6PdmJGpYaE91UOBED037Ocr3WVuc7k0ipnkEyYrxM2dE4KegSvJrs2oC7ljMkTYmm
	 /zztlpxM7Sn0nzd31NFJRtVwemwiPzZ146goyILfxPYfMLO1GdhbrvWYHosjDoZ4Gf6vV
	 Yd5Wffj1TmE2SMPECAwmBOUU2DsLewFGRLe5MlIffkUbKAqVmKkqmDMWB1ZGWXRxJf5b7
	 W74lJcqURHw0/XNFktOgo4d0cjGEdGRFEjwTAhzEIEZIqVGd63/XXDTbHieswJhn1dnZL
	 VHJ68OEu4TJjtonE1FsWhBXT1Ds5vuOgf6cofuELfYyEM+WjJtt2vcmlqwVEhh0dG1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762236;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=8e6MOJDi1f3vlGJ2pDdEMD/9eHnC7qmWjxjBYF7DPrg=;
	b=Ey4twePMxlxtPvJTVxVoBoZZwilhJhwFo3/IuSr7qSegSHSb6DnLMe+9PmGV6+LUGZ5h
	 N0vLtFDskIALhEMWulxFvFk9VKWDABKZbe7DQGynaRTn0i7DpRpyMKxsAf9JlaUiZs9QW
	 7VnHZpcF//Drenc99GmYw39OhtKGRR3DHK7Gwk77g21WpnAPlXdT1VcUYvT1LsRf7dR50
	 X6e2gov0j1bIQvAJvS/Ak8VvFYr0vNtU6sivtQVTAt7j2cGOlH+LlpXU7m1uY4XHqkgGt
	 Edm7DKO7d8+7hph//xXk8SVOKdwsMFEfZ3/5qDqxZ4lwK/rjKcNvToKn1M7C8ezIlHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DiCXWIvJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013053.outbound.protection.outlook.com [40.93.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74849606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74849606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DiCXWIvJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WPRhoyvAUOehWmntyuko9y81DY1c7MYz9FSnF/vNowcXzcUkViZVwteZao12JLxgOO5ALwaQHTYdWK0Fg6byjc/6WydrRdZeih6gOxz/OVfsmFXsftGWqA4X8hcJl8cR6balz07x1AR+1pEknlL0AEfDCdhMxYKY9G+StAEB4uQEiLcAz5PlWS3hWY01FrQ8bUNigBXFerztp6uedDxh3QHNl8AQ5XyNaXAVD/ZPec/ScyLfZog6v/1sphyQhKnKXGYgILo6dz1ko94XDU6hUsfNhH3/NX0wlqR2Qi6l/EoORszLD2VL8nsO6pkhq8RfLUfjOWy4/tJatyZQDhL1Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8e6MOJDi1f3vlGJ2pDdEMD/9eHnC7qmWjxjBYF7DPrg=;
 b=Pb3/waD+sWwfX3SkevGpqgrpu+7ifOVXrmS/eOmukvN6RE2DqL9C9UpBCYbmSkkMTYt8axRJ4R+br2LnX8/XsXAEnEYQ6EczqBMnWB2kmMxgmD771aI96XCapD/NownBdohR2LidBD6ozYgJcwGQvfHSEfJlRzYWW0reouLDH2bbKFmQiUG24Elb4xsfOJi+3kezVjOm2xtFxXW5cPz/qfZ+7DGGzOw3BI2F8uX0FYICYwa+kR1lDjNcyLHrA6s73PyPVrQJDqrjcHxHD6r5mj5Y1htBvspigIBY/QB1wL361CNLUk7WUGscdSlKFItRpEwcgfjYX1mHvyW3IP3nuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=arm.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8e6MOJDi1f3vlGJ2pDdEMD/9eHnC7qmWjxjBYF7DPrg=;
 b=DiCXWIvJMQspgjp36eAe9mzvsZ5DVn4R/bbu/tJ89hbdmA6Jfts6Hoe1pInY9fLq0K+OmA3NzNT5nTSjIa+udXLpQWiz9KGIC9lo+DZZ1oi0PjTA2c28tsvybUe/a61PCkxf+6ogTirrybfgyPDcb50Av86eOckwZ/gbki6NT0WcIYQicYmz6LRgGxs/kytSZnzq5r+JgeKgrcB44YiiLG2Y/1mbOji63Ebr+JN13mWqIxpqaSqKPqlU7wRAfpoQiP7uLUbyNcy/q0jZZCfDrIFlg/nK+hDk9SkJGpJe6TYSPRGN7aRrXM0qfQvfogxLwNXD36xEoSAMLUTKOlsu+g==
Received: from BN9PR03CA0990.namprd03.prod.outlook.com (2603:10b6:408:109::35)
 by PH0PR12MB8100.namprd12.prod.outlook.com (2603:10b6:510:29b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 20:37:02 +0000
Received: from BN5PEPF0004698B.namprd02.prod.outlook.com
 (2603:10b6:408:109::4) by BN9PR03CA0990.outlook.office365.com
 (2603:10b6:408:109::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 20:37:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN5PEPF0004698B.mail.protection.outlook.com (10.167.245.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 20:37:02 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 12:36:34 -0800
Received: from [10.221.144.112] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 12:36:31 -0800
Message-ID: <8512f8d0-244a-4e5c-a435-f869b2e99611@nvidia.com>
Date: Tue, 8 Dec 2026 21:36:25 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/8] firmware: smccc: lfa: Add auto_activate sysfs file
To: Andre Przywara <andre.przywara@arm.com>, Vedashree Vidwans
	<vvidwans@nvidia.com>
CC: Mark Rutland <mark.rutland@arm.com>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Salman Nabi
	<salman.nabi@arm.com>, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>,
	<vsethi@nvidia.com>, Varun Wadekar <vwadekar@nvidia.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20260706134455.132091-1-andre.przywara@arm.com>
 <20260706134455.132091-6-andre.przywara@arm.com>
 <20260710140856.3323523-1-nirmoyd@nvidia.com>
 <e73be601-5026-4ab9-a38d-3269db2dd679@arm.com>
Content-Language: en-US
From: Nirmoy Das <nirmoyd@nvidia.com>
In-Reply-To: <e73be601-5026-4ab9-a38d-3269db2dd679@arm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698B:EE_|PH0PR12MB8100:EE_
X-MS-Office365-Filtering-Correlation-Id: 86a84e9b-72bf-4aa0-1f9c-08df556b03c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|30052699003|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|4143699003|5023799004|6133799003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261102123227099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	gj5LFB4XvtEaaCcn+zXbaAKUjp5BlbJOZtKppDrHxwbSXcNWJdTu6EcRDtZYZTOrQGIMaOn+3dMNylGfiwxJmuAQnlqBBqjs5QBodU2apS3HPxZR3A2XdkzjndJQf5NMnwqeU6gDq3p6UFul8J3R/H5ZvzJ0vzHH5KPbVEpmwfsYGHp2V0I7wLYCaUp+EBtn3w2iES7BmAzqeznV1b2oDA/qVwjE54HHb1A7w7PlKTojxyNJPz7s2yW+z1+1artZ+1KrqlJE5A6AY1s08cP9815sD1l1qsYRe2QNaSk+tVWwXK3FJ4RCsXcyedCvEpmtnkZYLySeHXyV7tEY1zg0AOH+wee6PR7Wtxs7XbtNs/dsreuvJhc1FJ/1GXkFWads3i1qhxQ2rN/a+yUwvUs7SGBe6nduhE4mb0e1a+R/cL1UNIfnwzkqCasDMgeoA2QNZWhASs2wqlba3AI8fodCNOyTYKtw/gWpqEXnYsN+744fVa/og39XFzmnwod/uqh2JEUzrJqbFaNUHvcRi7RCCwhA6QRwbz89h3NmWF0CjJJtnwrcfvQoJZwtoCAsxTNKRu3bkRbQN4Exq87CCbRvM5eDqsxtBdyj7q9LIM2jkQ8Zsw4/HUM5czbnUwjkhEX8D4mZyDCftWXq2Ea1w8Ft6IPKsiivt0YwVlqWBMEVt7wWtq5VXxS2rjHySNuRPIuzM89/y3q23UV45mw8NOuHyA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(30052699003)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6LtRAU9Q78MSuBPsedVbZQEU6WV18Wm1AGUZpGAf+aJ98dxpFo3AcMzmdEHyTqXZdYkStbAaVaqNB0PMfURvLJUnuhvl28TXQX6OWL504IcG37UARaIMsMgt3grOn/JSH0p1DPrqOgo/ZPA2Zb2vj6ghoGl/TwQvhmOtyRkNHq0p0+fdgCkGyLjGDi6THpdc4Yqd+mBuYAQjEZEQ1/FZPuqRdGn6OBRnXgju0w5WITmSE6qTqwzQau/z6qLKIEeCMdZCIeqZXjncrQ+eO6h0H9Z3HJ65phB5lE/N+EETNKshtrw+i3hoqstqBAUI2TClgw7VSpC7ktEIjOWDU2NHoQd6mpCb7lVtfVZHA2kOJs2ALIALCd9zQJMsP+FDrGTMxc5iuAZu4CQc0Eshd7pQ58nEwJsqKL7HZJfF+eHA/UxuFFDQrg9/um82wKiFs/q5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:37:02.0949
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86a84e9b-72bf-4aa0-1f9c-08df556b03c1
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN5PEPF0004698B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8100



On 08.12.26 17:44, Andre Przywara wrote:
> Hi Nirmoy,
> 
> On 7/10/26 16:07, Nirmoy Das wrote:
>> On Mon, 6 Jul 2026 15:44:45 +0200, Andre Przywara wrote:
>>
>> Hi Andre,
>>
>>> The Arm LFA spec places control over the actual activation process in
>>> the hands of the non-secure host OS. An platform initiated interrupt or
>>> notification signals the availability of an updateable firmware image,
>>> but does not necessarily need to trigger it automatically.
>>>
>>> Add a sysfs control file that guards such automatic activation. If an
>>> administrator wants to allow automatic platform initiated updates, they
>>> can activate that by echoing a "1" into the auto_activate file in the
>>> respective sysfs directory. Any incoming notification would then result
>>> in the activation triggered.
>>>
>>> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
>>> ---
>>>   drivers/firmware/smccc/lfa_fw.c | 34 ++++++++++++++++++++++++++++++---
>>>   1 file changed, 31 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/ 
>>> smccc/lfa_fw.c
>>> index 5b7f9b07f6c8..ce4f966db475 100644
>>> --- a/drivers/firmware/smccc/lfa_fw.c
>>> +++ b/drivers/firmware/smccc/lfa_fw.c
>>> @@ -89,6 +89,7 @@ enum image_attr_names {
>>>       LFA_ATTR_FORCE_CPU_RENDEZVOUS,
>>>       LFA_ATTR_ACTIVATE,
>>>       LFA_ATTR_CANCEL,
>>> +    LFA_ATTR_AUTO_ACTIVATE,
>>>       LFA_ATTR_NR_IMAGES
>>>   };
>>> @@ -103,6 +104,7 @@ struct fw_image {
>>>       bool may_reset_cpu;
>>>       bool cpu_rendezvous;
>>>       bool cpu_rendezvous_forced;
>>> +    bool auto_activate;
>>>       struct kobj_attribute image_attrs[LFA_ATTR_NR_IMAGES];
>>>   };
>>> @@ -550,6 +552,28 @@ static ssize_t cancel_store(struct kobject 
>>> *kobj, struct kobj_attribute *attr,
>>>       return count;
>>>   }
>>> +static ssize_t auto_activate_store(struct kobject *kobj,
>>> +                   struct kobj_attribute *attr,
>>> +                   const char *buf, size_t count)
>>> +{
>>> +    struct fw_image *image = kobj_to_fw_image(kobj);
>>> +    int ret;
>>> +
>>> +    ret = kstrtobool(buf, &image->auto_activate);
>>> +    if (ret)
>>> +        return ret;
>>> +
>>> +    return count;
>>> +}
>>> +
>>> +static ssize_t auto_activate_show(struct kobject *kobj,
>>> +                  struct kobj_attribute *attr, char *buf)
>>> +{
>>> +    struct fw_image *image = kobj_to_fw_image(kobj);
>>> +
>>> +    return sysfs_emit(buf, "%d\n", image->auto_activate);
>>> +}
>>> +
>>>   static struct kobj_attribute image_attrs_group[LFA_ATTR_NR_IMAGES] = {
>>>       [LFA_ATTR_NAME]            = __ATTR_RO(name),
>>>       [LFA_ATTR_CURRENT_VERSION]    = __ATTR_RO(current_version),
>>> @@ -560,7 +584,8 @@ static struct kobj_attribute 
>>> image_attrs_group[LFA_ATTR_NR_IMAGES] = {
>>>       [LFA_ATTR_CPU_RENDEZVOUS]    = __ATTR_RO(cpu_rendezvous),
>>>       [LFA_ATTR_FORCE_CPU_RENDEZVOUS]    = 
>>> __ATTR_RW(force_cpu_rendezvous),
>>>       [LFA_ATTR_ACTIVATE]        = __ATTR_WO(activate),
>>> -    [LFA_ATTR_CANCEL]        = __ATTR_WO(cancel)
>>> +    [LFA_ATTR_CANCEL]        = __ATTR_WO(cancel),
>>> +    [LFA_ATTR_AUTO_ACTIVATE]    = __ATTR_RW(auto_activate),
>>>   };
>>>   static void init_image_default_attrs(void)
>>> @@ -631,6 +656,7 @@ static int update_fw_image_node(char *fw_uuid, 
>>> int seq_id,
>>>       image->kobj.kset = lfa_kset;
>>>       image->image_name = image_name;
>>>       image->cpu_rendezvous_forced = true;
>>> +    image->auto_activate = false;
>>
>> Following up on our v2 discussion about the udev anchor after the
>> SMCCC bus rework: I got a chance to try v3 on a real machine, and
>> like the faux device in v2, the SMCCC bus device also works as the
>> udev anchor:
> 
> Thanks for staying on this and keeping this up-to-date! Wading through 
> the Sashiko review comments, there are quite some about concurrency 
> issues, in particular between the interrupt/notification based path on 
> one side, and the sysfs based path on the other.
> So I was wondering if we could get rid of the in-kernel auto-activation 
> code altogether, by moving this to userland, using udev.
> So in the notification/IRQ handler we would just issue a KOBJ_CHANGE 
> uevent, and then return, to leave it up to the userland script to start 
> the activation.
> 
>  What was your approach, exactly?

I kept the activation in the kernel, as in your series, and only used
udev to set auto_activate. A rule on bind|change of the arm-smccc-lfa
device wrote 1 to every auto_activate file, and a KOBJ_CHANGE after the
inventory refresh re-armed newly added components.


 > Does that make sense? Do you see any problems with that?

I think moving it to userspace should work. One thing to note: a write
to activate does not return until PRIME and ACTIVATE have finished,
and udev RUN is meant for short tasks, so I think the udev rule should
only start a systemd service that does the activation.


Ideally I’d prefer a global auto_activate flag under /sys/firmware/lfa, 
defaulting to 0. When enabled, a notification would refresh the 
inventory and activate all eligible pending components, including newly 
discovered ones. At 0, per-UUID opt-in would still work.

Andre, Veda, what do you think?

Regards,
Nirmoy

> 
> Cheers,
> Andre
> 
>>    ACTION=="bind|change", SUBSYSTEM=="arm_smccc", KERNEL=="arm-smccc- 
>> lfa-*", \
>>            RUN+="/usr/local/sbin/lfa-auto-activate"
>>
>> Matching on "bind" instead of "add" worked better when I tried it,
>> bind fires only after probe so /sys/firmware/lfa is already
>> populated.
>>
>> What is still missing is a notification when the image inventory
>> changes at runtime. I tried the KOBJ_CHANGE approach from our v2
>> discussion on top of v3, emitting from the SMCCC bus device after
>> the image tree is refreshed, and it works: the same rule re-arms
>> auto_activate when the event fires. What do you think about adding
>> such a notification? I can send a patch on top once this series has
>> landed, together with an example udev rule. This is what I tested:
>>
>> --- a/drivers/firmware/smccc/lfa_fw.c
>> +++ b/drivers/firmware/smccc/lfa_fw.c
>> @@ -142,6 +142,7 @@
>>   };
>>   static struct kset *lfa_kset;
>> +static struct arm_smccc_device *lfa_sdev;
>>   static struct workqueue_struct *fw_images_update_wq;
>>   static struct work_struct fw_images_update_work;
>>   static struct attribute *image_default_attrs[LFA_ATTR_NR_IMAGES + 1];
>> @@ -229,6 +230,19 @@
>>           delete_fw_image_node(image);
>>       }
>> +
>> +    /*
>> +     * Notify user space only after the firmware image tree has been
>> +     * fully reconciled, so that consumers reading /sys/firmware/lfa/
>> +     * see a settled inventory.
>> +     */
>> +    if (lfa_sdev) {
>> +        int ret = kobject_uevent(&lfa_sdev->dev.kobj, KOBJ_CHANGE);
>> +
>> +        if (ret)
>> +            pr_warn("failed to send inventory change uevent: %d\n",
>> +                ret);
>> +    }
>>   }
>>   static void set_image_flags(struct fw_image *image, int seq_id,
>> @@ -925,6 +939,8 @@
>>       }
>>       INIT_WORK(&fw_images_update_work, remove_invalid_fw_images);
>> +    lfa_sdev = sdev;
>> +
>>       init_image_default_attrs();
>>       lfa_kset = kset_create_and_add("lfa", NULL, firmware_kobj);
>>       if (!lfa_kset) {
>> @@ -966,6 +982,7 @@
>>       flush_workqueue(fw_images_update_wq);
>>       destroy_workqueue(fw_images_update_wq);
>>       clean_fw_images_tree();
>> +    lfa_sdev = NULL;
>>       kset_unregister(lfa_kset);
>>   }
>>
>>>       set_image_flags(image, seq_id, image_flags, reg_current_ver,
>>>               reg_pending_ver);
>>>       if (kobject_init_and_add(&image->kobj, &image_ktype, NULL,
>>> @@ -700,7 +726,8 @@ static int update_fw_images_tree(void)
>>>   /*
>>>    * Go through all FW images in a loop and trigger activation
>>> - * of all activatible and pending images.
>>> + * of all activatible and pending images, but only if automatic
>>> + * activation for that image is allowed.
>>>    * We have to restart enumeration after every triggered activation,
>>>    * since the firmware images might have changed during the activation.
>>>    */
>>> @@ -719,7 +746,8 @@ static int activate_pending_image(void)
>>>               continue; /* Invalid FW component */
>>>           update_fw_image_pending(image);
>>> -        if (image->activation_capable && image->activation_pending) {
>>> +        if (image->activation_capable && image->activation_pending &&
>>> +            image->auto_activate) {
>>>               found_pending = true;
>>>               break;
>>>           }
>>> -- 
>>> 2.43.0
>>
>> Regards,
>> Nirmoy
> 

