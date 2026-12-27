Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385534;
	b=TTjtCm8Ma0N40cKx2fDuWgw0sPVn83Aget4XqUJZ36bJBI9IJTCViKGQIG8bDEI+vWs1
	 VH7Sx/WMxhJdwnjP8yl9ZVlJL1h7DpLtbKxmZuY4Wj7KSCxYMVCspknwt6bHAP89tVH/E
	 1AYlX57OekU/ZNYnBpQEJ5kLcQ5nM76m6D3DZ5ogj1h3f7Pq+oBxT2Xac4N/8liWuWzxq
	 icXEFlDLs7IDvLGM0vmgtomF+zyvUMtyCXrdtDvl4p9K4C8Ga2nqNrrTtuPSxOoD+2dL0
	 ML9NvaWp68TMau75/7soe9dhp5FrLnhkNIDOYHyZBoXTziwUZ++GR331cz5khmdsx5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
	b=nkKRJWzNR9yA6DEQWOp3fpYo8BJR+xhgBq+5Ya06ncFtR2MvwGwq5Bxoi69Eqw7Fekdc
	 CPp+cruluQXwHY4UeRWPiBW/UQvgd0ejoXcHysYWbazd1uwxGuGoLjPqRxrgQgoHgOAOi
	 Zrf8rNpGudxnvdYKKb2vVYytJmLWzp89XU5SnKzs4Vb1QVSoEzrrmH2h/yT88qYAcvVEy
	 dvnbjL1hutWe9ioszoN4w9P177hUbZZgrMycR+cHU+1weQdmxfo1ai/Lpc+LHMAG/NB0i
	 Dm11Azy3nkAtBeAH64rBvLcfvkmxp3XwWFTYbnqS7VFydEfReFegkHJY+OGmUlR3ElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XU9cVxyT;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13155606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13155606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XU9cVxyT
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso9933025ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385533; x=1798990333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=XU9cVxyTvS/NNB23BYrlSkbslDXPjU2jTJgdlIdSrOMEgGp77V0V5s3b63D6zHsWEe
         r6+N1PCIu+xYH2oCspx/eAqNeopIJ2nUURE3NORoRqXcD+vbfTueXDRY4tgvo16c9k5j
         JyJ6hUdrnZrnek6XuYU8zE8cNTTPmXhtEA48dY+dsYvGPxsEpqQP1IyVwOZQc3I9BAd8
         a+/1YfVJQRE6JsF5mzOJuZB7C36COiSg6LPqonRrT2H2BiXP/dUh7gejoLtSoGmeJAEO
         TXT6m88k/REGGaSinSqg7OJpnAwrlRP4/idUurWO8r5latxfbTDX+rI8OviDuOAJ7EL6
         8/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385533; x=1798990333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=waU+JKCxX4K6Ltgfp4pzbktvR0tBQBn9Mv3G4hrU3CE=;
        b=OUz61UwQdLbF24P20b9ziwf7aBNpGD5NNXzIotzTuAOeZg9PqlQwjxnwyYbGtOkrR1
         R9/dnO/VmGAy9vkqgFkZSjLY9YA5whi4Sdjuq8uDFFQQGPA4EoHRNWtfRZKgDWEmbSVV
         z6bRk+KSbQ1viVna0OuMCA+/AQsCA12IFYUq+eG7FwL4k5df2QY+iEsNtcPqiRjWhj8W
         MF72Zcsnc2It7s/lPBf5HMXTtGmV9O03Roqp/rkvvs9bSi2tcskdngo6TJNVIJXkbnHG
         wZxu3VTyVLMV9Bk/5n02oAcn7vEnXkzh3r2YL6Vwwnt1G470dJ2EqkN2IZ1Twev48atP
         Jz+w==
X-Forwarded-Encrypted: i=1; AL+hErE65lprTdKovqoykq+fvQuMpeoy8hJBHy/UNF8JGvmjBFPbC25uPpEWG8I3RvU+t1gVS6pVwFN0eYHvQvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRqeNKhjcJqO2aPMBnNZvdJjIarn/yrXGLTndg/Xt9a6k51lVN
	CKv41+TVu6INccZmEOx1iXbyfBUv8uIItuJNa5MpbVjN6yU/6eY6B9Os
X-Gm-Gg: AZFdTZdpByqF/964XgNz8yFUuRuV/N7f5WDsjViGiWRTO2BrhGRD92tsmcZpsJ66r9J
	VLkTRrNvIP+bvQh6SdR9LL6DVgAEh7RJv4fGHxLevjcNEOC3z9TWWvU8f8tE3d88egiAQ49lCTI
	blzSRA5zq/SY8mqR/zPs026m0SH1CAv/bW7XEXj51GSK4+EJLKfinuZyKoQkZk6G7YVXFhao/Pm
	9wuKN4RjPCfnwJITK/0VUVn/XfQ7kdPxcgcU2uEasMSafVTz67yfePUTc/IQchWWTKf3pdBW0EE
	l6pBsIeU4PvMSeiih5KBpUNSs5K9Z5L0tbhTsUPrCYrA/0r2TSpIIwXXRvEO95V/rOGlLvk48sp
	kTpfKJgLuWhEZ7PSzL5/0xlTXtz2ZIsogJrkJCsggxbU32StVo78XEfoNX+v9LI6XOsZM3Jt3LU
	Jk1mjuw4KcYUhyzMmIVoPYD9qaTxtRQveMJ2TJgrPfzbps/Vz/mSSGTdTEMJoaiyQkEQK3ar1xR
	f3FROkyDhyYBNhEfX1Do2k4CM8IxXgb4ia2Z2X4FE+f/4WHw53G9Pl6XQDm/wKaGA6q/TMr4R5o
	A7pm5DIedB/nNxDbIGJ6vQwMOQqk9wbOkGF6/YbjcAj8CQ==
X-Received: by 2002:a17:903:1c3:b0:2f7:6b86:183f with SMTP id d9443c01a7336-2f77232bb48mr158640945ad.39.1798385533346;
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7779d1692sm108348875ad.24.2026.12.27.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:32:13 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: hci: validate response length and pipe in nfc_hci_create_pipe()
Date: Sun, 27 Dec 2026 22:32:05 +0700
Message-Id: <20261227153205.854622-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nfc_hci_create_pipe() casts the ADM_CREATE_PIPE response skb->data to
struct hci_create_pipe_resp and reads resp->pipe without checking
skb->len or validating the returned pipe identifier:

- If the response payload is shorter than sizeof(*resp) (5 bytes),
  reading resp->pipe reads out of bounds.
- If resp->pipe >= NFC_HCI_MAX_PIPES (128), a value above
  NFC_HCI_INVALID_PIPE (0x80) bypasses the caller check in
  nfc_hci_connect_gate() and writes out of bounds to hdev->pipes[pipe];
  a value equal to NFC_HCI_INVALID_PIPE leaves *result as 0 so
  nfc_hci_connect_gate() returns success without creating a pipe.

Validate skb->len < sizeof(*resp) and pipe >= NFC_HCI_MAX_PIPES,
returning NFC_HCI_INVALID_PIPE with *result = -EPROTO on malformed
responses.

Found by code inspection; compile-tested with W=1 (not triggered at
runtime).

Fixes: 118278f20aa8 ("NFC: hci: Add pipes table to reference them with a tuple {gate, host}")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/hci/command.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/nfc/hci/command.c b/net/nfc/hci/command.c
index af6bacb3ba98..f784a00a16c1 100644
--- a/net/nfc/hci/command.c
+++ b/net/nfc/hci/command.c
@@ -225,10 +225,21 @@ static u8 nfc_hci_create_pipe(struct nfc_hci_dev *hdev, u8 dest_host,
 	if (*result < 0)
 		return NFC_HCI_INVALID_PIPE;
 
+	if (skb->len < sizeof(*resp)) {
+		kfree_skb(skb);
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	resp = (struct hci_create_pipe_resp *)skb->data;
 	pipe = resp->pipe;
 	kfree_skb(skb);
 
+	if (pipe >= NFC_HCI_MAX_PIPES) {
+		*result = -EPROTO;
+		return NFC_HCI_INVALID_PIPE;
+	}
+
 	pr_debug("pipe created=%d\n", pipe);
 
 	return pipe;
-- 
2.25.1

