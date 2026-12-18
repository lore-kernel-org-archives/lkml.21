Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559691;
	b=cUOmLHz7NmudnveGlj0rkFfVkE7UpMPdbm/g7WTqpvAF+rUzSdnvCDmEsF27SBVVdZOK
	 11z6tC4yt0470jGH34qGLmAJ+zhnbZjjax/YD1gF0NqZ03Obp2iQ9ElAVReatOvew/pof
	 nqlZ4943TXSTmQI0qNqnKOTj4ZGd5D35Ed/iO7CrFAayc5lEQUQDgMtGoTEzzTRh6o0RQ
	 yurdSlYnXEF4G1jJMnBpl/IWuzWR/6cbO/xH0vqW00puTuc2chWioC0q1xOkD4XIzTC59
	 JEUzgbomMQVUE9EdABhL4E3t5P9+11+2L2ChESVjtqxlNfLJug+5l+ESbQMc4bXctxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559691;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=GovcI7UEvs85VfiVlN58E48jNWSddYoDGIE0uaWz4SU=;
	b=O+nKzIBy2j7ADRhJr0bNLvg6CeX6XuihSaWp6U9cmNd5e3NH3QJNQxVJ6D8mgOD1JVQ5
	 v6u9znGZQC0Ak1f2FLmIZgl3aqWFhkq/b+c5DS5bhDwdUDHVKslpmcXK5Cwuek5iiBZXG
	 Ecx7mDM8Gj+jOqF/AFAR9//ZcI/Bv01jODFrYT7LkvHExqRMoqH/aozgnxTjP0rfJzVsu
	 0ut3pAvevz+zG6BaEWwP4URjNWPvJH72Mz0+Zxj5RwNVM7O0y97SbxjW3jN0de38H3UyP
	 022K+rUs/M1CHPykagG3apkZrmCqJXZL3scJs2QNAXpdiFTk0hLIV7/nAnbriDHBGfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=OgIC3VWH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.10
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012010.outbound.protection.outlook.com [52.101.48.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86313606A32F;
	Fri, 18 Dec 2026 02:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86313606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=OgIC3VWH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nXuO22vMbQrto0u8vfWBFr1/6jFdA3mMR63T9RWs2Y9rIiiKiRvAJ8LzdM0B4VuLjQCOuTzr1XKuZPL2wRf1KWmZrVP5lRKh5BnrnISjzAsGnKKKE1/vmryslwfz97D2Wst/30NsJBtJ7TNJ3GGuD8USdMzHTPHEpapqYUS3/inn1A1i9UCotCzdXyX9DpuiutgStyEd5uAO/c0wrcjAPEvS9mQlRyD0FbZ3q7389msH7mEGdGI2GIgS23a48W8xeF5S5fJfm/IK2hMBlxijke5mXd4SqJ2neMndtsZHh67p7s5Ts3NQyax7Lhjo7/xM7pzN1Dl84TwWQdza602y+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GovcI7UEvs85VfiVlN58E48jNWSddYoDGIE0uaWz4SU=;
 b=XC+KqlNRIoBxvkpUtHtNcAGAuB4/Soe5RsX9bEFyPCfxQGKcpfZ1xUupWrayt44tjX+onx0v6Zu7crI1fBzZtLvGlYVHhRbbNQWLnc+Ty1IumoXfszND0fVJr8B2HtZj/b0DbYiMVg1w2mHQhNU2A6Vf1u/Bo9l7E087hvHa0M8iWm9hS8WvpuYIuMml4gmYgcexEibTl2V9UaErH1Bj1wodgkQ/Ms1RhbMpoBOEzFYgv/oJvUDXYFTj8pjhG3++1e8bepZD9bz6W6kkWe2Y35EqMQ8pAGlOI9fU7Xpb0Lnb7hlpMmBbgr2qKKi7mbgeOHZGYfN1ToAmQjTZ7UdLmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GovcI7UEvs85VfiVlN58E48jNWSddYoDGIE0uaWz4SU=;
 b=OgIC3VWHcwEAFx0vdc1HEEb8yMBkzyiBFu8rCnnPge52qVb3e8fo+1v3itdclfL7tGTy/yI9qIR90rqjxIjbPMyVZjgSx/fCbONkO0qS+nWau+S6UqjcEyOflg7NF4g4xs4Cq/k8EIYEmnlWgJHlX7r7M7aaohwWg4Joowp/T5QOdxDP8ewN5oQ/7OMhxc8Fss2e2VVAxDE44gtfQDpSC33Viy/Qt4nj8yr1x/V5HD19odWkGpspPjGOQQLB0Gws4815bZHhtZw8LvLgkHXFCqPz73ObsXH4futwLF4Hxcr/BnTXgqeccORNN9UuW8jYDy5KSVZh5AYetARespeJXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:07 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:07 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] arm64: dts: socfpga: enable SD UHS and eMMC DDR modes on Agilex5/Agilex3 SoCDK
Date: Fri, 18 Dec 2026 10:07:57 +0800
Message-Id: <cover.1797490274.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0353.namprd03.prod.outlook.com
 (2603:10b6:303:dc::28) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CC6PR03MB895996:EE_
X-MS-Office365-Filtering-Correlation-Id: 42cf7f6f-4e92-421d-cf52-08df5cabc198
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|55112099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|4133799003;
X-Microsoft-Antispam-Message-Info:
	L+zqiH+oVWm+hBLhoX0xE/zMosCFok1tJA2ujEeIN6b2bg0QsulXjbUSKjP357file16TFruLAGJdDzAjnaIrkQBF7dkDOL/LP2Unw9OZRcACyISW5aHb/lP+0plIHuiI4fNBJfGICmJOEKoWcxuYGLOK+Bjkl2UkfUE/YQUn7mgYGTHCXwhs8wuOyCy6xyqI1KKq0owJaRFdvq3USIS4Mr1KD/kV/Hv0GcwCU15cnuXOlrnsnAskcPZm+nzxDwf8QHo/6DNGa9azLfNFmdf/xdky3bCm/X0LL/LuEufGT1GkmEkooTUfHG3mvrQBpVxtKKKaZrq06pdHm9w+vd4wevzbLu2dQWeMqRnI+itbTeIMIOuWAuPLwYLrvbekO/DoTNf/LZDpVrGPoF7hCl+SyYh2YZZhaBEvlv29M9Huos875Q++iZWm2yWGk7YIQjIXxEVd2JOAwGnDyOcmCbWysZpBZq44g6VbszZUQtEdT8mvevU+4iL8gphVtP8ZNNBCIDU19ci2cQR4UGVc8PrdsdH7MhHdJnod2hZI8tCtWBd7lPts68lZPRQjbn6MCP4KkAfGUvCl4jUjkrT59efbxZHA5tZeMwNcyTLfZEZbrw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(55112099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hBZ301jdK5on2u+o5y1VXuLwnIoJveGzcR1nEuYJWJscqmS9jvQRP7Lwxf6E?=
 =?us-ascii?Q?P/wEJiyBA6hTOMFUQIeZzJH6/9WZu+jV+P9EmBo+MPJTKNnjjEwoqhAcu2OW?=
 =?us-ascii?Q?Gp9YGUrwf9aX3zFHgGDgyJzQyASlGtVtgdIvLGIrAIxerT3r5cQmwCgBKhll?=
 =?us-ascii?Q?an3SFdHbe6nURnmrQyF+vCzTN/vUS2EM3DrNPnQR1eLxWoZrWXRS0EkE0VeV?=
 =?us-ascii?Q?xCwgJDSyIeRdTb2THXyc9GbjDI4nEg94T2JmQ8EABCXR7/XPGH6R8TOsVgvA?=
 =?us-ascii?Q?PDNlT3UgyDvVuIw87IuSGYVb4JVhjpeZMrU1VY84ohYBGcgTEkvjAS79k1/N?=
 =?us-ascii?Q?Im/zpnm9hskti5QD9UjVi1iTE9bk+gjQmrTKBHMxstSk0dlor9BfM2iutRnj?=
 =?us-ascii?Q?5+vHIYwULkUJ3AvAGuRvt8nTSE1j+P+gFi+/xwKwZzBK7P4oJPZ41i10Nn0n?=
 =?us-ascii?Q?cNHxMLMLPOD85vyTArY6hP1VRmYTP9PxVbI8gAYQ1Yj+rWs9CFXhiCUQ4fer?=
 =?us-ascii?Q?e918aYpCHv7S3muqxVygJGkmeQEFYsaijfeB/t7OJmPLPMAC7U/1JaDKhQ3n?=
 =?us-ascii?Q?tPVzj28hK817/7OiGnEsMdWKSlHEsDbz/0gzsKhOYgZmdTgjVR+yWKWD/2QV?=
 =?us-ascii?Q?YJ3KxkR3A37DLLPRReCh5JbnM+XxHWdKRD3AxWRG20cgOQM9QPTW/v0HhPp+?=
 =?us-ascii?Q?uwEL9U3IKmca44mjuziEkiU6OOXKKE1SkkJJz1C9k4M/tAvcOTUFB5hKAZAd?=
 =?us-ascii?Q?X4AKOF5ITDdvpYI3tx0pcxLcYgB08zxdr368E8wDSvqXu/TRVRg+YQ/qFx8R?=
 =?us-ascii?Q?NgRY9OTx05tNOUgXR4T4zo5fDdPN6UzXp2t82kti3FOqrZJMtpGJntJGRdyU?=
 =?us-ascii?Q?iBiw0nAQ102Mi2Z7zw+EenT35Dgud62FSOF491nyc18+aF7Nk19UVM30MoUL?=
 =?us-ascii?Q?FQBCchyyWzwMdm3YbFkJLrfo+V/OTGBG3UXtW8tEN1i3dleMFYbeLaQgFSy5?=
 =?us-ascii?Q?DRb5sBGtu5ZdWUUwdrypYgeRb8/SVUOXKxtdoDeXdef0b23tsBo1HdyftEZU?=
 =?us-ascii?Q?qsMTDhaM4z+NmDSS1W8Dq910QOWl4MjrOrWgJRsp2HmBQ8DjFZgcjfr131UI?=
 =?us-ascii?Q?UM2qgCoMvCvPvwoxsjV/hwDcPxqLuY/8GSv4JI4wZ9FiP5elOypzCSPZ+7bY?=
 =?us-ascii?Q?O6Db3g7CmnCKV5DBfpuK+Jfhm6+EXCtMSbnh+srpHroDoIbD4XldPT0zprit?=
 =?us-ascii?Q?/Ch9nwXDPvIUMwPM1bxp6Zbn9ctCfzY2K/QWgRAK5eFPUzNkcoSLaWLIRlDw?=
 =?us-ascii?Q?GmUrBKUYoqHZRUdMa7pLq26O9913j5XTnjTco2AyKHARFC7dYcU+5VJ768Ng?=
 =?us-ascii?Q?gGi5vZWaNNp+ESfvdqfWoP1nx3rpesmKW5p1VCV5pGNAsMIwZafaUWPKJ0Ug?=
 =?us-ascii?Q?Q7s0wVA89uRqHofH6gAmxmYLq3nomeCLcsEeUeWrH1xzlVGhiiRhlRjUZ4ci?=
 =?us-ascii?Q?47FnOcmKcf6tm5Rp7o5FjtPUK/dRTaH/i2RrJcGv9IWW5sbLr6mwh31Y6Pmi?=
 =?us-ascii?Q?pLHIK1GPK0ffP32XvxGrAyuzB7A7h8kvF59demqlmFrct1W3o0hygSX2u99y?=
 =?us-ascii?Q?x+wmD5o/DJZJvtw29phsDbqTlirKUlcIKcJZPhSwwV08+DZNMBtrGAIItUoD?=
 =?us-ascii?Q?D3pIiYguBLqxNrCfWb6VkI+TCIMcLmpJXQNH59GpNnDYona7HE4gEnXuWhcI?=
 =?us-ascii?Q?N1WhIN5oXw=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42cf7f6f-4e92-421d-cf52-08df5cabc198
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:07.0388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7idaJt8rDybPF6OgoUCaUEkwhXKJHwaN7NHaw5Il+tnWGxU6p6HOhlM6avHqHlr5T8Qjaf4HOS3VH11X/M7T2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

This series enables higher-speed SD/MMC modes on the Agilex5 and Agilex3
SoC development kits.

Patches 1-2 enable SD DDR50 and 1.8V eMMC DDR (DDR52) on the Agilex5
SoCDK. Patches 3-5 bring up the micro-SD slot (regulators plus SDR104
and DDR50) on the Agilex5 SoCDK modular, Agilex5 SoCDK 013B and Agilex3
SoCDK.

Each board that enables an extended-read DDR mode sets its own Cadence
SD6HC read-path tuning (cdns,ddr-no-lpbk-dqs and cdns,ddr-read-dqs-delay).
The soldered-down boards use a read-DQS delay of 96; the modular SoM uses
a smaller delay of 24, characterised for its longer board-to-board SD
flight time. The eMMC variant keeps the recommended loopback DQS and only
sets the read-DQS delay.

The sdhci-cadence driver changes and the cdns,sd6hc dt-bindings that
define the cdns,ddr-* properties used here - has been accepted and applied
to mmc/next by Ulf Hansson [1], so this series depends only on those
bindings and can be applied via the SoCFPGA tree.

---
Changes in v2:
- Dropped the "add DDR50 read-path tuning to sdmmc" patch that placed the
  tuning defaults in the shared Agilex5 sdmmc node. The tuning now lives
  in each board DTS that enables a DDR mode, so board-specific values are
  explicit and the shared node stays disabled with no defaults.
- Renamed the tuning properties to match the merged binding:
  cdns,ddr50-use-lpbk-dqs = <0> is now the boolean cdns,ddr-no-lpbk-dqs,
  and cdns,ddr50-read-dqs-delay is now cdns,ddr-read-dqs-delay.
- Agilex5 SoCDK modular: use cdns,ddr-read-dqs-delay = <24>, characterised
  for the SoM's longer SD flight time, instead of the 96 default.
- Dropped the "apply the driver series first" note now that the driver and
  bindings are in mmc/next.

[1] https://lore.kernel.org/all/CAPx+jO-_0AX6LQ8ytkXbe8YZCx7C1dN9Po8et97=xQqjQ-xJGw@mail.gmail.com/

v1: https://lore.kernel.org/all/cover.1790151203.git.tze.yee.ng@altera.com/
---
Tze Yee Ng (5):
  arm64: dts: socfpga: agilex5: enable SD UHS DDR50 on SoCDK
  arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK modular
  arm64: dts: socfpga: agilex5: enable SD card on SoCDK 013B
  arm64: dts: socfpga: agilex3: enable SD card on SoCDK

 .../boot/dts/intel/socfpga_agilex3_socdk.dts  | 35 +++++++++++++++
 .../boot/dts/intel/socfpga_agilex5_socdk.dts  |  3 ++
 .../dts/intel/socfpga_agilex5_socdk_013b.dts  | 35 +++++++++++++++
 .../dts/intel/socfpga_agilex5_socdk_emmc.dts  |  2 +
 .../intel/socfpga_agilex5_socdk_modular.dts   | 45 +++++++++++++++++++
 5 files changed, 120 insertions(+)

-- 
2.19.0

