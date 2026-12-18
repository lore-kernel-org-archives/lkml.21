Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597431;
	b=E1j6h3RDhpKfW3REM0HNAvLaDoAjLfOmiO6DIznPfhnhmScHiSKK/cinfeq8jpeBF+xN
	 AL77zXDdsyua2AomXorQSo5lJqsFyp8W8ZXK/V2IfE3zE4B/2ts1oC1PSNNqDBsUJ2hUF
	 fWyKnJ6a09lGjc683bkrzpmJB4kw/gjalhgfouon2aaDplcGnD57Kh+m5Xa894CGjwGZx
	 gObx2YnSGWGjWquEWruT2PtchqWccUxvfQh1kh4aY3EfKfvlohUuu96XzpMmNv3KX9mLq
	 YSpxTKqN0ivOkllw3Wz0JS0T6YY+do4B7qBeE3t4Kze4FT0SM21X0e98brEl5USGNAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597431;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=fIOmP3eHPF9z8ba3uqudweWYovFW15XAIZVsuMh6UdQ=;
	b=pz5rgEO7bvnlvRbykA6PtZ7XTcFvFZ+nb2rVCemx/0OD9PQkD2G9Ip/BdEtjO05SMI4g
	 Ye+a8M8xrWEu1XtH1m+KMka+e4imKt6cwSv5U2t4RbTi9rIjojDmLCUTql9XTxxLLBy+4
	 gHM30beVua/vjL7ufDslhbMNsepTk50aXVfPie2Jh58iohOJ3AjAwg3yJ1sp63ap7Gpj0
	 bvYkbxPcWtp808hi68sX+0yNVZX75ZpbK6w0r8suvBMmDpMBjOZd8iWnSQVkUjG1DNH1v
	 Pop64xVvqJjM65HzdO9PlLaTOc9aM0/OV/dfulLgoN4judFeU4/+b3jYR3k2Pt6tTwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=est.tech;
	spf=pass smtp.mailfrom=est.tech;
	dkim=pass header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=AgAwxK+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.12
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012012.outbound.protection.outlook.com [52.101.66.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA992606A6A0;
	Fri, 18 Dec 2026 12:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA992606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=est.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=est.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=est.tech header.i=@est.tech header.a=rsa-sha256 header.s=selector1 header.b=AgAwxK+c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=abSct82WYsF+Ama29FD3vgLbbBTDRmuZ1YErqbM/gSTv5w2ixol3S7+mlHV6aLDp83iaYZ6i3daQ88iFYK4Mz/w3qZjc8hNIT8cfCGyld9hQpxuSawDo09BAB0SV5wnTCG3cQ8tYlhtLMk6DGrrb/CicMTj0q4+PA0cs+Go+If4Z7zgu6HBeytS+WFKqZ5mToGlrHh/UvaG3I3nR2qLcoQy34xPontCIgxdzwnJ60TWvOSpaSAVGeCEiD3dZOSNw+cUWpr1SfGeBfeU0Cz+Qnb1sI6MdUbkehYq5DG5fK2QgwSWfyVWxKZSmP9xVKxkLER8mlsYoMmniMS+nFSzeOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fIOmP3eHPF9z8ba3uqudweWYovFW15XAIZVsuMh6UdQ=;
 b=TCUzzHtdWMP5ZIWZXpH7XGeA2cWlz26OeyqLBoen/1+0tdjjytLiwe81Lv+Sg1E//hNCMALpm75ljO3ICERIti9waAa9AWdT6L0S+DGMjnHoidg4RSnHFqqL7oUQlUFZlqxcDCDqA5mRBnbAbiaCK5omyxXEpGrFV2IEOLqRH9DRCr3baj1FE/dbJO/h4Q5Zl1QSKpYi4jz5+4rVpt+pl5EYSAQhoDK1ZofB/KADrT7uLOJYJ9H/Ld9yUQe2ZkaNGIy3LtyVm1QvD/2fd/adCY104ZtWEmots7pWzUaCLvuVRcqLFMNqNmJBLP4qwQF3F5nMps3YaZ1pvmM7w29GfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fIOmP3eHPF9z8ba3uqudweWYovFW15XAIZVsuMh6UdQ=;
 b=AgAwxK+cLhoyF3UW6fVmjTkRD6rDD044SFe8uWj9NMpofWDNfk85uRxIkiCmMw/1buDpjU2oREe7DaDrx9Q2iJ8hSahJAH8gFIZdzaiU5pjZ4uNtUytwsvcptspKARbeF8EtaGUfSRx5TyPy8OEGfmQzVeHs1adGQk5kLePQdtBiEdwmWkb3yiHF+fzrIlCuL66qA/4j3ergX8UDGPln3LXrW4DW1qVvEgVMILURZDaorOCyKFVgQCHEyh+QYPlyKt/oMWVi58tMWz7hdWCz7Duk8wJJbdFetdES/Phshh6sEwHTOpA56AX5DOWaqYX0DcljQSPTpN/RIFmXyuXBiA==
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:472::8) by
 DB8P189MB0763.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:37:06 +0000
Received: from DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2]) by DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
 ([fe80::9135:8fe0:943e:9ec2%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:37:05 +0000
From: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
CC: Jon Maloy <jmaloy@redhat.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"tipc-discussion@lists.sourceforge.net"
	<tipc-discussion@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] tipc: validate header and payload length in
 tipc_disc_rcv()
Thread-Topic: [PATCH net] tipc: validate header and payload length in
 tipc_disc_rcv()
Thread-Index: AQHdjW2l2mOxltEf3kSbrCk/p4ZQ2LdhInBkgAFukYCAACnMFw==
Date: Fri, 18 Dec 2026 12:37:05 +0000
Message-ID:
 <DU0P189MB236926720F0346018B5E183AC65C2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261216145615.10485-1-yanhaishuang@cmss.chinamobile.com>
 <DU0P189MB23696650CCBABB148DC4C375C65D2@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
 <20261218095538.3687-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261218095538.3687-1-yanhaishuang@cmss.chinamobile.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
x-ms-traffictypediagnostic: DU0P189MB2369:EE_|DB8P189MB0763:EE_
x-ms-publictraffictype: Email
client-request-id: 397f6322-7ad8-40c1-9fb0-b97b76a01660
request-id: fb1eebf1-d3ab-4042-fa2c-08df5d039fd9
x-ms-office365-filtering-correlation-id: fb1eebf1-d3ab-4042-fa2c-08df5d039fd9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10070799003|4143699003|11063799006|261022105027099003|261021121427099003|261009223027099003|3023799007|38070700021|18002099003|22082099003|56012099006|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 /PcV+DQljRYhiRZAr9cEjUGyB7BVUvbe1432n9+p+7XV2/UmTlT255rwduz3/U2pYuu6inGpc6WOLd7F2O5cJtopoabRIdHmBEt0B5UZ013htcwpsko2cvxiCUy80pxqynOesr7Ea/KVhHVMevixy43A1TgYNwprqO5pjMIju6KUB8u2cBCEXVI8FkFxPPLqiOdwRTtzo2xmV7/MyktUIja8O2+rbNKzmqylQmKLkTSU+vrIjaWXAWu6F7JsWBRsi07JebSfNA42ajrnnX895a7yykzGdSfNdwIsZ3Qk2ZayKgXkjQf7uKSTLRsEcT2ofUMVGwaTfld0tsWPzBnxpd4J2IC4sEHP7gPFpaIyT0UYaUWA76e66q2ZToWh82Bqu50A9k1iBEiOgLzLF+D658j4HykwYbqqLlvKDBFsUaI4i+c1NgoaZKnP0tc4YgV5N2+FWG+KMGgI+C14GAbATK9pstaovW6s5qrUdR/98nneFfovNi5nFdQNrx3rWBiw/v3jO3J6gGb9JsMFVAKDD80xXznNT3m76/NjZcTwEDsyywnKwd9+cygUEkK5uZGdigYVGD8XKjnH8XXCZuaXDUJQH2LRglngV8XZxiVk3+dfI3QdyDeNxPIVnAZP8wcBGVRGy3hHN0OZuOP3/Of2TQIqVjtyq5VGgLvQH/Ysnm8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10070799003)(4143699003)(11063799006)(261022105027099003)(261021121427099003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(56012099006)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?FxOuaTxfAJgdykvR0cS3cPqA03q/csldpbbDpo12K4uV/0LR8iriGerDmw?=
 =?iso-8859-1?Q?qVBngd7SPpebIA/5iZyimSZWyoZ9C6ZeTIAESmivufme+1go4umYHHlUtG?=
 =?iso-8859-1?Q?AfL1SNstHlgDJKNs0Zi23PFsW9zGBIrRwby94Eye2TCTYf8m34jf2HBWdj?=
 =?iso-8859-1?Q?ZLhZe33zyI+s8BRo+ZNVsy/heXRyMV2n6le7b5FXQ7wmdoNxZNLG6ZaNuA?=
 =?iso-8859-1?Q?WIV/OdxzkYXcuVYgVykWUg2/CUnZ7YfJ1TYJf61ICOgz53SBatfAYTRG1M?=
 =?iso-8859-1?Q?BzUIuCzy9h0zss+hmC5MA3wSDLzujbhAfOko4ruA0B9u+jeMy5UGvib4TR?=
 =?iso-8859-1?Q?CyfTfuZT9bRh1cSk7tuuiBABrDwSTofuWYzGHQs107nMpCjfKkvPUrRtVa?=
 =?iso-8859-1?Q?ivwqGxLuAiDX8qSArs6irxi3QgyUG89wc+DYDip3808US1l4XZNYJBFoJS?=
 =?iso-8859-1?Q?5tRBPnjuisFFj+pwFaCQcQFYaxef0C+mTAb7NM3Tk3G/pseKCkr8SxQvZV?=
 =?iso-8859-1?Q?Yov0Flxm5OiIidZV6b1RcMhliGyPxsVxqXj0DXTtOPb03yWzjysb7vI7m6?=
 =?iso-8859-1?Q?tBhe54aPycBWbNIshXh9kvtWZwjPkzCcq1kuYGoJ2PByp/zMz3uxaWuhRf?=
 =?iso-8859-1?Q?de6qh+Iu9/hZYUAuwCEGn92nXX+DQeNllki2R6ecTdVpUJWEkjLmghG56h?=
 =?iso-8859-1?Q?eDMihEpsGhHDgpwe/tagSs7spduhxMUJHxGCCM4923v2nTqYj3P+K09XEo?=
 =?iso-8859-1?Q?AXlJKY3yKho3ecQkdEIeI67lknlglllNw6J788UPDCpUCk2Z5b6KSAobqs?=
 =?iso-8859-1?Q?Ntyv+i52cecwhIPEvGq0rdyC2RkpkvgNkhcborc7lAlkf2ORbzFc4edB6d?=
 =?iso-8859-1?Q?iNvirwuvcJGff+o4u6Q9l0UfDdby1Ok0e3v5sNDPLjPJO+W6l0JGq0DwR+?=
 =?iso-8859-1?Q?vUJPqUtYjl/R9h8ncKjknuynA3AnG2Yk6ApT5b+00asQuJdfYXw1TewKCm?=
 =?iso-8859-1?Q?bI6CUQEoj6rL0FNMQLla8TU8mK/hpJeyYRWgrHtbm6kDE0BBZhVjfnIY31?=
 =?iso-8859-1?Q?Nw/P41vH0PcToDGRXglO36T8SgdKHD8/4ddPFhwVpTcYBklXomvSsBobT1?=
 =?iso-8859-1?Q?j0Q5+wd3g146C/Noi+qnlnsC/apjh8Txf3lRbc1QavziuffdZqN/ycJFN5?=
 =?iso-8859-1?Q?OJsGTcnBS3Ng1jPBr/eSoQ1LCUzXOB/SluZI+CBhBN+d6vL/YVKU/MVybS?=
 =?iso-8859-1?Q?q6ZFW92FAxtIXkpbOlGh2tj9maZPZDPk+NfljpmRqo8XdSm90vTtqDMtg+?=
 =?iso-8859-1?Q?Kp5kQk5n1LEHkG+242VYixvACY0+5Az2wjZHIfNQkRni/Mc7MRWHo98/LL?=
 =?iso-8859-1?Q?tNtfoJSq2hhW4wx680J3/xzon/8l5QvqkVI0W/G7XHVd702bQGQs6v9HKl?=
 =?iso-8859-1?Q?yPJK+OM1sCCdA7xzE2VlJB2q3WcM0xotAbc7+kJSExaqSunX0LLgvgN3Rg?=
 =?iso-8859-1?Q?yy2MK86y7hIuqePJu76B4X+HMEShSP/jEcoyfnhpN30Olvnj7SV45xE4Zc?=
 =?iso-8859-1?Q?vmP05OrO2gSxlsuN0SBsiAKejY521n8Of3M5cTT9Ivm//ywYyejeol2jbO?=
 =?iso-8859-1?Q?5pgc8sHtyXR5oaDbYnLvtMzRXTpMtYOoMTUCv6i5Sw21jEHda4pzBjblM5?=
 =?iso-8859-1?Q?XMIsvd/zqAinpXu89fyLNOUboZ1F6hD+KxxIaeQ3pEAMWOMUb8Gwge78y5?=
 =?iso-8859-1?Q?YZcdUyFNfkaC+EwADDxgKceVWi8k1+vgWUUR5qGzyWnhaHnZqBFQfactpY?=
 =?iso-8859-1?Q?0EZcqNhbOJA+9NlxeBkGe3acs6mtNcPIk5/NhKrJUuZ2tRHjcpVjMfd/rZ?=
 =?iso-8859-1?Q?cA?=
x-ms-exchange-antispam-messagedata-1: bATEfOqepfznlQ==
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
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU0P189MB2369.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fb1eebf1-d3ab-4042-fa2c-08df5d039fd9
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:37:05.7418
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6+bjvQC9MT/eLWNyBpbvMnQP8U5vMNSZeNvbvSvdnjCVxy0cJmWNBOA9gj8AEmcFbvntExcWdO1hlhpQECo2uVBEFgd6z6USSe2K9tadIu4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0763

> Subject: Re: [PATCH net] tipc: validate header and payload length in tipc=
_disc_rcv()=0A=
>=0A=
> On Wed, Dec 17, 2026, Tung Quang Nguyen wrote:=0A=
> > On  the sender:=0A=
> > tipc_disc_create()=0A=
> > {=0A=
> > ...=0A=
> > d->skb =3D tipc_buf_acquire(MAX_H_SIZE + NODE_ID_LEN, GFP_ATOMIC);=0A=
> > tipc_disc_init_msg()=0A=
> >  tipc_msg_init(tn->trial_addr, hdr, LINK_CONFIG, mtyp,=0A=
> >  msg_set_size(hdr, MAX_H_SIZE + NODE_ID_LEN);=0A=
> >  msg_set_node_id(hdr, tipc_own_id(net));=0A=
> > ...=0A=
> > }=0A=
> >=0A=
> > Can you explain how the receiver could receive "messages with header si=
ze=0A=
> > smaller than MAX_H_SIZE or missing the 16-byte node ID when TIPC_NODE_I=
D128 is set." ?=0A=
>=0A=
> You're right that a current Linux sender always builds a 60-byte=0A=
> header with the 16-byte node ID, so this never happens between peers=0A=
> on this code. Two cases still reach tipc_disc_rcv() with less:=0A=
>=0A=
> - A peer running v4.0 or earlier sends a 40-byte (INT_H_SIZE) LINK_CONFIG=
=0A=
>   header. tipc_disc_init_msg() only switched to MAX_H_SIZE in v4.1=0A=
>   (25b0b9c4e835). These peers are legitimate.=0A=
>=0A=
> - A hand-crafted frame. On receive, tipc_msg_validate() only checks=0A=
>   msg_hdr_sz() >=3D MIN_H_SIZE and skb->len >=3D msg_size(), so anyone ab=
le=0A=
>   to send on an enabled bearer (same L2 segment, or the UDP bearer port;=
=0A=
>   no neighbor relationship is needed for discovery) can send a 60-byte=0A=
>   header with TIPC_NODE_ID128 set and no payload. tipc_disc_rcv() then=0A=
>   reads 16 bytes of node ID past msg_size().=0A=
>=0A=
> So you're right that v1 was too strict: dropping everything below=0A=
> MAX_H_SIZE would break the legacy 40-byte peers. For v2 I'd instead=0A=
> drop only messages shorter than INT_H_SIZE or, when TIPC_NODE_ID128 is=0A=
> set, those without the 16-byte node ID, and read the net-hash/=0A=
> suggested-address words (13-14) only when the header is actually 60=0A=
> bytes. Does that direction look right to you?=0A=
=0A=
No check can help because you let an forged/crafted/tampered message enter =
the TIPC stack.=0A=
A valid-looking protocol header does not necessarily guarantee that all fie=
lds accessed by the=0A=
receiver are present in the packet payload.=0A=
=0A=
TIPC cannot handle that kind of forged message. So, it requires a secure en=
vironment or the usage=0A=
of IPsec/TIPC encryption feature. In the case of unprivileged user, my on-g=
oing patch=0A=
(https://lore.kernel.org/netdev/20261217083628.193036-1-tung.quang.nguyen@e=
st.tech/)=0A=
will prohibit that.=0A=
=0A=
So, please drop you patch.=0A=
=0A=
>=0A=
> > Do you observe it via any reproduction ?=0A=
>=0A=
> Yes. In a QEMU VM I enabled an Ethernet bearer on one end of a veth=0A=
> pair and sent raw ETH_P_TIPC discovery frames from the other end:=0A=
>=0A=
>   A) forged: 60-byte header, TIPC_NODE_ID128, 0-byte payload=0A=
>   B) legacy: 40-byte header, caps 0=0A=
>   C) normal: 60-byte header, TIPC_NODE_ID128, 16-byte node ID=0A=
>=0A=
> Before the fix, "tipc node list" shows all three, including A with an=0A=
> all-garbage identity read from beyond the message:=0A=
>=0A=
>   Node Identity                    Hash     State=0A=
>                                    01001002 down   <- A, OOB=0A=
>   1001003                          01001003 down   <- B=0A=
>   goodnode-id-0004                 01001004 down   <- C=0A=
>=0A=
> With the fix, A is dropped while B and C still form links:=0A=
>=0A=
>   Node Identity                    Hash     State=0A=
>   1001003                          01001003 down   <- B=0A=
>   goodnode-id-0004                 01001004 down   <- C=0A=
>=
