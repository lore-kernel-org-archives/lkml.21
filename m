Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964825;
	b=nUjbIe4yw7ynbt8xOM9gA4ykfouE08NAVd6Q9Fa5fSe2Lh2zZIOPfGBEvWdlG0jfzWL9
	 aiPetgPMgV/BNRCLwtIcRdzCIHYNpB4c7J8K40QyGPnkJ4npjHaWbUtMORZC3l2jKuao8
	 RGG31ScqeK3eS8RRV/+sJf2z3jC3RZjMHynuWj7gMZPf9iflVvd+hXGMInjY3q7TdCAHV
	 Vzwfsv+VFpeUkSKesgm2zNkPSn6hXYHrOjg90J/ky5vVHf7Q2KW+zo/aT+Cvokb0lLk/e
	 70Da3aSro86qOjxdnamyCkcmzHk4Mb9knt5IbCqrp/R+CN6eUgWwC8upYiCVqmv6J8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
	b=d83vlWmmEn8NScdqClzf+Wlp4N9G+FJEru0FHjvBLNYSWfIxQx8SXFFhutJYs3//pW8H
	 DfIy+fPHK2+o2ULuIZDQJloyenTeoT0CRUQzo2tzMacvGaszOuXJTVxKcuC1RjyEtI0DF
	 +H4PBr7L0/uaSgM4B8dwwDepQXLx72C5e9Q1Uaz0RyPjkDDd804Udoqj9otoWnUW/py9j
	 KxVxsGpPFOyEWuPrQAob9ZG8iFxkQFUE+ca8T97e1ykeJ/XHp+RWHaAsa24mM5RIb/ayX
	 NA6to+Y4WE/sR8BjryapdiK1B7VvYas+jbeggQcoNXn/b529xPaZrZLInyuP6L5CSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up6zJK5k;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57237606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57237606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up6zJK5k
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so181774b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964825; x=1797569625; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
        b=up6zJK5kSwgqfjBGKQp6PD931/oZ391IC3jvsk1/i77pRjV3MLh0sjgYnoJc9lfy0Z
         TmYcfxXOjcDL1GpAbjZXB4J9rMAFbG/fCGtaycD7jL8C0ZjwsKAfBe/L2Q40e/h3ga/u
         USOj6mqZTh8Nrk8oNPEm/lD75fMGqcJWjOC4AXYnPoVblnoA0WtD9CxlcPkZOybPHi7j
         8IM0+ho/p21HJMZYfnGB9XFGwLseTKB9kebep+owFw+UMz8JZNL+7MFEE+acRPkV6O7f
         Lmq0h5ZaZGYDI/Sxr+NoBVJAFUbZFrSubRyITtKRDTI5R4zvOlKc7vz45O6LfsuxZvQ0
         8GpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964825; x=1797569625;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSGVGy0YhEcntr82i6cteR+TgYEQ9jVIuqkZ9avqUao=;
        b=dajyKWT2KCnOeP8umDyff4gPtycsbJa9tHrSmnI9HBwW8JCjGT7PmCkZ/XrPWHXRyu
         NzywTgJzyI6xggiXpYkHvPef4SAjQwXzaGlSFq41xA5jYkUo+uYsd0me3NUgA2yFY54w
         kyfxH2/siqPre9ra01ZzwxjGdMugi2Vz0I6dGp4rguFOkN0p8eV/ywVC4Dyevi7Pgs4/
         TUOdqQXG+bJTl/dGdcVay5TdP9IW9CN8qni+UoyRYWXSTJjqHhC09TNfTjlt6qSXro3H
         chFHZUk4nSwiIDhETh5fBa0w2rlc33GJXbiQ3VEt2BzkYnOBWJujVbS3BIR+ud0J/SGQ
         Konw==
X-Forwarded-Encrypted: i=1; AL+hErHXH4PRL5dE1oCL8IEcsowM5u0QPz/0889gqZHFO4tF4kL2BEd0CeinzSmGS7GsEJqXCrOW/uBq45sZz3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXrv0aj8k5k3QubfnLhf6CuoL0NhWP3nXnzBC+YGepy4c+o2KC
	YrhrY1Fe36A5KpH4KeM/DGrhHI7lSQyDco2l18/5uTycy1W2x/eUBKEL
X-Gm-Gg: AZFdTZeZOUmIW+iobqbEwpJyfgZHFECMukNaQtVjLmoBx3jj3BnTpdLp2yUMC04WMpH
	a+reEpspfpldLu3h6cxbXCFqzvp2Y2qf3az5S3uiuCSKR9fj1+dpj6fhaDa667GfZIpycwyIpkq
	LObATawSXlNBgSRQfKnw7ZN+wVIn1agP9xc+F7x/VheBLCXlOT25TxOj+DihkxvF4ZHtz6Mv8dc
	BOb2ZMxn5lOttmM8MRkr6tHrSc6tNDVDKE3ExCqyG0HyAljWNCtP86HyM72BLv3BAYVjfpKFl5F
	f3j3yhi332KUYm7H05E3qOJWH6Z2UjN51hc9TdXUNyUBM0FxppkqowVaQEkj6mRI5lMB/0bYIYE
	3xmq4SmjDihfgxEWO31qSHAX5SesCyTM2vm5TODiQck+imm+YhYm1SU9QayFQElYKQx4ogAmeMQ
	QCvYwHwMw+Qyo7c44BJaaJmsieNn+smS3g8CABQFOPsQD3z7BaDtuBkPcfvWV1iTGhgbWjQQh/6
	xq8ne7a6T/ZsetaSY4C4yDfqke/jh8eXY6E5uqo7oUD7KzPfHNdnE0or0gfISIIz9ET1WAK9MLH
	bsT93C3pmy3GXXEXqgS3tiVaXzgqoTEmqusctMpy
X-Received: by 2002:a05:6a00:2996:b0:8b5:c1f1:e94b with SMTP id d2e1a72fcca58-8e7c5c3319amr1599812b3a.49.1796964824617;
        Thu, 10 Dec 2026 20:53:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f578sm682980b3a.47.2026.12.10.20.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:53:43 -0800 (PST)
Subject: [PATCH iwl-net v2] ixgbe: report active DA cables as direct attach in
 ethtool
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:53:37 +0000
Message-ID: <179696481769.2233426.18330920650145429874@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ixgbe_get_link_ksettings() first switches on hw->phy.type and, for SFP+
and QSFP+ PHY types, then on hw->phy.sfp_type to pick the ethtool port
type. Active limiting direct attach cables are missed at both levels:

- ixgbe_identify_sfp_module_generic() sets hw->phy.type to
  ixgbe_phy_sfp_ftl_active (Finisar) or ixgbe_phy_sfp_active_unknown
  (other vendors) for active SFP+ DA cables. Neither is in the outer
  switch, so these cables hit its default branch.
- ixgbe_identify_sfp_module_generic() and
  ixgbe_identify_qsfp_module_generic() set hw->phy.sfp_type to
  ixgbe_sfp_type_da_act_lmt_core0/1 for these cables. Neither is in the
  inner switch, so QSFP+ and Intel/Avago branded active DA cables hit
  its default branch.

Both default branches report PORT_OTHER, so "ethtool <dev>" shows
"Port: Other" instead of "Port: Direct Attach Copper" for active DA
cables. The link itself works.

Add the two active SFP+ PHY types to the outer switch next to their
passive counterparts, and the two active DA sfp types next to the
passive ones in the inner switch, as the 10G-BX types were added to the
same switch in commit 483dd5f36f89 ("ixgbe: Add 10G-BX support").

Fixes: ea0a04dfc1c6 ("ixgbe: add support for active DA cables")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Also add ixgbe_phy_sfp_ftl_active and ixgbe_phy_sfp_active_unknown to
      the outer phy.type switch; without them active SFP+ DA cables from
      Finisar and unknown vendors never reach the sfp_type cases added in v1
      (Sashiko review).
    - Drop Don Skidmore from Cc; the address bounces.
    - v1: https://lore.kernel.org/r/179682523132.1752600.56310336593378823@gmail.com
    
    Similar fixes:
    - 483dd5f36f89 ("ixgbe: Add 10G-BX support"): added the new 10g_bx sfp
      types to this same switch.
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
      shape, new enum members missing from a translation switch.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
index c98c440ccb20..64766328d72b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ethtool.c
@@ -323,7 +323,9 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
 	case ixgbe_phy_nl:
 	case ixgbe_phy_sfp_passive_tyco:
 	case ixgbe_phy_sfp_passive_unknown:
+	case ixgbe_phy_sfp_active_unknown:
 	case ixgbe_phy_sfp_ftl:
+	case ixgbe_phy_sfp_ftl_active:
 	case ixgbe_phy_sfp_avago:
 	case ixgbe_phy_sfp_intel:
 	case ixgbe_phy_sfp_unknown:
@@ -336,6 +338,8 @@ static int ixgbe_get_link_ksettings(struct net_device *netdev,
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

