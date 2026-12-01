Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117713;
	b=C4D6GwiyJH19o1VKpIwT72oTyjdvtB7Fd4iw0W9bzc6bL18rUhpjXssZ9O0AVemYhMGn
	 4CtPHa3d2YXTAVxOjMY0pwBh195Q5Z1h7BLdytlXCBNCvMSFo52NDgqHPrEfB7qhA+orA
	 QfVZr/UKzRwKa9p30EObOeLJUJEgLaqwRiyynWz01eRpIM8V3L7FZzxaO9okPwdY+lLAe
	 nrVUx9iGZrjwi7NlTvmzQD1WgRB/ATmluPPZEyo5UpC8TOjlO13eYizsSYml5p1o0WpVq
	 J/fGPyuUzS/VY6DlPgdvo5i1G3J151AWfMYPOEKc299BGU5kJm7cSRwctp6jjkyxHiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117713;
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
	bh=b4R8B4BYrt5rY36TjHG/3//iUxxZXRmlHbNBVnSVW5Q=;
	b=VaPlQKnwA5lPcsXjHmHfoEf5Bwi3FrcuvxWt6MGJQCPUhz3u3uYi9jLZx7hP0Gkzg9JR
	 Aavpubh7Pr2XLK//ZaBmiigsv33ywy7glqwBW5VJQu0fpuWASfyZFljWPnjlB1gj6UzTw
	 erX9uhKA1eCJ07LUIL+RVguy/3FyCc+GDH2NCURFZ4/etaZ2CIbx/SkkT259shusVV0fx
	 H1fUgry75dcPq8t60GwLBR1RR90c4bM3o/ieuBqdVZx5wt3LOx4K3F0eSnjPS9pLMfTVP
	 b9kzhJCwa7Xaztg6b49iRLGHy98SgQo0RIgA8CutfT0hZe9uEqBb98Tg8g3+3x+6CHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="WkWi/yw+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.0
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011000.outbound.protection.outlook.com [52.101.70.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0877A606A31A;
	Tue,  1 Dec 2026 09:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0877A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WkWi/yw+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J0X35vUfyGU8+XFl1J/AjpvyWc4fZkO1dAH40koVcvBKfPgDaDRHq1HZJx/4UdXrIaAOYZnId/JhVRHrNbqxpWCVgRYW33WMwhpSe26F+5F12sAfhP3bDJgqdRw3bQpaddW0QqPr5KBkTvzyc4Kqt5h4gmS0UpBXyV6NAzBX7ZHEhj+R+ApdZq+f/RgP/8MbEi58A3DTVO7gSj6oncCu7NFV+I/2WMNn3yvGfBus+edZpg3meN1Xx+XiRzeFWXYxPkJqC8ip3RESl6XpE/03Ny0WYt3C7dC1IwxQDwpvoF9FeYVcW8oCZJry+Z/hZtPhZ2hgwpP1m6bEGfk5Ica8Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4R8B4BYrt5rY36TjHG/3//iUxxZXRmlHbNBVnSVW5Q=;
 b=YFmFsfWd5wffM+5HC9JsGxrR/i+chKHxv8dYqZYzIqVw3Xe2dlGMD++iGe1sjTIsOFRk+ILgEU1mnwCgNwsGPS5vk/x6QjgxxdgprNPOpDV6TeF/TcrCRtF0adWlhMiuCPvxVpRFzBPwZA4PNN2sCqat2ulinmZzhi8iLweNrnIgGX4Eq9gBx4R55uGx9UMjDc5fxckCq+RYh+WQj9JCWtIXuuXlzloViwWL6wicOO3HZZB4umk8ld3LQvoH68yic4bt/a2bWkYouv9J8/mh0GzWZkAgJlPlrUgpfdINtEPURlbKaRtxYXF1bK7kUIzQMrYIblmoiAFv9zzE+DdSuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=posteo.net smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4R8B4BYrt5rY36TjHG/3//iUxxZXRmlHbNBVnSVW5Q=;
 b=WkWi/yw+Zco7qOsm3DZcq+5hC20kYh4LNFyjTyd2d9bwSzS2Uce7zzzKswpDx7zHj83PKb7gdh9zGLc+tNQFUQ9RnYyJQDleGpJBy2eoTXvjT9fCUHlWq4QpZbvo01ekvgmeZt28fN1+xYQrfq48TrUUiq0O4S/0szpAPfF9pq0SvG6ZcXqCEEVyIXzM9Uuz96wm4Fs1mI2A5ncqKr5hJqoyeia0J35k3IlDaAFzp9JwMMQn4kJIi+FE3fhWhnTApg3O6Y0POjdvjTlgEn2cSB7PjugeknR1hnqbExHhg/ocF6y18wPjrIB3PdBwIknDjQNVneKnPS3hcifxKcXgXQ==
Received: from GVZP280CA0046.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:273::17)
 by ZR6PR10MB952528.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:910:e8::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:35:08 +0000
Received: from CPH1EPF0000051A.eurprd04.prod.outlook.com
 (2603:10a6:150:273:cafe::76) by GVZP280CA0046.outlook.office365.com
 (2603:10a6:150:273::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.14 via Frontend Transport; Tue, 1
 Dec 2026 09:35:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051A.mail.protection.outlook.com (10.167.241.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:35:07 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:36:26 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 10:35:06 +0100
Message-ID: <506dd11d-0382-4207-9aa2-cf895de4e40c@foss.st.com>
Date: Tue, 1 Dec 2026 10:34:37 +0100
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
Subject: Re: [PATCH v2] arm64: dts: st: add thermal zones on stm32mp251
To: Mateusz Nowicki <mateusz.nowicki@posteo.net>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>
CC: Valentin Caron <valentin.caron@foss.st.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Amelie DELAUNAY <amelie.delaunay@foss.st.com>
References: <20261009093709.19907-1-mateusz.nowicki@posteo.net>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261009093709.19907-1-mateusz.nowicki@posteo.net>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051A:EE_|ZR6PR10MB952528:EE_
X-MS-Office365-Filtering-Correlation-Id: 37fd0263-b5cd-42c8-68bd-08df4f8e6350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|13003099007|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	E1jBFtVQ+aKLzB7urmIeqYcGBJDu2BIw0FeN7hkxzcLpPWGRKNlGEXeBM1NqpTuKRhTWs/MSfVSTvxO8b5mT7B9Rp0cDkjw0i8mLqirXrL1tZo5gSVPLm9pUB+iL8lyggTkiKsYKr28Ozn4zT+JjCM4/yWO/Wx3R6qUutGKmEI34vq5WYNzDTy44m7lQkYnXGZzyGCqEKNs5KIeceA1ECRPAHp0ZyrEYhnrDjeZG2Tua/rDAucNGYrvs7BpRINna1Xst2I5Hp1aa8+WpVMqh1eVQk76EVqpdAX4QLGBrtGt12fEyVRzlwxIbLTuDR0nlurMx9lgRMvzMc6ZhbdtejiQWhP7oh11QA80AfRzy4o5H0s0VQLo2ml7zYsqe1klNSBuqa3BG7DOxZ8OmlbQFczKdIirvyOUTSjU/N0iGzC3pRPlGi7m6jzrZERIWlbUsINRlFgp3+JECgP/AdaWnAxXoYeCE9RFDe/TSTWQLSBZyP8SKiwGPnsYth1uAD+QVkulfe69ucaSHor4zUvWWhvijnfyWXcKQuNw0Jg7cCeBg9gtb6SuQTWJSX+cXjI3TyWVjpWrMp9nHK1Qz2IX1ZuRClokeXWAFjBBDGjXPhwd413bPNeV2yI6kKviTAyNTmee2P9/47g1e1UDT0BBAmVVMB3Ltiw4E48wCyEM+c5c=
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	m/gvausxvdo5LXpMG6QSW+EVtdD7m5B6R7fL98b3hNp/u0OHe8PVMI4lM3Hi6On4/5acefavp8wLHRehVa1S3T4MrhXogiq0H+mGW0HjZTW55i+xOhgPiJvu8rK/0vY5/MM+FEc5UEoZOHWOSTN/7YC9R3vllq2X+BeEPBwJAHjy0jwhydCWtli8o5VabD7j1fFudFHE+nUOJJTEAw80VItqcV/AqWvndcHaJJY1lCzlHvImiHPD742h2ClTAFCdVCTABMvjaqnKrDbuvH7Ha5EvU8Khdb528o5cVeziwl+6azd8pZw+my8lyUUod66pLGXr9UGIEa5NjIu3s095BER9aHNWh3/uNM52msr+CvOAHLnNqQr6qLQvAy3sdHjM8sR3kcznhkO8MPzMPTWKAqkitVB6/EuwZgLCnjosvQVgmvwgrW0lUJ4T4LzJ0A7G
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:35:07.9075
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37fd0263-b5cd-42c8-68bd-08df4f8e6350
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051A.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR10MB952528

Hi,

On 10/9/26 11:37, Mateusz Nowicki wrote:
> Add a CPU and a SoC thermal zone for the two DTS sensors. The sensors
> have no interrupt, so both zones are polled.
>
> Each zone has a critical trip point at 122 C (Tj max 125 C minus
> 3 C sensor tolerance).
>
> Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
> ---
> Changes in v2:
> - Set critical trip to 122 C with 1 C hysteresis (Tj max minus sensor
>    tolerance), as suggested by Patrick
> - Add polling-delay-passive, the sensors have no interrupt
>
> Link to v1: https://lore.kernel.org/r/20261004121200.64034-1-mateusz.nowicki@posteo.net/
>
>   arch/arm64/boot/dts/st/stm32mp251.dtsi | 30 ++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
>
[...]

Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick

