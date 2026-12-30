Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652011;
	b=g7PKzO+PQ6OjFVxqRetsIGz/kQ9lNnADGe08311OOlD+5vbIh4GIHlOL8fd8PjxMFryX
	 Zd2RPqmwy7MGIBZFb9eIOyEh5uK47cHQQ0+NqE23fCsRDJHHvCPtoKAAZ/my6MWj84TQR
	 T6K420cmCb10thewKMNWF/Q7YaGQ1Kbo8gzqLK3kFQv8Gi09A3nkpjYh+UC2Om5y9QSIP
	 D6x2FrZWHcnmx8qzm8xOaROe7OGDwIgK1vqX8N3E4CZt1+hYRxNLR32Y2osa6AHa+K8G6
	 PLiNQ9uG9lpeVILubdjXhHARPzQmufsLQ2k9z3glRdMMxxSH1l0zC8VBJhhBSDib9dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652011;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=;
	b=RSmAN5NRc6T1bHtfaZqytHmr5xlpKoXucimTxz7EJN8jWahJ2zDOcjXqr+N4Ch+1x2cg
	 BA2OsBKVV9NmYzWni90kLkfWcb8CNWrRT2kOocLJMXvM4XBNRIzNaCzSyITDT9v3TN8LX
	 MC+GzCy585C4F3S1inzxhdNLFucRnAe6YylG28P4gsfjLR7ASkLmSASpS5JrMUxnvXZVT
	 n5625tkdQFJeVEA9nSjLv3hM4+xvshz+MXDVtF8zm9raO2VWOw6lJ9ww7Q6LmiC+pzcZ9
	 ewLU87fh071o+sms5hJZGmdjeiX86SieBF+Q6BPXDm78zdXmCpGRp679Wbz3zpuqLCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=bg2MvOtn;
	arc=none smtp.remote-ip=57.103.91.13
Received: from outbound.ci.icloud.com (ci-2001a-snip4-11.eps.apple.com [57.103.91.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64670606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64670606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=bg2MvOtn
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 56FE01804810;
	Wed, 30 Dec 2026 17:33:28 +0000 (UTC)
X-ICL-RepId: 01a2c803-9768-78de-b02b-62b1390137c4
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652010; x=1830188010; bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=bg2MvOtnIti1JrRHuVxB3G7vnnbrmJ72g2MKxjruAiD/Z3mLwLlO5ryfRPBtetm2np382uSoL+UdCgMIBKKum6cFPStcahpjMireNaqiGeJ+igTdHE5zd9y+UgamN2pcATG77anYpIZ1s9xm1BVGF7DooK8IAJ9nemexSmR/XDbR0dNrW1xmoRHzf1XQ8xLffYHlE132zIL3rRzYi2Kd7wIIUY8cmu/o6PSsuwuVF5T0s840+CtbpFsuG1k+Fne454gNJ6g2+aqUGoYGY0i46j+h02KG4j8iW5KsWFmiZDcXcOZ13mjd7BKoXqd+G136F7VIsUc6ia57eTQiYaK2hA==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 829E31802EA6;
	Wed, 30 Dec 2026 17:33:25 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 4/7] platform/x86: hp-bioscfg: Fix integer VALUE string leak
Date: Wed, 30 Dec 2026 23:02:58 +0530
Message-ID: <20261230173301.16686-5-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230173301.16686-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230173301.16686-1-me@ciderboi.xyz>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: I81ukzHOpV-LI69CNCBaaleBmNkAtSJW
X-Proofpoint-GUID: I81ukzHOpV-LI69CNCBaaleBmNkAtSJW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX6vt9Pgm+sUS1
 YPAT287+9uGKAB4nwJ7i9415QnoALYXs/EJhrKjjJ8qUssxYOx1wJ26yZNOosNmuhOSIZWYE5bf
 BHV9ngIXfaI0wXelin/bLl1f+IMWZKM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfXy+0XJAZ1Is36
 X5+Hw31uQyT9JvREQuI3PMJ2Jkq3VumlQxDty47ydFkpxC+krdYpQk+8Ju2gMPoWpkMxL2OhOKI
 zFvrGmCogxI9VNy/l7E1GPwkCpp9x/J6qJtnHYPXickfQ1+Se6VXNofJaBkWyf7SOMAfga0ESEh
 C9+5xW7Qb7x7DvEHI0S8ObMNRnPM2vpZlXq5bGQaZsMRSKxFiqsuG8n0ChmgQrgEmwfdnxLiXdX
 bKvizKoHu64pJvUW2vOEgLTiYPQHpG613FIcKf1/qqZlvWTRSsI7H2u6umwUxdcXHpJIRs9Z+pa
 CgaSPvdPRmEEDT50YThwlmPnHI30wNoXg86aHnRNW4b3nwgOoU5FWdN9QX10g0=
X-Authority-Info-Out: v=2.4 cv=AOfP0WMl c=1 sm=1 tr=0 ts=6b354068
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=6uOZW5gG_GFTgJ11RZm6:22 a=SUtkaYZUAAAA:8 a=edt6ojxBeeAiXWenwPUA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-JNJ: AAAAAAABGMPB5hDtGk5z4SpgDx351f6IpmJSkZyuPYe2mSzwJ9Tn0SdEVQ2n7MKOW0Eif7
 6M3dX4uPIFVuutxlTXzy5mtalSRRyqeeZW9ETMTT0+BKD66Et0KBFwd9/8juwjVBY9WECW
 NWnOG2/mx/SnVPeab6xqQFnbfbQrwCetBTsElR1Y4FTiiB6r1qDGoLkfGzcirk567QKugC
 jq86mWhoNn4GA4lF+owrE2+GE/uIQt2CLml/G7fZVdU3yXtYIipSN3pZQH3Gc0Lahw4sst
 ibHocO6Sr//qKTLnOqhiLn4NNPF9zNC/Uq5QyYwWRXnjVtGgBD6YSkz1ZQH6lweX/nkckm
 2jacTvoCSaQkzpJyBVbm72tbMkRzc80kzT2HVBv5e5oJGGkyvzn/vvAUcXZIS6A16sQa3E
 GENo6BOGWfDDjnxAaHhJ+/HKcVKD1yQXxYvsi0QgOsZHSqnK3WDdyAPizhP6W2e3R95Z1+
 IqA4R1XP0J1kNsT92V42PZYJpKQdiSK4StqeoJaAaZhiZzkxK0m0n9qB1ig8pzcKxnQtwJ
 SYRptYU/WXSvc389NXNTpI6dxS2XQTJ6qg6hjg63yF6lFTGhjOrV0J3z0W/jHqpUcuzz1n
 Ry/uZxaaBYu9aWt+ifiJB2OKFLaeu/p5l8Yah/XZJTDof1iKDNyMYTF9oEcKzfn5a0dtuP
 PTdHXD5jPqXx2W8WPYpRKxTlZz//IARlee+WmJvH7/1lutkr+SXoszhDCVA4KnyNfuLaOG
 wFvWJcivezVV9wAMdGjhOUlSPsHoIt4N5dmFkHxJX4tG1jjUaEtNBbLFBLtXt5uEk67vqR
 N31P

When kstrtoint() rejects the decoded VALUE string in
hp_populate_integer_elements_from_package(), continue skips the loop's
cleanup and leaks str_value. Break out of the switch so the shared
kfree() runs.

Fixes: 6f2c06d5a467 ("platform/x86: hp-bioscfg: int-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 drivers/platform/x86/hp/hp-bioscfg/int-attributes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
index 9ce5320..15a940c 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/int-attributes.c
@@ -185,7 +185,7 @@ static int hp_populate_integer_elements_from_package(union acpi_object *integer_
 		case VALUE:
 			ret = kstrtoint(str_value, 10, &int_value);
 			if (ret)
-				continue;
+				break;
 
 			integer_data->current_value = int_value;
 			break;
-- 
2.56.1

