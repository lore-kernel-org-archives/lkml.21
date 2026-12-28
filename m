Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479848;
	b=sKrIlMJIakw6r1CvEZicIEC9/ZfNR66WUHDICQwqzvzCCDxf0siVCahil1x+eIp0WtjX
	 Ge/1RC7oL+4spzEtxNChjjV8B27x4MfkVM/NAalFqJbSPCcSuexPEylYYZoC2SBHQKb88
	 P/AMQtCheN61wQD47Dfd/GOS1/mE6IBmrRQ9BOQkYBBKTzMKy2XNddkn0sH8SgDCx/GeJ
	 Zl8v91aS0ohufVoGGvm2PxP5vctPkDJMyxxFFSl8YbjhxNwge1xnuNjJnfZ0mZ/eMIoFB
	 E/Sp9LlsVRZvBXX7qUrIOKkTN8vqoJVtbpWLbybXngIlccZnGreEGZ3Mm6cipzCPp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479848;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=aUddqlXAL3IM4sqeGBcgjHmvNDHGRlNqvbmx+VT6J6Q=;
	b=R6gv6qSlZbt/zRWTl0UHlRV/rNMe24AoBDseMAks4rJk45JXa0EJu2Ed7IGNB1UrI9dn
	 5kBXfEV/rjDB3/rzzNhy5miq/QFqjQmrxLlPC70tqngv7aFu7ckR+lrTn3S3iklIoG/4C
	 aF8KZv2F5OON7Bq/LLy21Ui6nrSDl2h9TJseolN1ifAFJh+lLQyjuO8hIi8HisGYrt1pB
	 od6TrswcvspSNCYUDCK/5+CFWlr2ohvbFnTjoCmpd0PTBbijSrT4hWtSHE/qoPBwD5Wzb
	 E75x+oqewGYzrJUe8CtAizK1Kt29nqIo7uyHNm+J1FbtZcUMTihjPLTP7dcxdpyw/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uDbCz9JM;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA4F606A31F;
	Mon, 28 Dec 2026 17:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=uDbCz9JM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=aUddqlXAL3IM4sqeGBcgjHmvNDHGRlNqvbmx+VT6J6Q=;
	t=1798479847; x=1799689447; b=uDbCz9JMMexYe1RQjI7rOabtzQQb1/iuPyDEULHv97Vf+pX
	Bm40sF1ZoMw3iqX9j3pnNzgG6gnaFQYj7jrQQ4Z8xZlOsqyF3Qblh8EVfBRVuSF6T0LXF4Gg7Jjx7
	z5fmdsxNH22gaco4sVZ2kJDmazzCD+KwPc37pRgzEuuoNro7wt6syYe5CH8+7pVTdrah2bGGiX01n
	E1buHaoBlNdvWEAU6XQR7CSxBRPFoEGc903noPnfIbkKFsys7Fa18U75cP3I7CWIfFFmV2pFys0MH
	LUCUG/AyV/22Nhhjkvz+AKalxfmkkSTpRJShqH7hA50SrsFaw3Jj9lq7Y+dnf5AQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiElR-0000000DUvO-2fKq;
	Mon, 28 Dec 2026 18:44:05 +0100
Message-ID: <62cd16fd34c5f2e70e8e0484023aebcd29b3ba5b.camel@sipsolutions.net>
Subject: Re: [PATCH] wifi: mac80211: check rate mask when starting AP, mesh,
 IBSS, or OCB
From: Johannes Berg <johannes@sipsolutions.net>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+c08a37bdf16a0f4e0e39@syzkaller.appspotmail.com
Date: Mon, 28 Dec 2026 18:44:04 +0100
In-Reply-To: <179834955123.31160.1372524242764139745@gmail.com>
References: <179834955123.31160.1372524242764139745@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Sun, 2026-12-27 at 13:32 +0800, Taiqi Ding wrote:
> Commit e8e4f5280ddd ("mac80211: reject/clear user rate mask if not
> usable") added ieee80211_check_rate_mask() to reset an unusable user
> bitrate mask when associating as a station or updating basic rates via
> NL80211_CMD_SET_BSS, and validated active interfaces in
> ieee80211_set_bitrate_mask().
>=20
> However, an interface that is UP before starting operation (without a
> chanctx yet) accepts NL80211_CMD_SET_TX_BITRATE_MASK with an empty
> legacy rate mask (for example when HT/VHT/HE/EHT are supported). When
> the interface subsequently starts beaconing or operating as AP, mesh,
> IBSS, or OCB, ieee80211_check_rate_mask() is never called. For AP
> beacons, ieee80211_beacon_get_finish() falls back to
> sdata->rc_rateidx_mask[band] =3D=3D 0 and triggers WARN_ONCE() in
> __rate_control_send_low() ("no supported rates ... in rate_mask 0x0").
>=20
> Moreover, AP (before SET_BSS), mesh (without basic rates), and OCB
> can enter operation with link->conf->basic_rates =3D=3D 0, where
> ieee80211_check_rate_mask() previously warned and returned early
> without clearing the unusable mask.
>=20
> Update ieee80211_check_rate_mask() to fall back to all supported legacy
> rates on the operating band when basic_rates is zero (preserving the
> existing basic_rates overlap check whenever basic_rates is non-zero),
> and call it from ieee80211_start_ap(), ieee80211_join_mesh(),
> __ieee80211_sta_join_ibss(), and ieee80211_ocb_join() once the channel
> context is configured.
>=20

I don't think it makes sense to just swallow the misconfiguration.

pw-bot: cr
