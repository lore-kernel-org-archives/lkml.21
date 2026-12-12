Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.187.173.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114346;
	b=F0EIyjrL/2rOwkXXuyVy993iVIMvx0vAGeSedCXiaNU95ir7a0jDzgjBgMyBHueHbZnd
	 /fs7W7eceem9A+3h81GULbHPYgtw+F7VOyEYbU/b+d0LP1b0KgiRTx+O3PhCx01jOwTLX
	 Z0NlyD/NukUOskXyjCqAllRWW3ayHizdA5GkiM543u4lZlKIrsWKC1UNi97JoUf75AaPm
	 dV9PfcRTrDZjIYSBBIeNxpR8P5oqp8yJtUi/A/6gPE5V5xIUNrcO0o8IwGN6/AvqhkJL0
	 ziPO+xmMHuWXJCgT5DKWAY6MbXwIebPSTU2zCY5KIYRZ1WA0FXwnu2qahqRY4mEUI+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114346;
	h=DMARC-Filter:DKIM-Signature:X-Tenant-Id:X-Account-Id:X-Provider:
	 X-Provider-Domain:X-Relay-Id:X-Message-Id:X-Campaign-Id:Received:
	 X-TurboSMTP-Tracking:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Feedback-Id;
	bh=62zUrK3QfOTgyMxegWRJoWH5KRwZ3ckynsAoCpKDL64=;
	b=fFeePlQ8SoLlvwF6NT16GsbGBgHLdgDe9VbwEnjhlFfZaRj/Khz4s9GZEEGUthnRMysW
	 2eUXlKWjdJLEuND17hn3g5ZBQa78vK2QzL1L38CJuTLcu8oNUnXkJw0B1wb503RtD3p2T
	 kod1gpKVyQB4mena5N9IgczzhHIuGMUO97xKy8qb1SbO6IbYEcT3ZpzZw+mqeZ2v8CxrK
	 N129Hnk59TwgALVpPPXpQd2GN5lM60s6jwloU4fSlxjIZns8rlSDmWSOwaanaFBKlh97T
	 bkNL2ctXBVrr/fU+7UQZRNxNVyQe6R6pQ/Sqbk0FLBsbMSlBUwmR/3g4rlhwsQWQxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahyatoubali.me;
	spf=pass smtp.mailfrom=yahyatoubali.me;
	dkim=pass header.d=yahyatoubali.me header.i=@yahyatoubali.me header.a=rsa-sha256 header.s=turbo-smtp header.b=jeNuw4dV;
	arc=none smtp.remote-ip=199.187.173.31
Received: from tbjjbihbhddb.turbo-smtp.net (tbjjbihbhddb.turbo-smtp.net [199.187.173.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FBC606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yahyatoubali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahyatoubali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yahyatoubali.me header.i=@yahyatoubali.me header.a=rsa-sha256 header.s=turbo-smtp header.b=jeNuw4dV
DKIM-Signature: v=1; a=rsa-sha256; d=yahyatoubali.me; s=turbo-smtp; c=relaxed/relaxed;
	bh=62zUrK3QfOTgyMxegWRJoWH5KRwZ3ckynsAoCpKDL64=;
	h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:
		date:date:feedback-id:feedback-id:from:from:in-reply-to:list-id:
		list-unsubscribe:list-unsubscribe-post:message-id:message-id:mime-version:
		mime-version:references:reply-to:sender:subject:subject:to:to;
	t=1797114337;
	b=jeNuw4dVpohfhjesY65rcFg2TZsaarnKUIsZlK6Dn+plPqAhr4jQtAYs4IJMq5sjMXxSCI6hK
	OtVSZrOsOXEiCmSIzNAW/A9Z650c9oaAM/i5CI5X7tChqNEpI2Iz6saFhrd+FiTs14vhxE2QBOw
	9APjiXooCbvxI/ntd/mdpac=;
X-Tenant-Id: b62cc40c-c39d-4d18-9720-3ff907fd1ee8
X-Account-Id: 26016534
X-Provider: amazonaws
X-Provider-Domain: vger.kernel.org
X-Relay-Id: 2243157132478439426
X-Message-Id: 2243157132478439424
X-Campaign-Id: 23218745c8fa91fca53f
Received: from 197.145.173.221  by turbo-smtp.com with SMTP; 12 Dec 2026 22:25:35 -0000
X-TurboSMTP-Tracking: 64-018cfb16-00001f214b86f8c2e002-002-32880ca5
From: Yahya Toubali <yahya@yahyatoubali.me>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, Yahya Toubali <yahya@yahyatoubali.me>
Subject: [PATCH] media: docs: Remove the repeated word "the"
Date: Sat, 12 Dec 2026 22:25:32 +0000
Message-ID: <20261212222532.1219033-1-yahya@yahyatoubali.me>
X-Mailer: git-send-email 2.56.1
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
Feedback-Id: 26016534

The EOPNOTSUPP description in the DMX_REQBUFS documentation
contains the duplicated word "the":
"The  the requested I/O method is not supported".

Remove the duplicate so the sentence reads correctly.
No functional change.

Signed-off-by: Yahya Toubali <yahya@yahyatoubali.me>
---
 Documentation/userspace-api/media/dvb/dmx-reqbufs.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst b/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
index d2bb1909ec98..18810f0bbca8 100644
--- a/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
+++ b/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
@@ -72,4 +72,4 @@ appropriately. The generic error codes are described at the
 :ref:`Generic Error Codes <gen-errors>` chapter.
 
 EOPNOTSUPP
-    The  the requested I/O method is not supported.
+    The requested I/O method is not supported.
-- 
2.56.1


