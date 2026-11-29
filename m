Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927819;
	b=GSfOfwZtHqw8I/qHsI17XHfcKmNk5HNuPvVP1GLhoJabnOZ9YcxQkymRsdmzkgeAzNNp
	 t0i+xYu5D/dAHckYF+kzkxSjvNXIv9pZZCJwcIGrOT2BEbB7IfLXsTKsqGYuoWW93dzQU
	 n2ybhRBz8G/r/sWsm2VwpFFYq1tu7/6vmclmQb/W4wLlHD6VQzco2rnsZxA31HblhS9Ws
	 nRUCY3fMTRDOYgjWjIp8K9+DLaI4tuDl9QRisFvYPiIPXS72xnpsN1F8tpTf3fXVgcOJT
	 im3b+4yhGAy1NEa6zruzIt6GSdPqxPiawOA5nZjhFk1WrWBNaY2Lb7w4hygpGuFlh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
	b=LMDn7eixuTh55Rukn/MIGq9zcNYFdkBjXInAzNfuHr2wPrWPdSZXQ68FtU7N89PsEXXi
	 wmPGjaJ/eySrQfLh2NGk79WYmvXk1IfmFzy9VSp8vC/bI9b4VzTr1JEu1fSWOwVisSaL+
	 fEWfV2UYv8LpQEi2luEX7JiTb6qoT0J5A07hhO57MiOQHIzCUrgE0VhgZw6dtdGYH8sMr
	 iQ2myxJxazuN/2AJsdne7sq8TreWWSjVSuyzXWCISQH/5fKJXHO1I5YJ0XA9TCc33GcQk
	 U4/QzaQA2r+11uSlYPs4yKwhRZ6iVJQOfRJ1pDxbkrLbi/3TBZJ2ntDJ9L3qkdVVqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YJYRuZ3G;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECDD606A689
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECDD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YJYRuZ3G
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-38190551625so17766113eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927818; x=1796532618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=YJYRuZ3G1CcLv8WhvnnAjs6e3t87+re8LIRnpPtsXIsjPW+493DsOpW2hxzIfaDHQ+
         gOfFimlDGXa5dl360BmFaGQ93RcVKkfOdWIeijY0s1HkGaUQql09qLZFBBfjZQCpZmuc
         p32M0oD8B9BIexDY8pjgRRyRNqor4Pg8xNePF9QAEfxV7eBv00n4fX4mr+R1PecT9wLV
         XGGyTM9t7jhcITRtfvk1xdrsAdYJJCt7PrKxGTzecCPPDHQ2p80DDQ3eg1qXMt5XR7C6
         7mU+U4HcH9jgYRLVK2iysrrPTR0gdOrIvD55yqXoQf8lGdAjQBtiWA4JfpvAJz/DcUdD
         5a4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927818; x=1796532618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDbrScjabMRPKv8hTn+uAC7t9rQDN1CdXfFGcahAoNQ=;
        b=qA+v0jU+9O+g11oDiC8fHOPYXqX07S+CFyRE6/9BprSy1l3nZFmc+lhwrdPD0OEhPh
         GcBS+UFGEuRU13aPzuiA0Bn8Cm9Zhr6dHXmBXBhJCFEg/wTDfqldBOdG+5x1soHKcfWX
         e2GXXGzX2JFj7RGBJDtDx4wDlwqrzDRSWkpP/V2HEARjIzhGMkrIPreuhffNwcfPq++x
         UcujGbz6LSlrC9bmD6sVRND0MFTIp7xdCJUqc0H+ZpI45pDiVZZUGCn1vjKck/8E6Pqx
         niVhdjlqqtsLrjB/oB9BTe/8wAh1N1qCoEG5/Z0tTBNayMjMK0L/IZGHvyuIgDZ/TfeK
         94jQ==
X-Forwarded-Encrypted: i=1; AL+hErFfk7BPIn3QpZcJRyZDhomwcIfv7IGs74ZnU++0NsOx8h+E2JqOruXzN2QlqAkje7zltKgzng+shLnZQ+k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8xrBfF7dpLxhnMrVjMgSvpZxidY0clVL5zL+FIGCNP8i35NMr
	3l7V/lhqalUFMvItK5PVWxuWNMSUkzKjERzN2TMUi1dq3ZttdBSM2jeT7NFY+QZod9zQN7muydb
	27lk4DdKKMktowA2ArlaQsjy7pkBU8OWTrW4jFI/QY5Up3WzS4Eox
X-Gm-Gg: AZFdTZehKAT4sReVHWk0hZ+AaWJMwF9Wr+niJVEVfS6/N7EX8aR75HPv6r4uLwqt7G0
	01+BWPr7aE/BIBPnzkYc+JmH+90W/v99PyxQz1oIzWqZcTsRrIQfZ0FHnn9guiuwzEgeidI+lGO
	AF+H0QwlVrrxcdhL2CyUqBBkPa/5RTaudVWjsItdjWLr3JLhQsTAEDUqQDKcs+k2WC2I+bDZr1T
	B+g0mvUYtOUijBCr5VRMq/0wMSryhTwW8BBXtE5XXODP8lHPJ17WERnVqZ1HD7//M0AxsA/mbvV
	LWNE/96jQGZrQKzIkFKULUI89QcT8tPUehZ5ehueiw894/WHs61JoPfOm+1L5AWGESi7kFXPsYt
	OyA/nxCZGemg/Gkv4QK4rKYI9dAE=
X-Received: by 2002:a05:7301:6e9a:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3856f14bb69mr27544088eec.10.1795927818168;
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:18 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 2/3] xfrm: iptfs: count the IP-TFS header in the ESP padding
Date: Sat, 28 Nov 2026 21:50:10 -0700
Message-ID: <b29b7bec-1cad-412d-a8ae-403ee82259f9@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
References: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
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

__iptfs_get_inner_mtu() aligns the room left for data to the cipher
block size without the 4-byte IP-TFS header, which header_len counts but
which ESP pads together with the data. With AES-CBC suites, ESP then
pads full outer packets past the MTU by up to 12 bytes: 1512 bytes on a
1500-byte IPv4 path with HMAC-SHA1-96. Their outer header has DF set,
so they are dropped, and forwarded traffic that fills outer packets is
lost; a TCP connection through such an SA moves no data. AEADs such as
AES-GCM are not affected.

Count the IP-TFS header (x->props.enc_hdr_len) in the aligned region,
as ESP does.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4b3faf610cc6 ("xfrm: iptfs: add new iptfs xfrm mode impl")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent.
Validated in KVM guests on unmodified ipsec master, without kernel
changes: of 200 datagrams of 1500 bytes that a gateway forwarded into
an AES-CBC, HMAC-SHA1-96 SA over 1500-byte links, none arrived.
Tested: with this patch all 200 arrive, and the largest outer packet
is 1496 bytes.
Not tested: hardware ESP offload, the existing net selftests.

 net/xfrm/xfrm_iptfs.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index c204f41a57f59..bd4d445428d6c 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2501,15 +2501,20 @@ static u32 __iptfs_get_inner_mtu(struct xfrm_state *x, int outer_mtu)
 
 	aead = x->data;
 	blksize = ALIGN(crypto_aead_blocksize(aead), 4);
-	overhead = x->props.header_len + crypto_aead_authsize(aead);
+	/* ESP pads the IP-TFS header (enc_hdr_len), the data and its own
+	 * 2-byte trailer together to blksize, so the IP-TFS header belongs
+	 * to the aligned payload, not to the overhead.
+	 */
+	overhead = x->props.header_len - x->props.enc_hdr_len +
+		   crypto_aead_authsize(aead);
 	if (outer_mtu <= overhead)
 		return 0;
 
 	payload = (outer_mtu - overhead) & ~(blksize - 1);
-	if (payload <= 2)
+	if (payload <= x->props.enc_hdr_len + 2)
 		return 0;
 
-	return payload - 2;
+	return payload - x->props.enc_hdr_len - 2;
 }
 
 /**
-- 
2.53.0

