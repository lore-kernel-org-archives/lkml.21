Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797022660;
	b=2SQKicyGCRgfXo7pjM2//WTY1yoH9rxU1cDebXRyAPwsazHZdDG1iYcUDAQH+SfOL5Hv
	 uJNDxEbYNqKyryomBTAHFg4wji/MDbCiOuZwcVAAaZ2JRXnnO8hSB9ctZHjMDo1MNZ9I4
	 hmL/GktAtsX9aPlmTNkmv7OBMD5BGnJ3brb3h+CDBehJK/woKoLAi0Cch0QejYIMuC+QQ
	 nrJF5aWtDYZdi4dQCNU00DGq1a5/8m45/+GhLSyo4moH5ddXyUQdomXqkPlRtQYXoVoNL
	 MoTdu8kRnGQTVWnXtq+MNmsw91WuhkvHilcKkmPANsYlujMHRavXO3as/CMc+y8gtYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022660;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Q5YR6XnfqQTGzOfVLDLt+9o/3X5sltVx0UAx+NKKfe8=;
	b=RbXPMYfTXxqOl25d3B8TyCjRK41wSfiiugiz9urQ2nB/26hLCy6CNPA8XpjaeDZEYVOr
	 8Ydr7QkyVgoIdRLjCEc+kHvS4Trg62N0reKgsMmpVWQxzMJ3sRuLz0M5VJrJHiZk8tsI4
	 QkeeJv98DhKIHdHbE4/es5Ykegoi1vk/mY2F7GI7MN5LVSSuimqd4rw2QaYI8R4K5EFOt
	 89ara40zTbVtzLd+vMB/2dEl0GN/wH8n/0TpwRilIhe5iJMlrbX57jQC3QWAhVd/djCRx
	 MLSz9rFViA0uhfAGiRzdvclhB+DHzDf5CeVMYb/nqkWCOpfntCj7++QCRrye5EDzQaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=in-advantage.com;
	spf=pass smtp.mailfrom=in-advantage.com;
	dkim=pass header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=pT6kSC1M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.90
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023090.outbound.protection.outlook.com [40.93.201.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70162606A31A;
	Fri, 11 Dec 2026 20:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=pT6kSC1M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NF9u/S3jWnuWu40tpctNwTDA4VaZBIh14BDuPHw1eYk+oTJ9iAzLs/p8wKHyvQr7gBFMrtUSL3fXYDMREdz9sp8y3oNd15sMMQJkKXwEWCi1dJ7fxkzaSz2oudot18U6/r9EF/cypYebL6fJ9zIHAsxoCRr/knMbNk1ilTatlrkjXEAY4RUBBAyVg/vWgV7184uojIFopnJBrPK3duB3i6AAjh7hB5+UgXPXhjyAW+naOmylPAUgGhwtxpP3wmDPPS4OS5mIbZb7xLryrojKcny0J0J4yAiEEaNoW7xq0YiaboW8DT1n7+LuiFdxZOBF4N6zJB8jXJRzQhoH1EaEqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q5YR6XnfqQTGzOfVLDLt+9o/3X5sltVx0UAx+NKKfe8=;
 b=ngrwUzQfeRfWn2BNarTuyRvtKPqZt2aIj2y9zkn8+7uPCdENLvqUFZfxBhIkZC8B166ZR/tXFsSy0OJP4xqt791y90GHM8ykGCMssF7weT5dvkKgynCCV1gZk0nAGf7rboPLYXIPDo4sQXP4VPCdoE7jvTeA9OKucM6Ts/G6u6MuqsNOoQtP35bGSYBz+W/3QZDIbPtns234ZQqkIOPWzQ//AIvA6vyE2o4j3Vs783i4tXptCGVTdwQSo717WCi7bj4ba5PTgvtaqksvpOTro8nVn/IpeoSrkxVhw2o6ox/rm6nlOm2IE1mvFp1Kk24N3DBHUC1Z6YQBxXZ0DOmZLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in-advantage.com; dmarc=pass action=none
 header.from=in-advantage.com; dkim=pass header.d=in-advantage.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in-advantage.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q5YR6XnfqQTGzOfVLDLt+9o/3X5sltVx0UAx+NKKfe8=;
 b=pT6kSC1MbXhnZALICwin5JPNsphCA6CdxUN7Ai92aWuNeN/NoIfOkuSUScgYtwjm6KnxhPJRxUC/00rpTO7Sn+VT0rmUEbfgGcpJw4E703EL73ueD21UdaKnpIupQLF5nbhfOwuG5y8ckVcI87hQ1vKg30H/AtEg4d+ALxY4/UgvntyloQQ8Ppi4oPuPNzk7/muqduDommhv8696aNWf+iSlRhH6GQDpXD0Sjr5fdyPQSG+Ij3bwI3jlPm8fZxtvprySdgJHN0Qo+oyB9W55Zov7E121Bs4dCgXLILE95aysu/6CnTNEt6W8sgAW68FxussKlRiR7NlqlStgPeWGMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in-advantage.com;
Received: from CH0PR10MB5290.namprd10.prod.outlook.com (2603:10b6:610:dc::14)
 by SA2PR10MB4585.namprd10.prod.outlook.com (2603:10b6:806:11c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:57:37 +0000
Received: from CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5]) by CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 20:57:37 +0000
Date: Fri, 11 Dec 2026 14:57:34 -0600
From: Colin Foster <colin.foster@in-advantage.com>
To: Jens Emil Schulz =?utf-8?Q?=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/5] mfd: ocelot: Add support for the LAN9645x switch
 family
Message-ID: <axxjvtfG1-zCBNEj@colin-ia-desktop>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-4-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-4-d0b811aebfbf@microchip.com>
X-ClientProxiedBy: MN0P223CA0018.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:208:52b::35) To CH0PR10MB5290.namprd10.prod.outlook.com
 (2603:10b6:610:dc::14)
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
X-MS-TrafficTypeDiagnostic: CH0PR10MB5290:EE_|SA2PR10MB4585:EE_
X-MS-Office365-Filtering-Correlation-Id: f7cb3604-e9c5-4635-b931-08df57c962fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|366016|23010399003|376014|10067099003|261026140227099003|56012099006|261022113327099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	94Jd8UKz6gJcmxVKpfRnbE+OzoOlmuQCSGlPXRsLEjPZMHoUx4+9WFgAM52i3ZckqZcHKiFGfHC78yHJaNXPCBxKEJZfGageGEdaS/M7ve7ShjQNZXFRNkCwEIdnneJVZ7o55Nbhe3C9NKo1380VNH8D4TrwEch927y4qN/NBpCLzroo5zdHVY9RRnfWYl5V7DF59WfFkafBQMdwkpksoRUnwIWWEYEg5LQcOoeepxhJ+jeTAWFfMQna1yTUAw5xLb4bv87wNmhZKnXInR/99LWjf5mDXQtrZsv12FLBrucpyqLGUO0CObDVy/XEFam5N74m4WCaf+pJCItqG9+QDyLJ6nCdeOCez11a9itGyYPnKgdQtNV3PUOt78w1tcKj5yULM/zmvy9sGuA72P5Je1bxE9Wg+vi9EPmpa1C3h6KMrbVaOYzhFYf/fr167geV7aCdxTuqPEoNdD+NWJ8rAgnX33Kr/F5YPkrTUKYa86dZ9COURHF8qX7PdCAEI8pZG0B8UMuar0f5TSUwSXjJn47B82MYTzAfMm2+EcNpLEAJOg4Pi/o2/XTG+G3QJfnEme+pQFCnsAseUPiHnJau/qy44PnJXH6Vh6T2qHGf8Pdoxrwr1pLBPvasdMh1dBi38ktwFA8hYLINdfE2+zCaESxC5R2MzBP2VifVbTxXThw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB5290.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(23010399003)(376014)(10067099003)(261026140227099003)(56012099006)(261022113327099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TG5PR2xOVTB1VWJQZGpNWEcwVmdtcUpBcm1WK1dGcXRrUXVIbWl6czdGZnlU?=
 =?utf-8?B?S0xLTnpFUjdVWCsxTzZucTRneEdHK2swaitFVzFNcmxtTzJYdDdEVllGVyth?=
 =?utf-8?B?bzZxQ25QU2VQZ1Y4dUduaWVSVi80NWxoU1JIOVpYazRZb0xrSkowTWNlb2wx?=
 =?utf-8?B?WDd3c3lTT2tzOEV1MXNQbGRFWnI5bm9CQldoTFI1bi9CS0YzeG5lR2FYaWxi?=
 =?utf-8?B?M0VCWmt1d1NqNzMycWFKOTVVbnVWeHJGTGlkZ1ZpQWRjMHZWTGljY1Z2RTZT?=
 =?utf-8?B?N3hJRTVYSGZtYXRwV2Y1TmEyWU5lZmh2S3l1Tm0xZWlDc2FnSC9OQm5OaHpn?=
 =?utf-8?B?ZFhNOEZyUEU1TCtGQmQwaDZrWElTNURRYWRxbUpBNEk3YW8yUkp1MmlyZG5q?=
 =?utf-8?B?VnhneDRtaTQ2OGFIRUgwMCswem1IaDU4YWFqcHNYNFV1c0xqS1hJdExmWVRj?=
 =?utf-8?B?ZVlwTE9KZzJ0Ui85N1B3SUxFWjY2UUx6QlZwcFVyUXJlUjZXZ0RHQjJWMVpG?=
 =?utf-8?B?VDE4Mk91d2dXU3Q2T0RNSzI3RFV4cUUvdm1pUEpCaHh4RkNUb285eUxKU1NW?=
 =?utf-8?B?cC9ScWdsbDA1dXVCR1VrMlJ0NU11UHRxSGtBeFNOSVhwZTlFSTVnSnBrTVh3?=
 =?utf-8?B?czd5U3VYMk5Jd3lRa1RweVp4Z1JvWVJwTHMrSEVLNWw4QU5RMWdBUDd2dkNI?=
 =?utf-8?B?VXBCZ3VJcGZBZ3VOZ1h6RnBsb2N6di8wMGdZRld3ZXVwZHh3SDZnOU9QRHdJ?=
 =?utf-8?B?Q1NBc2liSk1lYjdSb0o5YU0vZC9nN1Z4LzR3N3FLUnRpOE9tY1RiRncxeG8y?=
 =?utf-8?B?aWZoZUJmSXZJQ3dVYTI0ZnNWVG43aUcyL0F3R1JZTDFsbUYwRXQ2TmV4ZmUx?=
 =?utf-8?B?RkFDVU9rR2dqcDd3ZjBBT3RWUmlTbjdualUwM3U1eU9MbzdydHNmTVFubGl0?=
 =?utf-8?B?bFNuUUpZejVycE9uQnF3cFBibzdNRFZrU2dJZ2ZpMEovWnltZ0Y5Z0ZiVm9L?=
 =?utf-8?B?UW15WlRoaEtCWVRwZmFSb2xTai92bUlUMHU4YTJ4bHNCak5SaEVLVGVwWDRQ?=
 =?utf-8?B?TFVERjB2WmxBeUVtQWdGU2ZUZ1M1RlgveTNkNnFXZm8vc1ovM2IxSVhqRXI3?=
 =?utf-8?B?alczMWZaMjFncktHUVdvT01YUmVsZThPNVFMaTRSV0FkMnpNU09LU1hBdFJW?=
 =?utf-8?B?VnRxZnRQUVh2S3ZzNkFpZmpJa1BvbGZyZkRtYWFTeTNCSEE3ZzlHb3JNRG1L?=
 =?utf-8?B?R1M2RGdkeWsvUGJZdnh6Mk1vVWtFcEtPWGtpTzM4T3RaMU5IcytwckxPcUow?=
 =?utf-8?B?WVhYeFBmUTlITmtlOGlQTXhvMGthQlNoU0laQklRMjFqZU9oUHVLRk53QjN6?=
 =?utf-8?B?ZXNDSWtLQXQ1dDh5b0NKVU0zRUtiUWl4Y1hhcVArVEVVY2doYTRKNXFqT2cw?=
 =?utf-8?B?YjFSTG1jNnYyb1VLOHlsZDBhRjhUUXpXcXNmUWRveU50VkVTMXZmenlGZExD?=
 =?utf-8?B?eEhpN0NGTFlreFdnYUVsUDdVaGEwZjZ5WGFUZVRNT29heVZNM1N3SStkbmFj?=
 =?utf-8?B?YjFVOEJicUYvbUJJLzAvZTROeUlKWEFFSkZ1TS9LZ1cxa1FZaFBPS1Uzcnhn?=
 =?utf-8?B?UFpUOTM0ZE12L2l3UEZRWHErdEIzMW1LWmd0RzJMSnpLMUZNREFhNUZQbUpW?=
 =?utf-8?B?aDN2aUVxWms0dmlFdy9UNDJkdTNXN2hzbEo2RjQxaTRGYm13WFdTQmRZcS9W?=
 =?utf-8?B?R0t2SXFIK004L01FSFFTR1FoN3d2S09lenZ2cVFQakZFbXlTQXNJZzlJMUNN?=
 =?utf-8?B?R29RbFJNVFQ5bXZGN2N1QzNYODVLc0UyS2FjWGRLZE9kVnc2RW5hRGo5emEr?=
 =?utf-8?B?MjBuQ1dXcVZJRzVXTEJkR0dwWkFjeFNUdmlpV3RONmw3Q3ZPVFRseTRMd1RW?=
 =?utf-8?B?MzFGTXo1OEVIOHgzZEtNdFd3WUptY2UrbVFUREFkb1gxclZOV0RBdFNBRXIw?=
 =?utf-8?B?RVZMVkRabXdvWjhhdjlhTzJYdVlndEx6OW1ZK0I5Yi9HZ1RBLzNDSGl5OEFN?=
 =?utf-8?B?akoxSkpvUVVBQ0hBd0xzNU10MFl2RDZ0R0hnVXVkeDR4R1Vyb1ZDTUp0UWxI?=
 =?utf-8?B?dkhWM21IV0l4bEVpb0VVWGxvdzNjVUEzOVFEMm9jZllPSVZFNDYvQUIxMU03?=
 =?utf-8?B?alQvUkQvVlJMSTM3NGUxS3k1SUY0emcyRk1tUllxKzdtMHdCSEhBNnhWRDZo?=
 =?utf-8?B?UjRDTVIrWEhVcnV1TlRINUpUakVKVnNoQkgxYlRmNWVoejNoZmhhVmJiekEy?=
 =?utf-8?B?by9nNmU1bnBuQlF5OFhRWW52Q1pSRVZ2VXN4MkEyZlYwYnIzWXdXeVRxeGlK?=
 =?utf-8?Q?5ho1wsaZTBVkx6T4=3D?=
X-OriginatorOrg: in-advantage.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7cb3604-e9c5-4635-b931-08df57c962fe
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB5290.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:57:37.2248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 48e842ca-fbd8-4633-a79d-0c955a7d3aae
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C+qhC/7+Q2iPPM0DBXlcA2tmMtNzuuoKfub796goXqq5iUqxgnsfGdIYQxJoPyTEd5NUP/GkKma6NVF3lVk/YLjgPV7np+qi2yaOAYaSZ8g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4585

On Fri, Dec 04, 2026 at 01:02:39PM +0100, Jens Emil Schulz Østergaard wrote:
> The LAN9645x switch is controlled over SPI like the VSC7512, with the
> serial interface configuration in the General Configuration Block
> SI_REGS group.
> 
> The padding bytes cover the register access time. A read of a register
> group that is mapped onto a RAM waits while the hardware uses that RAM,
> so the access time depends on the register and on the traffic. Base the
> padding bytes on a 2 us access time, as recommended by the chip
> designers.
> 
> A soft reset returns IF_CFGSTAT.IF_CFG to its default of 15 padding
> bytes, and a read with another number of padding bytes than the chip is
> configured for returns wrong data. Configure 15 padding bytes before
> the reset, so the reset status reads correctly both before and after
> the reset takes effect, and configure the padding bytes for the bus
> speed after the reset. The reset also returns IF_CTRL to big-endian,
> which does not affect the poll as the reset register reads zero in
> either byte order once the reset is complete.
> 
> The serial interface configuration and the soft reset register share a
> target, use one regmap for both.
> 
> The switch cell gets the whole General Configuration Block and chip top
> targets, so the switch driver keeps its register offsets relative to
> the target. The GPIO and MIIM register groups of the other cells lie
> within these targets, and the switch driver only accesses its own
> registers in them.
> 
> IF_CFGSTAT.IF_CFG holds at most 15 padding bytes on both chips. Fail
> the probe before the reset when the bus speed needs more.
> 
> The SPI modalias is taken from the first compatible, which is the SKU
> specific one. List every SKU in the SPI device ID table, so the module
> is loaded for all of them.
> 
> Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

For the VSC7512

Tested-by: Colin Foster <colin.foster@in-advantage.com>

