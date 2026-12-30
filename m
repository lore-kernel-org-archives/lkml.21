Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648987;
	b=msHgAB1ptdi2w+16uazbn0fIt/fPxp+I9o87RYpj8dnY1VMcZJHEIQNwwgIxPLRsQD6e
	 LLg+WjUbEZSuFdDKs+1deQ7EeOuFJaR6sjeFFUFYK7m7Zy8gcXYj+IxSxnbxj4NwDi4u5
	 fyrj8PFuPEG5eMYHwg6A7dhx2GelmIOdxc6IE8WybNWg3aun1Yg17C/Qc332nWg0herZi
	 UrLdVOVCprk1kPC8wH6KVOYW5BhiQUAmvaOJD3Sy6+psZ+s1XlKnM/lOXCWLM0SxXG65k
	 QwWtWYuMVApcXf0srqNtLPrvDArkvgk9ytq27twFRCwZZKaYTfK14Hkd7U3rLCuUoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648987;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=;
	b=tU7kpXg5j1nadmx7qzl9fxcaXN4G1Nnn3x1mwJkjSl/v8x27EIOY2pmUX1uR5raBJCOo
	 5E96JskmDYh0hhbd/f+7pIqZvnLmn5o9LuWOU/EvGcfEfn+hzWeVOiPPJxYTq8v8EWGTp
	 WdW/FztRF1SeDdDl54RhZtOn/6l0DTDUiIBV1UyasYAuWE+3ALJ/icNZQrndlI6jW63kW
	 Dc4xVabD9mMY75We4b3iq57ipapDMwZjOgrbCo2MUrLn3BC1N32smjMqDjUMPpruq91et
	 XcAQfZIp5MiHwvBxwdkh3I5UIbHMnBiEDE6QTX42ZBzQw/+Ocqi+uP3uVNI2Tcuud1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=acuSwVF6;
	arc=none smtp.remote-ip=57.103.88.201
Received: from outbound.ci.icloud.com (ci-2002g-snip4-11.eps.apple.com [57.103.88.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F67606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F67606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=acuSwVF6
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id E139C180046F;
	Wed, 30 Dec 2026 16:43:03 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-7104-7e5b-a680-c4a35887c910
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648986; x=1830184986; bh=cxqU4NMAbq4yoH0V7xGcvuLxILLgUPj+JOjeClsAfMo=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=acuSwVF6CKzMhiyxK0J0jsZD9YlfCv2g/Y7C4UKjephm5VUeFvcgJsGBqfh6Pk/CUDK4ri3zRtmwfSXqiVaKSkWMV4DutMTJ1+urjHAfvr7YtfvM7CfMh4jJTLgw3BfueOxiTR4rWoMFGo5jmEJa6ztmIEq1m2H7/ab4tLNdsB8XiYh42gk3kGdJ7brXQFG3b8sMffGmNxel/XoX3OgbLMvIG2pOf/ENvTC1SqGxjXWPeaxeVnlzuX/OKZlNJUeiC9B2X1HolGm95J5Oo7gb/2kq/YxuM/uBUo3E/uJX5yCBl0gT8piB7b0fys7l5zE//GLTlAzlEyojvRtAxhnP2w==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id AD62418001B8;
	Wed, 30 Dec 2026 16:43:00 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/5] platform/x86: hp-bioscfg: Fix integer VALUE string leak
Date: Wed, 30 Dec 2026 22:12:35 +0530
Message-ID: <20261230164236.4832-5-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230164236.4832-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230164236.4832-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: KvS8sIU0chS0ofVxkP3Pdmq8EYpZXlIR
X-Proofpoint-ORIG-GUID: KvS8sIU0chS0ofVxkP3Pdmq8EYpZXlIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX4L6iRSKP3/37
 0vlVkowv/Zu+FG4TLE7T5SerT/GDIEozRK6lw3o1Szo1efAQtv3+PmY7Eq49GYPPsfCU++saaKb
 g91Un7dCPZAGYRijQoxyVbRZBDbPFuhIKnz9dgVoJPueg/bR78e0qsYqRWrM5jR9WBNN7Bw5M//
 IpKVCXz3L9AS+kLIxGWrYszvjBte+0KSxonCeJg87i6bKqYOg5fQcfkGVb/CTmWQpBKrQQz2cES
 Iu63CsDdOl5mXUgyejYqyim7+TedhIMBUff0S/xwSqfqy8dzTAfVscdexG2fpc2hN/xfv+vVMAu
 aui8U2bG35FJ9sJBq9VN6IYQkhKXBwtsr7+wLZbgyvaIevjj6LWlctX27KjfjA=
X-Authority-Info-Out: v=2.4 cv=Pb9qFShd c=1 sm=1 tr=0 ts=6b353498
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22
 a=6laR_-oMeDcjUe7MFTkt:22 a=SUtkaYZUAAAA:8 a=edt6ojxBeeAiXWenwPUA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX2FkyTrhNz87s
 83AU2HKVaM4Kl1jA13ax+F+TzyD9dkWiXwDOhQnf3BGhjBnlQaNnrwF/BLnafrDahuGqwCdhT46
 iEZd4GWcVDzFwnX8tNmNUkIxF46d+JE=
X-JNJ: AAAAAAABr7HVtNJ1F2rMNgyGEaYvGSoQBCLpXVAfSU5ArmZjqPqrLmvcuzGuu2qb0QgR0e
 Z4KGwba1rBtz0jrcKJE02GlxpgBJyeVZ6ZMI8oBA/9MxrFQ0mTin4N5vNRaPTAEGl+Pyko
 Qu7GZ/CmpSpDI9ExFLcUNybscgcV1W3DrKUyMnEgHebsalx4urik3m5Jp9+eq52r3M+1ck
 q+jlmkMjHZGjjYMQDqgOL+jtmzhRZFEEIIKKRvsWlP7yqsdGQ0TshucnzA74GRVfOkwvX+
 i5aFma051WviOTwE1FFKN8jSlAia6LYnC2yCJ5/YaEzm55dm7OuHtLiCuON2yWBVtiRlPP
 O+yqYlIorFnz8sf/VJ91KyNFFsIbGIeQ+abhLldyUJllUo6GIGJZ7xIMIX03RDvl59bRwd
 3BoKoqkdnRKR2zEsVf7P+8dbvEqHRdNDLFbNXlSlDJgLOhAB9F2d6JroyjUfb4DN0JvOzZ
 nQSeiT+l9fUKGzSNabQ6IsAqrZcUFT0oCEfpwFbU+k92CsJUUzhGYiaRGK0H4KVcKJ1UQ3
 oxhvEqFyEwUIMfHa5C4U7lZVltidJ3A8SZCMR+ZQTkZtBJ99P4HhdnratlYK0JYAmM6gsY
 fpoHvxmQn/kFUI1OJygMwk0884+3pu9tw4ciaURfiGyhuyLu6kwjwIv/Ohiiv/w0c5DBj7
 FQ0ZpcITXOfPMbsZkuT3E+4Gnmpgzk+JOd6h60oPsxcnL0BVtt+zEfHVpxmmXOBZn7VNLF
 7WM2f8lMWVDj8cxDW2Q2/E1yV/L3CTZUZFRszy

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

