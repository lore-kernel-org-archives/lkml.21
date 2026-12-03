Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262271;
	b=dcLI0T6iZyou3Bqp9VtSqGdLqhUJPRfvg4LN9ca6l0mAKEwdEuRcFn9fUIGcpqRxkToS
	 awten9gGu/zrK4Z7MDy5xbxShECtf2PVRI7NIacyq5KB0dlqC2FerJlx8bQVKmG0NPd3H
	 WpqV2/zlFzYRDGurAm44cLQlWpY6uGTYy/9SRXnqpJcNQSpXSLdkH/gxLNUSR13Pk5bSk
	 G5phxkk3glDYfFujoUwJLcleUulaqxvqxA3AylUCOZDPS3NdwbZ14kyhXiXxIhuM3Eb3v
	 VnCM4H6JTEE1LiC2Q5+BFxAfpO8zj4ZagzKpZDmLbEdq+AQRsPtWdWGNyMc+SJFpNqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262271;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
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
	bh=oTclkP4JEhjpIWrx7xQHRTzWXlJHPJMBetE/ZEOXYqk=;
	b=Ci2FmnbD0tViZSGff56qY9057g3UUiREauFbe0Z5S6aMOrI83Nq42hVqgax/5+pn1RqU
	 L81CSqJqahm/nClenPgJxaDH1LZNeaFX23+J+wFANltU4+tp+/sFGa+ehhx/C7mNcxrJn
	 HigAI3fjfEiQizloEDmVahtuMhqdJj5yhqXsZuXMdgWTIQFBa6peqStFzngJ5C5/0sI2G
	 722QnNSedz2GXWF10T3r6/AEN9q13uxSK5MdorEfnIdHd3ZbqyajXprS8unTB0b8jCndH
	 PsAtnlkCFG2m/tsBwCvDnCUHepfH+zp6a2abq6Jgv11EhpFF9CyNPIpXnc0lkg7P8CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.79
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023079.outbound.protection.outlook.com [52.101.127.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71770606A33A;
	Thu,  3 Dec 2026 01:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71770606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AYEPSQbF5Jub0bN5XbDoEwMr6bm5Oog6I5Yv5L29fOtibJK2jnqWEkjVhU1IZbZxBRg0wX6OfPQfj094xjMhv6kWuwl9jmYZrKjLZNBrpTwgbzsfqlHZ9NJ37s7tcTpLze+tr9pyHlC83N/xibMpjxez9rpohtqtty0tsc5VdUtABMztFKzYa8mIVgsV+oGPWt9PDqgElh6jp6sxbPMOjy+yKxGniFuO+XnU8kD3jOu8JeK3kPu2fH+5C2B0iinAjlvntjUwBO3gKYgwjRX5mvT5NE00gMneXbnNqNlepBmuwIjDB/IihgTxfx0jeQomo1cTxbgByhIPwPucT/vp5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oTclkP4JEhjpIWrx7xQHRTzWXlJHPJMBetE/ZEOXYqk=;
 b=o9saXQFZbWiQWEEqswxbU+e4ZAQkhTitBFDRvcvae0eFEcEpUlINVfJmtvLP+s0p77qK56E2Ye/LruYIUh+9tj0QHocrZWBqfSKCbIG3vl6VgTBC8SWIFYdvm+xQI6fHaCO73Rfxd4iNi2/VH+VoCD7Olvg7PjUobE7aC2s/4y1WolRhu7/IwCXtJKSzhlFx8xjnnAk4WxjfhIpLIPYmN0ddeYdPSX9x111XMT768djjtfbJV33B6jBqrBSOwoCTHep96mmGtiVKriNRlKheHYB1BN8G+Rwecg3ldT+UaFS83dqrl9UQGdD1iq5ticWdcapbO8dPwokfVlu26b1S4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2PR01CA0190.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::11) by SEZPR06MB6459.apcprd06.prod.outlook.com
 (2603:1096:101:186::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:44:27 +0000
Received: from SG2PEPF000B66CF.apcprd03.prod.outlook.com
 (2603:1096:4:189:cafe::3f) by SG2PR01CA0190.outlook.office365.com
 (2603:1096:4:189::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 01:44:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG2PEPF000B66CF.mail.protection.outlook.com (10.167.240.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 01:44:26 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 1D71D427EFD3;
	Thu,  3 Dec 2026 09:44:25 +0800 (CST)
Date: Thu, 3 Dec 2026 09:44:23 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Fugang Duan <fugang.duan@cixtech.com>,
	Luo Liu <Luo.Liu@cixtech.com>, cix-kernel-upstream@cixtech.com,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <axDJd8pNtK1Uup8o@gary-System-Product-Name>
References: <20261202112955.4189591-1-gary.yang@cixtech.com>
 <20261202112955.4189591-2-gary.yang@cixtech.com>
 <20261202-vehement-mellow-caribou-0df12b@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202-vehement-mellow-caribou-0df12b@quoll>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG2PEPF000B66CF:EE_|SEZPR06MB6459:EE_
X-MS-Office365-Filtering-Correlation-Id: 02576b0d-4f07-4ef1-2ad3-08df50def6d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|36860700016|82310400026|10067099003|56012099006|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261009223027099003|22082099003|18002099003|20046099003|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	NlEUGy3/maDVwD/K1HNWfCi58AQ5tzb7q03YOafIYY0MSzh/cFYeR9/Ls44t1NPuPp/bYhtoWEPZcCFxcV3TQ3iBx8r9gBy+pwFcW+PscGTpmhIDeLa75o5TnE4sYg2K6Lb1i0E1Y9TMLHHruI+XBrnZrRgvXwhwlsDBkk8c6Lb8AqwtGPSmX4kUMkPbhcDuJ8xrh+JcJ4GlzMgEha+cjS08pffT8MlK+B3mw+nP1e6U6WHEcNmsEYw3Ktq8TtwQJcUiPdkcIT3NL6agGDpdGBsKBxOKczq2DM/phCSsyiE6V6q96dgD8hdg8WoV0BgIHNsJYFnH21IidCkSMRIn5LftA/lQN1JxgG1sZhDFbMvk33oMSF08vLWHXTUZ6IJH99N6q57pYjl9praeNB3oYEU4l9BH+9OdMxrwn7Qt32V+4aWoaz+54h6h+oaQLEc9MzKMb4TAzeYLClkHWy9lzI7EI3E+5WM+nasxt4rACxXkiWPhuZhIyHOeliIINIaxVudMCt5ZREl0XXEYA7ibVxKXO7XEcNdBcb+PpszJ6zmbhYHQpm4kieiLVF4szv6bMCWvwD+6qyYrDylHi6iM9g+vZwxHViZhyFGYh5M8twXtJk5o7UR5A7plawxGuzRUyX7+bSoCbMEHToRrBaE+HRQgwKCBjb1Fx3paSnH6IZtCIINs5m9Bp/xm8XoHy48w/0/3Z1er17feIh/0PROLeA==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(36860700016)(82310400026)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(20046099003)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0QYfGNU9vdc5F9dbPHPvJ4WJRPYdfoo7R6ChEtidLEsywmzSPCYvI0+50g6qM3flQtfT27RbXD+h+RtzKag1plJ/FEoFGzpes09ATa8+s4OhHP3LMAEq9V2wEMsPCsANmEkGC2jx5tDwkzO8WRdb1vsyY7nXCCHJItiyhg0Ul7u/Ryzzju2Coi7spibvZqAo3E7fDAt3ha9VW40Re7xZO4e4B0zcrpbJWlF5TwjnR3YHZ4GICQEoBR6nkbGrtPtb6HXV6wrJ9+Squ5rsID9ADHXz2tNYBZJV6izQ2OhB/+GC02mm4Lhg6b6LjcHXQD4WfhMXrqOSzrtX4wGYuXONOs9Pq9Q6T4Yw+G23ALoYxALbRwR7FgIeaF8EWIoF79rbJRuZPyDXCIt1WrQopwCja4MI5wshrRPhbNCzE89YJb8oJgv7Rxw43MOiToZZmadn
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:44:26.0239
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02576b0d-4f07-4ef1-2ad3-08df50def6d4
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG2PEPF000B66CF.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB6459

hi krzysztof:

Thanks for your review and kindly comments!

On 2026-12-02 15:18, Krzysztof Kozlowski wrote:

> EXTERNAL EMAIL
> 
> On Wed, Dec 02, 2026 at 07:29:54PM +0800, Gary Yang wrote:
> > +  resets:
> > +    items:
> > +      - description: PHY core reset
> > +      - description: PHY APB preset
> > +
> > +  reset-names:
> > +    items:
> > +      - const: core
> > +      - const: apb
> > +
> > +  orientation-switch:
> > +    description:
> > +      The PHY handles Type-C plug orientation switching.
> > +    type: boolean
> 
> Drop type, already defined by usb-switch

OK, drop it in next version

> 
> > +
> > +  mode-switch:
> > +    description:
> > +      The PHY handles multiplexing of the USB and DisplayPort lanes.
> > +    type: boolean
> 
> Same here

the same drop

> 
> > +
> > +  cix,usbphy-syscon:
> > +    $ref: /schemas/types.yaml#/definitions/phandle-array
> > +    items:
> > +      - items:
> > +          - description: phandle to the S5 system controller
> > +          - description: PHY instance index within the system controller
> > +    description:
> > +      Phandle to the system controller used for Type-C plug orientation
> > +      control, followed by the PHY instance index.
> 
> usbphy-syscon feels like handle to itself. This is USB phy, no?

To be precise, it is a USB/DP combo PHY: it uses the Type-C PD controller 
to detect whether a USB device or a DP monitor is attached, and dynamically 
reconfigures the PHY as either a USB PHY or a DP PHY.

Best Regards
Gary
> 
> > +
> > +  ports:
> > +    $ref: /schemas/graph.yaml#/properties/ports
> 
> Best regards,
> Krzysztof
> 
