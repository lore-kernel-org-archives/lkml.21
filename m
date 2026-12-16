Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393747;
	b=h8XwoMgD2LUWLb/mo5HajSewPDT6MMtpCFYQRncD/wN9RTSR7PVtVaEM1DKG4aWhZ/nV
	 wcHttSVrt+gUrW78RsLiFV2k+YHvcoVo/oevXgDfgaghemEsiQIkS02nmX4VNsZCiEQIB
	 rv8H71tLHSZCvRfBtafs9fDrz1tlOkEHrNFGX9zDyJikDzP/HAl2POoS1P52z6/3D7pyD
	 7luyn4uFkjf23VPeeu+Q1bwz1nUr1CZq9ga0wSpkG+QOj8ILT6FkqauYb68ztuaoR/RnV
	 6igOyzLC7cpIG3s97Xs/7Ms5+LqpkLxdNm1P4+VQKsTYyvoXGqeuxWkf8Zoe6jDtHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393747;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6DwVIjJnOu6nZN18qMTUPAaB6qLWPbf5q4zzTDn4yr8=;
	b=von4CefO0f/mWPJBiKnErlsM9B/dYG5gXGKctrettF27mR/lMFdqwkk+X5j+fqJJeDYa
	 x+Y3whzBz3EVOF4n1IibynXp/kpIjiJ+eTw+MWFqaoNNXqdGYUZCxqVIM54kjbbil9G4/
	 8Ynda5T98fQw+niLJrjA+yIT3AsvJJJENrGFPwB+1BgAMRU4S6vkrRj7+3b1J9bMoJ4aR
	 bPN0S5j/HThFjDsu3Wn0hakF7Dfzf+1ncreyDmUf/ZZIE04oUX9VeVJhzlaQXzKHGq1U3
	 PIHuszhvUhMyEAcENzT8yY8J8rKumeBwY1PYhrXJlEiPRXUitz3PAt7DKa7d6Nh/xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P9mq00qA;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC29606A31F;
	Wed, 16 Dec 2026 04:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P9mq00qA
X-UUID: 7d69c1cef90511f1a7aecdb2598be72c-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=6DwVIjJnOu6nZN18qMTUPAaB6qLWPbf5q4zzTDn4yr8=;
	b=P9mq00qAajGxYYVc60MG/sVShzE4DkEmVOUnxAOLurDsgWcls5AdurTQ+7+JfxLK19OAL0Ha9laMTNWucetJybZtd7SbdOAryZxNbYxcViSJ7kdjDhqvdJTVknD88r1916u6Vr8JSX+t/2UvcF67BJkQ9TqIwfLVfbvGn0fKy4Q=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:12133dcd-f0ab-4e2e-beba-7b790e96064b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:3b94bb98-2f49-4fd2-a5fd-a7c6ed5fb12e,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0
	,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7d69c1cef90511f1a7aecdb2598be72c-20261216
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <qian.hu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1522272870; Wed, 16 Dec 2026 12:02:19 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 12:02:18 +0800
Received: from gcnsap22.gcn.mediatek.inc (10.17.81.23) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 12:02:17 +0800
From: Qian Hu <qian.hu@mediatek.com>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<srv_heupstream@mediatek.com>, <chuanbing.xiang@mediatek.com>
Subject: [PATCH net] ipv4: protect skb->dev access in ip_mc_output()
Date: Wed, 16 Dec 2026 12:01:58 +0800
Message-ID: <179739371847.2042252.6746823699297904987@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: base64

SW4gaXBfbWNfb3V0cHV0KCksIHNrYi0+ZGV2IGlzIGFzc2lnbmVkIGRpcmVjdGx5IGZyb20gcnQt
PmRzdC5kZXYgd2l0aG91dA0KaG9sZGluZyBhbiBSQ1UgcmVhZCBsb2NrLiBEdXJpbmcgY29uY3Vy
cmVudCBkZXZpY2UgdW5yZWdpc3RyYXRpb24sIHRoZQ0Kcm91dGUncyBkZXZpY2UgcG9pbnRlciBj
YW4gYmUgcmVwbGFjZWQgd2l0aCBibGFja2hvbGVfbmV0ZGV2IGFuZCBpdHMNCnJlZmVyZW5jZSB0
byB0aGUgb2xkIG5ldF9kZXZpY2UgZHJvcHBlZCB3aGlsZSBpcF9tY19vdXRwdXQoKSBpcyBzdGls
bA0KdXNpbmcgc2tiLT5kZXYuDQoNCkluIHRoZSBtdWx0aWNhc3QgYW5kIGJyb2FkY2FzdCBsb29w
YmFjayBwYXRocywgaXBfbWNfZmluaXNoX291dHB1dCgpDQpyZXBsYWNlcyB0aGUgY2xvbmVkIHNr
YidzIGRzdCB3aXRoIGEgbG9vcGJhY2sgcm91dGUgd2hpbGUga2VlcGluZyB0aGUNCm9yaWdpbmFs
IHNrYi0+ZGV2LCBhbmQgcGFzc2VzIHRoZSBza2IgdG8gZGV2X2xvb3BiYWNrX3htaXQoKSAtPiBu
ZXRpZl9yeCgpLg0KV2l0aCBSUFMgZW5hYmxlZCwgZ2V0X3Jwc19jcHUoKSB0aGVuIGFjY2Vzc2Vz
IGRldi0+X3J4IG9uIHRoZSBzdGFsZSBvcg0KZnJlZWQgbmV0X2RldmljZSwgbGVhZGluZyB0byBh
IGtlcm5lbCBwYW5pYy4NCg0KVGhlIGZvbGxvd2luZyBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2Ug
YXQgb2Zmc2V0IDB4NDggd2FzIG9ic2VydmVkIG9uIGENCjYuMSBrZXJuZWwgZHVyaW5nIGNvbmN1
cnJlbnQgVURQIGJyb2FkY2FzdCB0cmFuc21pc3Npb24gYW5kIEFQIGludGVyZmFjZQ0KdW5yZWdp
c3RyYXRpb246DQoNCiAgQ2FsbCB0cmFjZToNCiAgIGdldF9ycHNfY3B1KzB4NDgvMHgyNDQNCiAg
IG5ldGlmX3J4X2ludGVybmFsKzB4MTNjLzB4MTc0DQogICBuZXRpZl9yeCsweDRjLzB4MTRjDQog
ICBkZXZfbG9vcGJhY2tfeG1pdCsweDExMC8weDEyOA0KICAgaXBfbWNfZmluaXNoX291dHB1dCsw
eDgwLzB4MTM4DQogICBpcF9tY19vdXRwdXQrMHgxNzAvMHgzMDgNCiAgIGlwX3NlbmRfc2tiKzB4
NjgvMHgxMDANCiAgIHVkcF9zZW5kX3NrYisweDFjNC8weDM4NA0KICAgdWRwX3NlbmRtc2crMHg3
YzAvMHg4YTgNCiAgIHVkcHY2X3NlbmRtc2crMHgxZTgvMHhiNzQNCiAgIGluZXQ2X3NlbmRtc2cr
MHg1Yy8weDdjDQogICBfX3N5c19zZW5kdG8rMHgxNzgvMHgxZTgNCiAgIF9fYXJtNjRfc3lzX3Nl
bmR0bysweDI4LzB4M2MNCg0KVXNlIHNrYl9kc3RfZGV2X3JjdSgpIHVuZGVyIGFuIFJDVSByZWFk
IGxvY2sgY292ZXJpbmcgdGhlIHN5bmNocm9ub3VzDQpsb29wYmFjayBhbmQgb3V0cHV0IHBhdGhz
IChpbmNsdWRpbmcgdGhlIHR0bCA9PSAwIGVhcmx5IHJldHVybiksIG1hdGNoaW5nDQp0aGUgcmVh
ZC1zaWRlIHByb3RlY3Rpb24gYWRkZWQgdG8gaXBfb3V0cHV0KCkgaW4gY29tbWl0IDFkYmYxZDU5
MGQxMA0KKCJuZXQ6IEFkZCBsb2NraW5nIHRvIHByb3RlY3Qgc2tiLT5kZXYgYWNjZXNzIGluIGlw
X291dHB1dCIpLCBhbmQgYWxyZWFkeQ0KcHJlc2VudCBmb3IgSVB2NiBtdWx0aWNhc3QgbG9vcGJh
Y2sgdmlhIGlwNl9vdXRwdXQoKS4NCg0KU2lnbmVkLW9mZi1ieTogUWlhbiBIdSA8cWlhbi5odUBt
ZWRpYXRlay5jb20+DQotLS0NCiBuZXQvaXB2NC9pcF9vdXRwdXQuYyB8IDE5ICsrKysrKysrKysr
Ky0tLS0tLS0NCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMo
LSkNCg0KZGlmZiAtLWdpdCBhL25ldC9pcHY0L2lwX291dHB1dC5jIGIvbmV0L2lwdjQvaXBfb3V0
cHV0LmMNCmluZGV4IDk0YTQwZTdlZC4uNWM2MGMxYjQ5IDEwMDY0NA0KLS0tIGEvbmV0L2lwdjQv
aXBfb3V0cHV0LmMNCisrKyBiL25ldC9pcHY0L2lwX291dHB1dC5jDQpAQCAtMzY3LDEyICszNjcs
MTMgQEAgc3RhdGljIGludCBpcF9tY19maW5pc2hfb3V0cHV0KHN0cnVjdCBuZXQgKm5ldCwgc3Ry
dWN0IHNvY2sgKnNrLA0KIGludCBpcF9tY19vdXRwdXQoc3RydWN0IG5ldCAqbmV0LCBzdHJ1Y3Qg
c29jayAqc2ssIHN0cnVjdCBza19idWZmICpza2IpDQogew0KIAlzdHJ1Y3QgcnRhYmxlICpydCA9
IHNrYl9ydGFibGUoc2tiKTsNCi0Jc3RydWN0IG5ldF9kZXZpY2UgKmRldiA9IHJ0LT5kc3QuZGV2
Ow0KKwlpbnQgcmV0Ow0KIA0KIAkvKg0KIAkgKglJZiB0aGUgaW5kaWNhdGVkIGludGVyZmFjZSBp
cyB1cCBhbmQgcnVubmluZywgc2VuZCB0aGUgcGFja2V0Lg0KIAkgKi8NCi0Jc2tiLT5kZXYgPSBk
ZXY7DQorCXJjdV9yZWFkX2xvY2soKTsNCisJc2tiLT5kZXYgPSBza2JfZHN0X2Rldl9yY3Uoc2ti
KTsNCiAJc2tiLT5wcm90b2NvbCA9IGh0b25zKEVUSF9QX0lQKTsNCiANCiAJLyoNCkBAIC00MDYs
NyArNDA3LDggQEAgaW50IGlwX21jX291dHB1dChzdHJ1Y3QgbmV0ICpuZXQsIHN0cnVjdCBzb2Nr
ICpzaywgc3RydWN0IHNrX2J1ZmYgKnNrYikNCiANCiAJCWlmIChpcF9oZHIoc2tiKS0+dHRsID09
IDApIHsNCiAJCQlrZnJlZV9za2Ioc2tiKTsNCi0JCQlyZXR1cm4gMDsNCisJCQlyZXQgPSAwOw0K
KwkJCWdvdG8gb3V0X3VubG9jazsNCiAJCX0NCiAJfQ0KIA0KQEAgLTQxOCwxMCArNDIwLDEzIEBA
IGludCBpcF9tY19vdXRwdXQoc3RydWN0IG5ldCAqbmV0LCBzdHJ1Y3Qgc29jayAqc2ssIHN0cnVj
dCBza19idWZmICpza2IpDQogCQkJCWlwX21jX2ZpbmlzaF9vdXRwdXQpOw0KIAl9DQogDQotCXJl
dHVybiBORl9IT09LX0NPTkQoTkZQUk9UT19JUFY0LCBORl9JTkVUX1BPU1RfUk9VVElORywNCi0J
CQkgICAgbmV0LCBzaywgc2tiLCBOVUxMLCBza2ItPmRldiwNCi0JCQkgICAgaXBfZmluaXNoX291
dHB1dCwNCi0JCQkgICAgIShJUENCKHNrYiktPmZsYWdzICYgSVBTS0JfUkVST1VURUQpKTsNCisJ
cmV0ID0gTkZfSE9PS19DT05EKE5GUFJPVE9fSVBWNCwgTkZfSU5FVF9QT1NUX1JPVVRJTkcsDQor
CQkJICAgbmV0LCBzaywgc2tiLCBOVUxMLCBza2ItPmRldiwNCisJCQkgICBpcF9maW5pc2hfb3V0
cHV0LA0KKwkJCSAgICEoSVBDQihza2IpLT5mbGFncyAmIElQU0tCX1JFUk9VVEVEKSk7DQorb3V0
X3VubG9jazoNCisJcmN1X3JlYWRfdW5sb2NrKCk7DQorCXJldHVybiByZXQ7DQogfQ0KIA0KIGlu
dCBpcF9vdXRwdXQoc3RydWN0IG5ldCAqbmV0LCBzdHJ1Y3Qgc29jayAqc2ssIHN0cnVjdCBza19i
dWZmICpza2IpDQoNCmJhc2UtY29tbWl0OiA0ZjVmY2YyOGVmNDBkMWRhMGU2ZDdmZDgzMzQ1MDBh
MWQ5NmI5MTY1

