Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367092;
	b=Llp2dpeKeVHJm8h6bclPCxLWt1PnCxd4mgh23VAMSntckAY/MCrKTCKQ0Vy3emfGzrhu
	 9FcIf2FuVGTDDiyINNSLMLVnuwQ3P0HdRgqRpM1Kls41tUplXXbCcNw5OUgIZzMWy4/jd
	 7FPijgOcwBg7UlpKICReOJFNrEY2nsEs0FNqpV4KSP4/yAJVCTm3TsYnQVUL7NE7wffQR
	 ZR2Ox9pGGGRuACSmXpHTwXl77hk7Q+lXbhttJAbLdTXgrFtyrzGlAU4+pQf3uXQmc0G/q
	 +oaKQA4LnGfv3vFnWLTKHwoxFw0/q43NHDtp9iV7+uhpSt/BIrids5DeTkUCPHdETxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
	b=elftCLXk+TPSAlkWQecCqowxXbcdDe1X3l7Cav4PbyPY72MaDQuiuun3Wu1NjPN2WOzT
	 kMhzBsy/ed6RKF9hUhZoD6J3joyYRWalmdEXrGixWSeg/mQAYjuJGeYT8B6CBQPiV4hfg
	 D1opN3VIYJ9FrNvp3eOTxeFMbO+y2iDhpfwQRsxPd12V5fwva4Q0gADvVGJ6WcC4+7bPB
	 AHvRmlVB8XTx8w2RgW+o9fnIbs/gLbk2EtkxRx+InrYW8sjS1bz+bSnoiACvHN+eunfLS
	 9lyZmdN6dpPgylD6zQXadYTP98oC3Dp7HasahewZt/BJPBuRrt4BXXpmZ7FeSRvlYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClDiOjBb;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6849606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6849606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClDiOjBb
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2b60so23262055ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367091; x=1798971891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
        b=ClDiOjBb/tMHiOSbVKuwhoUyCs3A4+nEI+USgAtWCq4HGIbw5yjYWoo2NBl4Di52wY
         8iCfbBwQk9D+07HlVue3CFh4Ufs6Hs4mmx7mO6TcsHOp8G+gXk31QB3EoWJpaPAStUvi
         hRN7guqzfB9FMCCOIFm/pmtHhoY5JSlDb8En1PpLTsKZf2YykifFTQGye1EI1q1rH/cK
         b689psGnPyMkbqGtmpIvc2VN35GashfnyRlG5kvh2cmWxPwfUHum4TX4niMbpa+cgj0V
         C8cM6jkS7yL86G1gpxysJ0pteW0AaDkNaWiFnfgIET//Tj1Mw4tSj0BQVU5qVDDrYlFU
         xsfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367091; x=1798971891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
        b=jZbnBTKQpeKq7V/THle7hGf6sz/fKw3wr3FplMl6ig4WTHdKy14bhN6Ol+EarCY4O5
         pRO0KnY4me5URhwa5DrJZbMcFnYqbCSh7uJMInTO02ARTyXJ/v/NcQkAdHMZUGWcHieA
         TGB8PlBafjsmM534r76DhO6HvWiND65HsP2xoX96QNXExnfDnZO3bkNqEc87yqsx5Go+
         PzBrx4M8plKio472eRYeGrJ4+iRArcYEWCJqeiF5GGsfV4ZYGNC3ztfeOH1PQqlVX/Gj
         KxVTzJnt12tFSDMuYg79uaXKfOVMQCGz8RL/n3GUPboUWTnRhJQV+IGOyVui3vTVRvKz
         lFkQ==
X-Forwarded-Encrypted: i=1; AL+hErHnwR6CMu4FQixDw9m/oReSzi4789xpJwIL6V2vxB3kDVys6b70UeT1YPhwyva75yAnaRljMDRu2Du4jV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDN4G5JUgKSD2PAMyFtIj8IvV2w9vN6LPPsmD3DmpBO3vgwISs
	VoVFG7yNxurnZ7mTTPcJNMrXYKXfM3I1VlPsyX5E3t907+ROTxZqFD/k
X-Gm-Gg: AZFdTZep2yrdKQ8Qp4LcauCsAVz2a1uC975oNvUEr4FdCBLPj6RVPa6f+0c2dOwoDf2
	BkjB8ojb8Wj+8DAbej5/j9P1t41xsocPz5/X5Un/SZ9HxN/TyGLFbLDDOGsFyqYZB+pXCE3EhcB
	6L8IcRsgsEcw4UttxLMuZgyJj+TmeU3dCPKRoc4x4d2y9ozcVponFzV0EEjaYjbQQeI4OwnyOEF
	2SXJh4AGW9JvgWolz82Grl1Uir+Wwlhg9OT28wgxop8nVp40yZURg/XE8AmsZ0hffQSzjN2lB4W
	GPvrV5SjIpBVATO+LSzMCUo09aF8a8baP+4RHI9OZTtFCD2kQobpKAaTX+k724VsVFYM2d7zy5b
	eIX043N++9e9zlOVIQdWHEK4gSxts3jUJmoA3oeMQv+kXH28JhQ3SXorj4LVcitKFBfbC9ak14j
	+RYh9UCXYi5umFRp4xYdl8KtTKwctSCFiIsU+whrO5kGX6q6MWEfSVil8iFztR8zTSSdGBjDZ2Y
	jhtBWXcYXF9mCPE6ImQgN6aabNM8P8r/thOgARKsaIRBeQ/KG49+D3hjnf7BJJBT/DgqIOvYoQn
	AgNM0Sv0qF4cds/WP0rPAf4HkevZDLeh951MFwyHeZYq/FGvcFwoxtKRnpfvnlfMOw8=
X-Received: by 2002:a17:903:1a0c:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f772110505mr126492825ad.3.1798367091117;
        Sun, 27 Dec 2026 02:24:51 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:50 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] ksmbd: avoid leaking ipc response on duplicate handle
Date: Sun, 27 Dec 2026 17:24:38 +0700
Message-Id: <20261227102438.177048-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227102438.177048-1-congnt264@gmail.com>
References: <20261227102438.177048-1-congnt264@gmail.com>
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

handle_response() unconditionally resets entry->response to NULL before
allocating a new response buffer. If a second netlink response with the
same handle arrives before ipc_msg_send_request() acquires
ipc_msg_table_lock and removes the entry from ipc_msg_table, the earlier
kvzalloc() buffer is overwritten without kvfree() and leaked.

entry.response is already initialized to NULL in ipc_msg_send_request().
Ignore duplicate responses once entry->response is populated.

Verified with kmemleak in QEMU: sending duplicate
KSMBD_EVENT_LOGIN_RESPONSE messages for the same handle leaks the
kvzalloc() buffer from handle_response() before the fix and reports
zero leaks after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index a819b831ec41..fcc2c974b33f 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -279,7 +279,8 @@ static int handle_response(int type, void *payload, size_t sz)
 		if (handle != entry->handle)
 			continue;
 
-		entry->response = NULL;
+		if (entry->response)
+			break;
 		/*
 		 * Response message type value should be equal to
 		 * request message type + 1.
-- 
2.25.1

