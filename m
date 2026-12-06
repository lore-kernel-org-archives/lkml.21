Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541066;
	b=CrhwJG+rgBi4mpbyMCZax/d8d69NmksGuMyJmBZ1N+8yEXnbmS4Hj7+zPTXCgu6AHeVu
	 vWzQyuVqvA3iMiHSroz4yfV3Gdix40025a2sQaC20R7F3tqQf+QYUcZqTRKxQHxZkFnp9
	 Ds2F9teXXx3cGCmKCu08rfO5e4uE3xiiHtw15kcAGS76B6QeZ6j4vhq3EzhWA0Asdqu3D
	 eEbEoKQKLTx2XukX4qzwb3JE8QZfK50jMiBNQjn2DPAfG74yvmKb1w2nqMmtE7Mt1/5+i
	 Q2lsjd/V7Q8IsZDxHIbCb5QBCDlpkq14yvFmYbrVSTA7pJ0xzlctPqv1JC+iaKDIksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
	b=B7/40mevbwu6g3/24572dRt7iaedgb8+oSXV/8DYYstOmI7Yyfh260XWMpnGUhUMCeFL
	 f5k+s50xODiZPvXAJs2EC16mai7wPqLwBAoyVSGz7XF9Ml+5BUXfBDIEZqtjG1pyMbJrB
	 NXKs45NaUj0CdjTgvufM0doUqhKZqEPBCmtZ9ZZqCAvLoAj6Kxf4Yvm1d3pWa89LXX13P
	 z1kP0ub0F5pYqdtA7FS+9jLNcWcFewrAdjqXzdy7I+GJHcESJ53zg7NUSrC+R0bd7kshI
	 graGvDtssihbuWAy59cUbvJLhBP7QIb3/48OufqSGQRQZwvT6/s6LY1glvzcqe4vhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FD2nl0Mx;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB05606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FD2nl0Mx
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so20157375e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541065; x=1797145865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
        b=FD2nl0MxNqBEvhdowvw4t+EOEzpELeNd21B1apvpME9FOFOINOdrSoxX2zU/OuUKoS
         c3/Q3Pe5oSfaviQ29bjvAwBEXC8x1vhVVZtLego8GWovP+/xmV0jSSXyYuDlrefreQhP
         Ia155Jp5TEKCJmZNKvkdNlaQN1GroSLGKtdteEwX2xmOIuVqP/Cg4iat9AHH44JrAfK5
         pMtkyCGd3yGscNpCuxKSYLesgVZ6jiyMhTxQavof069xj0Tk2hRa6I5DEGjQZEpn2SZb
         SnrQnAov/9ZsobWvCHzWX4tM4WlOxKeqU5QrZXW5p/+4na67iOpqvoD4TMn/bZ19OI3R
         mElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541065; x=1797145865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hV8m+9+EV9kppYYdiVewruHqICFum1TW5b45QHGtG7g=;
        b=xcl71wT34j1bsf13HDeHngz83S8Yt6n5jeXVZMoBTZMYwdE7oGxOIRLzwVHKz0EKUs
         Urzgwddd9ze/l/kcij/RHJNT1TbBOLiXUUbHuj1NUDfsz//GgCO8E16WuwsXjEfZKTvl
         cNzSdUcaNTZOo1z7rJNTY7IvzicpKevyfUC69Bn8Vl0hLqjEv5ras7DuTvQhKbzTx2tE
         yMimI4RIxBEP/SI57X892z2plKGZFF5lrF+VvjN1O5pLpUoR3/4zXOjrUi7aeNtwv7Xg
         Kxb2c6BlxrqWPFUxgIyYafrID3yGykotuyE+wPPMtH4W38/xfc97MBNJxPeEJNikNxf+
         37ug==
X-Forwarded-Encrypted: i=1; AL+hErHAg+RyPDMZBrIAJJSlCmtglFKRBSi1rsbIJPQrqTiUKfwWPQRc7t+BRDGbRjlvQx6E8GU0Kttz47zvH1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tehgKEazkr2A3uV2lUMI2GfLjy0dg/znIjukbjI5W83pacyoM
	RrqsCZojS1mLCr8xGlryV4TXb08YOlmL9rQQt574/QeMdVhUr5HpO1sY
X-Gm-Gg: AZFdTZdqwOQeaZRNWFhpPGnAr9IlgLOy88Nj+0eDwU97+LIwL/cKkgk+Zv1hMQkla8h
	RJuESw0aw13Z4SgfSuBJvPIOpcUlNcx67PkkVWuotS36hzNdoaG9I1sCd+4eYlRQe6lg6Bi5ha7
	YHwLvj9RtlTHsVMqgcASuCWnAQIUYG0NDRxDhODXlrGj27/6nq5/zPpQTmeHemVkbm9Z+Eqsk2T
	33mk5ylX4Gad/erUlqVduewbWZXkzqji4A/O5kk0UNFCEqtr3+r7t2ESv7bPxwixMxwZV7dufXv
	ySERz5aHD3nIW2HpJJy+KgBk8XUVhh2KOLhgbA4/obQzT2PzBbDbco+08pv1rm3LN1VV+DAYaN/
	s8yQjv3oT4Jw80g3TvJWV756UHCMvwJoR4SGpy6smHVO41rEVwBJC54tZUuiPMkoKCp8ClOWhD8
	MkSYEK51/Uzn24poEX1Zcm3HVhNyF6Qnptty7JY/8MJ1dxUAi1deMd/bJAIhwCOHmop0aLaZPw7
	0mcv5tQ8sRTldCavzapAtDSd56+ITYb6cQrFRIlPh0nadMiSzjPFwgw3VIIQwBECAdtWIYXUz6n
	r5hK4wujUmwZ9fD/loKLWA7UIl12HoJpmx0QD8I8Y1brHR4oRUYp25xY49VhEi5a23SLDCGlyHc
	vHyi5ETiv+zMDa9eI7CJoopsWO9Kk6Q67uwiyc693yctcyCZNQoklev8kg8Aw0qVbprTrMMWjIQ
	uoQQyqnhguJEeP
X-Received: by 2002:a05:600c:4703:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bbeb8bf3efmr146338195e9.7.1796541064779;
        Sat, 05 Dec 2026 23:11:04 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm93147895e9.2.2026.12.05.23.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:11:04 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Subject: [RFC PATCH 3/3] NTB: ntb_transport: Keep scratchpads in a cleanup before first link-up
Date: Sun,  6 Dec 2026 10:09:59 +0300
Message-Id: <20261206070959.8519-4-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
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

ntb_transport_link_cleanup() clears our scratchpads, which hold what the
peer writes for the link setup. Right after probe, the cleanup for the
link-down seen at probe time can run while the peer is already writing
them for the new link. If it clears them in the middle of the peer's
writes and our link_work then writes ours, the peer reads ours, finishes
its setup and does not write again; our link_work keeps reading an
incomplete set and the link stays down.

In a cleanup work before the transport link has been up for the first
time, keep the scratchpads, except QP_LINKS: a peer that stayed loaded
may have set a bit in it for an earlier link, and it sets the bit again
only after reading the information we write once the cleanup is done.
After the first link-up a cleanup clears everything as before;
ntb_transport_free() always does.

This assumes the scratchpads hold nothing from an earlier link at probe
time. That is normally true after our ntb_transport_free() or a device
reset, but not after a crash or kexec; there the probe-time cleanup used
to clear them.

Seen with a test-only delay of the cleanup work on two KVM guests joined
by an emulated NTB device (qemu-ntb): traces showed the peer finishing
its setup while our MW sizes stayed zero.

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 478f2f6a3..5734a7a84 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,6 +253,8 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* The link has been up since probe (under link_event_lock) */
+	bool link_was_up;
 	/* Set on a link-down event, cleared when its cleanup runs */
 	atomic_t link_down_pending;
 	struct delayed_work link_work;
@@ -1056,8 +1058,16 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt,
 
 	/* The scratchpad registers keep the values if the remote side
 	 * goes down, blast them now to give them a sane value the next
-	 * time they are accessed
+	 * time they are accessed. Before the first link-up, keep the link
+	 * information the peer may already be writing for this link, but
+	 * clear QP_LINKS: a peer that stayed loaded may have set a bit in
+	 * it for an earlier link, and it sets it again only after reading
+	 * the information we write once this cleanup is done.
 	 */
+	if (for_event && !nt->link_was_up) {
+		ntb_spad_write(nt->ndev, QP_LINKS, 0);
+		return;
+	}
 	count = ntb_spad_count(nt->ndev);
 	for (i = 0; i < count; i++)
 		ntb_spad_write(nt->ndev, i, 0);
@@ -1193,6 +1203,7 @@ static void ntb_transport_link_work(struct work_struct *work)
 	}
 
 	/* Publish the link only after every QP has been set up. */
+	nt->link_was_up = true;
 	atomic_set_release(&nt->link_is_up, true);
 
 	/*
-- 
2.34.1

