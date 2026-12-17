Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535536;
	b=pPRD2KwgDwDjYvzwC6prZyISsguOdPf6z1obpfnZOcC5FxthryEuOIjbqaL8dyo+7+K2
	 AHZD02xqeexwxj5zPjipxoj53W0TIGZOjm3gE3NRISwxjD7KZxrZT0XRHkIWyTWBGPMPc
	 1xexPU5YnnddNZ8PAfBZmdsqaRkn7huEsOyr1hXlgcjcbFQLOSO51Uq68zcljEBLqkKj3
	 b5h3vdDEapf80q02ztlMryP5B8mrYYJHytFTyWRWLD9jYbAo68dL42NHeaj3F+JX/7i4m
	 WGC/Bbsy6+XsSzqVnuoVfjindMntTIog2+/L3ehYN+r7l3frl6WhgnO4yRopeNq0Lfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535536;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
	b=Y40A2pyYucFmSXqlBNQjmb34Ee69nJ4xAC7fjcMbjhpDmowA3cC45rfHYe374EHUdBxT
	 sb7r+0XfEbTi1BSS03c6O2gfTM6i9o6Q2Q8RaUfZvpyDGHVBr9hGUFHJyivFikNfIJ9VY
	 VoKNCsSx2/t+QAKh5XuBgQkliVXjoEgpgmWtShLWis5UueraZKED8MmLlWIfufETlSYRM
	 UGIuoBdftxbg5sMjnkcweJKsLW08wxanE4kJcjiXCGln9z3e5eaQEgC0n6zrSz+Ll/oWB
	 ZUfLfpxuOoYI2SQKa/6SLxHbte2wJqsGzP0Tj2c9JMA1J71K2LPUN7Fjze180HWiWiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ED960A2635
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ED960A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ONaFETyD
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1006366a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535535; x=1798140335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=srwsE0m7bsDLJs3MwM8Iw2DiSwvS1GJL2Jl9x9f6jL23VZ2a7eclwNzsEigTbyVint
         52S707r0aCgdWnWvJtC9rFr5GZa0iCcuuhbFeeTVIV3xPqraQFiCheUXnmxfu/smh2NL
         eHy5Xw9ZkgFGlYCCvuwELMWPCY/YNw1wyJCmH6j+KhMa5edPglThIo3B46n3hXQLkkVx
         Rx88ay6gt7Z2HK6WDGjlmy+plyZfre2Ejsvq1t2fNH2cra3A6Ei21VTVq64zLD/56pSa
         h3SfYTxyU1PQd9hNl9dkbdmdcioixEE7EvxJF9EPJLzn/ixtx0ZUUchVItZ+j8ECZoY/
         SkgQ==
X-Forwarded-Encrypted: i=1; AL+hErE4bbdBQb1GTH2iCl037/CW61CK6K1pWdjn6nURPiw8J5D73Y1Ele3W/7bgqQQ4/P4OvUyhhBrGt997bHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7tf8IP3bnJMf7z0CM0IEBrQScvXmDZ2p57cmzjDElyjG/dSA2
	IWErjx2Zg5XytiB8JmeCr3jxfwQ9b4Xo+CsgdaokIzxJwrx3qfph8sZ38Q5bNoTue6tmjNVWZ1/
	dyg4thKKe6csV50padh3aH1wFt8RL3UzPse2A48EI561jGsW6i7c1NjNIjXFidJsl7Eck4ThH4f
	G8XrjgaFxniFIWJBgjbf2iQeDNWQwAE2xkg8Ju7WU1Vx5KRLzgfX4ZwbS6VrGimxSxRLrkoG4ne
	Ex28fhIoT8ONYcgOmWIWW0o
X-Gm-Gg: AZFdTZe6s40v6Fi65whZfN/grZZrdx3uR23XPtXpJ2YdGUtLa7/rjEdUIEcM1Et93of
	VD/Mh2KlArKStU4RZVHcWn+UZMYgqax2i85WqdrW4ZnpyZRqug1Wm0MuynWakOgQ/+eewOSnAS7
	kxy+0RTqnrf3/l/dSwe33dgWlbQImJy5owJCWM33aMZ0B7RZYBjmckVTmFzrUm5rG4epIIpK+Hl
	0bW7wmYqtFJ4PIUQ8svw+P9ho9Qca8ynSZ69Z2cbtuDY29ulo9kR3Kkoiq7NMpCalUd8uGAtXoa
	gZN7xiZUNnxOBLhFwKba0ica27i4Plj88fKInFRa2K/atgFvFOsIy76WtHHO9G/fFpBDGBOBWW5
	LwUqguFTykNdLEs42UoOWcTHh+fWyEmC/Ri2VkQvrzNdOQ7yrdcfbkHfNRN6f3oXd877oviIpGM
	QrkXZKxMlelYBrMtbe8leCKDjcKFX4GF2ZsUTK4277bIKByTDX
X-Received: by 2002:a17:90b:1c10:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b97017a1b9mr1440326a91.33.1797535535110;
        Thu, 17 Dec 2026 11:25:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9510bc434sm2557303a91.2.2026.12.17.11.25.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:25:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso261830785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797535532; x=1798140332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KM1FzY47xXI7CUiVsgM2OhwHcWNQF9lfP5/6SZMHpP8=;
        b=ONaFETyD7SMkdSYDlspYwIZKikTwMMOUuGhbe70vM8XwGEoAgURQThaYsUCeF/vxo7
         KZlgfA1B4RlcmmZ9eHZH3j4kJXzQhloZLO56X7vhaA3Ar2c8PznurRsIwVLrIQtq8Nue
         HSu42MGbUtKWU6v53coJwKV5duCD9AnIgv3RI=
X-Forwarded-Encrypted: i=1; AL+hErFnY/4E8WewlukJbk10AhwvfuT/8sP0zjOuWXZIaGce650TQx5VpouPTRtsfZSRXGLpaFOCPXgAA8mO3sw=@vger.kernel.org
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837185285a.23.1797535531816;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id af79cd13be357-94e6d544992mr837179085a.23.1797535531125;
        Thu, 17 Dec 2026 11:25:31 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm50486466d6.4.2026.12.17.11.25.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:30 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	horms@kernel.org,
	idosch@nvidia.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	razor@blackwall.org,
	willemb@google.com,
	andrew+netdev@lunn.ch,
	andrew@lunn.ch,
	bcm-kernel-feedback-list@broadcom.com,
	conor+dt@kernel.org,
	corbet@lwn.net,
	coreteam@netfilter.org,
	devicetree@vger.kernel.org,
	f.fainelli@gmail.com,
	fw@strlen.de,
	jonas.gorski@gmail.com,
	krzk+dt@kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	olteanv@gmail.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	rafal@milecki.pl,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org
Subject: [PATCH net-next v4 5/8] net: bridge: allow RCU readers of the port STP state
Date: Thu, 17 Dec 2026 11:24:54 -0800
Message-ID: <20261217192457.2164510-6-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
References: <20261217192457.2164510-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The FA flowtable worker inspects bridge port state under RCU rather than
RTNL. Prepare the bridge accessor before introducing that caller.

Use br_port_get_rtnl_rcu() to accept either lock, read the state with
READ_ONCE(), and pair that read with WRITE_ONCE() in br_set_state().
Keep existing RTNL callers working and avoid taking RTNL from the
asynchronous flowtable offload worker.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v4:
  - Rebase without changing the bridge STP accessor implementation.

Changes in v3:
  - Split the RCU STP accessor preparation out of v2 patch 3 and place it
    before its FA caller. Pair READ_ONCE() with WRITE_ONCE() in
    br_set_state(), as requested by Nikolay Aleksandrov.

 net/bridge/br_stp.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/net/bridge/br_stp.c b/net/bridge/br_stp.c
index c7e7e924f1557..e704d74e4f2b0 100644
--- a/net/bridge/br_stp.c
+++ b/net/bridge/br_stp.c
@@ -42,7 +42,7 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	if (test_bit(BR_MRP_AWARE_BIT, &p->flags))
 		return;
 
-	p->state = state;
+	WRITE_ONCE(p->state, state);
 	if (br_opt_get(p->br, BROPT_MST_ENABLED)) {
 		err = br_mst_set_state(p, 0, state, NULL);
 		if (err)
@@ -70,17 +70,16 @@ void br_set_state(struct net_bridge_port *p, unsigned int state)
 	}
 }
 
+/* Caller holds RTNL or RCU. */
 u8 br_port_get_stp_state(const struct net_device *dev)
 {
 	struct net_bridge_port *p;
 
-	ASSERT_RTNL();
-
-	p = br_port_get_rtnl(dev);
+	p = br_port_get_rtnl_rcu(dev);
 	if (!p)
 		return BR_STATE_DISABLED;
 
-	return p->state;
+	return READ_ONCE(p->state);
 }
 EXPORT_SYMBOL_GPL(br_port_get_stp_state);
 
