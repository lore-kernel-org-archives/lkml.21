Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121158;
	b=ZNdDx5FMpQ2KktbjjBDIe7DkgGctt7fyuqRlPNHbbMKU1jtfdsMpNUWX68k3t47m50dF
	 7w75KI6wQSX5lIdg9dMEJd3XUJ8zN9xWGXZfZuto73ADXEqgIl/uPBs6/7dsD3B2sMJnJ
	 ESu16Mr4m1xlp9ui8tkegAi1dEihzP/ky6BOuV8knWiHpcT7L0zAKPsyjneMJlliHuvik
	 6RJ8BUH4qr2oHOcXXKVbo19cDyWIFWTdA1yItJDfZr7cnIliugcM5sjUcnh7OH1nr0of3
	 ci5DfcDZIGAB0sgXY5n5/Q6IRyrIQXgJD1+PfTTVi5ZtgaURdSopbF7vD9+mR9/hgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
	b=BERjXrmkNJ87CMH6PiFo+ws2loj2xxbun5p3qE1yGA/KOZ2W23zN0Swh2QVtIvUzGvYb
	 mlhk/HZilV723tImNgzxvw0VIs3NRyGvEpqZoVxNcUIuySxsmZmpR8qOO5hOCUs1jVl6k
	 4Pcu5dCuryKMA1Gvi+Y1fmMghmYe7cWxuLiPVU4TpKolULgzqUnXjRmlgFY4Ltt8iy9H7
	 suRkAFAm/VhxBTacPZPKZzD+CujVGqfc2DVacI/q6DXsjh0ezlsNQjYKL1VPnsSMKsM88
	 JfO5hp4m3OO+iIS8VotZUyn6n0DMWZ6cQABKGZfmVVSqGNJl6o0KnePoYRAkvwO19Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHXxumTC;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E50606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MHXxumTC
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3816925c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121157; x=1798725957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=MHXxumTCnmlxJYJi0QEDwUug02vTNY3EkbCjU7XVOgruCsdX4YgEi5DFHRURUU4q/6
         vT+xb1sEh+edF+lbEpWaMfnGFw4bGsaii0LPrppg7dvHWut/Qk5Z63Sy907lm+NZYF0G
         tvFj8oZUABt11O1x8G738g2M4FBlZt/5Yc72ZAixkw9MiyF4EZ3e+auJyEIWDEKpZwpg
         yIKP5fQSDCuWzu3buKQYmn6w6jvFGOgDLuJDLgsPpPyKiy0c6Z3HqLK95IpYQWY3bVWA
         wY/klyGXod+w6nTEmSgXio5DQk9sgNRCYcRox7/r4L/5ZCBjGPQ9S8GPOPWC2bvi91X5
         Ig6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121157; x=1798725957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Ygfive8pwQuL6TAaIPab14VuqZbwypOlOzo8j2O9E=;
        b=BxJArvVLgVFuUquOYkcv3c0YDIYWW3TdXJVts2u4QZGH71rvZJ/+Rw24D0UvQqj1Df
         VrOy8A3Ww+/IXUv14vAgxJtx6DPzv1fcgBYqTxufZNgI6z9Isiwb3pQuEBKJp8v8Qr/a
         td1QHTtySYeALfpLWMdvfJrFSDviy+kyIhpuGIv8yuwFPcsLSju9zdAexXyI128jed4a
         tvOXwpj+BYNclXE8DENmwtWtMslcwb8S39/KRhVusOiSfSHFd0Yn2ahbtXGsffjW2wg9
         kXFn8AJ+FWi66XmlDsTe/lX9QW6bEDB1t2mrmI4+9rE9HYTsgn6I7IgV8c+7MWB3VWHo
         asiA==
X-Forwarded-Encrypted: i=1; AL+hErELACd3wo1BPqEsOshFlnOdPyVqNBU1DxirPN56EHH0Ci4Sr/r/bTAT8iky3nMD0gX1Nf8TYbZ1g5/+hXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyIQM6TesP42c8ZORW9+uLH6xtb3WWjYeQOvGIx6rd6BounJM/
	POCzYnCr1/WXMCoF64aQTGemaCQdh3uHSJ7Ci7VFkhNWsT8DHUDj0orE
X-Gm-Gg: AZFdTZdGqot/r9OAEyIejsxCppdvEfrtn2ECs7r0+GCuGwxD9SxcI0k2CIMAfEZoB5O
	RW6itB0XcG+OUpzp45ftfTVgQMeC1Pj8o2Qre+ik3urzPOT7AUXycjYKESqBFxz4T+6AjxjJy3k
	4SDqu4GkJbOLCQEqf5vuflaeGt3wvUBK13iioaYNB8FTFX8nUWAUkXPACB8dhA1gxrX9BzAOFqd
	Rx+bnM/o19uAOAMcEL5zoxOHzYarPdM3OeMv5HTOxN+UxPoiVMyfqYzo9zfGfh1tDinZw7mzcKe
	Xzad5dgbofw9BT3RgMuEaa99C25QsvcI2g6Ffjyt+hgui3PMcYNM4TifCdRRYx25ohlNeH6eX6N
	jarsFB+dYsAR2zuTo93o++EOw7teydugREj4FujglUqLHsfuh4MHs5ndQQk/oygg/kP99rjubj0
	mGBDFfyymAbbX9dZW8RbYxlRg5iMhesv8LQNFWE9MoN15RnzzwHM6hw5j1oyTRQboS+dE6w7wL6
	bPkhGakDlw4XFkzZ8M51DtOxOxA9RrJntEeWvyZuRzj4959OrjX2jzwO4qAHlmrGvc7VPFkQoQf
	m0LRFKaAp0UKc4Sq+y6Epil8EJE34ouQCs9mH5s02qTVKg==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr7538455c88.6.1798121156766;
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm40435283c88.2.2026.12.24.06.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:05:56 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Thu, 24 Dec 2026 21:05:49 +0700
Message-Id: <20261224140550.1456835-1-congnt264@gmail.com>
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Free the list on that path as well, like the other error exits of the
function.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/netlink.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..8ee7da80eb7f 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
+	if (!msg) {
+		nfc_llcp_free_sdp_tlv_list(sdres_list);
 		return -ENOMEM;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
-- 
2.25.1

