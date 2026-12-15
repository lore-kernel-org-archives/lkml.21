Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323528;
	b=hW7j91Szm0Z51cehMoDizw0BYamM7PiJsuFlli2R+nCzPj//k2Zk4yTR32db6xklndYq
	 x5UAci926lA1QYGO4sbv9bAlXWe3FF5iGzkVWvybNTKzAdXO5xBJdTyHJqXufF/W2HXfM
	 3Tj9n6semk3bQ9x+B23Zdw/MAxlZTX7XkFSpIxivwMYDx81/aJJ0gOaCW583DjdlD3+dq
	 trHlu/W2utR+q7lb5Lt0w/7nteq0iNvBinq6hQwy5De7NWxo9bNEfB6Yc8o2tMPE3oGzB
	 zwxgttEx3PLxHbJgfR5dG3O/Es+Stx/+RDPESNIGjk7l5YpikArv/V6fyZQ7b2Y8rQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323528;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=5qXUQaWLxne7LkQK8PnbKp+H96uo6QedP20MAHQCyxA=;
	b=jfTO+KNTbw8P++/fPbwUCY2Vlv9Yjm2DNGYKuXBo7DlhWRkOcnY8efvXRLZbp+QOo6Hb
	 KdcGy+nRYzPfJWd3wbViEmxMJiZxYBStmWzc4pMvF6vVxKFs2WyDndpsy8nRzTM4Q2FeC
	 rEkn0MU9CTLO++jz+5AsbNWZLke1A4oJbMIL7k1PZRBFJ2oSXFBiTgY7+1WoTmT9Gsa73
	 YToHh4zd50qzgwAsbGUIqvNE0Fy5Xjw1oHGAKegu/FpAAr6GqJMR7XLxpP4jeMwVl9Xuk
	 QJEHsFkpqFoFpFr9r1v9HapLkuZVXM7wC2rmnC7llB7y8CRR1nOKi1vuA4wxLOfD3ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qdAHPt4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.13
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012013.outbound.protection.outlook.com [52.101.53.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2D8606A31D;
	Tue, 15 Dec 2026 08:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F2D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qdAHPt4B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BA6wSA/F93vUc2XaVRzI7oK++nusI8syD3ZKAS9dkQb0ecNv31RB6vwPDNjXnsI1PVAuFQ3ZXq80di76njbEzNUrR5yDbJUSKbJfsdHd+oztjGsJlhJ96MhA1GxTEquo5XnueBuLaO7HLSX7QPst0r89NHNYHghp8HzRsrovb6/AalVWnUm3iCh1QLFfU8Tf0JWbrk2iYFwFuPifAUMsOvRASmC4q4+7mlSoCJ0Ajd4ibMH2yYqrkZF6o28HUCCX09eQ260km1IXQaq5B2gSuJz4tnRntpNzMNG5IxqH3kX8r3o9yzLB0FxdpSL3pZrR/IlS7R9JjGeajProWFl2yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5qXUQaWLxne7LkQK8PnbKp+H96uo6QedP20MAHQCyxA=;
 b=UtjqKxEyPdq2KAdjlF5PXcUqtn0YdauevW7RP4xG9A0zdMDxjjC3SI9laneGHDTDV5LR7S0j6xkgMwlj3c/AAEknbloLWG1UztF02jSnIhUOzJDUf44zmiv6s7UrAzVZepe6AB+d6Cqh5fWrQXZFHde+XVUT0hNlBbbnzHrKkzTyfdWAQ/s3gLjGrNts2h6JsfNW2/MuWoRlIcXIe+rxRLUWXrwqnXEmNbg8r2FpKRotg39aSitQOb+ndOPePw2dlks1cYjJ5v35eanHhyw8QzngwK8h1NBoUiuIqhUCE8R7i4LDtRJEjhGzPswKUvoe05atF/qKpgOHTvdyXkEi2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5qXUQaWLxne7LkQK8PnbKp+H96uo6QedP20MAHQCyxA=;
 b=qdAHPt4BpM+WzsQ5L9UhIIMGngqCd9VTwXiicuqH/Eq1gSkGQ846uy37iFaPT+LDWh+NIUBldQoJaRhSeo6ANkD54F2wSpSLZtzGicGP8lN6JJzaXXELi0zM5d9zYUa4nbm9QVccK+1xELdx8ZVQQeh66EKUP0nPzaCTq31eMZY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ2PR12MB8953.namprd12.prod.outlook.com (2603:10b6:a03:544::14)
 by IA1PR12MB6436.namprd12.prod.outlook.com (2603:10b6:208:3ac::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:32:02 +0000
Received: from SJ2PR12MB8953.namprd12.prod.outlook.com
 ([fe80::f3b5:fc98:8973:5c0b]) by SJ2PR12MB8953.namprd12.prod.outlook.com
 ([fe80::f3b5:fc98:8973:5c0b%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 08:32:01 +0000
Message-ID: <6069fbbf-2c97-420d-8d83-ab84326f8f8e@amd.com>
Date: Tue, 15 Dec 2026 14:01:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 3/3] net: macb: Add TSN CBS TC offload support
To: Charles Perry <charles.perry@microchip.com>
Cc: theo.lebrun@bootlin.com, conor.dooley@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
 <20261208093646.2652922-4-vineeth.karumanchi@amd.com>
 <ayAY7sLewCaxk38I@MON-LT-C78453.mchp-main.com>
Content-Language: en-US
From: "Karumanchi, Vineeth" <vineeth.karumanchi@amd.com>
In-Reply-To: <ayAY7sLewCaxk38I@MON-LT-C78453.mchp-main.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0114.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::12) To SJ2PR12MB8953.namprd12.prod.outlook.com
 (2603:10b6:a03:544::14)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB8953:EE_|IA1PR12MB6436:EE_
X-MS-Office365-Filtering-Correlation-Id: fb1afc0d-92c2-48cd-f777-08df5a85e423
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261022113327099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0L1Q/ZbdV377/Q94yQmnVtKpbveJ5sb6ZqjmsJ0yiykxxjUaBFzDA14akJpdfxb3SdEsb6/nC+4FSgMMxG69dKm4UcDEYCp8V6qD2bBzccbP1pYBTyoPp+UlIf124IqFVTE19pncGAedo90QlsfoxlITj4d/Dra90zPoNuYcSj39W/ZvHrUocrsybqRgOC7R1I4aEBBpvDMUgYigi8MzoUtK3dSriFEMuNWjuoYdRdtoe0GHCFe3bjcE50IQkk8gM/ix88qidpx0eA0obnptuio41Lc63rEObgxlK07s1I9szYaJ/+QEDuafpmnJxX2j/+35xAy6FIELDfum4bbyTGj1v2vg4jQ+2nq5Cp8LS/RW4iz2Mj5d6ABG865ep4mzu2WBajYh1p/E83R/vGy4ciVeDc0iWqMNJW93ECDa7U63RUxShpqxxUARpy5LOFT1tgVAFzDnQRZeG2b/7JYRCybu2Ap5u3BZs2alGoQtY/9yudSADTvE+fxZIYU0NUI8ztGJ7ACZ0icXs5TWq2NxqnrViwFszUC3+81YC9jrg8HTdR5yzNEuYas+Rp2L1l2OKjIQk+C7BFSR4jbeCGDxZMP7n/H9ezNA/HgKlBhOxVLfVWJ4WEmiBCAJscAoQK3hi2dlItnLu0Br3tZdoRLvAkFtKGA29qT9XQ0UO0vkVXc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB8953.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261022113327099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QnlLck9DcThmWlVKeWZEY1pEUVlqUUU0SGpnU1BYOHpxTFFPL29obDlDNi95?=
 =?utf-8?B?ZHgySkZ0Ti9zNEQzSGVFeXcxZG5FOXVGZ0tkYWQ1KzNiL1cxRUtrcHo5QUNx?=
 =?utf-8?B?ci9Jdnl5bzlMdU1UUGlCNmFhYjU3L3Z2U1pUY0t4SlMyZW1CeWF0Q0oxc3hE?=
 =?utf-8?B?VlJUclEyTDZPNU9KUkVCSTdRWjRXVS9YQWVVYXY1YSt0ZXozdmhidFFqZHNz?=
 =?utf-8?B?OVdQcldTWGkvYkZaQlhWajM1UkhLV2FsVkVkdmhzM1hYVkdzMXpaVmNHQzhC?=
 =?utf-8?B?NG9NVFAyR3FQSEZ4b2NxWkNlV0hqdG5mYlBjRHQ3bElGdGIreUd6WFRnM2Yz?=
 =?utf-8?B?RUl2bDFUWEJTcmJJTUZ0ZmRGSmZkTGxiakV2WEg4dzArMEdNVmVkMHM1dkQ5?=
 =?utf-8?B?eGxZQ1hlN0dRUStjKzBNaXJCR29tdXN5YVhLWThSUEVpZlpRL1RrMjNmOUwv?=
 =?utf-8?B?RGM1U0FNUXh3VVhRV3pLRFgyZzJqVjFhU1RTZmc0d01JZDg4b0VYa3lkZVh4?=
 =?utf-8?B?bGxDd20rVUd1VzNPNTAyRitvdFhWWVlWaWlJSy9aSFRRbGdweGdrUU9aMlNY?=
 =?utf-8?B?RnRmNkp0SlI5dWhJZGJEaExITGVWQkxuOFRWT3dXU1Mrc01xVURDbTR5ZERu?=
 =?utf-8?B?SVdGMkU5WGcwaHhnNktLUmhCOHJVSEZvSXoyUFg3MFVDOERBUEIrQ1dsY3JF?=
 =?utf-8?B?TmlsN05laXZrbjhTQzJYVjkxWWI1aVFBUU1BUFVsZDhUSXJkeUF1SVJxR1Zr?=
 =?utf-8?B?K09DbXd3dWFpZDV4d29VWUtXaEtsMUtRa3NZM2Rmbk05M3poUEhKYUZOQSt3?=
 =?utf-8?B?WnEyOEJReWVxMm9US05NUmUxeTZ5Uy9IN0NQRkZML0sxVWtNOGhvZElJbnZh?=
 =?utf-8?B?TEVrVzJvNlVlUnd5aDZJekxWRnlISnA2L0pJNmJwNjZ2MUtwR1ljWnp6Nkgz?=
 =?utf-8?B?bGFHanI4NHBHM2RsNjY1Yk9kMUVxRzJ6a2V4dHpTTW95V2NxOW43OTVnWGtr?=
 =?utf-8?B?dnJVVURtSTNBQlFzQ3hsUWNOY1hiTXV1R2J3U2J4bk95RXVEODJhZ1B5d2sv?=
 =?utf-8?B?NXcra1c0bStjQkZHQityRExIRE5sSWx2VytpNUpOayt5Z0swemFVaHJZaEYr?=
 =?utf-8?B?NVlkeUZpU0Z0SzBueTBTb3UySDdHMm95VVpvTEliWHE2dDBTZ3UvTWdDakpQ?=
 =?utf-8?B?ejV4NUhWdXRvOUE0eGRvL2ZLa3lFcWdyeVJKQXFQczBWdTlCRWs1YXA0R3pj?=
 =?utf-8?B?UU1mc3owQitWOTB3SllUMjJvTFIxdkZBS2FCbk9nNE4rRjdpQjFBcTkzZm9n?=
 =?utf-8?B?dHYxVmlLMFFwVVphOENSMmFFeVEyb2EvU1hDcjBjb1lVeTVsMEQ2RGNRUDAr?=
 =?utf-8?B?cTNTUzl5cGM3bEN4bUM1U2E5azZIV3cxTDZkWHRLc1FPdjdnOHF5Y1A2NGEw?=
 =?utf-8?B?VHBxLy80M2tsZFFkWGxoSzB2UkcwRzJkWkZJV1FjbW1XRXQ2b2E0SHgxemZu?=
 =?utf-8?B?Y0VpeG9MQjNCVkphZUY4V0RmdUFnQzM4SjFxZzNZQm1ZaWhFYnRsVkNMVEtN?=
 =?utf-8?B?OFo0Zmg0bWxNa3pla1lUajJDbkdtR1crL1NkVC9RZm5GZ1lJaEdiL0o3cmsx?=
 =?utf-8?B?L21NOUpLRGcvMnJlRHZWZDNrTk1ZdmpkcFZRR1hlOWl2UjVsNWwwNVk0dUtz?=
 =?utf-8?B?KzhUVnltaFZwWUxacFA3cVFGeHQ1aDhnRm9DcGZwWHZPdXNxZENwOXVkU1Rv?=
 =?utf-8?B?b1cwbWhEdktOd1B1Z2l5VW9VaHJ4NXo5L3Y4T1JPNENjS2RCUC9qREVlK0Nr?=
 =?utf-8?B?cTcrSkNxVTl3SEIyTWVDVy9kUFg5cWJMYXlLNCthd3BrRTVkQy8wdWhvejZk?=
 =?utf-8?B?cGlMS1U3bTE2UWxMeWtUOWszRER2Z29YNFNFaU9qaEp3b2FrMFFzZmYwZmt6?=
 =?utf-8?B?d1dkamg1Q1dTbmY3Wi8xSlpPT2hRMDRmVjRSeE1EUTI3STNuR3paSXJMbWJm?=
 =?utf-8?B?RFgrb28xY28rNEhQYjJ1TlZyWWxvVzMraG96NmkyaW1FOHdqTzRJbkl6cG0v?=
 =?utf-8?B?NlUrRENxNkdtdkpLMnJDQjRTbmdJblhDSmUyRmswVG9jWUZUaFFMZFlzdkh0?=
 =?utf-8?B?Wjk3WVRBZ1pLYndXZUFRMWNHSGZiR0JSNmtrVSs4MjZOcXUzKzBueVVXekkr?=
 =?utf-8?B?N2h2VTEzRytrMXJnUExIcUptZzhmQU9maFd1QnVUZXh4MmtsZUtyWGQwK3pl?=
 =?utf-8?B?NE1ITWdzK2VrT1djSjZ3Y2pKWHZuMWRhWC9KUWpGaEE0b0pwVWxxOG1Ddysr?=
 =?utf-8?Q?ge8jkUNxkXI8JHqzMv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb1afc0d-92c2-48cd-f777-08df5a85e423
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB8953.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:32:01.7773
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Th5smrTEFokHO0e1tWS6sg7OqSdxCROrv/aneZNrnRyQmaybCB5UtMt/jvGa++2F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6436

Hi Charles,

On 12/14/2026 9:57 PM, Charles Perry wrote:
> Hello Vineeth,
> 
> On Tue, Dec 08, 2026 at 03:06:34PM +0530, Vineeth Karumanchi wrote:
>> +
>> +/* Convert an idleslope in kbps to the units the hardware register expects
>> + * at the current link speed:
>> + * - High-speed GEM: fraction of port bandwidth, scaled to the full 32-bit
>> + *   register range
>> + * - Standard MACB: the register counts bytes/sec in 1G (8-bit GMII) mode and
>> + *   nibbles/sec in 10/100 (4-bit MII) mode, so scale kbps by 1000/8 (125) or
>> + *   1000/4 (250) respectively
>> + */
>> +static u32 macb_cbs_idleslope_to_hw(struct macb *bp, u32 idleslope)
>> +{
>> +	u32 speed = bp->speed_mbps;
>> +
>> +	if (bp->caps & MACB_CAPS_HIGH_SPEED)
>> +		return DIV_ROUND_UP_ULL((u64)idleslope * U32_MAX, speed * 1000);
>> +
>> +	return idleslope * (speed >= SPEED_1000 ? MACB_CBS_PORT_RATE_1G :
>> +			    MACB_CBS_PORT_RATE_10_100M);
>> +}
> 
> Have you found any new information on what enables the "full 32-bit scale"
> method?
> 
> PIC64-HPSC uses the "Standard MACB" scaling but has the 10G PCS
> (MACB_CAPS_HIGH_SPEED).
> 

I checked with Cadence regarding the idleSlope register encoding and 
received the following clarification:

"The Cadence GEM GXL IP User Guide documents the standard CBS idleSlope 
encoding as a speed-dependent unit calculation, where the programmed 
value is relative to the portTransmitRate (e.g., 32'h07735940 for 125 
Mbytes/s at 1Gb/s). This standard unit-based encoding is implemented in 
Revision 0x220C010E and legacy GEM cores.

However, specific IP configurations, such as Revision 0x00070201, are 
synthesized with an automatic rate-scaling logic (percentage-based 
encoding) to optimize high-speed MAC operations (10G+). In these 
specific builds, the hardware treats the 32-bit idleSlope register as a 
direct fraction of the active line rate, where 0xFFFFFFFF represents 
100% bandwidth, automatically compensating for the link speed without 
requiring software to calculate against the portTransmitRate.

To ensure the Linux macb driver applies the correct mathematical 
calculation across different SoC implementations, it must dynamically 
read the IP Revision Register (offset 0x00FC). If the revision matches 
0x00070201, the driver must use the percentage-based scaling; otherwise, 
it must default to the documented standard unit-based calculation."

I'll incorporate this change in the next revision of the patch series.

Thanks
Vineeth
