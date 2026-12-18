Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630605;
	b=VyUmodYgcI7ROvBBjeU1jzUpO/I6jRDZqsdueSrH1U47Zd8KNWLkxqNmvgYFytd6hVE8
	 h58e1CgeGUSuy39BPY3uNhuYBMl61DLXkGjrxbTMfcM+q2+j9tvt9kmp7lQKyN4l6J3gc
	 AELKnAvSKzrSz5gKBi1lcmvt2c7yXKxLu3yeo6PCcPtPQ1+QCXr+/0/QmiHF6+CiARgFk
	 v3YDQJlyuWJrVoop9arF1oqKdkC51RJjSco1G0bidmviHi6/XzmLsY9XE4w5e6IT61jYE
	 KUsb0umD2lcpbz45HmvR+O+LBDr7z5zBLZ09zTn713+GFMm+gIp1sxWHCfop3TyQIMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630605;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=MgeDluM4696SIEudw75ujE+7cFkKoWxGSWK6C4TfxNI=;
	b=PNJKrsRmJJM1/xN0uqvjkc3rK4V1EdurDED0LUOBp3FRohnIOyxtrqEyIq6UjLdVOipg
	 BTA4un9PHUHm0Wq8fP2N5xPgs99MXA1w7KA9b6nodw21I7+KHcLknBkZngd7sUKM5uXr/
	 7okgGV39oIFV9s4RE7oYV0gPm3lplSAP9p8vZMcnWQ/p8jG8MAZbmZx7ScCOhEOiARJpX
	 Zj3HDKaregB5dr0S12e70aAvNWGlBgc79XoEYFIr92gHIMpA6vrEjEGggG+08N6k4jnrq
	 YQS6pw60wq2gLqaUkSqLllyPlfdNk2cxGOlGvE63A8MIMmrbM4AJuTiJG40llqiHHVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bRL6w7Ei;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.56
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013056.outbound.protection.outlook.com [40.107.159.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09140606A32D;
	Fri, 18 Dec 2026 21:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09140606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=bRL6w7Ei
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSsYdpU/N5JMZrvQ2iWDGzW9/AWnBhHRhMkQhyZoAlKxIZM0+CuvtdqhGvklo0tiiNSQ/xYRRv8gMT2fuZ7FcxJrW9ZqsV/CmCLiLqmZQ2exK2bJdE59GYaXJQ3ZKeEXmN/5UrriPddFNgocwSzKKDLRuqsmlVvaX+kEwDy4rJ0D++v6DlyXNhyfGvHxLkMxYFRLf1Bv0Hd+Mah1cW9WllobApP9fi6RWyS+0KBFKmhQUDqlGwKWzR1kwyRUAkp2RfHe08IrkT7l4V2gswr1R7JENN4eLWY7wH6QS217MgSrnjZb7xvz19VaFNwU0NRtvWN/y7ZFdbrtRgUBW4JVqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MgeDluM4696SIEudw75ujE+7cFkKoWxGSWK6C4TfxNI=;
 b=iJuXaUBb0Q+t9k9PYUkejYa1TTe7U1TF8R3skzUkIc9d4PQe3N0zduBEktoZNKi85/1KYZ5u4MsQcvAR9y4NtoLpgtoLC2ZktOiNxoxETsXyQEKZgRvYUWPhOQZ7wxTZ7R5DStYF5QelAU7D09GoQEZDpWmSKMX8ODTegBpo7Dk3KxgjOWGrxf6QfNbNddxr88HQMOR6KEMgIZruzhZdBA02baBRNz9JpyHye6z9v+pOW3K4IAadUnMLdT8GeFFFCB4PLLu1SGLxlDqzUpln7Z6G8HP0Zv8z7uKP/7VlDknZf2VepU0LdowPgOYbpDnEUX/rXdoZ1qKZ923ClChf1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MgeDluM4696SIEudw75ujE+7cFkKoWxGSWK6C4TfxNI=;
 b=bRL6w7EinpsnOe4MyBNRDEJXwuAitP63GpeyZXbXsC/bpiNWgcumY1NDj50eHXF7NUgaLd4kspk76Mf+y/91Nn7vZemLNwsLqtNxdbOrbMYY8Ge5V49bq8yIBv0HQZ7Cm7ohBfqHGVy6uFjC1XC6W0g1dm6GjsgNpDLBd+Frm3tVZRgPgbIzz85JRB/VsQNfXncRC0pbUpcY9YIWa7I93rYuusFcXyCq2q2sKrcDsU1Hf7VacmO1lYGmPu3fbPHEOAN2fW/C7qujdZqCrxyyjG3aNgw377fE7fOYuK+xzcuA7vf7G15RKQc7r0dXErWw8B20LaQq0jT6kg5+1y3Dtw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com (2603:10a6:20b:107::20)
 by MIWPR04MB961718.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 21:50:00 +0000
Received: from AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6]) by AM7PR04MB6902.eurprd04.prod.outlook.com
 ([fe80::6d09:9d2a:f8c2:25e6%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 21:50:00 +0000
Date: Fri, 18 Dec 2026 23:49:56 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: mscc: ocelot: hide IP multicast entries from
 FDB dump
Message-ID: <ayWl69NuBhQ3o0fl@skbuf>
References: <179707928761.2594662.8419723664523340250@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179707928761.2594662.8419723664523340250@gmail.com>
X-ClientProxiedBy: WA2PEPF000008AD.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::647) To AM7PR04MB6902.eurprd04.prod.outlook.com
 (2603:10a6:20b:107::20)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM7PR04MB6902:EE_|MIWPR04MB961718:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3755eb45-70e9-43e7-83ec-608d20296fa2
request-id: a139c226-cd19-412c-8e60-08df5d50dd0c
X-MS-Office365-Filtering-Correlation-Id: a139c226-cd19-412c-8e60-08df5d50dd0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|10070799003|366016|19092799006|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	RkSacxo5Rdnd9xmbeHkpo6iXpjDYOgXAmtXaJI8l9p1inhnYmb8qQ5AZT2pPTseRKYkt/G7x61/L+Bp8pTRvKU/Qx08w64IQu4Xz71WLokdsvpe0e33lw5cTBoKP7jgb+ch6vFEu9K37xxA/yUZUXHUlp6S5jata2141DCtNaPQyRv/8WVsnb//vc5uZ6YAg16VLPbfIlvPCsL2e34Owq01LYhd+TL9MIdSNsZd2acuxO/PEcEviKIczwSnrwIoWi/EFr9h9F5T/71cedPYG+0+46pWYYGyIqcOCSoQ26ffgTCGsfQQdaAZXFp9NFKpXubmzbZZQup649uK1RbKGkr+xKDehcmVDREne1uV2R3G9qJKjUB0WYgbXGzMxxefMYDrnN8q2SlIN03DVN69/3oJQMJ8w+kM8KniFxlYvHrH86PWMuNzPRe2V4P/EZ9xZlydQcp1Gd3SksGSovClS7VFGRUqW1jN3r/msJQPHwpRWiYGLziffJfmB7DAT/jz3hlGLda+D1hMxYbo1hYxLAPgctotanGqVecln92Mo0/yW1ty9Yts0ohyzaYy5HKEQWxvAJ7In9qY1fcf4ZdkgljnW1DCjzHKGZHfYzdJ6B+1ZCxpLxfs5jMuXyqmp3L+1IrSEXTNF40PEEBXgmtgG5mz4q6JoDX+juRyrxuOAo7Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(10070799003)(366016)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/xrRpEmE1FiMbLImVu9sLPaScGmRkjpoJ9yw0Rx+pxpHlxtacAw/IlU38I9W?=
 =?us-ascii?Q?1wgJjDdMUu3pfCI+AZnOD4lWT8qfWpZscO5et8WOzRKdk2OkboAbnKFgmxzI?=
 =?us-ascii?Q?dM141cM3sAhErePYaP0m1oeeTD/yPGwHjTNeFcDfKbdGSlZ9w1KJT1eqbs/j?=
 =?us-ascii?Q?iszOce3I+CcojhucjAwmtJWMLiPVOecYLIiBSUItfjmM3UMwt3As/IX71lzM?=
 =?us-ascii?Q?4O4Zk91qohVUH6J3qcheyxqguw/dkvvj45h5p6moSJN6iJnJBr1lUjuJ62vS?=
 =?us-ascii?Q?EtLZ4CSLkR+Akyl71Tr6e8ncuUP8MOk6/tUHBNWjB/XfPzlpyDn0l9v5FoT6?=
 =?us-ascii?Q?HXX/dlrSIWlloM32KUDpXU317WDcu3qy9nwW/+ncJJWxLUWqKLDcjF/ePaRl?=
 =?us-ascii?Q?UKWmZ0w0HpBwCAAPhMDOHYw9S7dBQ3XoeLHbrAJPnu+HIugZviY0/2m/t/3w?=
 =?us-ascii?Q?rEjGQDDT9L8PWTQcy7UqjC3ULfIUQYqHwB86xo7U2ivuXkaMXJ9VAzK/CE7m?=
 =?us-ascii?Q?AY8Hj87EDF55MClQy6QiOu9c3d/3XdCMaYGmgeGx2XYpUMXLyO0RZpg4WT4N?=
 =?us-ascii?Q?3yBKMyDQCFhA1w9IyfTickBvq0fsfmKQleb1E4i/Li5wDNwwr/HEz1w/gPER?=
 =?us-ascii?Q?MdVYCu4Mn37YZKO7rJ29xKwoj+AplTlSxUlF2oY5zgfn8uKaaDxvIRiK8Gks?=
 =?us-ascii?Q?66RDDguWooZhTJBQSBlvSN0E0Z65eHilZm6INjvDtulNXYwwFggqgyniicgI?=
 =?us-ascii?Q?mAg1sL6MzWiF1aQSWT8fRm2u6EpXKEx0KVQ6nfgI60nmZTlmlYwl7GQeDS9n?=
 =?us-ascii?Q?kFXHfx9G1gMJ35YdyaqT/HnSkr5cj91c1txxJ/357zWldKacfqAxoYmT3Pdr?=
 =?us-ascii?Q?qREyNMiveFaWMhDQ+WHB/xcvyjwklFmGNYUngcIWAFeidXFusXLnS4TQLujf?=
 =?us-ascii?Q?jYMkzguqLP9R96BjHEughS8IsnpC6iJxahBzVeDUXxU2i7G7Ifp1ow4/4MRA?=
 =?us-ascii?Q?Mip/b3M91w671Y+QLxyjf5swAoibIDXtvhX1Qc2o6nY4jCH+jtsUwXHrwyfK?=
 =?us-ascii?Q?ySKrjLDKFmYE6nE2zL282kigBs4CAVhMkCyq7wyHYG7I2/i7mukjhq07cOP6?=
 =?us-ascii?Q?+VshuQ4eOpdb/xFVxBV76tUy5v8p36G3ep03qQCHa9vU9cr7HnWmu1IZ4OtX?=
 =?us-ascii?Q?6vD35RKDkPH530YC6bdfIZIn3TpL/PVaCoULijmahET/N7CZ0m7YBF/ZpQ62?=
 =?us-ascii?Q?PwUEUoadJDF2NF43nIaLCkg2j+vTEZdBwxVpbY1Mwnkeu8F9H9mxNIneOqfK?=
 =?us-ascii?Q?EwzuuXoPBIKMjpk9rdgZtOIWh1zVHDSQXhPin8y2PVZo4TwDZqYF2vEnYFz1?=
 =?us-ascii?Q?psMndq0URUw03KLKwU+aOfvplXzRfGZapMFdCyjc5iLR3BuyGASZZrse4MLJ?=
 =?us-ascii?Q?DAkI37yFWkcm/iPGuIFxEkCYmLK7vvIBHspiNpuhj/UbxwQ3/IwUkxF/+K5Z?=
 =?us-ascii?Q?NlnYv/GBdNvET8m+4zupepXoJPm6/cWwfpOe1ItswacH9k3Prk9tYMjD5uA8?=
 =?us-ascii?Q?KHIwiiZxgSIWMDUF6Mv8I8GuZzLOYj6PfKcAiKKLLNGcm4CrglKBUEkcGVc9?=
 =?us-ascii?Q?l1SvvGa6cfKd2L00DManXScdyq9V/AiCJauXb7uPts+/Rw+UiOQcFF7whJyn?=
 =?us-ascii?Q?pHZrMQXxWJCKCGb8At10eTgotWeUw5bkEmolUVbx1MXaH1ImaVuyYvFOaQ7Y?=
 =?us-ascii?Q?+MTbNE90RUgKJayNLcl0vuYdhKqDt5RttIztEeZKiOOgc0l8owCoowmmGPPS?=
X-MS-Exchange-AntiSpam-MessageData-1: coAcs1B8fucemSEcXF5ZbBJpAl5O8sQqZT8=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a139c226-cd19-412c-8e60-08df5d50dd0c
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6902.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:49:59.9900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V3XC+dcHrS8lKYt0Z4C7xbVRC3UMp/TB4CsJPSMIX4iXBDNPLZuE/zXv6dy75mpSVWzZLW2G8yvKcSfhBkVC0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR04MB961718

On Sat, Dec 12, 2026 at 12:41:27PM +0000, Alex Guo wrote:
> ocelot_fdb_dump() walks the whole MAC table and reports every valid
> entry whose DEST_IDX matches the port. The MAC table is shared with the
> MDB: ocelot_port_mdb_add() installs IPv4 and IPv6 multicast groups as
> ENTRYTYPE_MACv4/MACv6 entries with the destination port mask encoded in
> the upper bytes of the address and a dummy DEST_IDX of 0.
> 
> As a result, "bridge fdb show dev <port 0>" lists every IP multicast
> group added with "bridge mdb add" (or by IGMP/MLD snooping) as an FDB
> entry, with a mangled address whose first bytes are the port mask. This
> affects both felix_fdb_dump() and the ocelot switchdev ndo_fdb_dump.
> 
> In addition, ocelot_mact_read() never fills in entry->type, so the
> is_static flag computed from it in ocelot_fdb_dump() is based on
> uninitialized stack memory.
> 
> Read the entry type from ANA_TABLES_MACACCESS and skip IPv4/IPv6
> multicast entries, similar to commit d42bce414d1c ("net: dsa: b53: skip
> multicast entries for fdb_dump()").
> 
> Fixes: a556c76adc05 ("net: mscc: Add initial Ocelot switch support")
> Fixes: 531ee1a6a325 ("net: mscc: ocelot: break out fdb operations into abstract implementations")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> 
>     Evidence that the bug can trigger:
>     - "bridge fdb show" -> dsa_user_fdb_dump() net/dsa/user.c:560
>       -> felix_fdb_dump() drivers/net/dsa/ocelot/felix.c:864
>       (or ndo_fdb_dump ocelot_port_fdb_dump() drivers/net/ethernet/mscc/ocelot_net.c:854)
>       -> ocelot_fdb_dump() drivers/net/ethernet/mscc/ocelot.c:1607
>       -> ocelot_mact_read() :1523, only filters VALID and DEST_IDX == port
>       -> cb(entry.mac, entry.vid, is_static, data) :1641
>     - "bridge mdb add dev swpN port swpN grp 239.1.1.1" (or IGMP/MLD snooping)
>       -> ocelot_port_mdb_add() :2130 -> ocelot_classify_mdb() returns
>       ENTRYTYPE_MACv4/MACv6 :2035-2041 -> ocelot_mdb_get_pgid() returns the
>       dummy PGID index 0 :2081-2083 -> ocelot_encode_ports_to_mdb() puts the
>       port mask into addr[0.2]/addr[0.1] :2113-2126 ->
>       ocelot_mact_learn(ocelot, 0, .) :2180. So DEST_IDX == 0 and the entry
>       passes the dst == port filter when port 0 is dumped.
>     - Port 0 is a user port on felix, seville and VSC7514, so a normal MDB
>       configuration shows up in the FDB dump; is_static is read from
>       entry.type, which ocelot_mact_read() never sets (:1633).
> 
>     Similar fixes:
>     - d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"):
>       same bug, shared ARL table walk reports MDB entries as FDB entries.
>     - 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from "bridge fdb show""):
>       same bug in another DSA driver (seed fix).
> 
>     Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/mscc/ocelot.c.
> 
>     How it was found: by an LLM-based static analysis tool that starts from
>     existing bug fixes and looks for other code with a similar bug pattern,
>     then confirmed by reading the code. It has not been reproduced at
>     runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
>     hardware.
> 
>  drivers/net/ethernet/mscc/ocelot.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mscc/ocelot.c b/drivers/net/ethernet/mscc/ocelot.c
> index 9dfddad1aaea..90d57eb6e419 100644
> --- a/drivers/net/ethernet/mscc/ocelot.c
> +++ b/drivers/net/ethernet/mscc/ocelot.c
> @@ -1543,6 +1543,15 @@ static int ocelot_mact_read(struct ocelot *ocelot, int port, int row, int col,
>         if (!(val & ANA_TABLES_MACACCESS_VALID))
>                 return -EINVAL;
> 
> +       entry->type = ANA_TABLES_MACACCESS_ENTRYTYPE_X(val);
> +
> +       /* IPv4 and IPv6 multicast entries encode the destination ports in
> +        * the MAC address and use a dummy DEST_IDX of 0. They belong to the
> +        * MDB, do not report them as FDB entries.
> +        */
> +       if (entry->type == ENTRYTYPE_MACv4 || entry->type == ENTRYTYPE_MACv6)
> +               return -EINVAL;
> +
>         /* If the entry read has another port configured as its destination,
>          * do not report it.
>          */
> --
> 2.43.0
>

The change has value, but I wouldn't make ocelot_mact_read() return an
error when finding an IP multicast entry. I would just do the filtering
at the call site, in ocelot_fdb_dump(), with a 'continue' instruction.

Also, good practice is to split the patch into the two distinct logical
changes it contains. Each has its own separate impact and separate Fixes:
tag, and setting entry->type so that it doesn't contain junk stack
memory is needed regardless of filtering of multicast addresses.

Without the patch:
root@ls1028ardb:~# bridge fdb
33:33:00:00:00:01 dev dummy0 self permanent
33:33:00:00:00:01 dev gretap0 self permanent
33:33:00:00:00:01 dev erspan0 self permanent
33:33:00:00:00:01 dev eno0 self permanent
be:79:b4:9e:9e:96 dev eno2 self permanent
00:04:9f:05:f6:28 dev eno2 self permanent
33:33:00:00:00:01 dev eno2 self permanent
01:00:5e:00:00:01 dev eno2 self permanent
33:33:ff:05:f6:28 dev eno2 self permanent
33:33:ff:8a:f8:57 dev eno2 self permanent
33:33:00:00:00:6a dev eno2 self permanent
33:33:00:00:00:01 dev eno3 self permanent
00:04:9f:05:f6:28 dev swp0 vlan 1 master br0 permanent
00:04:9f:05:f6:28 dev swp0 master br0 permanent
00:40:ff:8a:f8:57 dev swp0 self
00:40:ff:05:f6:28 dev swp0 self
00:00:40:00:00:01 dev swp0 self
00:40:00:00:00:6a dev swp0 self
00:40:00:00:00:01 dev swp0 self
33:33:00:00:00:01 dev br0 self permanent
01:00:5e:00:00:6a dev br0 self permanent
33:33:00:00:00:6a dev br0 self permanent
01:00:5e:00:00:01 dev br0 self permanent
33:33:ff:8a:f8:57 dev br0 self permanent
be:79:b4:9e:9e:96 dev br0 vlan 1 master br0 permanent
be:79:b4:9e:9e:96 dev br0 master br0 permanent
root@ls1028ardb:~# bridge mdb
dev br0 port br0 grp ff02::6a temp
dev br0 port br0 grp ff02::1:ff8a:f857 temp
root@ls1028ardb:~# bridge mdb add dev br0 port swp0 grp 239.1.1.1
root@ls1028ardb:~# bridge mdb
dev br0 port swp0 grp 239.1.1.1 temp offload
root@ls1028ardb:~# bridge fdb
33:33:00:00:00:01 dev dummy0 self permanent
33:33:00:00:00:01 dev gretap0 self permanent
33:33:00:00:00:01 dev erspan0 self permanent
33:33:00:00:00:01 dev eno0 self permanent
be:79:b4:9e:9e:96 dev eno2 self permanent
00:04:9f:05:f6:28 dev eno2 self permanent
33:33:00:00:00:01 dev eno2 self permanent
01:00:5e:00:00:01 dev eno2 self permanent
33:33:ff:05:f6:28 dev eno2 self permanent
33:33:00:00:00:01 dev eno3 self permanent
00:04:9f:05:f6:28 dev swp0 vlan 1 master br0 permanent
00:04:9f:05:f6:28 dev swp0 master br0 permanent
00:40:ff:8a:f8:57 dev swp0 self
00:40:ff:05:f6:28 dev swp0 self
00:00:40:00:00:01 dev swp0 self
00:40:00:00:00:6a dev swp0 self
00:40:00:00:00:01 dev swp0 self
00:00:01:01:01:01 dev swp0 self
33:33:00:00:00:01 dev br0 self permanent
01:00:5e:00:00:6a dev br0 self permanent
33:33:00:00:00:6a dev br0 self permanent
01:00:5e:00:00:01 dev br0 self permanent
33:33:ff:8a:f8:57 dev br0 self permanent
be:79:b4:9e:9e:96 dev br0 vlan 1 master br0 permanent
be:79:b4:9e:9e:96 dev br0 master br0 permanent

With the patch:
root@ls1028ardb:~# bridge fdb
33:33:00:00:00:01 dev dummy0 self permanent
33:33:00:00:00:01 dev gretap0 self permanent
33:33:00:00:00:01 dev erspan0 self permanent
33:33:00:00:00:01 dev eno0 self permanent
be:79:b4:9e:9e:96 dev eno2 self permanent
00:04:9f:05:f6:28 dev eno2 self permanent
33:33:00:00:00:01 dev eno2 self permanent
01:00:5e:00:00:01 dev eno2 self permanent
33:33:ff:05:f6:28 dev eno2 self permanent
33:33:00:00:00:6a dev eno2 self permanent
33:33:ff:84:29:b4 dev eno2 self permanent
33:33:00:00:00:01 dev eno3 self permanent
00:04:9f:05:f6:28 dev swp0 vlan 1 master br0 permanent
00:04:9f:05:f6:28 dev swp0 master br0 permanent
33:33:00:00:00:01 dev br0 self permanent
01:00:5e:00:00:6a dev br0 self permanent
33:33:00:00:00:6a dev br0 self permanent
01:00:5e:00:00:01 dev br0 self permanent
33:33:ff:84:29:b4 dev br0 self permanent
be:79:b4:9e:9e:96 dev br0 vlan 1 master br0 permanent
be:79:b4:9e:9e:96 dev br0 master br0 permanent
root@ls1028ardb:~# ip link set swp0 master br0
root@ls1028ardb:~# bridge mdb add dev br0 port swp0 grp 239.1.1.1
root@ls1028ardb:~# bridge mdb
dev br0 port swp0 grp 239.1.1.1 temp offload
dev br0 port br0 grp ff02::6a temp
dev br0 port br0 grp ff02::1:ff84:29b4 temp
root@ls1028ardb:~# bridge fdb
33:33:00:00:00:01 dev dummy0 self permanent
33:33:00:00:00:01 dev gretap0 self permanent
33:33:00:00:00:01 dev erspan0 self permanent
33:33:00:00:00:01 dev eno0 self permanent
be:79:b4:9e:9e:96 dev eno2 self permanent
00:04:9f:05:f6:28 dev eno2 self permanent
33:33:00:00:00:01 dev eno2 self permanent
01:00:5e:00:00:01 dev eno2 self permanent
33:33:ff:05:f6:28 dev eno2 self permanent
33:33:00:00:00:6a dev eno2 self permanent
33:33:ff:84:29:b4 dev eno2 self permanent
33:33:00:00:00:01 dev eno3 self permanent
00:04:9f:05:f6:28 dev swp0 vlan 1 master br0 permanent
00:04:9f:05:f6:28 dev swp0 master br0 permanent
33:33:00:00:00:01 dev br0 self permanent
01:00:5e:00:00:6a dev br0 self permanent
33:33:00:00:00:6a dev br0 self permanent
01:00:5e:00:00:01 dev br0 self permanent
33:33:ff:84:29:b4 dev br0 self permanent
be:79:b4:9e:9e:96 dev br0 vlan 1 master br0 permanent
be:79:b4:9e:9e:96 dev br0 master br0 permanent

This extra information from a real board should give you more concrete
arguments to rest your patch on, so I would expect the commit message is
also rewritten appropriately for v2.

Thanks, and I'll add my Reviewed-by/Tested-by tags on the next iteration
when I see it.

pw-bot: cr
