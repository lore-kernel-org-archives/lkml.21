Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738178;
	b=Sst19SEvtO8xwd9r1CIs+vhjUDjaCPeYDSQmrQL+lbFp+jKKRcYRAPx11+97yMQjCenI
	 jYWkHSsGhTNIsUa36Fo+HUTeCdhQoEXLNeWgbalgm5HOu3aKGm71NOUf2DFa7CZZI7Mlh
	 v2KnlDQuD7m+43TkMuKPOqrzkWBcxc/rNgupIGRBtpG/5aIT4GxYbH/+/kyFsvSUorZMP
	 U2He271L5POmZQSmczf0XbiZqfkQ+YbNuhpkZ5KIJecPoPPLlZJQoSm3Wyfrz4mLoIND/
	 gVJkSxHkvsqYyeNCfbSSlQgo4aQMYnOxY/RBdVEOTxgAeG1/Ix1XfVGiDXCbPZKbvFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
	b=wOkp6jsG1YFLTx9w3zBS1DYxq5j9X8LGvZZE+KR6up+vmd8emK2GQyDWFi9PU5dKzsym
	 CoAQW/5Bi8/zhdJ6Te0Olql1PE0JRsrOn5xPfjdx2KHF8GngfvcrNVsZGWNPE6RclxBQj
	 QVNT0CEg2FNExwVekU+kWg7E4FMOWR0WPK6Foa+Axgh8YDED9jjE3ShgfCA959wmcLX6R
	 hXSs5nePsISz8PthePrPEi34ZMmUxXmgH06Lh2C3p7wJRhhhHVNrEGyVEDXAKGKnU7D/w
	 nYCUPxbGbi4O4IeyLKjdLbqdPZMN/RiiX/RCnwxhYqpsSptnVU76L5gp6NbQ95JP5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/pos7DN";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95232606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95232606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/pos7DN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso30024015e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738177; x=1799342977; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=d/pos7DNAdNkWxetbZTwSL3tgOafBXrxYxV70/DvRVCN8w2nUhJO9tF622IQlaSNyc
         d0LrOmKksUe2G8hnDKM/O7XKLbfr8Snhi/Md/XiIK6QrtTaYjYaa3RKWl2adpT1b/7HE
         oUZalQaQNA15eIyZqBThlHxiQe6swdxtmxXpcyCFACvSP3Wn+USNbuTGtU24Xn5hPUIe
         /YUt9ZSsD7msEmw495mRIwJTe/yyC6XH8Ka688aCUwykXAm+2FYNOB7zzZw9fmouW0z2
         VW+sjZ7hUNA6rBItK9cQe53yl/lfVbkBl8xFY3xi1geL6NgJBL0UGNVCM9GKrsr5Y9xN
         O8TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738177; x=1799342977;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CubyyJbfRewuND8Qh/UdIbWeFsR9fKjBfJTKJOGQV4M=;
        b=iiKWSHO+NL3M6U9lVqpUfdCpmd4DR3t4mWEXSdb7kGj6ZLRqVPnSrTXQmY46NEOH7A
         iBq55SqsuAFLWN8/t9xPcK1fZQxRxDOeRWshRpOJFUCoKeounkEFdwGdSqZNJlV/iO/7
         eWz1yQMLXNm2fAuR5XtwCRErM1tNaaXaMJFWMLpljLASOnZOHOcEK8NG8N7JjlxjON3M
         u7pg69+MmNrU4vsoBgZNYoQprwFrY7X+NTEdsILLBpVy7CMZHVmLXEXSxIwpOJB4l4n+
         WViGeONTHYaqBBo++RQmFLnkY3hPzfwjmrhTiR1fQaQz6wMRj4F03a+/daoye14fAn05
         q99g==
X-Forwarded-Encrypted: i=1; AL+hErFrAxWK5pl7WzpVMqylUSmTuIcg8aRx1RxtuMWyISdzo8WvBcqRMcvKCPw355CgxWCpZ/go9VyJjY53p5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2SDpNmsofX9VuQCrhTAFeuTyDzYXoHPDZc4mmTfHhrScR1Nl8
	ejFzLuq4XjMHGZb3WuSmuQhEYYBfbbhRiK17t8KkwhFVZRkoDC34CWY=
X-Gm-Gg: AZFdTZd37DfHlP2PuEt5mf39wThTDkJWa+ou0xrTyChd0AsULx1+ZypgrG3soJ3HB7t
	dbW0OOTb5wl20fuLCQ6OqP41SMMeYl3tWBAP2X+6Ynhp1A6kD1vlsXG+WbBFKMqtnq7MLuX5Q2w
	BbQ777aIFdmZCVwAes39KJKzkIjAmSf0je41an/lYe5HS5VoMQvbp6xNbiwKdMwoikCpNBCpuFX
	iW+C17XMkzU2RfKaaQonxDlRFWl3355L6czkajhJQImiVtGGulAuwDuuPUoEIVjmC5rxmKYJa+R
	JlIvL9jUQ0Lj/h8ynxZ4yojNdZXPwkKDLUZFrmjduEecK/iZZ44hhteZrPwBBrDT9SwUcH6rcMa
	tGMLLfUBRDggsACIG2euP7hUgzsHuQBNod500BphYAbFEVs4jagw2Kc3Eexee/e6G9QlBYEQpxg
	1iCmfkNcjREyJ7bTDs+iX57eu0hCyfWwCwRL+1Zbu7hCSBv1MPCqjDEkOQVtg1ny+dI0p9Oioc7
	oljN0HMafobwxxJyJHdwbD4sb4F3LWJIY1WOKGFvkjDrazG1ToU5qZm36NQdcDRjdDCGXZf75/l
	CP3nK4tdBPN/qwkgrkQrtoY/upzl7Z2jdXP41aOQiSekbvTcolN0KJZAF6MS8bKBB6MWojF2Hns
	r0rdO6EuVg59rbqYSLxciFF8GvQEI/nmGOfEBgzyNN0p4/Y6xgxjz
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr492345205e9.7.1798738176890;
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.34
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:36 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 06/27] drm/display: hdmi-state-helper: Support HDMI 2.1
 FRL mode validation
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
Date: Thu, 31 Dec 2026 18:29:24 +0100
Cc: Helge Deller <deller@gmx.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 kernel@collabora.com,
 linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <286C38F7-281F-4A74-99E5-ADC93542B73C@gmail.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-6-ec4c74878c2e@collabora.com>
 <20261226080445.59967-1-pavone.lawyer@gmail.com>
 <c8fa0d43-fdb1-4745-bf2f-952105a427ae@collabora.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 31 dic 2026, alle ore 17:50, Cristian Ciocaltea =
<cristian.ciocaltea@collabora.com> ha scritto:
>=20
> Hi Francesco,
>=20
> On 12/26/26 10:04 AM, Francesco Saverio Pavone wrote:
>> Hi Cristian,
>>=20
>> On 2026-12-23, Cristian Ciocaltea wrote:
>>> + return hdmi_frl_config_from_bandwidth(frl_gbps,
>>> +       &conn_state->hdmi.frl_rate_per_lane,
>>> +       &conn_state->hdmi.frl_lanes);
>>=20
>> These two can change while the mode, the bpc and the format stay the
>> same, for example when a new EDID moves a mode from TMDS to FRL.
>> drm_atomic_helper_connector_hdmi_check() doesn't compare them, so =
there
>> is no modeset and the link keeps its old setup. sashiko reported this =
as
>> well [1][2].
>>=20
>> I carry this on top of your branch. Feel free to fold it in:
>>=20
>> @@ int drm_atomic_helper_connector_hdmi_check(struct drm_connector =
*connector,
>> if (old_conn_state->hdmi.broadcast_rgb !=3D =
new_conn_state->hdmi.broadcast_rgb ||
>>     old_conn_state->hdmi.output_bpc !=3D =
new_conn_state->hdmi.output_bpc ||
>> -     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format) {
>> +     old_conn_state->hdmi.output_format !=3D =
new_conn_state->hdmi.output_format ||
>> +     old_conn_state->hdmi.frl_rate_per_lane !=3D =
new_conn_state->hdmi.frl_rate_per_lane ||
>> +     old_conn_state->hdmi.frl_lanes !=3D =
new_conn_state->hdmi.frl_lanes) {
>>=20
>> This comes from reading the code. I run with the change, but I =
haven't
>> tested that EDID switch by itself.
>=20
> The FRL config in the connector state is only the initial target for =
link
> training, while the trained rate is tracked separately.  A sink swap =
resets its
> SCDC FRL_Rate/Scrambling_Enable, which drm_connector_hdmi_sync_scdc() =
detects on
> reconnect and forces a full modeset via =
drm_atomic_helper_reset_crtc(),
> recomputing the FRL config from the new EDID. =20
>=20
> Hence, the scenario above should already be covered for any mode that =
requires
> scrambling or FRL.  However, there are additional (mostly theoretical) =
use cases
> which are not properly handled.  I've yet to dig into all the Sashiko =
findings,
> so we might eventually need to extend the atomic check, among other =
things.
>=20
> Cristian


