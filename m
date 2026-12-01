Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124977;
	b=dYhuWaSv+MzWg7exfKXJaoWc9m2FuvbeVP9l/WSZ5OrHCkPsZMu82liK4MoMYIiqxDS4
	 Afe5zO2OOcL2meSbaRGJSXrGNx/qN0fdYVvH4J1YkgfzNXEehwHin6ka/ryVvMhxtfAGG
	 HHeOtr8+5w03vPRqSU0Hq/cuTonnCMPsb6CSTcgC6a2msVAPY/oRmmUrMVDdi4tpJWzc+
	 vOrAbC8P1j69/xJlTBIZ+soia2Cjatp3ENMoWUtymiR8p/CuVZNodKNm67yWXhmbW0FfG
	 0vf4rsqkZSmTiriYQDFCQ2K0LEJgWaLSt7hs1StSMAfE/kJKnOQb9pVNp9pUNIHg8JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124977;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=9OH9AqBdQTmAw+oafs2Q8MTAjkEpGg8GdjK/wwEKatc=;
	b=b1hGlF4Ljn25MgKnwSZtzaRBF7LGWh1lpLGis+AE4Il1voSAdBThTvHNpY0b7HQkRbr3
	 6o6+97b7P9HhHBzvEfpqylTBl30brm70gQIQng9KhvuKTDpnKmLp9dmf8PPfPqk8BfbA2
	 FnPHCw8eXxygGjSo/dM834YbFyP9TW3gl8BfAwkfJ5ksrxvylQZ2wFrKAjLeq0Hparo3f
	 L9Tz5CvxBE8vvfvQvM1y7LOf7y6XlphGD3NFdSun8InJzutWABDLyAOnZgGNHSha+0tUR
	 cx9Ip5QpjxK/ua7iMTG45Sb/IrNjq9zqdeUVm7bw+XhVdaNDma2db4KmAEZ1rvmi5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=R1IU4PsK;
	arc=none smtp.remote-ip=217.72.192.75
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9A2606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=R1IU4PsK
DKIM2-Signature:  i=1; m=1; t=1796124968;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:lHhbDw4eFugqkhXlVgG4eMiaXW/V
   8uu1FItjY6VfqcEMTGP/wVmlfhoEz8dc3OBpkAm+UEbMee7H65GTNvZn8a7snQHLEgL4OBFOvo2
   m5F5lVvn4RRJnV2UidsAMYMhZ8y50zP50vowMoDV8noCM6TjQyBNUVMFe/3II/8unu+RAZN9QYV
   v1DV2fIoQO28fOhyccVy+SawX4ZPKIA37uW3CJ9wlvcFnRvXPwaThSZtZhxPJlidFAz5besrv/Y
   I5f1JZgfppk0fFVusvD27jNt1iT8QwiFHojsvj1xY7zj34uTAWrc1xRXIrexqbH5uSXEbX3CwSj
   Uv2DY2LZSO9KbQ==;
Message-Instance:  m=1;
 h=sha256:
   KVGNq2YyjBdzQvlCrHJm9d4lWc3GpDkXlvDyfcMWPug=:
   OozWmCeVVrZJQoxzmxcBoaEAecDD0B08nI98qDf9EpQ=,
  sha512:
   9m0EvD6QJTUJJ6LeA7kLvautFheDYcq0Y9FG8PHo4RHaNVI8OqtIoiey1CqBxFXO1hd5txGw/uGyeNHjDB8KyA==:
   JNZVZ49W4EkvRudZ1i3rHucF7V7QSV31NE9M4OxJntzaBELP4oIWJAN00zCLcSQeaX2MzvMg0E3kLcc/Rf/opg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1796124931; x=1796729731; i=jonas@jonasjelonek.de;
	bh=9OH9AqBdQTmAw+oafs2Q8MTAjkEpGg8GdjK/wwEKatc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=R1IU4PsKPE3ytGCfG8hdGshi0+bu7ZJp4Bnbg6lDmN06M+zADB9n8/Y5NYNgQ6A2
	 aDJcc/dYQQagWILtCD0N9sC7+NeN76inIHlUlX3xxWNtddhAGWKnuCLTidKf1r7tD
	 n+I/gRdpfvOXO88etuOq0yc6rRQXuY+B/m2rYlwGOHoDIE9tTUdrNwvGwn5VpVwWg
	 PflnXIoA37qqDS34tcOfZW5YzC48x11chbpjTMOWX+md+iSX1sB7Oupc4wC/fhWc9
	 ggNqGJzmX+1TGGLB9j2VqcTdiCS6SlssEusCsGPFw0ds+XTHSHFNfsENW0X4Js9Yh
	 s/XYrSdfFhzLO5QiWg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1Mcp7M-1y6rwn0mRu-00edkh; Tue, 01
 Dec 2026 12:35:31 +0100
Message-ID: <502140fa-a266-432d-ab32-56c8ce898f49@jonasjelonek.de>
Date: Tue, 1 Dec 2026 12:35:28 +0100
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
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic
 power management
Content-Language: en-US
To: netdev-bot+sashiko@kernel.org
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, russell@personaltelco.net
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
 <179608244650.3146.5191319119181327382@kernel.org>
From: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <179608244650.3146.5191319119181327382@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:M5i3a9bgfdAZu6OZ2jXxcUVziz1ZLzYvm64ehboCOQf/QvJfgka
 8YXTH7V2qJR7F9/cXzBPhiDw0tpwSDJni3JZmsjyE/LptmFXcHbIE1L+SsK2kVNA2UVAtyk
 u+i2rs3Iew3Za4l5BkiTCAE5tQ+pOJaFcYqDgbBOBaCGbkTVXg4MX83jSZlUytv9FgZHPRl
 UAeesSNogTJAuD8TcIqwQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:IG2TuvXYr7A=;wLsTc3PvvczNWeagqffNLBVuaiQ
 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
 cpzTu7



On 01.12.26 00:47, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwo=
rk
> know by including "pw-bot: cr" as a separate line at the end of your rep=
ly
> (one such reply per series is enough).
>
> - [Medium] In drivers/net/pse-pd/realtek-pse-mcu-core.c,
>   rtpse_mcu_register() now forces the MCU into mode 0x02, "dynamic, with=
=E2=80=A6
>
> --
>
> net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management
>
> This commit adds a SET_POWER_MGMT_MODE command to both dialects: 0x17
> for Gen1 and 0x10 for Gen2. rtpse_mcu_register() issues it to put the
> MCU into dynamic power management with port priority (mode 0x02). Probe
> fails if the command fails, and the mode is selected before the
> disable-ports GPIO is deasserted.
>
>> diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/ps=
e-pd/realtek-pse-mcu-core.c
>> index c70b09ca20122..e382045932e9e 100644
>> --- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
>> +++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c
> [ ... ]
>
>> @@ -369,6 +373,26 @@ static int rtpse_mcu_set_global_state(struct rtpse=
_mcu_ctrl *pse, bool enable)
>>  	return (resp.payload[0] =3D=3D 0x0) ? 0 : -EIO;
>>  }
>> =20
>> +static int rtpse_mcu_set_power_mgmt_mode(struct rtpse_mcu_ctrl *pse)
>> +{
>> +	struct rtpse_mcu_msg req, resp;
>> +	const struct rtpse_mcu_opcode *opc;
>> +	int ret;
>> +
>> +	opc =3D &pse->dialect->opcode[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE];
>> +	if (!opc->valid)
>> +		return -EOPNOTSUPP;
>> +
>> +	rtpse_mcu_msg_init(&req, opc->op);
>> +	req.payload[0] =3D RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO;
> [Severity: Medium]
> Is the global power budget that this mode checks against ever set?
>
> This function writes only the mode byte. enum rtpse_mcu_cmd has no
> budget command, and neither the Gen1 nor the Gen2 opcode table maps
> one. In the Gen1 command family, 0x18 (next to 0x17) is the set global
> power budget command.
>
> The only budget reference in the driver is in rtpse_mcu_register():
>
>     pse->pcdev.supp_budget_eval_strategies =3D PSE_BUDGET_EVAL_STRAT_DYN=
AMIC;
>
> pse.h says PSE_BUDGET_EVAL_STRAT_DYNAMIC compares "the current
> consumption per ports compared to the total power budget". It also
> says this mode "is managed by the PSE controller". pse_core does not do
> its own budget accounting for this strategy.
>
> If a board's firmware defaults to a non-managed mode, the MCU used to
> ignore its stored budget. With this patch, every probe makes the MCU
> enforce whatever budget the firmware holds.
>
> If that budget is below the real supply, or zero, could PDs be refused
> or shed? If it is above what the PSU can deliver, could the PSU be
> over-committed?
>
> The commit message says the driver should "ensure that the MCU performs
> dynamic power management with priorities as advertised". Should the
> budget also be programmed here, or at least read back and logged, so
> that the policy is actually established?

The concern is correct but I would reduce its importance.
The majority of switches already come with a good default configuration.
This change targets a few devices which for whatever reason ship with
IIRC mode 'None', preventing any power delivery. Still, they have a power
budget configured. So when this is set as the patch intends, the MCU will
do the dynamic budgeting with the configured budget.

I cannot exclude that there are devices which both have a power management
mode of 'None' by default and also a bad/zero budget defined. Probably it
exists but no-one has seen it so far, only either isolated case.

This was sent as a separate fix from [1] following the Sashiko suggestion.
It also seems to affect more devices than having to provide a global budge=
t.
I plan to update the global budget on net-next too, this appears to me rat=
her
as a new feature than a fix worth to backport.

If anyone favor having those patches together on either net or net-next,
please say so.

>> +
>> +	ret =3D rtpse_mcu_do_xfer(pse, &req, &resp);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return (resp.payload[0] =3D=3D 0x0) ? 0 : -EIO;
>> +}
> [ ... ]
>

[1] https://lore.kernel.org/all/20261116115224.1454885-1-jonas@jonasjelone=
k.de/

Best,
Jonas
