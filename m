Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060851;
	b=2zN2H3GK3wvGAxwK7or8gw77lCa4iLlDq85MzV1sqmisoWMGuj0tQlZSOg4TuJOYafJe
	 0nldXTrQ7TYMN9cDKTEmVnuM+ePpeTUTSV4wRO2tEsyT9ajH1Vrp6vs52fpStEGhdpw7u
	 WdRR4jPGTOK2I3KsNYCuHnOWzxc6dnd01i3DEedwju7QKkZbto+xb3rAGsA6+dIQkO3OK
	 ma19oiwYmPBslpmz7lfldTZYJT7w3Z6LKDExsLjeYdZf7l8zSQ5eJgFC2zc7REzeUu5BS
	 vXFj8tlm/SFeVMJ2Gc2sxD6Ixw9NtlKh3ncdhuMdaOAtLzMPpvSuAIuQZM3A3/TDAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
	b=u7y6bhFOY4OwgqtRYGWz6AwUAtsmFT3Sd7GUCGujtrPK1MvhU6otH+8GSlwsTuwtHG9F
	 3punxiHdZVxjfUcc8cnb6CKpzY/+3P903Vyn2lBdFUCjyutyN5omKv2IRDqZ72ZavWN9J
	 zv8tA3h2NCOzq9lDJy4l4ma5i4t15LBzvYX7bP3QIIrZMV2PV1mm/8b9U+a9qI274QCvm
	 +xrk4FCqPy+qFNuIzaPouSaO6gY6zYSlzqBXcK71PBNRww6G1bv6K3zqDbKEubNGkUbHc
	 WJKd1Qek805dA674QfMe5nolx4DoG2ThdYvyjgQpJq6sm7FpggPbsf0lVrkauBOQWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVT1Hz1g;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F46606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVT1Hz1g
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso835991a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060850; x=1797665650; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
        b=hVT1Hz1gDD5xo8ViXp/cFX2NWbsTU6EMZDyAAOlRYw1fbjguJ76dXls3A1/feqWL0p
         NuzdHKNBpBhqgMXQoKVE8XR8EMyqq2OJmIcBkNZ2Nbc+AErQfVejSRGB+CrxFeer3uP1
         nfgChMxZLVdMQ5KBt7JZ2bI31NgtwXGnWtIhn/PMxCkBCkmilEdCukVBdGEtHFuqsOaJ
         tL1QBsiEPMjRUnS2mx1hd/Ckj4gj+35G5ZZXJH4Nk8rz7HyrW3xaen+XglOI4iCuqLM3
         nqhrSImZoSDaTeD2jdmFnwdUUEROfKYnZxMpDpdu2gaKc0MUufylEeKiQHwO0x0kb7JC
         OL6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060850; x=1797665650;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zx/OMwhK3dElqoSIvCuVgH9q35A4iNSPd8oYEXrsMhA=;
        b=kPif6xbptnk+ceSEKt/AafsGAI7krqFbVKieuwr+yPtyuJV8NGMy8RWPRGfDghFg8s
         QmFgHURpjtRGDK8nYz+wNwnEiYssNmFIB5fPkwo/k22f9Fd3hAg1JWmlAm0ahTXK77c+
         4Uud+n3yHmHaZSIKSbftglNRfPKfeAH8ZHr1GSmcpPJgpRxLUvgaMxZo3E3TdCO8wZsB
         h5Dc6zayB8lCd3uyIUWTBAkcxoW9p0xifRqPUYGGDhrR0gqzxZ7fTEL/JEQm3cm1lLsf
         3TowZwh8xnUH13hYwHGH8iql70Z3sIOFGmlyZPKpcvKvpEE2PXdFt7+ik3abKPDKbEfI
         XVAg==
X-Forwarded-Encrypted: i=1; AL+hErHNXFtofohCDzpfOnYcWzp8PE9H3L8jUd2lUM4FdDofkGNafnLXe/tbzUfwh9gY7Gzx4snJ4U5BOF1yTs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKakB7UJjgWs3X0ZhnEkq/iahulx96txBUtdNzxGIDPMRrSFML
	BY0RplWzbavnAt8CMdq1Jyu9305V35wK0SEsIc0zOS//aUBwx6QIuR/4
X-Gm-Gg: AZFdTZfXxGGqVrT8sGcSj8oawZWi4ebOMQ5j6YPZHirwEejPBnk9i5ryWssPqGM6MgN
	O2hRu8tweN7Wdna4Gpld0kHV+4p6jPgSJQ1c0yHGypMEVsvAC7N2NKzYGu/XMdwpLiKP3szl+Hx
	PoSZs43eWx5Q6qOzDNdRUF3//aTcpkbpMhgJE2DR02XhvGKJasZG2nO/ihzgxBNMw7c48U9FOpL
	VgDAbg5W2u72uSZIYrsJCpZecWSTTzHhM23pPf9W18MVWK0mq+mHOZKdbTrPNN+szgOr6JC2itC
	lCcr28uPkeAX/J7TltONB+Apd+/XEvncxYbs28fvPRRbwiVL+Qtn+SNl0hAdMMbZv7p1nHUnhFB
	tIQhaDltlXroQR6UDbEeITiQ0tnHalBWYl19iA3euolhdkOpG0w3lI4db56rpJuBzOLZ5jgW+tJ
	C6tvTBmmchN9aMB0b3qqfm2OjbGsLP6OmnMVOwv8lsa1BKSDmBcKp7wEIQdM4H8C3ABK3hH8CPy
	fBG71l2RXaLbjYyz/WqQqYWZmW3Z5VFRirMrlraBdcO47kUTuooFAT0zaFkd9HOuju49pzOurhj
	9X5/Jq4kXqmIRBw5vOIJXvEiDPDYiuP7nKfzRsP4HJv5bWLOvPNu+Fju9X8kNw==
X-Received: by 2002:a17:90b:48c7:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b8e9fc08bcmr93421a91.19.1797060849866;
        Fri, 11 Dec 2026 23:34:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm7294708a91.14.2026.12.11.23.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:34:09 -0800 (PST)
Subject: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as 1000baseT
 copper ports
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 07:34:03 +0000
Message-ID: <179706084372.2541082.1987419293392896213@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

I40E_PHY_TYPE_1000BASE_T_OPTICAL (a 1000BASE-T copper SFP module) is
handled inconsistently:

- i40e_get_settings_link_up() reports it as 1000baseT_Full, but the
  result is then intersected with i40e_phy_type_to_ethtool(), which
  lists I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL under 1000baseX_Full with
  the SX/LX fibre types. The intersection drops 1000baseT_Full, so with
  link up the port reports no 1G link mode at all and
  i40e_set_link_ksettings() rejects 1G advertising or forced speed.

- i40e_get_media_type() has no case for this PHY type and returns
  I40E_MEDIA_TYPE_UNKNOWN, so the port is reported as PORT_OTHER without
  the TP mode, and i40e_set_link_ksettings() refuses changes with
  -EOPNOTSUPP while the link is up.

Report the PHY type as 1000baseT_Full in i40e_phy_type_to_ethtool(), as
i40e_get_settings_link_up() already does, and map it to
I40E_MEDIA_TYPE_BASET like I40E_PHY_TYPE_1000BASE_T.

Fixes: 48becae60f7e ("i40e: Recognize 1000Base_T_Optical phy type when link is up")
Fixes: 1eaae5198e0d ("i40e: convert i40e_phy_type_to_ethtool to new API")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v3:
    - Also map I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL to 1000baseT_Full in
      i40e_phy_type_to_ethtool(). Otherwise the link-up 1000baseT_Full is
      dropped by the intersection with the capability masks (Tony Nguyen,
      Sashiko review). Add a second Fixes tag for the commit that moved it
      to 1000baseX_Full.
    - Reword the subject and commit message for the wider change.
    - On autoneg (Sashiko review): with media type BASET this PHY type can
      disable autoneg, as I40E_PHY_TYPE_1000BASE_T already can. That is
      intended, since both are 1000BASE-T copper.
    - v2: https://lore.kernel.org/r/179696485370.2234001.6506571797373415653@gmail.com
    - v1: https://lore.kernel.org/r/179682504540.1751088.2207882516178221625@gmail.com

 drivers/net/ethernet/intel/i40e/i40e_common.c  | 1 +
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 6 +++---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..eb6efb99ebae 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -564,7 +564,8 @@ static void i40e_phy_type_to_ethtool(struct i40e_pf *pf,
 			ethtool_link_ksettings_add_link_mode(ks, advertising,
 							     100baseT_Full);
 	}
-	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T) {
+	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_T ||
+	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL) {
 		ethtool_link_ksettings_add_link_mode(ks, supported,
 						     1000baseT_Full);
 		if (hw_link_info->requested_speeds & I40E_LINK_SPEED_1GB)
@@ -692,8 +693,7 @@ static void i40e_phy_type_to_ethtool(struct i40e_pf *pf,
 							     10000baseLR_Full);
 	}
 	if (phy_types & I40E_CAP_PHY_TYPE_1000BASE_SX ||
-	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_LX ||
-	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL) {
+	    phy_types & I40E_CAP_PHY_TYPE_1000BASE_LX) {
 		ethtool_link_ksettings_add_link_mode(ks, supported,
 						     1000baseX_Full);
 		if (hw_link_info->requested_speeds & I40E_LINK_SPEED_1GB)
-- 
2.43.0

