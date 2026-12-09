Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838653;
	b=sKveZN+OC62rphmC8EayHz3/37O/2xO5O/i9tN2rI7MhIFt8vWcMt7itxWmjzJM/YEVR
	 7DpGfBV/j3KL3nR1uOXBgtPt71rv3M6dM6cgKnID7G6pi+Dn288y0QAsFEVodjwUIBnNp
	 H6h7zAlSzhvlaSbKVuQGXQ6N8rBlg147O9Ygn5uk2Dghtz+W7TQ1sCbTUlMB+6b/Iz3jy
	 OF4Mq6jpsuv8tzEBLaNtEAeFyQTC/KnmxpiC0a1IgsHv9NPYyOjt2X89/tyDQ2KOirbV1
	 zXqSbqrI+Zkiv7TDrPY3BR52SrfySjmmqKiq8FuTbkB8VSGgwakcKW6faZsMUuxjD/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838653;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yUD+XpTbt8LW2mk6S3XqNM3eI3z+Jq/uIzr7KHLWqZ8=;
	b=r1ca51/DYVT81k0TZvxaLnJE5aIK2u3qtB+pDXqhvMYfJNBzr94bgeOrZVwrwEjnDCCy
	 5qrJo7L4/nh9Ef26msJKc+rgT8F6Ifj2mJCq6/9+9P5yXSd+Kr5g4i9L2qDexA4ethhis
	 m86jiG32aj6JeP6QASO+Zv1rmXbR9RV+OglUyXoihq3hOHCSdtasLk8LVJSn41Qd+3dxF
	 1cTB5swkPvmBkhc9bxzZQjwyLqpfk+aJWfqxQiYvEPVqnp/nzb6iGqw/icoEOUHbWtWRp
	 Z0nJWC/IpxQ/+PkqimNejcOYKXeLaAuILg1laNPJdUgoNR4fCFhmZ28xJC5reAxgzEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KxcPloif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.59
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011059.outbound.protection.outlook.com [52.101.70.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699B1606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KxcPloif
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zDMJeS2zbDLewNwVi4Tqs3y1ycQ9wSr0uivYVQdg7Ldg5pAi/0G0CQGx4kldUPpCt5ctI2Trwv3ibf+4hurTYGa6cvC7tenD7/kSG3BTNj1aSGYoL7xysfX9PRSJk/ADJZ7xsiYVBF+mfpXybtVMsvXXtAl/GZY2uOWs+4WPtKgGl0rnFAMhkqPI+L6QAP/WiMHBH7OBAl0qi4U3bb8msz0qPyMOXSXIlX1WdSnwgSRQQpeut7XRQ5Vqfxq/mLBEG62FXD+9/aEQ0bX3hVR8LbzK4DwluZfRDT4hDOhOE1/BJPuOFgk3xdU6vIhYk014QEAohtxhlOmk8yqqp4OSeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yUD+XpTbt8LW2mk6S3XqNM3eI3z+Jq/uIzr7KHLWqZ8=;
 b=UQ+ZvNMyt0g00ziPcWQNMbNNyFi62egKQdCsbP9ieELFT82/PMKgNkfx4VqSpITDRM0ywq+zZME6UJewRzgoHHkqdJsPJBlSjfAHnE9LJiQRGSM7zkxSimCO8Aj9AQvf5RAn+vzUuujUoeNZ80Y6osuYadRSl1f37EvRbzztCuebn4Vq5AJR020OimY3aIFBBJSchr4BCGgmmOBGSTuehuki5O1/eEXUNwf936m84vCzaZKutOxf5gCXQl6cAbEKTKXieuafmlTXmxazEN3tWKlkki5a5vjRNMLRoqcGFCUd4O1KkF7kKcxG/WipYADhfUYrrhCu/CWV/5IG1gNsiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yUD+XpTbt8LW2mk6S3XqNM3eI3z+Jq/uIzr7KHLWqZ8=;
 b=KxcPloifcbsZSb1kWguApJAmlyzapKT2+BVPg95noKFiqLNCObRRZLFIH3oPdf4xYj5Bl2YVQ23XQXcb25k/mlhiRAvd34HOnKIzJyb5a6xllbyH180CK3IgSL68MPgOO2CFioKbq5Gn3IGKvWGXXpFDsg+/lNizoIX3Ly83V2qD6i6QBKzW12x7Kf2bPdee4GLmxMKAJLjQjvS1bKJ+uXKKARsvtxSjA0YflIfjC02kxw+Ky9p6sxsXqiftIz4C8Bh0lGpdxH9NovuIo2q7u2AEhvoPb0pF6QpycVnp+MAPm/RaTL3qLwbbeOh1ZTx7BfGr9+fGQoX08oRTPxuuRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10554.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 17:50:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:50:46 +0000
Date: Wed, 9 Dec 2026 12:50:40 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, Frank Li <Frank.Li@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>,
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>,
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] i3c: master: Preserve IBI workqueue across DAA
Message-ID: <axmU8M14-09ijKdH@lizhi-Precision-Tower-5810>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-5-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205065552.2594113-5-samagazaryan@google.com>
X-ClientProxiedBy: CPH1EPF0000054C.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::657) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10554:EE_
X-MS-PublicTrafficType: Email
client-request-id: c45d6b06-081b-4ef3-8f67-a8b913e299f8
request-id: 164649ec-3781-4a88-2cae-08df561cf435
X-MS-Office365-Filtering-Correlation-Id: 164649ec-3781-4a88-2cae-08df561cf435
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|19092799006|376014|366016|1800799024|23010399003|56012099006|11063799006|4143699003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|10067099003|261022115727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	434Ml3WdED6rHhXkhiKDEiDm1U0WH2JtARBYJ1857py++WNn1zq/6nBeAAUAtsyHela9dIMA37iVzBHigz0d26jb1z0H1OBSybw2AxT85uL3L33V82ozvAOb15EY5/40YyfXgw3WyMbm4aNjeHDIFdHGNNbsgVc5FD8G1/xohuJzhgVnNquyVQLXTG0xHTHkgc2J4RAxw78eeNWam1/TX9hlhtq/yHtnzrAvc/8VRO6onWna19hk9hlWDcTiBwODkCKsZC/+6zYcJ+yxl9zLSQAekr8uuq+yPp0WNadQSKyZQniSYXoGUmAizs8Kllg7IbJkWYJflGpbw2HT6FfiZ4VnIgSCGYRGYDyUz7cT9Cc4Y0NTsiao42ZYN383w5bHhKVxVE1RbYVM9MHUdIsMwNxkCehJWml9ixQoFdvxjp62A3PmCldE20g5RPYY6WXFuWW9hsUy1tXKw35OApXXJzhGYYgLmVJk2h7CridfxPE/+FP8gFsVlVnyZbrqhpDJav2ntMq2sJl+r/gT/G387STKqALRTo3iIXe7YZU2K+VpPk4IWngwg9gkniEjvE278QPlVIr6hizZ1vb/WhVi7g46sHd+T5d+tlo9lyZkmJm2Et1RtuDYuGlxW34HJkCyttbVr9s4RzQJ1vZ1f3A6VxSnAXEaHhdG81s97tHM6vs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(376014)(366016)(1800799024)(23010399003)(56012099006)(11063799006)(4143699003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(10067099003)(261022115727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lp1ldYaGTeK2z3MX8FA/JzVNiBFxdoGTPe1AAbFFVLF9yUK9jgckMEkwen3F?=
 =?us-ascii?Q?qF4YoYh1eXtNYHT+RdH/Dxej1tVVydylzAK0EDYhOWiB3ymZ3EtLybDYwoxs?=
 =?us-ascii?Q?woYEgfhqE+JlmPffUxjBzARoAo6H+csKxVOLIdmDXhZHukUTOl7kg0dJJEfh?=
 =?us-ascii?Q?6qV5UNeWMcFfI/E1QEvwieRlJ1W83QX/Vz+2cNn+yvzgJRlK8tgxokhOQuNu?=
 =?us-ascii?Q?orLcd0ScUUU9Rsegj/WPMFbc1B3Udh1JQ8rCmgdewfCZ5Qd8RHIX2zYDDHJD?=
 =?us-ascii?Q?WX68WP5ZhVYvSMIWObHuqa8frtLxnBuuRwQ7byDfLzR1zmsvbYkluXSHNrP4?=
 =?us-ascii?Q?iJcl8ZD23Sijp21/GBh5s/hJzTb8IOy4TWHPY/ttGq+oCdpReiU5EFnH/Rxp?=
 =?us-ascii?Q?rMS7khDPLje9GqpBosnTdu6LfkT16Mgx0NW9qKryGxfg1sicDogwjGeMa0Kq?=
 =?us-ascii?Q?tcF5t2QOpNsIjrxIkM0z/5/1xLrrApvkSKexzmPNaDBo0Wz7lWEVmPMqKiET?=
 =?us-ascii?Q?ZWMMNm1/HzC4x21rWhmrYf7HThIZOs124gkoxOU5Qp0If1o6X+e3xc/YfeBh?=
 =?us-ascii?Q?Y+JutPx7GgCxYD6C0VQHcNmNJ8oqcGQ8xTizoOlQ0z7SXUgNVbMm8jNqVjnN?=
 =?us-ascii?Q?UwiuUbv3k32r73jsWHex41RhMeTrEW/MpafsBZ6YLbBp4BMZfyJliKH2DIlR?=
 =?us-ascii?Q?5JLz+LsXx129Y0mxHQwW1A0Q5s/zpTkOePnuPNc16N2VhNeKjXjR2S28Qsgq?=
 =?us-ascii?Q?j5LcEvZ/o0V5fbG5oJrm16q/8cUXLyqSD/48eZgJ0CIVmA05xU/VRTzLaWI0?=
 =?us-ascii?Q?HTfj0Yfsr9KHlCg+SqL/fR0DHvYdgszNK83mS2eMPZV3EELmspUcYrFrPPAC?=
 =?us-ascii?Q?4vvLhIx5SGz/T/3IJiVhLsa6DAMewUrtMBOC2jLxuqdXTDC7IhVE4M81DQi8?=
 =?us-ascii?Q?5fj6Y/JsohhYmtrg7wEFuoP++bmTYukGnQPkVczj+BalZAuZ7pwZy591mMTT?=
 =?us-ascii?Q?AiHh/TdWS5iit1DzvPZeUJqCy/jTUqkijwgo1ONxkCkI9eD/lpv5lOsQzz06?=
 =?us-ascii?Q?C49xd2M6Hi8QiN3PxVQ6D/IyU4g8gXX7OJtPKsqQKKiGUTKAOW+V4cAsHpEH?=
 =?us-ascii?Q?W1nQ28SeU2ccsbsNYgZW8InvpU2Is+Xwvv9zymEbrTj4AphGDumFprA9KHvg?=
 =?us-ascii?Q?awRgEGB9nFHSZP7aJOm/cOF4GdN2dOs3p7R2IzEsj9DDcK6raOKGZDkRFuyi?=
 =?us-ascii?Q?0MYHzl8USWDJpgCi/7rqeqcZF5/66DAb/Ktn4VXLrKFkeU3o2Xuv1XTJLzhf?=
 =?us-ascii?Q?gBz9hMEBIFB2FwchoxupLIc13MvmwnB2m1rSIfUzcuKupnkDoO2ppz2SdBsO?=
 =?us-ascii?Q?ps5/s/wCL083kmkbtx0uQTXrUulWoOhMHJdmHO1c/AwCr/HaAvoTdimy2AF0?=
 =?us-ascii?Q?RAcXeX6fMRJHkFtQlKXitK9TAuRPqFBBadMvZGr6d7Ea5xkKuwyuMDz8ngL5?=
 =?us-ascii?Q?+OLLi8CPCjN465V4f54sYaHsd2BZoW6IrFOxeCQfcC854uJ3Os1tIiLzDo8o?=
 =?us-ascii?Q?gt0bdt9KzP24WtddeIGilVQgN0/mASbD0a2+VsStzlEhFH+wSL5wJmhLsXU/?=
 =?us-ascii?Q?ITMy9ljQJDcNdmiOk78N5QAL9DeoD4WPRe9LD+tSp10A/oLeu+9LyEW3jn3p?=
 =?us-ascii?Q?claTfwxmP+YWYfO1+BzP0WLQJK/sQT3QpmEAFBAWQbxDdB58gai+CMtoUS/d?=
 =?us-ascii?Q?xyo5nl3vHBB6uZhmzfIW7gPruYFH+VDuC0qcpm4u/P0JZFZe4agG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 164649ec-3781-4a88-2cae-08df561cf435
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:50:46.7193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vDbnsk73Q6sXmSIUUgkQP3bbVI4bINhkV1I+mqIYls9UvRo5FFgrFY7RXD67AHkQrPUeprJQz1qHQVH48vG2nKxUug8yAidS/uatUeAuZ9u5Bey+DCyD9ZQGOYhvD+y4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10554

On Sat, Dec 05, 2026 at 06:55:52AM +0000, Sam Agazaryan wrote:
> When DAA re-adds a device that is already known,
> __i3c_master_add_i3c_dev_locked() runs with the bus maintenance lock
> held and calls i3c_dev_free_ibi_locked() on the old descriptor. That
> destroys its IBI workqueue, which waits for any handler still running.
> If that handler starts a private transfer, as mctp_i3c_ibi_handler()
> does, it blocks on the bus lock and the two deadlock:
>
>   INFO: task i3c-hub-detecto:895 blocked for more than 120 seconds.
>   Call trace:
>    __flush_workqueue+0x104/0x3a8
>    drain_workqueue+0xb4/0x158
>    destroy_workqueue+0x5c/0x2c8
>    i3c_dev_free_ibi_locked+0x50/0x88
>    i3c_master_add_i3c_dev_locked+0x248/0x3b8
>    hci_cmd_v1_daa+0x214/0x448
>    i3c_hci_daa+0x1c/0x30
>    i3c_master_do_daa+0x58/0x130
>
>   INFO: task kworker/u16:1:141099 blocked for more than 121 seconds.
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   Call trace:
>    rwsem_down_read_slowpath+0x21c/0x528
>    down_read+0x48/0xd0
>    i3c_bus_normaluse_lock+0x18/0x28
>    i3c_device_do_priv_xfers+0x7c/0xb8
>    mctp_i3c_ibi_handler+0x170/0x308
>    i3c_master_handle_ibi+0x60/0xe0
>
> Free only the controller IBI resources of the old descriptor and move
> its IBI info, workqueue included, to the new one.
>
> If requesting controller IBI resources for the new descriptor fails,
> keep the IBI info on it anyway, marked as having no controller
> resources. A handler may still be running on its workqueue, and keeping
> it there means i3c_device_free_ibi() still waits for that handler when
> the driver unbinds. Enabling IBIs on such a device fails with -ENODEV,
> and disabling or freeing them skips the controller.
>
> This depends on the previous patch, since the controller now frees the
> old IBI pool while a handler may still be running. IBIs queued for the
> old descriptor that have not started are dropped, and a handler that is
> already running completes against the new one.
>
> Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
> Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
>
> Notes:
>     Changes in v2:
>     - If requesting controller IBI resources for the new descriptor fails,
>       keep the IBI info on it, marked as having no controller resources,
>       instead of destroying its workqueue from a system workqueue. Driver
>       teardown then still waits for a running handler (Sashiko).
>     - Drop the destroy_work member this made unnecessary.
>
>  drivers/i3c/master.c       | 52 ++++++++++++++++++++++++++++++--------
>  include/linux/i3c/master.h |  5 ++++
>  2 files changed, 46 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index e52254f65145..58112c0dd5fd 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -2768,6 +2768,7 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
>  					    u8 addr, bool probe)
>  {
>  	struct i3c_device_info info = { .dyn_addr = addr };
> +	struct i3c_device_ibi_info *old_ibi = NULL;
>  	struct i3c_dev_desc *newdev, *olddev;
>  	u8 old_dyn_addr = addr, expected_dyn_addr;
>  	struct i3c_ibi_setup ibireq = { };
> @@ -2810,10 +2811,9 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
>  			newdev->dev->desc = newdev;
>
>  		/*
> -		 * We need to restore the IBI state too, so let's save the
> -		 * IBI information and try to restore them after olddev has
> -		 * been detached+released and its IBI has been stopped and
> -		 * the associated resources have been freed.
> +		 * We need to restore the IBI state too, so save the IBI
> +		 * information and move it to newdev once olddev has been
> +		 * detached and released.
>  		 */
>  		mutex_lock(&olddev->ibi_lock);
>  		if (olddev->ibi) {
> @@ -2829,9 +2829,21 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
>  			 * a new address. This will result in NACK or timeout.
>  			 * So, update the olddev->ibi->enabled flag to false
>  			 * to avoid DISEC with OldAddr.
> +			 *
> +			 * Free only the controller IBI resources and hand
> +			 * olddev->ibi, workqueue included, over to newdev.
> +			 * Destroying the workqueue here would wait for any
> +			 * running IBI handler while we hold the bus
> +			 * maintenance lock, and the handler may be waiting
> +			 * for that lock.
>  			 */
>  			olddev->ibi->enabled = false;
> -			i3c_dev_free_ibi_locked(olddev);
> +			if (olddev->ibi->has_controller_resources) {

I remember you add dev information in ibi. Can you check if (olddev == ibi->dev)
instead of adding new has_controller_resources?

Frank
