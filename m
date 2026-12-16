Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797397824;
	b=g3xqD4NGD6Zx4qrZUGvJeg2IuPjk9ddJu1HGSpum4jC7pjBRUnL2YinudV4zCyCRcQKA
	 ptIn2Y39gCdBAGLjYOSoK6YCWmUjoKVtveGLu284aZ7KSRb2XbaHiZr9igpKALQGFguZn
	 7dnVeX8BfsiRj4qkuuv2kKRvYse2gDSkTyRMRSbZEeFNF0Oc+Rl+0M381N2+d7iYVIWem
	 8z1NWo1ty9XuFnKc/q4KR5WdPbjJMsu0Z+7IJLJFZEgcDQYO34iCeNPzGyigTaObx1fDX
	 y9L7e8Esm9pHXAxD51n7Ajo015nN6p1go88UlNya1MCr1fyRqOckTwZnWFCSbY3XWyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xXxICT2wQuwEpAvfr7C5Acvb3DwmOgJd1Mc58nMwPvU=;
	b=5lSkr9kpycmqXesGd3N7iiTekcz+ZvO88vPKbPhfh829gGugY0J1JheuB8C4dHinaQdn
	 xgSYQXOR3LMfRk00A7KUjoIq4hL7m9+IRPvheRHuj6gybtHBSngl+pJp09blTUWjaieET
	 610e1z0YhwAR3edAI50ARGt6SIueAdhmIZI7T3cbkdnnykPsQUbx1YBh0wfExIVmkB3qx
	 57NSqF6oOIAxDWzSYKUFkhnNV3AWEqNQUPRA2xfLgL/99DpoptLH4j5lcL5XHp0+MOQ2Y
	 Lsw3Z79ZxYKLleHTVsQerr3Gz2LaAYx5HSJM7HeIMM05MM7pi9j+Ad0jtdjeQAoF+EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NLI+jm3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.49
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010049.outbound.protection.outlook.com [52.101.56.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B642606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B642606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NLI+jm3W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LGmAdc0n8jyikKBgPB8DHm88jUNzyIvw0CCs1vY2h83GPzoua6R7cxTngUuGeFsGuIzsxrEaFr/izdrDwIdhfXAFAB9YnfJRDiSaWvTObLthiy0/vwWI9szXA5c38jmvyaL9h9ymR2RwDduKIYJI0Ec3jsX3+qL3CxQRumdhpBQWuC43UwmE+OiyMReumKqeQX9ihzC8x/PpHsWj1059dUuZffeuW2OTQ/e9j7ZfDqgw+ArEDQrX3sRl3c3pRtp/WYti3yhWZTPnbWbJoS2+2hy1ZRaqWQaIJNxe0ZDuNRY4WRlBksOQulUbavu/2tNGbln2Wkm+mFTOvjfcignrTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xXxICT2wQuwEpAvfr7C5Acvb3DwmOgJd1Mc58nMwPvU=;
 b=wWSKGlUF71B+FbQRczlOh9LoyHKq03nlxCXOHVDTE/QgG2+uCrlCZKPHKynAi0ZDuFqkBkOi3k1DGk3ARKDUTGCH9aPpilb6Exqmv8nF3qcokxHeMi0F/6fm9A6ofETp0PB/nOs7YBJ6Qa/zq5+GVAfuFqh3PMXcopKJu75ooc6WW/mXlGb5ZVLCqsTtDnXiQTYg1mA0D1xN37nvFgV/+tZdKGHAas6im78D+aJZE8kCULT/HZHBpRx8t0BdiE8H6C8tA6dtJ0CvavKTfMYLLF6mh7GaH7xylYfymZ4RtJ5yjqe3TbrLfUazNtr+1xQjlhFob+ZZfI6XyczU/Kx1vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xXxICT2wQuwEpAvfr7C5Acvb3DwmOgJd1Mc58nMwPvU=;
 b=NLI+jm3WTR0hE81TWi/MrB8MUezthrIi8WFPiGd93VpzMIwCPvq5XRWuSOGQr/dHwTyGiLnRfRJHsBG6CblW9iHWTvLM/44VHVSzyWhHG8/ovWssa4nOR/NoCEJQbxJIdSoBrtVrZpkMa3YosX/dIJUZp4yEP/6puUYaMj7vsvc=
Received: from DS4PR12MB464383.namprd12.prod.outlook.com (2603:10b6:8:506::11)
 by DS5PPF8002542C7.namprd12.prod.outlook.com (2603:10b6:f:fc00::657) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 05:10:15 +0000
Received: from DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57]) by DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:10:14 +0000
From: "Agarwal, Nikhil" <nikhil.agarwal@amd.com>
To: "Gangurde, Abhijit" <abhijit.gangurde@amd.com>, "Gupta, Nipun"
	<Nipun.Gupta@amd.com>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Simek,
 Michal" <michal.simek@amd.com>, "Datta, Shubhrajyoti"
	<shubhrajyoti.datta@amd.com>, "git (AMD-Xilinx)" <git@amd.com>, "Gangurde,
 Abhijit" <abhijit.gangurde@amd.com>
Subject: RE: [PATCH v4 1/1] cdx: register shutdown callback for cdx controller
Thread-Topic: [PATCH v4 1/1] cdx: register shutdown callback for cdx
 controller
Thread-Index: AQHdflVkVlYOwRtNo0W5w4d2+1raZrdfN2Og
Date: Wed, 16 Dec 2026 05:10:14 +0000
Message-ID:
 <DS4PR12MB46438382B9286A7686CCE353079D5E2@DS4PR12MB464383.namprd12.prod.outlook.com>
References: <20261127095417.282425-1-abhijit.gangurde@amd.com>
 <20261127095417.282425-2-abhijit.gangurde@amd.com>
In-Reply-To: <20261127095417.282425-2-abhijit.gangurde@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ActionId=549d8939-ff42-4f7c-a9be-91ddcb10413b;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ContentBits=0;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Enabled=true;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Method=Privileged;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Name=Non-Business
 v26;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SetDate=2026-12-16T04:58:18Z;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR12MB464383:EE_|DS5PPF8002542C7:EE_
x-ms-office365-filtering-correlation-id: cb7580e8-faa3-45ea-9d3f-08df5b32de6e
x-ld-processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|38070700021|22082099003|18002099003|10067099003|261026121527099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 LUTSy75nHIVOKrB4S9HB916D5g++LWHq5O7IiISKs7WJiX8Nrn3gnHCarQqhn6yqxP+iaXOQJJCeCX5pZsgGMhNnglcXvSAN4PuwObxfzJXYpNbINEpD/ADLSTuiFMzvgfn1MMg+vzuRQq5mIZeG03vWSnnpQucOnsanmvk9oOhdz23djHz+7lANIbbCML+uAILTsjY8L5amuoOp9PzHfhV8PzhaYvQ1uIJ9dmt5gYlE4RBkc1sUEHZXir/Fp4XC9ppv0e3PQinn2YaSOi+rrnCJ9Zru9B9msQVyTNp9DzLndwniPteVe8DTWWHa8zMWUA9EXGy6FJjkVzTdbnAS1AWagA8uCqE3pq9WBfRV5w1g4DZj69UnMZbOykdrFzFFjHsluuLsjYoJa1ub/G/w1GvT35h8rRnb2ThwIJ60N+4+IcyXr0yEvv2do9+8xZI3fvZuYcKBPRqBLifSF/JbSHAdfSoWISC6d4UB99Nerz2uwfVDf+rB+tnR8HviJL/yahbSZYeipv/24u3J/vFXgHFbdb+coOvnGENtm2Dm8kugK7wlzXH8SuiCnZwvn8coV+DDTjtFfe1lDUajgtDjd7ou4a62woJ2qLgdB7G1OMgscX8cnJC1Be6CgL+n4rViLM6lmP5Jr84dmbPxtPaQ2hb+91m5k9JVhSI7i36cNPyDTRd8qTDfvS6bndwnUXJnw282zNt10AcCSkUMLg6gZWZLhSkoFzml5qWXsLcb0Eo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB464383.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(38070700021)(22082099003)(18002099003)(10067099003)(261026121527099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?D8IR35WDbPvX4MjabudQl91oSssHlISsWo/9SopRUZvL1IgANm9omrjxZzOC?=
 =?us-ascii?Q?bVORqGc+cX0Rz/C7y4OXq/NpmlnXcV9vPts9aAC8ESwXV0ZaZnIBdnWrbFmI?=
 =?us-ascii?Q?WB3lY3dB6tIPaZZ6Z/ud6tX5Z236SbGy2BzU7PaZuNy8NTwV+lNj572OSI9t?=
 =?us-ascii?Q?s9cAF5enQLrqnb3hodhFMJLrHLhc+FMpRcEuaZ9OuvtLb22dUJzaFDKJO4H/?=
 =?us-ascii?Q?uWW6cEM+Uke7RY1k4lGkY+5S38PrMlVPPdM9tXH6WCuxmGBBNkdpqWPKSzUD?=
 =?us-ascii?Q?MZSA2HCZpNXa26gLuGVoewBJcUcvwNkgnYb5FrTpec8z+c+jsdTq00umkf5V?=
 =?us-ascii?Q?e9Qd0Vn7DY6an7SyDbGU/5Qujz1aS8vKEYBHE162qS7S2EGI3XHkHkCJNuCZ?=
 =?us-ascii?Q?1GU/BLq6vMJ6As5fuq/K56jztswS3GQTn781AjjsEJIjik4jHLf5k0x4fNcn?=
 =?us-ascii?Q?bFnkUaAbKpvhGr2lxAHS0wpJblANFxTZbsb4kR3enDiuRt7qaSAAmCVNfKJE?=
 =?us-ascii?Q?hND2vNRmniJCKMn7VpV5vkqeZYoq0CtgEmpl/QwU7geBBqo/CKZMJ6sPj75K?=
 =?us-ascii?Q?hcCj9vHtVGgRlbB2/T2SzaT5Zji5jphmQbpP9LIAteUdlnSk1DUnqKkNrDsZ?=
 =?us-ascii?Q?AP0XJDtoGHCQMd+D72eOgxaLQWhb+byLaNQkZcreueDQTqVQkWQpQTYFp5Au?=
 =?us-ascii?Q?ikOV1i2BekNW05cSBjEKZTE1J/DUL9lLYJgz7aK10x7Uvwn3rOEJgIQyMfAF?=
 =?us-ascii?Q?BtPmQhB8ooT4EmirWJLtgrmhW2d2OxfXq2+ynGKBBaUqeg0bHVL/5a6EyG/W?=
 =?us-ascii?Q?X6c4XjvFIdoHZ1ZmYeKoZurl9IeTfD4Du7IdzPIVNMubCniXUy2PYpCBsAUt?=
 =?us-ascii?Q?ZNoTPECCr70WD98JcZIX3YpduO+Boc4nxQLmw8CVWuxuhYN9HLwA74XBgIRK?=
 =?us-ascii?Q?j2jMq9T5ODvTwHaHLLX66MvJOuCxvDYU3PFJN64fMgklvRaHwFPQ/QPMuAZT?=
 =?us-ascii?Q?SwI9Du38oe40UFY/KfG9v7sltYSblugtfVXpt+3qJIFHTILdNp2Dnfnb47sY?=
 =?us-ascii?Q?txov7OTSzRRuQdekqLbF0uQKaxuFc7rFtOsloRbvHDgDnUI2kSvRVj6coTFx?=
 =?us-ascii?Q?Cqq0ja5n0iqaCboA+5yxCuKTZ+IhTIXRxxoxKLIVlFgAl+MG1dPixns7ycNT?=
 =?us-ascii?Q?BD/tcdJWLgy7awXuWAZuxycQr+3u/RxK4xF1okZCKV9JTtvxuGq8YU+14/ai?=
 =?us-ascii?Q?KtLdcqKiQoz+13oZzSSXAWZbuuwDrjnHH1iyi0sIHH5cvbSKbdQphYOw7cuj?=
 =?us-ascii?Q?I/DHB/UjmAe82t8p97R6xEfPGTZq3MWPkT3kH928eX/N+QirXqtKlrIZU8oN?=
 =?us-ascii?Q?hMJ5aVwpYRZ9it1ITNHgrDTaN1iTJDi02jj7W+bPnd+WRYHoi1zBTagTjPtw?=
 =?us-ascii?Q?NmuMNvqGI3MUHlAqwUxqIsS2fhKmu1FVkE7Lp2UP8j1i0G7B+XwPvzF3gJcj?=
 =?us-ascii?Q?mchQdVo+XZkAMdDvtvVKws3TCXNUp4Xv+UHLfV6BYlvGClC0crY/Uzl92l7K?=
 =?us-ascii?Q?VNzkeTQFa/jY1QXW+N1uYz0tLoP2OblFKGtilq6aZxz0a73jRKoAgJgpriEl?=
 =?us-ascii?Q?8BA+LnXZy2cbg3shU6VAUphxWx+wfwwDoSm4qHkhmjXgxppeayKKSbJM7319?=
 =?us-ascii?Q?mtjAYe82km7T/WA38Q9bRr+GUO/Uz+BTIQd2ESJ96unk+KoQ?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB464383.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb7580e8-faa3-45ea-9d3f-08df5b32de6e
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:10:14.7751
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /SAlOyV3O4AQvzzGJeW0Y0m5485Az8/fJikQsN9bOXiLzdhBYxRW92yLYAJis5T1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF8002542C7


> -----Original Message-----
> From: Abhijit Gangurde <abhijit.gangurde@amd.com>
> Sent: Friday, November 27, 2026 3:24 PM
> To: Gupta, Nipun <Nipun.Gupta@amd.com>; Agarwal, Nikhil
> <nikhil.agarwal@amd.com>
> Cc: gregkh@linuxfoundation.org; linux-kernel@vger.kernel.org; Simek, Mich=
al
> <michal.simek@amd.com>; Datta, Shubhrajyoti <shubhrajyoti.datta@amd.com>;
> git (AMD-Xilinx) <git@amd.com>; Gangurde, Abhijit
> <abhijit.gangurde@amd.com>; Agarwal, Nikhil <nikhil.agarwal@amd.com>
> Subject: [PATCH v4 1/1] cdx: register shutdown callback for cdx controlle=
r
>=20
> Register shutdown callback for cdx controller platform device to handle g=
raceful
> connection closure of rpmsg transport.
>=20
> Reviewed-by: Nikhil Agarwal <Nikhil.agarwal@amd.com>
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> ---
Hi Greg,

Could you please pick up this patch via char-misc-next for the 7.5-rc1 merg=
e window?

Thanks,
Nikhil
