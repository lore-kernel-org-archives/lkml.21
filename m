Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.34.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168644;
	b=WSPYMVXpv2LGzwk16rR+HY7LeP9ykaPVBZtibD6JgSmXBJ035mnPRPRtk5ZetMTo5oc3
	 ifGoqSjVnO29+LWqi7nu/5qEQbpLTCgujQ4JQhfCHI7UPo3Rbep3m9YHxV2wSvPsQ9N7F
	 jQDrZ0qFzTeMEWY+Kz827KpN5cY0O4FpAFfKQybvWTZY73hTaOni57lsmg+iiXDLDo/HD
	 wk5xv8ZqrN/X5VUcMpKRqXJIIbQE5BxDe8oPhw50FW77GhIAglAyLz7T3EWo+FTYnRu2q
	 xKgW7FI8HxSbdDPz0Bmh7uCTTmQuShVbauwyQkAf21s2+M9oRwpvjrZtTqe02mlC1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168644;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:CC:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE;
	bh=LN9wV4b9wocmZ7+rp17yW1CoUmrpfuLMWHxFHVY4deA=;
	b=lkiCsa05RYseFbjpjMhHauR8bF3uMW3js8yDPaEdKQ1MaczSJoSnTaBOjm5kmQedyT4Y
	 ISBkNz4Zy1HuP/jTb6SRE+UBTR+U/XXL5A/D6G/IL/2JybkNUu1QIdInsD+/VCzPguIkC
	 6u9//erKbDWQhEc7EB2kZLGhQVL/Hi5WtlLzeFFFevL19L6zhjZG8q999J3tMh3xPrlOD
	 aoyi9tlfgbuaJcWY12oOMSm3BnjAT4xUqWGNeCRHtF64hrCyh11Kgw8UjspeA5ANYBuHF
	 qQuYVduCe8eyK04SwhxJ6zJcolur9fz+wf1t5iP5dYNnX6KOUHalyxWkXfPupjHFT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aliel.fr;
	spf=pass smtp.mailfrom=aliel.fr;
	dkim=fail reason="signature verification failed" header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=gx7eZDEG;
	arc=none smtp.remote-ip=46.105.34.232
Received: from 5.mo546.mail-out.ovh.net (5.mo546.mail-out.ovh.net [46.105.34.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B68606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aliel.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aliel.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=gx7eZDEG
Received: from ex.mail.ovh.net (unknown [10.111.174.106])
	by mo546.mail-out.ovh.net (Postfix) with SMTP id 4jnPMD1PrTz5vY7;
	Sun, 13 Dec 2026 13:30:32 +0000 (UTC)
Message-ID: <8e6c01bd-0dfe-43b7-a803-17634b262568@aliel.fr>
Date: Sun, 13 Dec 2026 14:30:30 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Vinod Koul <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Ulf Hansson <ulfh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-phy@lists.infradead.org>, <dri-devel@lists.freedesktop.org>,
	<linux-pm@vger.kernel.org>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
 <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CAS11.indiv.local (172.16.1.11) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797168631; h=from:to:subject:date;
 bh=AGCoxj2XLjKBu5DSGrZ3FLTBDJ+bZyNPoVtNKxWvETY=;
 b=gx7eZDEGQuyPvO5HVSe7IfQjUJzOg89WK/kH5oU0V/fVvbcohgsj1ZGNjLfNxFW4nlutpkpHMjnWmvoRXux17ha6wFQI/jUUjfuwsv90S5sp2EzLv81B0kKO3AMX9ljtGs0CHZ8ER7uRFJAG9vFJ0Pgh7dwgKMTbiQVxMs2iMD+lcrzgt+jhnEkjXxvTuoYNtcVUoZ26PtpgdKhI8ZbeD876xbyw0Afb9Alq8RCmgTkL9mTYSKsbggv1YVRI9V7meLIdmJwflroRXDfiMxySgBCsjTCM96lT6ud1MW7+j33Ifq6qWvjkEc1uuCCZQH4Z6bDqyJxDp1I5qzkGhDrhXw==
x-ovh-tracer-id: 11383129535908613484
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGk3IXqLdfSZNRRA2Rk/slcNI19ZN5TiDt7gP0XnoMiAGK5WT3z6fYMVvETRa6/4eNXmSukwNU6FGHxak8RXwJ7xlXQEm/xaXG5vem1OXR+syvzHDTxLqZ1TICfhM+7oVOQYavKfdtfgNBb/XlomquOSzmyZIsAJwQ0ErA3sVTUp3R+nCFrwMvYv5FNHgWZgRGb3YVwSG8aAomj7lTSUCwp0dcg1VyO7tfjc1yIFPMYAUefR5UVPvi7XvIbLY2PFUIgQXXIDcamLt2GPrEr+wwmCErLnUKidh3N5ONaNdlnThpktZdvZoZCGtBk18MQ2GTM36PJbuLPrSIIKHX1yCAeHupNotBBCsTf8aGu1KsV7YKZDRi2bO39zBPllniDO0m7BzqqXQyac9Wm5QXR8dr7YJex+WZ5ByEhTK9nDSpEC35LW6vtF8Ox8UlwO5qSZvMIa987hxI9y+3fU8fzN0wGohrYZMNUyqw8s1nKS5HfP7ek0LNjX1Nk/0X9k5t7NZWTvyIx+RL4AyAcfXbXodOlAKWNds2EWsaCzSsLafo/MJbpEdAxpWMAXEtQlKRoQ2QRjs8Vm0Z4viEk+ZtDuHta4Ukh1P8CeZ7wJGM3A9wCe41J44B2KJHXGo/h652upy0MsjFOUtvhFsXnG5NTmprl8G6WHqPEbaxQIAl81+Rhgg

On 12/13/26 01:10, Martin Blumenstingl wrote:
> Hi Ronald,
>=20
> thanks for your great work!
>=20
> On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
> <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>>
>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>
>> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
>> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
>> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
>> but differs in the analog settings, in the CNTL1 enable bits
>> (FIFO enable and FIFO write enable on GXBB and newer) and in the
>> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
>> HHI syscon, so the regmap is still obtained from the parent syscon.
>> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
>> created by the meson-gx-hhi-sysctrl driver.
>>
>> To support this, move the Meson8 hardcoded values into per-SoC match
>> data (register init values, rate table and maximum TMDS character
>> rate). The TMDS clock is now only requested on Meson8, the only SoC
>> where it is needed.
> A while back Neil has shared a diagram with me which explains the
> whole video clock hierarchy. I'm not sure if I can share it, but in my
> words:
> - HDMI PLL is the root of all clocks relevant for video signals
> - the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
> VCLK, ...)
> - ENCP HDMI feeds video data to the HDMI controller
> - HDMI controller creates TMDS packets
> - at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PH=
Y
> - HDMI PHY receives the TMDS packets from the HDMI controller and
> sends it out over the wire
>=20
> So my understanding is that HDMI PHY's TMDS input is still present on
> the newer SoCs.
> That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
> we can omit requesting/enabling it since it's implicitly requested and
> enabled through the HDMI pixel clock tree.
>=20

Thanks for your feedback.
So we can make this more generic, and maybe use the same binding as you
suggested on v4, to keep everything uniform even with newer SoCs like S4/T7=
.

>=20
> Best regards,
> Martin


--=20
Best regards,
Ronald
