Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824990;
	b=G0iV2EmLzSSsqoRDHxQhYPixjRiPVdIAjPHGl0aGY6tklSt5F51unyOtjOB6QyDykPYc
	 IclTyy0PGE/79bqUUIuobMHpfJaKEyB6r2pqnbWEmL7TSnn4NlHE9QNW63WQgS7IDIXqV
	 XQOaTsaIyc2q3Ud7uDHxnMN9QV9/6XLAI79RAyekM3aLemMrOMvYqSfw2VMLErSpBAGtS
	 0GiJvW57xqfmlCqP9hsceEgZbCMHz6uH1+fKGgZub1hLfa1KuGFj9nbktvGLWkRsXeOSq
	 eqfvXeg3n4AOyetf9SPxePv6Ef1DA5rbY1atDEEvvtbjEqWFOUeTfEdy9tcbB1WWGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
	b=ieOpf/OSnkyASYfs4bqcX2Posjn/zr7Ly2NJWT7Tiy/BodPWb9QQjsevPv0sFjixrYGB
	 nEPIBUhkHH/IF/v2iQYERnN30yljlfQ08BvwK1BWG6fQRsfVK1cThIY6UAvWDIxw2HqXZ
	 dmbx2Y69NWsd36+WfwAtwVZ6jQ1H/cBeekduc7ijOCf9qoHrbZIhK3cfPJs+IKJaFscRn
	 7Kxx478P9PWaVy6l4TTDy6BYxKBT7cFZJYmWNgdOMY0o/OuvEXHkzNuleltfzi9RuJAZk
	 vhfynpG6dUFEBcLYdhanmLTqNfclD+MpUDLrhrB3tL38CXM94rZc7vFU+CDRthJ7b+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2j60Emg;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D369606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D369606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2j60Emg
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so533661a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824990; x=1797429790; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
        b=c2j60EmgFuIoKgSKWDkPwqLr1I39o5EMvcBXYWq90HFqWQQ0NaGRzjsQ8vWBgk7N9T
         4NLlW6SpJWR4+xzboOO3sD1AJfKOWS95ZqPvHdAt5yJa20vODmaxAvM1K+EhHfJTE8PZ
         vsmMrl7Lizv5JchX9CcmqaJd9KVXdRAz5KyxVnaRlu88OoMf/3nK40xufGEzW7ngUc6Z
         lGTPfEFvl7cu67WyKPdB4PY9+cnrJM9tZa3cYPZ4e15deRXBk4dMJIkAMUS7qfJCYIId
         adbHGdAwlpD9e35tbI4edjVIlMoTFGbICnQNNbHUIU30uW7eHPrFl6Sqs9HEPQjhXcjm
         NlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824990; x=1797429790;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AarsYVFICkUbXajHrrufWQrnLcO8BtGc5fsl0PM+FE=;
        b=KgFze45dw83V0dpAito5AqWkoJOjoWaJn2CAD+xfBy7mzokIu+m7Zv8bPPw8gy3guY
         F1FeR9YDdhioa1OBtJUSqqIRnwKJ6pNvmacmuPwwO/qb1pQbo+KAydr3pmlAfsUNCLeX
         7oYbwNCEvzzCXm6J02yQ8svKdP8ktUPY2Zd9J5XF6KIwxu61RnF8PmTmgR1psx4B1wC5
         JvI2VgUzQ9dNRIKkS10E8BvxMQs+wRRaubqcrWf/5JRjaanL8DKodcLk5bRnB5d7RmAZ
         w37WDPEj8cNcPe/tdEdkJ/wi3m8Cp2ACVenfzf7AljbRQqxe4eRiVRV08qD/hVHFi8Ok
         f6wA==
X-Forwarded-Encrypted: i=1; AL+hErGj7WSFhANLlw0JZ9jEZkUdJ7uA9oK+FPFckfu9us9i0Uwx9msxICo4UtSJLZNYEUNZoU2Pm4MNxA3o9Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyRLRO8u6X5huP3oR+suk3eRtekC6U/ceBUfBZ7OY9xKp48HKY
	2qpz+6C20vAVSfYiYGBNJDOQbld8e1IjEhT19iF3Ov6ThZqQKsdGvNKq
X-Gm-Gg: AZFdTZehMPvWMfcENEHyhTNNhHefxyL83pxLtjksDEp20TQMKWQj+nEA6IbTFSRVgrJ
	2pXFUgGWq8ljpppzi50+foTNR0djJYu4pjn6vkmHlXS4cFlJQbtZmjA55Uu3vlNhJZ+ts8IMvha
	jOaEpGOQ7Vq4dgubS6vd1tcPN1qfqe6E4JYcceHoI9xivNPSZNgO/k+WIi5KmEedf5+SBcjkkG1
	XFR/8Z5W2JIorCzKG1h26XY+p7rf4m0qYe0LZ7drH2uR+wauiBTreiA5Hj0HmhXcBfJ9USzbJ6Y
	9kPiIo/KnbHQO5MsxekpqGZPQd6h2skWX3lX7otFekWeNdpSiKsGNMQ+gXPCjHuGX+vMixqYzOE
	8fTbAqTeWFiP77TO3OzhHQxdvYM8QUJT1YnP7F8mcrFZClanLt66rHTzw55MmhPS/rTwWNcNSpv
	n/OTGVz6tKRW35ZXC7AU7pjggVvBH0D9IlxCC7O4ZRBCyORi//lQUSZgxlN6YpYEcYC/KvvxVGN
	5FTvbkmTRxOyz5Y887K4lHZX6wetXtsu0vqP2h9n91VChzCe3dX0QZzZ5ltnsT02BRHvkt3xr1W
	xYGhS8f5618c2rSevhNlYJnlahZ6Pi6qb2J3/NIMkA==
X-Received: by 2002:a17:90b:3891:b0:3b3:b632:7f2b with SMTP id 98e67ed59e1d1-3b86f526485mr2798433a91.51.1796824989726;
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ccde03sm2267741a91.15.2026.12.09.06.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
Subject: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:03:02 +0000
Message-ID: <179682498295.1750510.6111917676203606469@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
which contains a 200000 entry since 200G support was added, and
translates each advertised speed with ice_speed_to_aq_link(). That
function has no case for SPEED_200000, so 200G is translated to
ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.

When a user advertises a 200000base* link mode with "ethtool -s",
ice_set_link_ksettings() then finds no matching 200G PHY type and
fails with "The selected speed is not supported by the current media",
and the bogus UNKNOWN bit is stored in req_speeds.

Add the missing SPEED_200000 case. This completes the 200G mapping in
the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
speed mapping") did for the PHY type to link speed direction.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
- ethtool SLINKSETTINGS -> ice_set_link_ksettings()
  (drivers/net/ethernet/intel/ice/ice_ethtool.c:2600)
  -> ice_ksettings_find_adv_link_speed() (ice_ethtool.c:2487-2498)
  -> ice_speed_to_aq_link() (ice_ethtool.c:2436-2479), no SPEED_200000 case.
- ice_adv_lnk_speed_maps[] has ETHTOOL_FORCED_SPEED_MAP(ice_adv_lnk_speed,
  200000) (ice_ethtool.c:421), so advertising any 200000base* mode hits the
  default branch and ORs ICE_AQ_LINK_SPEED_UNKNOWN (BIT(15)) into
  adv_link_speed; ice_set_phy_type_from_speed() then finds no 200G PHY type
  and the request fails with -EOPNOTSUPP (ice_ethtool.c:2741-2745).
- ICE_AQ_LINK_SPEED_200GB exists (ice_adminq_cmd.h:1269) and is handled by
  the reverse translations (ice_ethtool.c, ice_main.c, ice_common.c).

Similar fixes:
- 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
  omission from 24407a01e57c in the other translation direction.

 drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
index dffa213734f1..869477d27b31 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
@@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
 	case SPEED_100000:
 		aq_speed = ICE_AQ_LINK_SPEED_100GB;
 		break;
+	case SPEED_200000:
+		aq_speed = ICE_AQ_LINK_SPEED_200GB;
+		break;
 	default:
 		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
 		break;
-- 
2.43.0

