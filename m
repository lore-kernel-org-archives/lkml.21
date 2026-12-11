Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797022576;
	b=Eh+xTgUQQWmgubg+m+BvxQGI1NfffBFLx9ViQfrAoj5YJTEhh9QaBMEFBs0KusuFGJWm
	 tW/KlZfgNaLjU3GFWOy509XbZwhSgPx9wKCT8tFuq5ulsI7IRe6cB92f9pyqgew5h5Baq
	 pWWXEq1XV3WFl5xtGRbwyxxZ3tLdssoXJYqC971zddhY+a2y79aghJ/jwj+PpylFr/sTv
	 f5Z3OGkcpdO9fdNoVkBnQ4Yn9z2wwnyeTt6Hi1J/qmq0toHzf0xlAFPmi2ALBaUwKCkKA
	 8I2pzxRrpcfAKjA9CxFn38rvmdt7MefAU8c4KgeQF7H1nBCVKkhilWzQ0DsmEIWHEqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022576;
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
	bh=LoyLmAcNU6c6I5Xa2/8/nyp0LpUQaIHVXf+CdBkc7fk=;
	b=fi6GWAZTfitZfLbP2B8UlP+77+tKkGWdQP7ToC9jpwZ/iPEQ+a3vOHJ4HoRFLce7Z0CD
	 cdBOeyrjfqjTGe6/Sxf9nvXnKk2UQT++GY8jus8zZMe7gh3yhknSxl5G6ZsHKAvI8OHEz
	 fpl6Z50kiCBUhSsEojRW4ROXucnCyT2xgHJP1X77epq6HZPr2otK+W2Ogn8opyTeQJOJO
	 4oaCQ6qqrXvExnxE2Qbkz5P3OV/C4v6YBRWkCtipuc5GGrRgJoQhYRcbB6V0Y5n0cmy4D
	 B35VQyUhKeEGQbIUawDkouymi2Uq8PZiBQG0Jnx4+tUyV0klfnUwACQP0QVwS0+u09g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=in-advantage.com;
	spf=pass smtp.mailfrom=in-advantage.com;
	dkim=pass header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=g11jeYSq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.81
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022081.outbound.protection.outlook.com [40.93.195.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6403A606A31A;
	Fri, 11 Dec 2026 20:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6403A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=g11jeYSq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zP+G6Nxb9qdRFDQ1NYOZYI3kJs363McxYU+/c3Oo9NrgMHnIg6sQOJWT86uWoeC2MY0AyDDZFxnW4Y8XZ/b82Fy9i4Rdj2uTlijCzFILEMjgfPEqktowKbE+VvEpPR08UzPt1Egdf3COQJEfbWjaqPcO6XztNbr4HtVtKth2IgsFEWp4Q30BpATk5tYg/1BZAsH6ucFbrab8YRloS4VVM8C+dSLTWWWpY8y/YKmlE+3LplQoUaizAfGASMUsCRrS+P1iIyR99haFcNDREbPgsuap7chbA0ZK1x1N8KQLgSq8oAZNYBlZ/dOH2hMbUgyCY6Q242E9vt7AqsepmS9+SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LoyLmAcNU6c6I5Xa2/8/nyp0LpUQaIHVXf+CdBkc7fk=;
 b=J5Km9UiNoFWKzyX+fQRoFOOPhfMXmyw62o8ZksNH8xSEbrfsPWZizBawq2hiNbfRVY7OL6AGzVo0+nXflP+Gjjsro8HMQdeRWB3qKQAaptCBp496eKIf8oQKkk7U25Hy4FNhfzV0xqe3uaN50K2DkINan/vUnH9zVcd4JL+R7YpY14fKAqVWgFqvCoxcrwLWlIZqc3FIOQS7sC+TvC90RE/fn/QBVnJZMTlfxvEz4c7na4E6KNrQRr/Xf54FSMbLw3Om2jYqqfXpuDqfhx0n/29kvMNqDcKSQkMLvf0U3MjYfqsveYmeoGBDu41ItSLLGygXZi4l/wvSv/15fhdqkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in-advantage.com; dmarc=pass action=none
 header.from=in-advantage.com; dkim=pass header.d=in-advantage.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in-advantage.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LoyLmAcNU6c6I5Xa2/8/nyp0LpUQaIHVXf+CdBkc7fk=;
 b=g11jeYSqgsBNUOyrw5h6s58Pr5j2V8E+wBnGjJeD+fSniWmqCAcOkT0AOQRG4Y/u1VonoGg+lJzTMa0x0lqMQTxT5vuvvsFHJgM4iAGemWcFLImoTr9RgqzAjrh1zaUWjMVMlnMbR5fW83BGwIAh3YR+vybBRxlv0DBkvYU0RZwceSNjngvHJcLWKaDFglvLlYXjdqiVQmGknWsP7sNHC9fLEuFOKY06HbbFgdWo86IUsvaURkikvYz9oRQi3W+2tfUCd+/mS6Df48Lstvk4VrFVYXzvhOyFCNvUlNX49ZJGvd2x66ny3DTcHtupycx5T6Y97M0E3c8tucFjbskA0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in-advantage.com;
Received: from CH0PR10MB5290.namprd10.prod.outlook.com (2603:10b6:610:dc::14)
 by MN6PR10MB8191.namprd10.prod.outlook.com (2603:10b6:208:4f9::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 20:56:12 +0000
Received: from CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5]) by CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 20:56:12 +0000
Date: Fri, 11 Dec 2026 14:56:08 -0600
From: Colin Foster <colin.foster@in-advantage.com>
To: Jens Emil Schulz =?utf-8?Q?=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/5] mfd: ocelot: Select the chip through match data
Message-ID: <axxjaB_euYx3rEcq@colin-ia-desktop>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-2-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-2-d0b811aebfbf@microchip.com>
X-ClientProxiedBy: IA0P222CA0002.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:416::16) To CH0PR10MB5290.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR10MB5290:EE_|MN6PR10MB8191:EE_
X-MS-Office365-Filtering-Correlation-Id: e109d0c8-3c56-4df0-67ad-08df57c93022
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|56012099006|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	8ss91cJaM8XAROIQzHblSejMTNLctPllMjUgz3bQzgttR635Tl8f2G5cnQFYXhv/xBOgDJGaeyc1OLKPFbgiMMeWc4KZCu6GXtF7C8/WjNYTkHvEooPXZ+KHJ6Dh9BGGDTck39Bd/SRUjx3HJ1la6F5p9FycHqaLoEL9X3QufrbdxsAhwVxwmVxlj0HXepzGJxIkicvskB6KHv+GRjKBHzqIkRycmFPnIAfH8xfcO/0R/GtNFS0FUJuBepHxnxLkWB9po6gxVOwE1/NiYaHTI+97Depf/x+XUsoFxXKwL+TK8i/ezAxu0Z+bhrwPVWo0LyOZAxo20+o/k7uDeKsz+nUFH76uyE41Gt0Aly1wEhXnPyYV9BFP5MQE12QlYWRd5taScJZfI0NDFzbXFBmcc6OMDlKeO0fyn11dbeb/oReZbpQ60uPu9sjwbVcKc9F2Kk5BjzNf6yda60xUE7NQqzSKFamK2jzou1sXKwUDFPHBUVFDRvZtLJQDkhIHvrk9ECUgRuPi8sh4KOGvtw6PXnyTGm3l39Iu7asi9jMIS7ifS0MnP8vsHddn75mXM6c4Wj55+R/av9nRQmnwEz9PeDI/4tNkeZ0we+2Uhy/9Dr5eepNqbY9BE7+6Ge0g5Spm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB5290.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dzNOT09iRGt6V2JpdXlCK3pCcXF2RXB4Y1A3TFlDU0lBTnBaVXJqU2ljblIv?=
 =?utf-8?B?djJ6cGNtT2ZVaE14R09wRmdmTXVJOW40cEpFMXBJVGhFM2pqeTUzT0FCMTJE?=
 =?utf-8?B?NTlzMCt1NDJIL2JYOVZYWlgvVGxtWW5ERHVxNG1Pb1RJSmtvSjI4LzI5dDJk?=
 =?utf-8?B?Qnc5aWFUbVEyYUZFaG01NXB4UXlqdUVsZUUyVm56dGNhRmJPSGkrdzBWRkJL?=
 =?utf-8?B?T0Z3YVFuVkNnWTBLZk5saG5NOWlwV0NNajA0eFJ0S2k0eWNGdDJiVGVCSTNQ?=
 =?utf-8?B?Qk4vMTVkV0dtRVpuOUpMYjZLOGVJNFJIaTQ2M3htTElJUThsZ3RUdGg4eDdm?=
 =?utf-8?B?QWd2ODNNNGdhUVVzRTdiTGRYUVJDTVlyYkJFbUJ6eTRVcG40ZlZKaERFWWpW?=
 =?utf-8?B?elNHQmFXTEIwbUI1QWdkM0lkTlVuQTVSMEdKSmwrb3hyWWp0M1lJR1U2Mk1o?=
 =?utf-8?B?ZkMwbk85WlpicDlXZ29MRVV4RnhtTVZxdmthaFBDQ2JoTE1TejRsbWVTdnV1?=
 =?utf-8?B?Z01tbXQxNC9YM0RBZ1gvUWlTSFhpdnExbjNzRDBnWWMzSVFkUnNRa2NzUnVZ?=
 =?utf-8?B?ckVDN2d5WUwyWURsTTUvdFIzVGE5amRmWG84ZlFYTFQyOENIN2JaWW1CdDlH?=
 =?utf-8?B?NmVLRTdNN0xHN3ZrSFRxenBJYld6dC9OK3JzM3Q5ejRlbDVsdlN4K0drQzBO?=
 =?utf-8?B?andXanIrVDRsWmRmanZ5dUNSbi92cEp2enNtalVZVmJOTEgwZkpJTC9hNVk1?=
 =?utf-8?B?S1ZHK3FPYmd2NUZ4bGJvQ2N6YUV5SHI2TXl3Y2EyK3FIeU4vRkFvRS9DeDBa?=
 =?utf-8?B?T1ZkVjlnOVlxQzdmQ0pZbXZqNWlGQnJNUDlXK293QnpIR09WaUFKa2FmeU5S?=
 =?utf-8?B?MjhKcXpkTGZjZUFNWE82NjBxODRqTzB6MmRVRE1uWjMyK0g4RW85K3dkQldV?=
 =?utf-8?B?R2FxTmVmQnVkYmtxQ1R2UDNYOEpNQzZJZEJOdDl4cXhGbm5VZlNoVnF5emlY?=
 =?utf-8?B?L0hRSmFpSVh1NjI4SnVjSlh3enA0dmJuMGpmNERWTXJZUk1TNktNbTN1VURL?=
 =?utf-8?B?dFZ3Nko4Sk5oRkdydHUvd1RsWWpNSkVsbHNxU292aDFYdlhHbjBlbzZFWVRF?=
 =?utf-8?B?bUM2ZUtmVmlMY25lN3lLdlJxSFZLUnROaElMelJ0VzFDRmdtWHp4MG05a3h3?=
 =?utf-8?B?Vzk3ay9zc1JMd3FCNThPV2xHZWZUSWFYRHpvbzA5dFpscCs4SzVodXNDQXVV?=
 =?utf-8?B?OVZFRTVkcVk0Y3lCL3R6VklGOWlJbUFnaHBaekxNVVF6ck5Cc0tGYjVpWUZ4?=
 =?utf-8?B?WXlTZm5maFhXV2QzS2czQUVoSldOZ0lqTXNHcytaYlhjMXNGek1YeHdHOExE?=
 =?utf-8?B?SWJ1MDJwRzR4dlFkMkZyNE83U3dYclN1QnZHMEkwOUNWay9qYzRFMWxXQnl0?=
 =?utf-8?B?QjJ1dExqUmF4NCsvRHpiWkFBRmtWekxaTDRtUkk1UDRKYVZwdC8wQWN3c0Vh?=
 =?utf-8?B?SjBhcVhtZUMvc1owclptUjQ4VjNneVlqWkc4WHZETmsvY0F3UmdsQmlDc1JF?=
 =?utf-8?B?dGlkMWpJUDB3UitsZzI5a0FzN2QreGczQU5DREVyYXFaL0czWXljQi96bXl6?=
 =?utf-8?B?RU92dElYVWhjckt3OXFwNzZIQ0p4UENYRGU3QTF5TFIyeWZPOGdNeUxmMTd5?=
 =?utf-8?B?eTNQaTQxaGR2SE9jVHo2SmRPVWlpSk9vWDNYeE9oNzZabmR4TG5HbWxyOTJY?=
 =?utf-8?B?SEZwZHp6OTIySGE5ZHB6UzdVUDViTWxxLzlPNUkrL2ZiYjNpNWJKcFZZS1lt?=
 =?utf-8?B?QXZNT1dHUG9maDRNSjBDa2NzNVJPZUJtNlpNM2toQ00xS3VtMURYdnJaQUpX?=
 =?utf-8?B?UVQ4SzQ4QXkxUHlTWlNpT2lKdU5QQjFIdVloUk5rZ1dYNm5ISUZJa1ErSkNM?=
 =?utf-8?B?VTN5bjg3ZGh6Tm03dzlhamt4RVJMN2lkb0JlOFpmNnpFN29NOGVmaUhGNDRh?=
 =?utf-8?B?TkFvQ28xWWxWMFcvTytEdlBwRENyYlM2cWY1WEtNVm5HWjVDK053RTB6eXVx?=
 =?utf-8?B?Ykl6Y2NrTGVsN21RV2kyZUl0TkdLcEVCVkhyMnlVcCtJdUhYZmYrMm83R280?=
 =?utf-8?B?eHZRNUgyUEdEam9iU3lleDRCeUJhMXUvdXJ3SFYzWmFURHlFY2t2dGJLeDhJ?=
 =?utf-8?B?Z3ZtRHJDRzJTdW1EYVJBd3IwbWdFSitVSmQ0WUY1MFZvTkhCTHl2RmFhdC9w?=
 =?utf-8?B?S0VJMmFMTEtabU0yMm1FQkJWYytrZFNLUFU0U1Z6VUVIRmhtbkVwdUNqVkJ6?=
 =?utf-8?B?YzBNemlOa2E3b1lFYVhWTUpMRDdldEJnVjJ6MzFNa0xZUFhZVzg2cUsxbVlQ?=
 =?utf-8?Q?1rX+RuI11J/mdrSQ=3D?=
X-OriginatorOrg: in-advantage.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e109d0c8-3c56-4df0-67ad-08df57c93022
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB5290.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:56:11.9350
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 48e842ca-fbd8-4633-a79d-0c955a7d3aae
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UiPUZsvzVEVEJLCzqpA/ZrlUhKUbTnHYbLIjkItS1Ul+kzJB214vy5CxuuD72dcYe0ft1fzRFC5ALIDHKPxqkvGGCP8fgw2SZJKIgVRboQ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB8191

Hi Jens,

On Fri, Dec 04, 2026 at 01:02:37PM +0100, Jens Emil Schulz Østergaard wrote:
> The SPI interface bootstrap, the chip reset and the child devices are
> hardcoded for the VSC7512. Pass the chip through the SPI and OF match
> data, and select the serial interface configuration target, its
> registers, the IF_CFGSTAT readback value, the padding byte calculation,
> the soft reset register and the child devices with a switch on the
> chip. This prepares for adding the LAN9645x switch family.
> 
> The VSC7512 soft reset defines get a VSC7512 prefix. The reset is
> polled with regmap_read_poll_timeout(), which returns at the first
> failed read instead of retrying until the timeout.
> 
> The chip numbers start at 1, so the probe fails for a device bound
> without match data. Otherwise there is no functional change.
> 
> Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

For the VSC7512

Tested-by: Colin Foster <colin.foster@in-advantage.com>

Also, FYI: this might be somenthing you'll see.
https://lore.kernel.org/all/87a599dsy7.fsf@prevas.dk/

I never got around to updating the patch, and I believe the MDIO work
was dropped. It doesn't have any real observable effect on the
functionality, but is probably worth a clean up. If you're performing a
SPI reset, you might come across it.

Thanks again for the contributions!

Colin Foster
