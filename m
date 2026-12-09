Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825185;
	b=w+zukmBp3U6gvpQeAqP0ombTIsaUWEh0L5RqKsni3dkzm3mLuCsHO7Ny+91Wq5dxnw/V
	 eOJwy0KAXOTnmOL2ff1xnZ/+PLaZRKrV+QQ1Mu6TidjZhf81KvySTOvfBf6usAFCzzxxi
	 ZI0EEoE9yoF1u6Dk3qYbNGizPiyCXXDJU2SCBgM4cxNtdEr1yk/zNAxbMk5CotOPnmz1q
	 3LmwStcW+QrmYG1AP6HT3bXECDUS4EwZDwlIJyxiaCGyCSYPjomupyAwy2tMtt6R4sn3d
	 ij+bM/6hXdy+W1AanimAzKaWPSpHw0vHZG/m0IReACoS1RDFVcIoJUMph+AP0zQWdSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
	b=vWrO7Ypnx35YWKMbbxtCge+8391LharPgktb3oAt5p2Nw/Pwh/R6oZV1ISM22jvv8ktL
	 efQRJQn029Qzm/QPaTEbTPyCQGWiiif5FVlotipDcL1NezOAsrRPILeN1p1iJgRYtRODv
	 Ln6taUwt05/lMEyNXGjnyptyYLfMNIJKwdq1Wp1G1Vgqm3EKpuPJg1vjblnDlYShA+yGN
	 wYc4h8uPSiFeV0sDRAXy4PMjISFs0neclH8oxuOGvIICMjjZmyRzS3/3vMrP4c1koS5hq
	 3x8ldIrWG3oAUjfVKFEu7ejyiJ4aJwkbN2NdnRBhMSB+EfqMSYlTF8vQWC9sFBO4Bzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osTa7ad5;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC66606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osTa7ad5
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so758285b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825184; x=1797429984; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
        b=osTa7ad54fhyChqCaeU9o+33+Ajq/uM2TcOIWBhOFAKNThtiUqf2MTb2Kd5nVe7j5B
         ErLmnJG8tIhjmYqpJxEYGl14O5KRtvTxmYIu9EFw0BIqG8BtM8JaY1D8pSr+RArQ5iMv
         xacRZWeghVu9Ixdccs799qSxXsp/MxhhEMAGq4VnP/ZpVq/mPEQQvplG1DVE+9ZvXAAM
         amB8mJQzPFohWS2BnvU5el1xEs3tbd7utOqyJyrwIe6vkvnhxzIvBO+ECts0CRll1e1E
         DNT86rTSciPoa1HnUVQKeJT/kiVtZkDSNMVuq6wi4sDLSOHjz3EllActZhOnDQM0wdd+
         z7uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825184; x=1797429984;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewKkcRW3HlAb+KHix2DgC1JFv3gzH/tqphapVq9pIa8=;
        b=mzjbQCGeGe9qTRME/HVjQ3XIwdBXggW5wGGXG3Ya82RlkoZ5//tT9n7mTzZFsQBzIa
         SLUc2eh/YciyhLv0ww5KqxhXrlfASxNj5glSTVyorgcfTxYUeItN+1Pe9nRRT8a+e+2H
         rxvJgjBNe24utor6PgHvTsv9+pEkmfPvz6623snAvWoQz54Ccg5hr//EC132fJVz8wkb
         BUm5y4u0ZMVJolql+ZW7DQRwqBL3nsK4AWsYKt66NDBXn6Y6mL8M/mdX9wS3oBc+aiPC
         MgyBirkST3fzYpwfp0Io629rmulA2PQs0KaYSz0YVIFqLTYLcB8ExVa9qJEM3dPY1kZt
         krHg==
X-Forwarded-Encrypted: i=1; AL+hErGwNlxhH9xBCSc81G/mos0+gii6oM9NnJnd8F+8lSIzmP3FWDxAIRq4LHfDDpj56G8SmkxsAVADm7YD+oQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHtdVMFKK9Xg4Wd77VK7HQ37UR7XFgsjdxIfBxycpIvc1A70HF
	o5Pw0VtYLM34Lb/Xf3Q0ez0HRGqKgkNlD5P3qR3w54zWpn5/GgJV0hOu
X-Gm-Gg: AZFdTZehhW8PS4OioQ6562TnJB5r/NfEP85fMIHVf82YURFhdQ19ndS6d6SonIUbBFl
	QN9nwtH7kdPgM5ZuPFiW3eARBCMOKEJ7938Al72UljnF8X7KxeqA+bTloWrOS7sHvnLuvaCBBIQ
	NYQ3SiP+0wM52rmyPMwwIZBc8xQLH2O1wZ2O65+az1Yv2HTFmT6Tr4x65KWd6QBDPgVXMiPABoG
	R49464Z0IYd9wUdWtXN3KVTAIcWDExYDu2+JzJm+hbDqeVttNCPilB/UZ7j83ySYdHHsvFWeCoC
	Uvs5jmrbbfJ+gywzE+96bsgNymvtYEmT8ijWgZTkXGEJX+1BBV+g5ofdkPvpz9ReTCOv3lqlzLh
	iyt7PYmrf0l4KNtcDNZHHG0dEuLCBpMilaVjRzc1XIoNtNs0uzkbID+naXSFy75MfoaOQlqdlN9
	n+1v3aJfIpxj9VCqUkyoDcaimXjJ0njIWP2dUtpqD+hvqZ70l8pS/dgINLmiGQHkfN0WvjdluQL
	lDHSuQTuHRrZVdpK2yuLlbQDdk2SNQvfFh0SOX5NgwZYQzR8A+Q04rI24oM9sHLdX5C7dcuuaPf
	J6pm6P0dakUon8nfKqxslUdHRg7M+qn809CIcUyl
X-Received: by 2002:a05:6a00:3c93:b0:882:7bed:3b3b with SMTP id d2e1a72fcca58-8e5000a2af4mr2914621b3a.36.1796825183848;
        Wed, 09 Dec 2026 06:06:23 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb5d2bdsm1728106b3a.54.2026.12.09.06.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:06:22 -0800 (PST)
Subject: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Mateusz Palczewski <mateusz.palczewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:06:16 +0000
Message-ID: <179682517631.1752025.8370989447810280025@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
port that supports 5000baseT_Full but not 2500baseT_Full gets
I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
not supported' and returns -EOPNOTSUPP. Conversely, a port that only
supports 2500baseT would wrongly pass the 5G check.

Check for 5000baseT_Full in the 5G row.

Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_set_link_ksettings() -> i40e_speed_to_link_speed(5000, ks): the SPEED_5000 row 
tests 2500baseT_Full in ks->link_modes.supported (i40e_ethtool.c:1188). Real NBASE-T 
parts support both, so the wrong result is only seen on ports that advertise 5000baseT 
without 2500baseT or vice versa.

Similar fixes:
- No close historical fix found; i40e_ethtool.c itself uses 5000baseT_Full for the 
5G bits elsewhere (lines 863, 876, 1386).

 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..5a4d3dea3f2c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
 		{SPEED_20000, I40E_LINK_SPEED_20GB,
 		 {I40E_LBIT(20000baseKR2)} },
 		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
-		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
+		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
 #undef I40E_LBIT
 };
 
-- 
2.43.0

