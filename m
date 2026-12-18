Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634418;
	b=3KAvP27u/aQya3C/hx3XmO6RF5LPdtl/LxWZu/nGiCyxM6CrLt3vHatOk3BH3/9Rt1Uz
	 z0AGvJ79/OEEDpJGB2TA+EIguFYSGcPI7OMFz8/9Getl6sYdqz7NMxjg/fI4N9SoJl+Et
	 zUVoGQo+xt2n6eXDCHW2GeTytjWyGJ581cBR/uUc0ufMOV4+VI7DkQjbjQSNQszNwu++n
	 eaOA+XY1zfHL8bCFHYVCd4fzK6Tc8lV09OdaWvt0dcsAVVnGoVWvdX3bzTFoV/6BzmehR
	 Tcc2zegH1Gt24k6O88FLupIhrvphMjyCVfnM/apS8hvxlpeFlbLU7O9Wa9MHHAwvyxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634418;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=orFxRdQLRqCLfG+qfYYY/Bi87pJVuGda7n9F6jVgm2U=;
	b=bNrFFngz2zoTpBKuqsN2kcaiwo23OIXEaL1yymKJ+hikoPtv/yZWt4E9Hu/TVW645cXK
	 L8nnaWfq2MUUc+cDcLElUjk9EV2Ju8JOdqlEWNsEaaZEiFtAQGWejjWDgzVBUsBrzJajc
	 UsKQu25nP8av26qt9S5SrY5Izi9Gjt1EPYc4DFFYMtpTypWw4XWr9cfTKl2yCv1z3NlDQ
	 juCVhI1I2aAe9Rdkj4O6/jW+cqdn4QnJMX5da+mSciz4IoBiLDruMvO+0j6Xlnl1hTV74
	 4BJyh5QESrBHKLhPv03aCSqhtNbDlg4xzgD4KFdEgvAJNWif4BHVGcjjcAeARiMwmZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=g+3JkZDx;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=XgC+rlvi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E1A606A32D;
	Fri, 18 Dec 2026 22:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=g+3JkZDx;
	dkim=pass (2048-bit key, unprotected) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=XgC+rlvi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=orFxRdQLRqCLfG+qfYYY/Bi87pJVuGda7n9F6jVgm2U=;
 b=g+3JkZDxM6gxNHqv/JcT1V4mBeUPY3yJqAMrW0ePLCGHwKqtl6W8LJu39nWOKt7kh1iOxLHNVYdN6tAnJkJVUCoMip7BwyOeJvzvAbc193FhrSoCoHTzA3P3G1JTDuoHyLKaHLLUKt+L3ESPD5Nmju73SjEoXm8kjHTDiR/2M+4vk1PDZJ/ulU0hPpPwulrozy21tXvXkNmiPYB1mtAdXAhDHolc8XnKLtkyil917t9RH+TkxLZMHMenqZKR3BrsGSgmpBnFXTCinHuxRjZBiHy2tTd2d9CqHSmdJSfsjMGT4RCfR7szsXcoPhsRLmOKJylD89F32sC3xi3dTiL4RA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022089.outbound.protection.outlook.com [52.101.43.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id C6A9D10006E;
	Fri, 18 Dec 2026 22:53:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m9nEoJQFU/c6SBxPRZuOWKg70TPZh6GuN6KWgNHU48lfmntBSiNAQKewm84bsD21q0lJHQTvac5Sk3n7c6ostLxh6tGh8659bM1r9ruyFl08wGNoir1jD3TN+/8H523cNtb86hyIuTazjhRGhFUUDLJuUFr2LFha/7FgAAGijAIVd/KMjJn5Ty+rEbgWS7XHUt6tSBGAIDyX+lQIhqrMCkY6xENBxbOEMsogvZJGAHJ1vfBhEqimlrLSX0nUHuBKUTTmZsaxwYE0zJ2znClANWQwbMpTrTgQnuH+ENBFv4Ks6/25AxdR2oHZZRZY5DTYv0x1kYnvBNXqR7dnlGdzTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=orFxRdQLRqCLfG+qfYYY/Bi87pJVuGda7n9F6jVgm2U=;
 b=LXDJZJrd0Ah2fGgWR3clehhhC+6/ksrnS4j0EUbzgekUhgyYWtwGSicnONpZH62iouOx0Sp+OGzQyTtCXhBwxeIRRqiNJKONho1+ck1a+Zv2L3iQ/xav8dRLZD7I2D8Kyov7atguEyQvH74MGTxIEVVJLUBzMnd5AvrxAZVNG3FhQ7MPzzzlaRntfL3ceSKGRJXpvsiUMicGmYmYdzWJ7UJBX3nLND+lMGgZUYaJqZneac9Tu+bB42ToEpJxlppnLVIFtTsUn/WBy5rCxYAJFgINSIabDtfB7/8ZeFymFZZy8lC30MBlv5+1WkzTPwsGTacFOMFAVUqeHWf7iCcp9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=orFxRdQLRqCLfG+qfYYY/Bi87pJVuGda7n9F6jVgm2U=;
 b=XgC+rlvi+mpphlHxTAr8gspz0hG0N9PWi0LhIp8FiShv5pmtYjiIxRCMY3ZCQ5FomxjU9Qy95HbtS1oUFbF+uE2OddxmV3cCjKqOm3pM2mnSJW+kvjVW/tvTazUAP6mipZOnT9m6ChhH97VWLjyuK+aVCF+lSV4uO9HNSFavOKGr4E9EvbQ3dAMB85sdlwjxyI+srN3r1XmmfL4aETf8axO1qTQ5RQ4nhwSqD/is5kEyHcbtqLfEt2MGcs2AuAuVkrCkF7C9YPhHRYJS74KcWpTNCZoCwe+dcY7qPk7kbMvm/V8O8VKQbvzzgp8OJTWXtd0D3iPPtoS7nXB2iVT42g==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:30 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:30 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v18 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Topic: [PATCH net-next v18 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Index: AQHdicHFB6Zo2Kn3gUuVHULhM3nNYbdaKgmAgAlHmgA=
Date: Fri, 18 Dec 2026 22:53:30 +0000
Message-ID: <20261218225328.60623-1-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-2-arouhi@sitime.com>
 <179712424376.3136.8343441166266380413@kernel.org>
In-Reply-To: <179712424376.3136.8343441166266380413@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: 01028222-4ec7-4b2d-36b9-08df5d59bc32
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|6133799003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 EwSfaIccBBZYrZTNZ4pMNsWOLlveCradT08nABt0BgCdHEE1pPibwiIOli9xgxBut+X4yd1BdOL86ML40SNMBEiNUpyTwDi3tBsRmfF7ouL7SUy0TpRcxpWSKeKTi8Bvwq3JmQ5AZk9EJ+dFTJ/159pS9fEo1z2RNkKtiqH+ZETgeuBgnzbtIezs0WP+z7E91795OD3KxYCzujYMl8+IePxKZNyPmajIJCaBtuGh10xcY8QdXgWtcR3YTtH3LhUx7cFlXjEMtEBlpdLVOXE+NP+h+n9VQO74UQDc80O9h90GaNW9GCJxAvAkjt4DiklIJkusacMGoXYfc7m2qrkEwB7YMcJNgnMyRcbiZUNImBOYc3Fw+NuyIKG0ROuIsoxM14LjhMq92DaNsZ2NYeW9gc3o0A1GgI8hv42faoRxXvQcpgtexcA5ykIEZKm3+OmhGUiipA3gXx4UteI36+jlmI/K4tsOEh/wXHQ8qYhxJhKFh2WgMa9gG8LTD0el2LXJG++Ln95eEwUo+UBe98aDLcS3NiTF+maxD96sp8BCn1TY3cYLlAWImJWbv3jYFm3FeamwNyjGyO8QaIA3XmXJkOevLO0JvyU4cBhV3ryjBMEremkEsOE1yQG9R4HgWdUEj3pH403mOfiWpLkm/BE3hoHGTvAjlc+9J7js+cMVSilF2g3VHRUTqPEu/J+d1nT8nnvyOFqpRPl8uaU8l7r/G9n3GeGeERD7BsxHABgXYsA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?NkF4L+D5ZM35Mgadnr1eKs/p2lFYnxVAanzWFELxJOd8tlJF1niUFLOzWp?=
 =?iso-8859-1?Q?9JEzUrk/IKdyA2fuXA9QVJomhF16UCqXuEcDy7P2fOWklQz6mr0/UH2yz4?=
 =?iso-8859-1?Q?5Ma/2j3xuwZJ1US665xM8D4U/GaL57YN3Esn/CM+ZJD3tmRtjPUJmVQoRF?=
 =?iso-8859-1?Q?blVePbS+thkC3wzM4Y9jJXdqiRWChDh4wSrs3UEjdyRPJTpYVK8tN+mwa5?=
 =?iso-8859-1?Q?3H5+O6yERJxBOtEacsZ72VJ+MXNqu/ucCu0qajy1sh89mV+6ZOQkQrlgRN?=
 =?iso-8859-1?Q?3Ajhb6tImyQCa3n3pir9s+UyFXZJ6UNv/FifBysra/SMnenNURHmRY7hPK?=
 =?iso-8859-1?Q?hRfW/sCtl23u+8/94xyh7xQjC4T+3S28Xip7pTNOw65ejVJjQBu2dp3OLI?=
 =?iso-8859-1?Q?Gl45RuMLn1XLgV2cJEFJwKhHL0GuI++Ev1gIzhRsObD19ETWvvuKqiJNVC?=
 =?iso-8859-1?Q?nJk9TGNCSRC91XWcKPp1wOidRdaQAfakIslomRFk7SR8yuEJduxsDSHNiu?=
 =?iso-8859-1?Q?2UjqKwJrGuSYas3+HmhYGioDAhbVeGz49xb0pxQEn/HGNujZkdppqa774t?=
 =?iso-8859-1?Q?VQwWuAc1ftliFtlfNtD+bweD852sfM+9wEbDHrjt/z6CdgCiZPGXvhpeeG?=
 =?iso-8859-1?Q?68TLK9k2jm0WhKivgLkrO0Lrpeo80B2tj4xWa6RCbC5Xf+9FtwkTmr4jZU?=
 =?iso-8859-1?Q?hc62+nrdtlYIHCi63IxCHvolxD8eW27EJ5k3eTmJY1QfLjcm8nTIBb8TKH?=
 =?iso-8859-1?Q?jfkyJa5HjhgyP8Wfsn6f1EVYH9xf4DN+LRPt7rG74cRvoQ1f8LdSwQm9fx?=
 =?iso-8859-1?Q?vhA6MToAFMj2aqhOQzLpXqvvqzstA/BRI33cSxAzGKxpJhsY3F5BthykEz?=
 =?iso-8859-1?Q?RBr4X2KG0AS5ZRiQ3Wb5WKD/epfI5CFBB5sj8U4MRQLxZ3fztEyC7truwn?=
 =?iso-8859-1?Q?CtI9PxhfMe4djkkw/b04VgogqgV3jGSvL0y02J1iKjx+EeZjZ0YwDmpb3K?=
 =?iso-8859-1?Q?wrnP+amGJcJNDWPQ0GOj067WJc9BOe4qA6fkh/fRhI/vFClyzlctNjtYYd?=
 =?iso-8859-1?Q?n6PR0KryJtp3dwJdWP0kZiAEmQi6xvbQwqbDOu0O6pa6Hc+DIvKDO8Mks9?=
 =?iso-8859-1?Q?4InBIt3baBEDjkVX4u4eylxkECJgpHeOsDnev7XWqtS31VgTNpmhtun909?=
 =?iso-8859-1?Q?nTiy6m42w7mOBwlAjSiCT/jIwUcwL0ClVn8ON5t9RmM3P1j3xrOAapfrNA?=
 =?iso-8859-1?Q?/fb7sTvp6iMIczLGjm0SMNPvEdJTR620Z0BRWX+kEYyvV9xBMBvg37k1cx?=
 =?iso-8859-1?Q?HKI04WqzBFt3HQ+mTwCfsaJyo0c/9VX3JmRAk8MvMBkmNAO7T+Jc54Z8el?=
 =?iso-8859-1?Q?8jsLINEjZJpakFs18adNmzmSIOJUt/H4643oXZLi/TZTZgPJQz3j/AU9EU?=
 =?iso-8859-1?Q?qeP84VSr51KaSANsjEaseTpitYj9U8oXBtTwaTP33wjymqAYW6t0TOx9CN?=
 =?iso-8859-1?Q?/M5eWIoC1uBpUPbtRpdJtDh3gZ6TA0CZcetdGNkjKf3r3LIdphlxHevRLT?=
 =?iso-8859-1?Q?Q6gzXaZTL/Ay95u7amEU/K9QbOc9xQYBfbH632/di2+IZqIT58wvGs0rIY?=
 =?iso-8859-1?Q?wDw2fDWhqkftVgZI8eeRS5SlETiJCorZiqF581iWaFEv6WK0blLtXhW2xE?=
 =?iso-8859-1?Q?3COfo9Imp760OyZ+lMlelREHHLwqBgaipIvAHctTxFm0EIHA5fkyCQIt+a?=
 =?iso-8859-1?Q?5V7aqSk9waD0LHWJaJBb4Gw1qMmI8fP7taXg70rUvDDsDC?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	IexxYGUAFluEmAi9XamI74eA6BfJJs+lTYm03rpLEmjdsOz9bVeUHGDuO7B860kVO7WDU+Mflud0ZW9fBsL9zuWH9e28IjivxBJFWBNUIy2IZ8ktJfXJtj4b4MODYZnIuQn+CDIfMqkXoqorU8eSjj8XWzFnZ+RY1pgUH2PsadpErJsbTSKYXoRPu2MpwiubnnRLCI38tZ9O4ElPh4oSpdhXykMBNUFHZcwxrT74IpQlJGLTTNsFfar1lD9igKh7fo2N9iTbU0fNY7rdGjJnrvoZk3gKKNblwHujb8gRr04jS+GsTZeyMxgDYt/xZIROCqsrsnQQgPpmmISGeV1Evg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01028222-4ec7-4b2d-36b9-08df5d59bc32
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:30.0328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rKCpLhYLRiew5omJfy0lRyxRVuXlGRVbQK5q/vbQEorWS8IJL94Tjg4KUvIXcZNsdLQr1D9X7zExNJEO86n4NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634414-ZxYr3DBQ2-s5
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634414;ZxYr3DBQ2-s5;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:43 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> >        -=0A=
> >          name: phase-offset=0A=
> >          type: s64=0A=
> > +        doc: |=0A=
> > +          Measured phase difference between the pin and the parent dpl=
l=0A=
> > +          device. Left out when the driver has no measurement for the =
pin.=0A=
>=0A=
> [Severity: Medium]=0A=
> Do the existing in-tree drivers follow this new rule? The core only=0A=
> leaves the attribute out on -ENODATA. zl3073x and ice still return=0A=
> success with a placeholder zero for inputs they don't measure, and this=
=0A=
> patch doesn't change them.=0A=
>=0A=
> In drivers/dpll/zl3073x/dpll.c:zl3073x_dpll_input_pin_phase_offset_get():=
=0A=
>=0A=
> 	if ((!zldpll->phase_monitor && ref_id !=3D conn_id) ||=0A=
> 	    !zl3073x_ref_is_status_ok(ref)) {=0A=
> 		*phase_offset =3D 0;=0A=
> 		return 0;=0A=
> 	}=0A=
>=0A=
> This matches the case in the commit message, "measures the phase offset=
=0A=
> only on the input its PLL tracks".=0A=
>=0A=
> In drivers/net/ethernet/intel/ice/ice_dpll.c:ice_dpll_phase_offset_get(),=
=0A=
> an input that is not active, with phase_offset_monitor_period =3D=3D 0, e=
nds=0A=
> up here:=0A=
>=0A=
> 	else=0A=
> 		*phase_offset =3D 0;=0A=
> 	mutex_unlock(&pf->dplls.lock);=0A=
>=0A=
> 	return 0;=0A=
>=0A=
> For phase adjust, zl3073x_dpll_input_pin_phase_adjust_get()=0A=
> sign-extends a phase_comp that can be 48 bits wide and then does this=0A=
> without a range check:=0A=
>=0A=
> 	*phase_adjust =3D (s32)-phase_comp;=0A=
>=0A=
> A delay outside the s32 range is truncated here rather than reported as=
=0A=
> "no value", which is what the commit message describes for that case.=0A=
>=0A=
> The spec now says the attribute is "Left out when the driver has no=0A=
> measurement for the pin". Userspace written against it will read=0A=
> DPLL_A_PIN_PHASE_OFFSET=3D0 from these drivers as a real measurement. Tha=
t=0A=
> is the problem the commit message points out: "a zero cannot be told=0A=
> from a measurement".=0A=
>=0A=
> Could the docs say instead that leaving the attribute out is optional,=0A=
> and that a zero from some drivers may still mean "not measured"? The=0A=
> other option is to convert zl3073x and ice to return -ENODATA. That=0A=
> changes what those drivers expose through the uAPI, so it may need its=0A=
> own justification.=0A=
>=0A=
> The same rule appears in the dpll.rst additions and in the new comments=
=0A=
> in struct dpll_pin_ops. In this series, the callbacks that return=0A=
> -ENODATA are the sit9531x ones added by the later commits "dpll:=0A=
> sit9531x: add support to get phase offset on the connected input" and=0A=
> "dpll: sit9531x: add support to adjust output phase".=0A=
=0A=
v19 says that a driver may leave the attributes out, and that zl3073x=0A=
and ice still report 0 for an input they do not measure. Converting them=0A=
would change what they expose, so this series leaves them as they are.=0A=
