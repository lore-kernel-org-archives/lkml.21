Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982142;
	b=RkuUpfiMnpWZ63Z61VR3p2gsUczrbJIiYS5OZF67hApvH601WpwmzRq3sPXFjz6Tu/5F
	 78qtRuiResuhR/gCdXN6MFHfUGMMxCB0iyIpHPOO8x3juqglSs1EJXLAue3oMsZSJW7Hd
	 Z3qXvqtRcW+XrRW/ejaTnokUq1zvz/VgKM6pJUWbYjlNPCgltlduKWV9yTzDbu7/UNGbL
	 +dCKVCGNw7BbtC6v763C0bcl+FVuQtISXMHXgf+oB+FAU1qj4BELeeeo3z+MTRtQZXZ2M
	 H9LNFgvmsq0wDi6gnKkZ3m+pV4QryEYNjx0hS+aGuGhSiKhughTv8f0fJ5UhY6iFZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982142;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=aEJfNFKW9Rk/UvWoT+AreyAKAuHzkoDQl7NI3C5GUQY=;
	b=fP0a4oPwjKLnW3Pl0KVOegF+kGBaxqUtBTcD+SSZWmNUIHlgW4lylwFjqeBZW0QvlHqZ
	 tMPxPtOl7hPNlkuKwdweAkL3mP0lzrKZeJcRAC+dTcu5qN6SbJoUBYB4C2zlZ584OBnTU
	 lkimRqya6rsgmO8dngJyMNA2gdk/bgDkFc55vdx88Up8UGafmKlKRbUWLfShvuQlg3zWp
	 Ch/gZJlQX9QsQHP0tSJrTNaWSfzwBmVJMnxUSBjXWtWUQydZrevA3nNat9u0n9NPbBYqU
	 Bs4P04vn4zugObzjwp9Ndz5E7rDjN3IYB8MriWe2MEwvPdAyMkCZ91jFN+SZjZvrWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QoTAEUwu;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2CC606A6AC;
	Fri, 11 Dec 2026 09:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2CC606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=QoTAEUwu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796982139; x=1828518139;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=T2V1Y6S5FES2aQx9HpQrw6F4Uo7DmPKF72/pIhD9k8c=;
  b=QoTAEUwuh0EqvPaJSnq1r3wdolENPCdZl21KGxOyjMW7elzSWN/tkGQR
   WBlEbkrtIfjstoODyoIpd2yh+xvmLpfvXhUpprko4XKkhXAvCY5Pqk1eU
   2tdRmSscKrUp/PEMprfrNHBvOuIqauVroe2r3HANsvza7KPrLoyKii3Wa
   FY6nrcCqAdZXDij2NTN+Pk/jJIOlyA9i75b4JETQeWxwsVzVuum8UsOCP
   zvHeKT+Lv+FoPXmXP3+dKxGtTVUgozQNShxf4aMn41mYlfjzdLM7yk8Ef
   j7HogHPLV0MJ/x/yllWkCIiouPz5QeBSDuPjzzGHj6KiPfqlG0tjr09M+
   Q==;
X-CSE-ConnectionGUID: ne0N4gh0SSCIu4dlv16sjw==
X-CSE-MsgGUID: zdUGya80RpCfTiadEHfshw==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="66769807"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 11 Dec 2026 02:42:18 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 11 Dec 2026 02:42:18 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 11 Dec 2026 02:42:17 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 11 Dec 2026 10:42:07 +0100
Message-ID: <DNHT00RGJTME.FHTKVSWNLOAZ@microchip.com>
Subject: Re: [PATCH net-next] net: dsa: lan9645x: add port statistics
CC: <UNGLinuxDriver@microchip.com>, <andrew@lunn.ch>, <olteanv@gmail.com>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261208-lan9645x-add-port-stats-v1-1-5986379a9777@microchip.com> <179695586425.3148.1640331466077112637@kernel.org>
In-Reply-To: <179695586425.3148.1640331466077112637@kernel.org>

On Fri Dec 11, 2026 at 3:24 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In `__lan9645x_stats_view_idx_hw_read()`
>   (drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c:280), the per-=E2=
=80=A6
> - [Low] The ordered workqueue allocated in `lan9645x_stats_alloc()`
>   (lan9645x_stats.c:781, `alloc_ordered_workqueue("%s-stats", ...)`) is=
=E2=80=A6
>
> --
>
> net: dsa: lan9645x: add port statistics
>
> This adds port counter support to the lan9645x DSA driver. The 32 bit
> hardware counters are polled every 3 seconds by a delayed work into a
> 64 bit software copy. They are reported through the standard ethtool
> MAC, PHY, ctrl, pause and RMON stats, through get_stats64, and through
> ethtool -S for the counters that have no standard place.
>
>> diff --git a/drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c b/drive=
rs/net/dsa/microchip/lan9645x/lan9645x_stats.c
>> new file mode 100644
>> index 0000000000000..a21afb4d98532
>> --- /dev/null
>> +++ b/drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c
>> @@ -0,0 +1,854 @@
>
> [ ... ]
>
>> +static int __lan9645x_stats_view_idx_hw_read(struct lan9645x *lan9645x,
>> +					     enum lan9645x_view_stat_type vtype,
>> +					     int idx)
>> +{
>> +	struct lan9645x_stat_region region;
>> +	struct lan9645x_view_stats *vstats;
>> +	int err;
>> +
>> +	lockdep_assert_held(&lan9645x->stats->hw_lock);
>> +
>> +	vstats =3D lan9645x_get_vstats(lan9645x, vtype);
>> +	if (idx < 0 || idx >=3D vstats->num_indexes)
>> +		return -EINVAL;
>> +
>> +	lan_wr(SYS_STAT_CFG_STAT_VIEW_SET(idx), lan9645x, SYS_STAT_CFG);
>
> [Severity: Medium]
> What happens here if the STAT_VIEW write fails but the bulk reads after
> it succeed?
>
> lan_wr() returns void and only does this:
>
>     WARN_ON_ONCE(regmap_write(lan_tgt2rmap(lan9645x, t, tinst), addr, val=
));
>
> In that case __lan9645x_stats_view_idx_hw_read() returns 0, but
> vstats->buf holds the counters of the port that was selected before.
> That is usually the last port polled.
>
> __lan9645x_stats_view_idx_update() then copies those values into the
> shadow counters for port idx through lan9645x_stats_update_counter():
>
>     if (hw < (*sw & U32_MAX))
>         *sw +=3D (u64)1 << 32; /* value has wrapped */
>
>     *sw =3D (*sw & ~(u64)U32_MAX) + hw;
>
> The other port's low half replaces this port's. The next correct read of
> port idx is likely lower than it, so it looks like a wrap and adds 2^32.
>
> The software counters only move forward, so wouldn't this permanently
> inflate rx_bytes, tx_bytes and the frame counters? That affects
> get_stats64 and all of the ethtool paths.
>
> A bulk read error already skips the transfer. Could the view select call
> regmap_write() directly and return its error the same way?

I think the scenario with a write failing and subsequent reads
succeeding is speculative and improbable. On the SPI attached chip a
register access only fails when the SPI controller fails, for example on
a transfer timeout, and such a failure does not go away between the view
select and the counter reads that follow it.

The register helpers in this driver report a failed access with
WARN_ON_ONCE and do not propagate it. ocelot_write() ignores the
regmap_write() return value, and ocelot_port_update_stats() selects the
view the same way. The MAC table select and command sequences in this
driver have the same shape.

[...]
