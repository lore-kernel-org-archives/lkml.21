Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839694;
	b=5oF0zMsz62IAZEG1bJ0Dfqb8MyRNd/MrTbDEW/ge27gqOrpH9qs7fazs8K4L59rwxqa2
	 5LQI+Cmmg5PNwnlDJNHw4SJxi/wSrGhOr90hO/qUA6G7brSgMm23Nu4Vx1ENn8z6/P3Jd
	 D1fskxw0iN30uIZReIPlK0KtwrT+F6zPnGIWB8SSSbRi6PT8wvM9K0U0K64jX33FRbtYb
	 7DcyXOb5hdCodkPg7n9K81c0PIcrIyjhwFL2fuj6oY9+3CcOersBbNauqU4P5MQEnYDtJ
	 +HjeEGecMIbzucFV2A4aWwKR1QaYHPj4BdQ9WXQ5MvIBq5UydrCNWrQQfCuKJ9+ijhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839694;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=30BNK3JWxwGd/gshUk+qJA8AuWERMyD/fJo52giGVqI=;
	b=SfQwmzyDMMMjdBPhgAqIHn3PFtXLX22dGRItmlPQ3UhbLZbnFsgFtk9TBa93h2jqXS7L
	 BIPV6dV3mb8+LiTAFLmik5qvLKfo9jOeIEOoUyQkjP272q7WKi8YUdBm4Z8hwtdOH2esl
	 y0cEQcLKPXEb5zaAVZnPY1cf8yOFJAgZXyCyBJsIrvxPluRnjKdkfKRExBemadLeNuyZ6
	 pO57aKZpDWKoPZH99V4SPSQljr0M2MaUZ8yihASP1qciqJYYMNEsjxIHGm5nDH6lJcCtt
	 jHRQoY5kmV7lj9VDpMvziSiIIEmJDR+5TWGU0o2+cSUC4kHZO75nRrGQzP2zmp/qAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=eCHNFoUw;
	arc=none smtp.remote-ip=170.10.71.143
Received: from a5i143.smtp2go.com (a5i143.smtp2go.com [170.10.71.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A34606BD7E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A34606BD7E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=eCHNFoUw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1797839687; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=30BNK3JWxwGd/gshUk+qJA8AuWERMyD/fJo52giGVqI=;
 b=eCHNFoUwwmkbJ6YtqCIpjYdoC3SHcSFEwQFCFAtW5JGIEiuNM5U6WqZTQ3hImODiAeq+D
 cyXTBJ3ZMeZ0Epg06svNsvGgqzDk6HX28GdP6MyID0BZ5eYhRi6PgeP90qnnEzFugwvolOm
 e76DEBP2LsE5/DApi1IgLq3BVkTQbXR0NbP+BSCzOiCHWW7g0ln6cD6qKhsCr0F36XomF7G
 UwNBQeJ5H2TKXnHVU51/r75vNEEL5SFjR2Xn4tfganSTxICMIGUYaDmYaOT20w4WezaaLN6
 Zl/mX99fUnOfnG3cC3szMQLuTu9rOzZCwDMx3i/kCis7zU4zv2G0VCyPu7hg==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xfYE7-AIkwcC8yTC7-8Gcy;
	Mon, 21 Dec 2026 07:54:36 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id 4d22852a;
	Mon, 21 Dec 2026 07:54:26 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org,
 nic_swsd@realtek.com, andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org,
 javen_xu@realsil.com.cn, bjorn@kernel.org
Subject: Re: [PATCH net-next v2 1/4] net: ethtool: add 500baseT2 link mode
In-Reply-To: <179679322548.3148.11909285611172581520@kernel.org>
References: <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
 <179679322548.3148.11909285611172581520@kernel.org>
Date: Mon, 21 Dec 2026 16:54:26 +0900
Message-ID: <87jyl3oyq5.fsf@dilluti0n.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244sa_QQ-eHhd
X-smtpcorp-track: ncn8QDBg0Xhj.p6FWJcIMZP7w.GFB5WQQmL-B

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] This patch adds SPEED_500 as a new uAPI speed, but the bonding
>   802.3ad speed mapping in drivers/net/bonding/bond_3ad.c was not=E2=80=A6
> - [Medium] The link_mode_params entry for 500baseT2 is
>   `__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T)`, i.e.=E2=80=A6
> - [Low] net: ethtool: changelog omits 500baseT2 UAPI rationale and GMII
>   restriction
>
> --
>
> net: ethtool: add 500baseT2 link mode
>
> This commit adds ETHTOOL_LINK_MODE_500baseT2_Full_BIT and the SPEED_500
> uAPI constant. It also adds the matching LINK_CAPA_500FD phylib
> capability, which is advertised for GMII interfaces.
>
>> diff --git a/include/uapi/linux/ethtool.h b/include/uapi/linux/ethtool.h
>> index 9e60c17b48c81..aa978de7390af 100644
>> --- a/include/uapi/linux/ethtool.h
>> +++ b/include/uapi/linux/ethtool.h
>
> [ ... ]
>
>> @@ -2204,6 +2205,7 @@ enum ethtool_link_mode_bit_indices {
>>   */
>>  #define SPEED_10		10
>>  #define SPEED_100		100
>> +#define SPEED_500		500
>
> [Severity: Low]
> The changelog says what is added but not why. This adds a new link
> mode bit and a new SPEED_ constant to include/uapi/linux/ethtool.h,
> and both become permanent once merged. Could the commit message also
> explain the reason for them?

Will add more context for v3.

>
> 500 Mbps over two pairs is not an IEEE 802.3 mode. From the rest of
> the series, the motivation seems to be Realtek's proprietary Giga Lite
> mode, which is used by "net: phy: realtek: add Giga Lite support" and
> "r8169: enable Giga Lite on RTL8168H/EP/FP". Anyone who later runs git
> blame on ETHTOOL_LINK_MODE_500baseT2_Full_BIT or SPEED_500 will find
> only this commit. It would help to name Giga Lite here and say that it
> is a vendor extension and not a standard mode. Earlier non-standard
> additions, such as the BroadR-Reach link mode added for bcm54811,
> described the motivating mode in the uAPI commit itself.
>
> The phy_caps_from_interface() change also needs a sentence in the
> changelog. The new check grants LINK_CAPA_500FD only when interface is
> PHY_INTERFACE_MODE_GMII. It sits outside the RGMII/SGMII/QSGMII/GMII
> fallthrough that every other gigabit capability uses, so RGMII and
> SGMII users never get the capability. The in-code comment says the
> only PHYs known to support 500baseT2 are attached over GMII. The
> changelog does not say which PHYs those are, or why GMII in particular
> is the right gate. Could you spell that out? Could you also say what a
> future driver using a different interface mode would need to change
> to expose 500baseT2?
>
> [Severity: Medium]
>
> SPEED_500 is now a valid speed. Should the bonding 802.3ad speed mapping
> in drivers/net/bonding/bond_3ad.c be updated to match?

Yeah, I think this should be updated along with since if user puts
Giga-Lite NIC as bond slave this may occur.

    ip link add bond0 type bond mode 802.3ad miimon 100
    ip link set enp1s0 master bond0
    ip link set enp1s0 up

Are there any other feature the kernel offers to handle internal PHYs
like this?

>
> enum ad_link_speed_type has no AD_LINK_SPEED_500MBPS. __get_link_speed()
> has no case for SPEED_500, so a slave that reports 500 Mbps takes the
> default branch:
>
> drivers/net/bonding/bond_3ad.c:__get_link_speed() {
>     ...
> 		default:
> 			/* unknown speed value from ethtool. shouldn't happen */
> 			if (slave->speed !=3D SPEED_UNKNOWN)
> 				pr_err_once("%s: (slave %s): unknown ethtool speed (%d) for port %d (=
set it to 0)\n",
> 				...
> 			speed =3D 0;
>     ...
> }
>
> This seems to cause the following:
>
> - ad_update_actor_keys() builds the LACP actor key with speed 0 and logs
>   "speed changed to 0 on port N".
>
> - Because speed is 0, it takes the !speed branch and skips setting
>   AD_PORT_BEGIN. A real speed change, such as a downshift from 1000 to
>   500, then does not restart the LACP state machine.
>
> - __get_agg_bandwidth() also has no 500 Mbps case and returns 0 for the
>   aggregator, so ad_select=3Dbandwidth can pick the wrong aggregator.
>
> This case can happen later in the same series. "net: phy: realtek: add
> Giga Lite support" makes the PHY report SPEED_500, and "r8169: enable
> Giga Lite on RTL8168H/EP/FP" sets MAC_500FD. An RTL8168H/EP/FP bond slave
> linked at Giga Lite would therefore reach this path. No patch in the
> series touches bond_3ad.c.
>
> Earlier speed additions such as SPEED_800000 and SPEED_1600000 did update
> these tables.
>
>> diff --git a/net/ethtool/common.c b/net/ethtool/common.c
>> index ec67fbd6bb86a..f8fc67e1f3a2c 100644
>> --- a/net/ethtool/common.c
>> +++ b/net/ethtool/common.c
>
> [ ... ]
>
>> @@ -469,6 +471,7 @@ const struct link_mode_info link_mode_params[] =3D {
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, KR8, Full, K),
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8, Full, D),
>>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8_2, Full, D),
>> +	__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T),
>
> [Severity: Medium]
>
> Is (2, 2) the right pair encoding for this mode? It sets both min_pairs
> and pairs to 2, which says 500baseT2 only works on a BASE-T port with
> exactly 2 pairs.
>
> phy_caps_medium_get_supported() in drivers/net/phy/phy_caps.c keeps a
> pair-aware mode only when:
>
> 		if (link_mode_params[i].mediums & BIT(medium) &&
> 		    (!link_mode_params[i].min_pairs ||
> 		      (link_mode_params[i].min_pairs <=3D pairs &&
> 		      link_mode_params[i].pairs >=3D pairs)))
> 			linkmode_set_bit(i, supported);
>
> On a 4-pair port the check "pairs >=3D 4" fails for this entry, so the mo=
de
> is dropped. Here is the path:
>
> phy_setup_ports()
>   phy_default_setup_single_port()
>     port->pairs =3D 4 (taken from 1000baseT)
>   phy_add_port()
>     phy_port_update_supported()
>       phy_caps_medium_get_supported(.., BASET, 4)
>
> The same happens for a DT-described port with pairs =3D <4>.
>
> 500baseT2 is then missing from port->supported, which user space sees
> through ETHTOOL_A_PORT_SUPPORTED_MODES. phy_setup_ports() then ANDs
> phydev->supported with that mask, so the mode is removed from
> phydev->supported as well.
>
> 10baseT and 100baseT also use 2 pairs of a 4-pair cable, and they are
> encoded as (2, 4). Giga Lite also runs over ordinary 4-pair RJ45 cabling.
>
> Should this be __DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 4, Full, T)?
>
> The only user in this series, rtlgen_config_init() from "net: phy:
> realtek: add Giga Lite support", avoids the filter only because it sets
> the bit in config_init(), which runs after the probe-time
> phy_setup_ports(). A PHY driver that declares 500baseT2 in get_features()
> or probe would silently lose the mode.

Good catch, I'll update it for whenever that happens. 2 and 4 are
semantically correct anyway.

Thanks,
hsk

>
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
