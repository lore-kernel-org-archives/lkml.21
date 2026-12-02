Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796207386;
	b=zR+N+Xr4XrKGnjbbLPWj0VMTWNOSGx3Wwg9mCMWCwrv+UhVWWQPzCvwPETJkCssEREcu
	 iO3elnEJ56ceV8QuWJxSWNNWJbujoKgzbQt4PfoSxKcNVydNSEDdT8vE5qOpwIQ/afifS
	 LGE+vIbsu8RNHiAb/z5z5MOtJ1OmXAVO3TNCipmuSsCvZKmACpTNQjKobdKaJzYtDGw5h
	 CvKY43paiIP0tLkER1uelMb01miXpYCeP7ckLCCR10yYpHCD6W3qGmpvG8et2xYEeOrDo
	 FYQmmz/wDalbXFJMslGNpaVYisAJzmPauekNypDVg8riWlAe8LZzMFVsJG/jIRrtj+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=1xDSYSw+DzwNhFLt3pznrX++xgQWpTmmtqhcg6e90HU=;
	b=iJTcq5IFAU0zhYhMkw9Wb6vJm29/Qv/va/ja0ReY6gIy7DrJwkusEUZornA0TusWXwLj
	 u7uxN+tsr97A4XItUqAMwQcY0aIOy4k55Vp+X5No2GNRUkjum0A4d5U+eogD9CAAqHjpc
	 UTR4czTpLr5mIA4O4q/2SJ0LV0/uvyRo+lWw54KkrObZyOMED6M9lV6G3mbuNb+tI2pyA
	 LymythuVhansolbqqFaL0zJb9V5yyl4OIHwpSntT3Znj+KQqGuOEjMV7qvscisJdO51jD
	 niOLTamBtrFUa7GsWm6mlDMRouU3lSfSFswpiD2HPZB4DJ/V3y2YrLhBlSZwjxgVUcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YzKgaLsY;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="dXZi/91h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14034606A32F;
	Wed,  2 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14034606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=YzKgaLsY;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=dXZi/91h
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B29C5cZ151092;
	Wed, 2 Dec 2026 04:29:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=1xDSYSw+DzwNhFLt3p
	znrX++xgQWpTmmtqhcg6e90HU=; b=YzKgaLsYzP4n9Qyxw5DmhidcWRn2u+NGns
	PxxrsOIfOB82/fEDaMhVkqkqHw32LCVfb2bFegXbMwRRT4FbkTA2nZzD1+rvyiqk
	AdPeKJ8Ryv5C6sLOj/xGC8M/cx2KZC5SCghAdRdiS0K6jYZuZ3RtwMjrSrx/vANU
	f9ZdCNeyPlceOi0Rfo8G/Zg9/u7Ej+RnmGCxHfxtGJvhWL7ZU+LL2cV1cdyoYDNC
	qwG8Oyfh5RbuELvnC/Tqy1+8wpL3frpfdoB2cc6dVGlu9u2giD+8J3sDdAho74Ww
	RV1MpvZPscNb+RKIf68FK/hUuupdhnA/SblxnKgaWg+erux5vupw==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020141.outbound.protection.outlook.com [52.101.56.141])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fgnj1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 04:29:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CdUpJHTEr6bFA8E9Uex96h+2/xDGGnctfIGIRpJvLnexb32YfOYXt6HC0RENFLrQ0eFEWPidzjVxV63pyVM9I41cUwVmQDRw3esXae24cMZaeV2b3ooBuj49udR/I5p14cCD27t+044M9bWVH7zocyy566xLXV+n7iwoSYzEsNROHGxCAW9JZHh7pFIhjjAY86mogbVyFkRnDQ7xgbF8Bd0ToKJSmGrb3yqHUu7qb6LdS1cLwmxPxjMo9Od/+7gJJ9zpnfYNtCvsj+MQ0uNF360jxkfUFFzt9UChcWRPQKf/fP3dYxqLlU7dVsS67gKrcehntS8ptgGGITIGEHWV+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1xDSYSw+DzwNhFLt3pznrX++xgQWpTmmtqhcg6e90HU=;
 b=KYrsNUQGEyLl1ytN8yfN9AU4Mm4/Ymj7slCT15qVKGHKfmteYgUVHUI79K9Xs7ahrfgtHQ/FWtnKzaAnVN7NjEK+9pMUo6q9JpSIdZ4RC+imkLrEIGXhKBZnTZsRcyE7jEMPFV54y3oNFzYI8xPLLFYnsvm2gw6lvWZ0eMIxC0IZLRAeaUT+avTPYdRlDxEtoT+qYCZeofYYEG2MvbEjZvdDnbj15J2MrtrKKGOwNDNfNLU9PqTqZZRQIMRFBjUK2peEo09eRqFYxMglD1MegUBq1B124WPoD7RwNM/z98WrJQqoE6CjEuxSGokpLJet0cFiRjPXxA/tIBdr8mbdLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=kernel.org
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1xDSYSw+DzwNhFLt3pznrX++xgQWpTmmtqhcg6e90HU=;
 b=dXZi/91hUXCMr25F0k+LcpF9s/a6kqqSDzFmjgr6RSJUx837TAX6t4dPSIp2bvqLjTaFA0dC6H7wVL7SINUXNwxdRDgCvrVkNTUWThxYLS+WKvgsUG510auz8LQ0pFXKu3Z957apD9d1Q5mCgK95abnDLY+XDLsV6tPZmcXIhsQ=
Received: from BY1P220CA0048.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59e::6)
 by IA1PR19MB6156.namprd19.prod.outlook.com (2603:10b6:208:3d4::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:29:20 +0000
Received: from MWH0EPF000C618B.namprd02.prod.outlook.com
 (2603:10b6:a03:59e:cafe::98) by BY1P220CA0048.outlook.office365.com
 (2603:10b6:a03:59e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:29:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MWH0EPF000C618B.mail.protection.outlook.com (10.167.249.123) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:29:17 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 782A4406542;
	Wed,  2 Dec 2026 10:29:15 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 5A26682024C;
	Wed,  2 Dec 2026 10:29:15 +0000 (UTC)
Date: Wed, 2 Dec 2026 10:29:14 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Lee Jones <lee@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the mfd tree
Message-ID: <aw/y+kbHoOuy+3Ij@opensource.cirrus.com>
References: <aw2slK54CQgbSUcL@sirena.org.uk>
 <aw2uWq9dmiJoIb+x@opensource.cirrus.com>
 <20261201110948.GK90630@joneslee-mac.roam.internal>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201110948.GK90630@joneslee-mac.roam.internal>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618B:EE_|IA1PR19MB6156:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a93615d-e698-49bc-6df6-08df505f1eb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|61400799027|36860700016|23010399003|82310400026|16102099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261021135927099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003|18002099003;
X-Microsoft-Antispam-Message-Info:
	FwcVmRXbzVGtdpDHh4T2A2gSVQ8Fkqr4EUVfzPaT7OTMknpKmJYumPj4hzhvEZDnw2dRmYJDDWBV23N/fGfXtDGpYmcCHMYS+OhcWslsZSWCvFQ5rDaC/vDrrXvew1WgOh8TN4PdjdJuZaezVdYARmxMGnfoV8nQNYWwUnNUia9tgpAyQM9EiQh6JzAz3cWiKLyMz92J/M+xmbo70FLkVelTTkFexWOPYv2kc1SMyayPOv6/nN/WVY8fpB8R0TDVJ5ANU5cGel4NV01oVNoLM4a1J41sbgsMrMJW6bcxl59P4eIOmkVVUxGHAVMVR3KTatNRTXyDUvfP7TB7twCOlTYP0sl+4gEdp9qE8wcNuE8Y12AqDGiVWQCzEMeN9n7026rPyljuhYblDIdU581arWRzqsTPJiNc4dpHkrr6xJuzi9MBDzcm07nr0m1Jr0VL4F/0yWcPCATBJooSOxdq/Bitk4Ktsf27/2zKCFNieereMFhMYcHtbR5ptrlBynjGeGUHmyj8sxtt03PFmgrmM5Kp3lrWWmZ44+5X+mxK6bFrFwGiIkrpjIT+ODnHkNj+7IeOYSK1s8KsOSmEAWKae2mHo7IcbF6sHPLObFyDyvujuOk1BTybBusD/PZeR+bW4WKhi3pTu8UyoFDSMflE0A==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(61400799027)(36860700016)(23010399003)(82310400026)(16102099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021135927099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CDQ/bbbj1Tkra3cqgRSe7jUPURZVG+RSmRzakU/Zbrc173nonlFy26mjFNbG762SQZmehSjaitwG8jwgUVyh2x3PmNwe79vN70e7BX6Bh+CJrP8a7qiSrNfHVGwMpkg4ETVaHCsOX1DsC5cQ3Av54RulntFeKfuH3J2SSEsyZfsnsAyOIRgbCsu/optOFqXOH9AsOVEH8ujOKOYzbPENuZt2RE1I347LqXkJYYPGCEotEyt28JCXTpf3p5ZlWl9NP1OgjUv6Q83eO+0Pfcso275pSXX3rs53tfQyxi12ZnfuabyA8gzG2nO19xLc96t5t/XiXPBLc4oAu2wEsmWV44fDn59Ttu3hVVMStNwv6f3ng61g3LBNWTVPwF1cxebZR3hATrqW78pmbHBdvcyohvn524JWZNFi8jKVzUm7Kr3NDE1Aa6GCpcTg2eLSn/dT
X-Exchange-RoutingPolicyChecked:
	IDqMJtW9LKeRRhLSXf1PfbZJSLRz/DcF3RCpzCJaSM0mm6B2MzpJaSYhHn1MAs115jvNZfDg09uv7bT76ekrqNqq8LwZGORHHBTJQB/WaGXeUlL9ph/OtYVRgHi8x2NXeQNkxX9uswybwkRRFaveC60cUU8AQRdLb5CHblpSlnrQD73h8JA4+i3lUF1UEFGLHpPEMRFJLxJ7rw69swQk56andnWt5BtAQ6pJt9ZMQso2kt5AEJbNsEFe2vIHC+Im9EXQIQfzfeX0n9bIT6DbNlDSrr4qPk/ueN9YGnVBw2Yq55JTVCTLPrfD3UfLA7PG3X2HHRhYd62RL7DIfW1z8w==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:29:17.4206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a93615d-e698-49bc-6df6-08df505f1eb9
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MWH0EPF000C618B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR19MB6156
X-Proofpoint-GUID: cwnhuqc-bhYkNwC5bFs4PiUX3VN7HPu_
X-Proofpoint-ORIG-GUID: cwnhuqc-bhYkNwC5bFs4PiUX3VN7HPu_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4Sim7T2YWZdH
 VqFSp2Xv/JVwY6Gg3JjKd91qEo6teAaeVFlsBR86bRasyKuI9NQtdt4CIcGZ9ufkx6YjhN7FUnO
 +ar4amlXgf7BIhKMAzzmZpCPf9P/2O0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX6DdJqqrZ8UWi
 /HqpM/NvNdwJtBneKRRd2vuJfJm3YWlm0NUVcHJCKc8G8WnPh1f/iFJHyH6a22UrdSb9Sf4YPKC
 iErpZDMPNGNksBauHuP1JSGdsnMlq1bK/iaGz9hKwYV3u0gYI0SxKDGt0EEpjXEa8U+6R58zFyD
 1D/yMwVyVuOuYLhWk++OvJvKZhwz1IwpDWnj2U2t50WB83plF6egfCv5lo4wtsm/XynQz3R6fYt
 WHxbFgc0VwZm6gtxxC2rv8Pi/rjIkzG/FRmNeU5UFNJrYu1jCdlUvtj6VTNdJJtYRNLtb5w93KR
 FKZJTieJMJANO6MPajbAvdW4upsrUPYG5GohutxFZAjPY6LPj0A9SxJ87filL1yOPu74Jfu23At
 Zv97br8u0SFPk27FQoMBg5QJKqXfFddlJRciA4aocYkrNIwb813JxnikWX+FA1+knoQBFhwEnxe
 qq0zDd7FlZdctKDQa0w==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b0ff303 cx=c_pps
 a=8dnTEL0w31pCL/ZHUAqC1A==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=PAhghz-DkSP4g1UZmBoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 01, 2026 at 11:09:48AM +0000, Lee Jones wrote:
> On Mon, 30 Nov 2026, Charles Keepax wrote:
> 
> > On Mon, Nov 30, 2026 at 05:04:20PM +0000, Mark Brown wrote:
> > > Hi all,
> > > 
> > > After merging the mfd tree, today's linux-next build (x86_64 allmodconfig)
> > > failed like this:
> > > 
> > > /tmp/next/build/drivers/mfd/cs42l43.c:546:2: error: call to undeclared function 'sdw_slave_signal_unattach'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> > >   546 |         sdw_slave_signal_unattach(cs42l43->sdw);
> > >       |         ^
> > > 1 error generated.
> > > 
> > > Caused by commit
> > > 
> > >    54b3632c8ec08 (mfd: cs42l43: Move to core detach helper)
> > > 
> > > I have used the tree from next-20261127 instead.
> > 
> > Apologies for this, the problem is these patches the second was
> > has accidentally been applied without the first one:
> > 
> > https://lore.kernel.org/linux-sound/awmzK+KuE84o7IPJ@opensource.cirrus.com/
> > 
> > Hopefully Lee can apply the first one soon, it has the appropriate
> > ACKs so it should be fine to apply.
> 
> My inbox is full of build failures for this one.

Indeed, both patches did need to go together, as previously
noted.

> I have removed it for now, and will follow-up with a PR later in the week.

It would probably be slightly more helpful to just pull in the
SoundWire patch. Vinod said he was happy with you doing so back
in October:

https://lore.kernel.org/linux-sound/asC1kM-aOjl0GYYx@parshuram/

The patch is acked by him and reviewed by Pierre.

The patch series has also been hanging around since July, with
only changes to comments. So it would be really nice to get it
actually closed out.

That said if you do want to revert, I guess 5 months of trying to
merge them as a series is probably enough. Its probably just
best if I split the series up and we can merge the soundwire one
through Vinod's tree and come back to the MFD bit when that has
made it to mainline.

Thanks,
Charles
