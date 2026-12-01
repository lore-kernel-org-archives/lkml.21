Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145194;
	b=OB8rux4mRKZVpiQDaLsUFq7a158ybHWlzCf+IJgB2AVPGOlBSsHBY4R9G8xsicjTkQNI
	 MoSRbgmV7ppxo/+Kd6+9l+BRRr9hgdb8rlaXTOPsfrL9GJ1Czd/ZbIMHg/IBVm+gvWk+e
	 Md6VvRNNSpY+yDPTuNWJz5B9OKJmJFlYe+E+XOyB7VNM+N39nrwkS35sMgP0tZexPsv4E
	 EBRYXFogx8vOaQ4AMxnvYhWwlt/DzPd8cCwawOLOxbDtBdhfM568Ro5Rzgs/LyPD6Bfr2
	 Ftxwz25Aost/TF6+f9lFHP5P2lE0z3iDPLuLpvgeKKKkr3nl3wOaPlJ63jwzYTfks+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145194;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IiSIaDjXjiLcbZrHODm/cHJIlTMSzvS3MXgzSfGfobk=;
	b=dcMs81iuPvm3U3jFAfP0fqAPmq5cD6Rpr9b2J57Isg0yXj3D1iJ84IJGeqzrzvmytidI
	 Mu1hyxkXn4WscychU4PSxFZh0vDnLQnJ6caiTxmDNCsitgfdDCYYTVN7J91VKWJd05KsI
	 6uoiVGr5Cz4I559ytB2WbLEojQdbm3aIQ7H+OePaDYk9HsKrecth9UeIQ7CVNaTaEW3MS
	 bZKXkQGASPJqhtxeMHzynZSDSJgoeSyDKrGe2+UnS5WZy02bDxR9Ve70fYaNdWa/vPGkk
	 CQ1bc+v06cF1F+wblLKJBeVelzMrm3tACddk0JunsXlbKx0ElgxBkpudqIvWKX/Zj8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.72
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021072.outbound.protection.outlook.com [40.107.130.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B5F606A320;
	Tue,  1 Dec 2026 17:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B5F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uPBBsHYmlVnzBuylcUGmh9rcKThjIHr6ZpWS1lOZzK581F/pbEs6muUzBwzEiOdLna0WNDKa/NSEQFWAERf4rSlS3qkjzfKrBAHMdvmsSDe9p3YA0fATCjS9wOI3cbKN83YBE2purU9rQW79123619w0dIvfFnP/G9QDeZyT2JwFi9Oe9PAkF8pqQYTej/gbWbAXydL17nR1z2RdEV+PpmMiwcgKyf4ntbF83hHS+Qd7tdTBHTwcGKoehL5C+ssKsqiC/SzmvZz/nRXSlUXD4VW6RBPKxk61rRVmWbJnck6XdLCqLWsD/jCXWeYs/Vw1sqncgtWFDLaB67T/ASzNrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IiSIaDjXjiLcbZrHODm/cHJIlTMSzvS3MXgzSfGfobk=;
 b=sPFHom2xBJzjKfJq51H2slWS7VnCgYA6DFdPE5Bes98mdx0paKqLz9FDdvu7yz7J59Ma+RVyzjDBlBIuvgl8HxkGj+O+rPDogiO1f4wPtHthBUt+tnoxNSnJ/wjac4rIDZGDKwCr3vPf8rLIBU5q9jfOE+L9kCdB9K+wbs8cIeBya/32qajMWH2/yX0iDMYTgfimiDI5gX3BzqCwYYNkFLzvDpa34E2KVgEnZbOesiGqV5FFHinva5K4E5uAKJ7NDIOOhM7G/soWK/iJH9SwCWcwrqgnsW0FU6TvY82g2nFhTD9bZJQ/9m9QSqDF53l5eiJzqvqHKMjSe+fAATSZqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by DB9PR06MB11256.eurprd06.prod.outlook.com (2603:10a6:10:603::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:13:10 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 17:13:09 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Bjorn Andersson
	<andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa
	<abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
CC: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
Thread-Topic: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
Thread-Index: AQHdfayBDrDdZMhIOEmkTn8gPfhkiLdIG6GAgABWw3Q=
Date: Tue, 1 Dec 2026 17:13:09 +0000
Message-ID:
 <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
 <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
In-Reply-To: <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|DB9PR06MB11256:EE_
x-ms-office365-filtering-correlation-id: 95632288-8f6e-4328-4226-08df4fce5f75
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|10070799003|376014|23010399003|366016|4143699003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|38070700021|261009223027099003;
x-microsoft-antispam-message-info:
 kBAIzi4oRssY9f972qxNdaLhbdhpYfPs/9wDXZB5QiYPyx9Bt5IDkBUwAyu/1q7MCWFhVnWjmsFAYDrllq322alUQsXI7pDTgQpxEC4A+nKxXb4n9ik7cUUJJ87bSqq0i0sJgie/BRHfU6xV62KDjc7p3+6o2HZdGSJQpQgOLY5EaD1yL4/EoBNuV8VL4WQKdDgcIxYL8Y+uTHf/g5V5YjILzP7O3JIiPgsY/jHYsl+0u9giluStgp0HwwdZI53AMna76oztmTsk3wR3dCDgyf5Xkj5HuwRBgZG1ynhksGXrz17ozSc2+8gQAS4ABjhkBpN5L+NDz8vz5uG4XYJOWSAJFgsViizlitnyp4kM6Ty+getNN9ldJolKn+ifH2QeKT5DGkMozBW+3mNoZWaTWdP7W3G/2wRqWCrFzWujQWWSlMsPyAeKalVbsKohrRn79dvRdoT5heQom9O4cneYEtln1CKj/5i9l5o0vTlEPG8K+qCNQ2Vul4uAIcls/f8jDHRh7R35wgviURR1SycBdLuztvaRAUJV7TPmaNycEiTeZJ9LrFfRAKut6AQZsTdh0UYgeebZ6kRJkhk6db+ax14XfMgj6H/3aTSKvaItU7/63qbbii/s36nwhPB39E0s8pwou18nJp7vNJCZHfx4kpK6UX/l3hjnf7VH6JxStpuPPEHxP5ADyaflXDK5QJntdmsHC+fgs6IP61+7lUD5NqbyR0PoN+qx/tmUcXLU1ig=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR06MB7086.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(23010399003)(366016)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(38070700021)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?JBnjjm2KWDU65pY3JGMUPmXjY18qSZ+Ib+semwOMoxgI9rPmfKqJVBTU+6?=
 =?iso-8859-1?Q?gzUq9F7zbYRtpe67SVsTelX+iBQQyIAEI8RAUDZIx+LW90ptyO498iTGbC?=
 =?iso-8859-1?Q?/jk0Vj++5V0QwcCIY9oZxwWrxVLLy85mbQs7KObnxbXYmhuYeqE64pfhbz?=
 =?iso-8859-1?Q?klblYB+NwJL1zIewpz3pZo0o6uLx0dTGitrbt1uqGqub2Cc8n71LY7ohmf?=
 =?iso-8859-1?Q?NPYBcRuEVxJmrSrA7KhZP8SCH1N1nDPP1WMRgIjDRtk4oI8fT9mEltWR/k?=
 =?iso-8859-1?Q?cPewa2oLKRZHwaqap6J+0KgaHMeUJHRvilP7f6LyG4b1xufUziLva83lln?=
 =?iso-8859-1?Q?7NFgWF01gK4MVu+RRT5lkhSBjpQDlyNetyBN8hOObI0ff8BZeMiFeIMtQE?=
 =?iso-8859-1?Q?O8Oa7I6O/wexNEzfh6TwPeeX4Bery6IkF4vMHvCqQPSMlUC9X3j+m85fLs?=
 =?iso-8859-1?Q?Y8OL9kinFfRyGJayd4WD6II5Yvg86HQRBT3r7rJ70IdvOl7dJw8fYekXE6?=
 =?iso-8859-1?Q?LgsNDlcnrqPOZ6wVXTECkylvl9ZoORBfAH2NtAD0eElzsitnb1vm86an+e?=
 =?iso-8859-1?Q?9lbMNGAJDLW2ZDRgNs9OommaWmF4Jmi1UqTf3zPtrgwiirJrgIHUVDiut+?=
 =?iso-8859-1?Q?cLT+bIbT51Y1eoMi6INTSDJpIaTRMJgPrgWoa4Q4ws5hjpK2UL7HtQYVp6?=
 =?iso-8859-1?Q?uKzUQaUNqV65cyn5VtacvD5fko+VxgcElt48A8R7txpRAntrQJFWarrm4z?=
 =?iso-8859-1?Q?ikDUlGBJkh/Q42mAURIaHPeKwEPHbChABKe6rCknAtAXH9ukbFlRCuxpui?=
 =?iso-8859-1?Q?RSAK/rfsJwfPxsrEL87IihClxkxepwv7QdHbvD2WqGmmWY0OfJS6BtD0Vg?=
 =?iso-8859-1?Q?i4MkQAW9smdKkeV/gWPIP3R13tlXch/5uplcMN6PqurOyYQtQHokKu6RQQ?=
 =?iso-8859-1?Q?sya6MDBaZBUwwhnEo7/YJX1M1xkbkLzX017j1cjCA94PVwnNS0SNAZa8/6?=
 =?iso-8859-1?Q?SApGnScGBkWPolmHEBUfpueguHyzigapBSwXZ7X4TaTsUt5A+pD4juSfZB?=
 =?iso-8859-1?Q?7F1bFIyHfszRBPt8DiNPYFZGMOzPSZbzQ2CTPJRfhboJV/jOmL0ryKDh+U?=
 =?iso-8859-1?Q?Ok+H9IWz9yo0fOUzw+cITByynMwog6GrWVaNtEeP/8EHzEQxRr4RyRrYun?=
 =?iso-8859-1?Q?ee84o6t4kydY50u6xIpKJ8mxYv73pP2b+PDE+sMl1eWBPeYxYrHJhUopye?=
 =?iso-8859-1?Q?5D6P9a7X9KEWaA+VKNJl3VRIxCjEFAOrNKF2mImL6QCXTYV8NMfyaawLjg?=
 =?iso-8859-1?Q?1+AgQ7ZoNrVCHth1Kg20nqC6AU1gOE85x9p2F4WE1wy47N2g6hmcX7zd5Q?=
 =?iso-8859-1?Q?W/la8OgHJgEvKhP2s6byVkZXN1IYoVboSxTCLnBZD1x4pRpPW9Zz4sw900?=
 =?iso-8859-1?Q?TAc1kZBVXKf49YlbTxHJzZBi6XZnQvs4QhD66f0liYCV1zk3ZcEQLAzxxS?=
 =?iso-8859-1?Q?v0iOSYcwpeYlyr9I/rRINOz0/pSfbYQfs4u/MrEDDrtnMMJH6OM6NW3FpK?=
 =?iso-8859-1?Q?G1yZ33YfLGdJhh3HslhgRGJt5heP0AGvSywAxVfU69rKpXLh+ioWu7e1Uw?=
 =?iso-8859-1?Q?okkQ/+g9MaliwAX3WPOQLep09jdhqdf79XTJlAfB9GucMIOSbn7iteWSBu?=
 =?iso-8859-1?Q?zCM33djwvPx1dYPHqbCdnlqsLLSRkVR4aSztutVx2LNS8+FbEm/Gp+g+v+?=
 =?iso-8859-1?Q?ugnEmES5bkqEa10bLUJv+YXqlYW7sJTFoyqg7RK7sjQZ2dbDfUDCHHHfa7?=
 =?iso-8859-1?Q?vNjfhbfxvXQfmDxu5Br0WZ9XfDkUibTEK39I5sqgbYQn6rSOSQDAnSWNZz?=
 =?iso-8859-1?Q?4N?=
x-ms-exchange-antispam-messagedata-1: AA5BEpYpheuP1kfzKk86qxIfXfb/CAb0T7g=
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
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95632288-8f6e-4328-4226-08df4fce5f75
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 17:13:09.2820
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GY92Sc/73ouyW9GBhv4KnOJPd9t1QDNkp6ph7kHuD2AXEvfQbrAb3ZhZ9tG91v2gP2nfzH5D2rjtZJtkK0qBgAM5/7zAKyqAtlQ1ZUcOJhY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR06MB11256

>> +    /* Hosts without a mailbox have a null or no entry: fall back quiet=
ly */=0A=
>> +    ret =3D of_parse_phandle_with_args(smsm->dev->of_node, "mboxes", "#=
mbox-cells",=0A=
>> +                                     host_id, &args);=0A=
>> +    if (ret)=0A=
>> +            return ret;=0A=
>> +    of_node_put(args.np);=0A=
>>=0A=
>>      host->mbox_chan =3D mbox_request_channel(&smsm->mbox_client, host_i=
d);=0A=
>=0A=
> Would the above returning -ENOENT not mean the same?=0A=
=0A=
It does, mbox_request_channel() returns the same -ENOENT. But it calls=0A=
dev_err() before returning, so by the time smsm sees the error the line=0A=
is already in the log:=0A=
=0A=
        ret =3D fwnode_property_get_reference_args(fwnode, "mboxes", "#mbox=
-cells",=0A=
                                                 0, index, &fwspec);=0A=
        if (ret) {=0A=
                dev_err(dev, "%s: can't parse \"%s\" property\n", __func__,=
 "mboxes");=0A=
                return ERR_PTR(ret);=0A=
        }=0A=
=0A=
The other option is to make that dev_err() quiet for -ENOENT in the=0A=
mailbox core. That changes it for every client, so I kept the check in=0A=
smsm. I can do it in the core instead if you prefer.=
