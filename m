Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825239;
	b=i+cNdlm+I0TjM6PYZ8fn1fACdFqNmD+H5r67mYCkXZsgWMKt7gGOyk9vCEKqBqypWy9w
	 LKhWrFp3GUWBOauS6BmzCYDm8mvsyjkiJFka1uXOY9SuTGTO3aJxeBKxDptfcUmnUK8Sw
	 HWVQRJf/B1WMoibiZlxIi/gOHho22lpbNH8A74a/jZvaM+ORUAZYqkL6z8WGn0QpZmflD
	 Zj1mK5s5/teoGLUoKAqioYuNaNJrUuWM3hL5nuXzuXcNwREjcKEGv0d6NNmtq3O+Qmwyc
	 Fmp8l/WhriffbZ7+08VBzb9OnswSucMdnNQ232KpYbvI1aLDoPjg4KKt7QjxlFju8gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
	b=UlBCRek0CGP1OrovFwnRBQiko8NJieUHxafQHICXianOdT7r9hm1EkR4H9tfN67wWL7f
	 eF7eLWnVoMf1YV3iPWFBmApkmlmZ9VdZYBEoktOJQUYC/wjQiSR/sIR9GI4LEnZNejLGk
	 e7rV/AXP1JSk8ebJLL5KrSV8Y881U/VWXWE+Of/GRB1dIu85+fcuJqQ6uaU7WHr7GsI1T
	 KTwUSWnZff60Ml91y+zGZg+sdd6nLQdJfwmFq8otau+O6HGAK4CxcG81WijYzpdW7lco3
	 Gjh4Z5gpnF+zbiCu8DFFb+mVV2lP0Xlae2XM30TLHYXdUhhapbDYhkQVrdB7bG4y21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuXzdUW2;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB3E606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB3E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuXzdUW2
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f1a4443407so4656735ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825238; x=1797430038; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
        b=vuXzdUW2vqGZV8m2v3fzp/IJ4B7Oy+aaYI2XqlLSQQzcHaxoSeUL3wHyWVMwWacr//
         ULs5beeYlH2wQZngbs1crDxXhU4Bw3kvqnlPJLTr0yfJu/9yw+nMBmrU03xJsW4R8n4p
         jhe5I4nwiaVNxOudhWItUaG4dSEAc8h+PuViJ8wV0sEKv3BAm+WSKXgeurpPRTdhI4vb
         94drTcGArH3U1L2nAQN/HDnxuMo6TYfZgkQhJtlVaGLJnenBka1YBZP+tcpVTQjEC93p
         j58riHE/nwmZnPEl72tVAxfrmUrgJ86u4C/zUMaMDkXMksC5TYECHK0kMVmAOGvRkUOO
         3vKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825238; x=1797430038;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvQiR3QTPDCUS2kc4UQBTlk4H0HSp4H6a4aa6kD2rLk=;
        b=c+X/eZi+Xgls17CZijxRKQ8wA+m5gwcCdMOSGjimP/SF8iXrFuuhLWWAwkY4h8h86e
         NSCTuHFTcHtH/sehj9XYNdb3wXojVKN2F6gBD0NudQVX82doO6gPqoet6eRNHNp1d5Db
         KxrfOLp8yn9s4cEbwMPkfbOX0tNJ4xQSbwhoWRwln0HdrX0RfFHGcC7N+F6Udpartydz
         A6V8D2wX0RUMfapxZcPiBIS8KrkZzaZAMLP3hTEOdE4EPdQT9SYH6pZE8wS6pVXAGsNw
         nad9pRjcMz/BuSBAa/s+fKQHgzsy3XMOI+fMg+YnTXWX7pNjOS0ue51OgYxxZxc7lU9d
         8s+A==
X-Forwarded-Encrypted: i=1; AL+hErEnm0Ot+Sqc9Ck8e95KU/XhgPtPAtovSwoLXCKCW+UYW34Pf/6g/4Ba40d11rUGKKukokCmPXLrj6wU3Jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs1e2yCGHZCydpMMA0lGC7S+jOcSMwgh7dt63u431lHW+r+Psd
	Z+f0HezcpTfKJ5JUVrXVZ3dQsAwnK4Ztrlku0PSaVsqQRvJ6j2en4qS7
X-Gm-Gg: AZFdTZfrjVdWHuAqK7ayUS21n+zrhvvfMWL9KQFj4JXXD58yUOmP6y9LW3t3xSWvYuF
	5INHJ22Eu/KC7SWFwGVg8Zdr/T9XCOrBhA8TNYUoJivWvkATmbk1RyLBcWzcEcV0fHXgQ581gZS
	rTgr1rU9QyUG2gYuSfF6Jp0taqYhs+/F7KEGUNMm0qbZINQWcxDxtAugZjIg5J6b6rjd2zRFfLp
	SVKy2YTtiT8qwbqA6RaKG+wZtdhoUJcbS/Hhz2gPIlDxssc8k/n6zo+vCzsATIjxz0FgYhntU1A
	bKA2m7L5A9Qdv+yKlfbXYGXZaanZzq3kTqf7ecrrIPU2ju0QlZhuEfBZ0P4iahGSVCu5wPaIWrm
	aBhLFOgs5ra4j8+E1dwA94ECruH86F55/aajKC6fz46XR4PisF/s2vZ33ioXS5AOU7eJpCTXev8
	IWVE5evV8xVGN2NE837EPdEqZfZODaH/MuMp2JTFPhFu96gdOz18LPxjCZ75UlJ6bWRFZsE1l1k
	/kQsjgyM1gKXdDQ2tjerOUQxnsSELdYBrrTF4sGLfHe2ivNO+N5ws/Qhub0MrHhp/BYZu7KXDYl
	E/wsSvRGT0cIlPyiDTl3vKldI2j9JSxbYvM449gL
X-Received: by 2002:a17:903:144b:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f42c596233mr26775405ad.44.1796825237700;
        Wed, 09 Dec 2026 06:07:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5a44sm17240645ad.20.2026.12.09.06.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:07:16 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Don Skidmore <donald.c.skidmore@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:07:11 +0000
Message-ID: <179682523132.1752600.56310336593378823@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ixgbe_get_link_ksettings() translates hw->phy.sfp_type into an ethtool
port type. The passive direct attach types (da_cu, da_cu_core0/1) are
reported as PORT_DA, but ixgbe_sfp_type_da_act_lmt_core0/1 are not
listed and reach the default branch, which reports PORT_OTHER.

ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set these types whenever an active
limiting direct attach cable is plugged in, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for such cables.
The link itself works.

Add the two active DA types next to the passive ones, as the 10G-BX
types were added to the same switch in commit 483dd5f36f89 ("ixgbe: Add
10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool ETHTOOL_MSG_LINKMODES_GET -> ixgbe_get_link_ksettings()
  (drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c), phy.type switch
  :323-335 (SFP+/QSFP+ types) -> inner sfp_type switch -> default branch
  :378-385 sets PORT_OTHER.
- hw->phy.sfp_type = ixgbe_sfp_type_da_act_lmt_core0/1 is set from the
  module EEPROM for active limiting DA cables in
  ixgbe_identify_sfp_module_generic() (ixgbe_phy.c:1625-1636) and
  ixgbe_identify_qsfp_module_generic() (ixgbe_phy.c:1940-1947).
- Effect is informational only: wrong port type in ethtool output; the
  FIBRE supported/advertising bits were already set and are unchanged.

Similar fixes:
- 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
  types to this same switch.
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  shape, new enum members missing from a translation switch.
- In the same driver, ixgbe_supported_sfp_modules_X550em() and the
  82599 SFP init code already handle da_act_lmt_core0/1.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..3454a27fdee1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -336,6 +336,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 		case ixgbe_sfp_type_da_cu:
 		case ixgbe_sfp_type_da_cu_core0:
 		case ixgbe_sfp_type_da_cu_core1:
+		case ixgbe_sfp_type_da_act_lmt_core0:
+		case ixgbe_sfp_type_da_act_lmt_core1:
 			ethtool_link_ksettings_add_link_mode(cmd, supported,
 							     FIBRE);
 			ethtool_link_ksettings_add_link_mode(cmd, advertising,
-- 
2.43.0

