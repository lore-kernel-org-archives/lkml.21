Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656640;
	b=FKaZe2JYRuUtTTUmNvB/3bTRGzZJBWAzmyge256GWqD6bJHcoFyWkhDWa4RrknCF1IJS
	 1xkcv2pnI6aoenEMS59jaBNz10KMYrQNeGvp0e5BUr9eytwAOmTrzmb3pCuN7XlM40XKg
	 kLL8/aTUTK6fzU9IKITxKU6o8rCiJjImAy+ssDsngonjboTZ6A5nNdsTNaVW/KCpGNy6T
	 pZc7K7TU4GvIWvG+BU/Z1yIS85KK5Q/1ihqJywyjoteDeXi52hs5AgNsJIyqwUc5Mc/iw
	 M4EpwlX8TO5djIIb0efBuyMPNCoZnRwJhFxJobwtvy2Ru7+VNWAsQzye4LFXjYvQR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656640;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=UrTdn16Xy67M2UeW+oe4mDxTqgX62jVCfGpODy/TOkQ=;
	b=Z+GAIGlelSSxEWptFuFIrJ+P50+GuHEC4tq6qg03FU6tWfZNC7YHwPnHhaZozvBYB/Ub
	 ZgWNwCxMpznLornCG2hA9f6ttAJHQ1z9a/K8Ip6tJBpwaTyerpLqNnFmQDSTqbW4aM6HP
	 y/7QA1GZzV+hOenL10qou7nZV7C229wqIPONFvUpscTmjplzK5UkTyCiDjxYV5uIbfeW+
	 Vr2Z1qh6VgL+sGAFlSNv1H/mj9Myo8AWi4HGfilJSOomugpsEMUx8bt2ieYcF8MvjeNgr
	 gVCcSTL+qARjNZypXiAyZFohYUpr2baResEDDhfnfA/Wtwuy+tnR0SfgdKCdL6YScMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=T+Ojv8Nz;
	arc=none smtp.remote-ip=66.163.184.43
Received: from sonic317-32.consmr.mail.ne1.yahoo.com (sonic317-32.consmr.mail.ne1.yahoo.com [66.163.184.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822B4606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=T+Ojv8Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798656638; bh=UrTdn16Xy67M2UeW+oe4mDxTqgX62jVCfGpODy/TOkQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=T+Ojv8NznWOob67QdQNeXYsazVpbxF+xu8OU04zsFSRQSqgs/PErj/VMD368SzC2W4vXU/FPWnS
 EKgm82Jh0QmuZtcMJYN/0dWSvSyMfSPN55rLezRiFMt43SQECBlQWCpv392F3474wKuiJdJJ8HvwW
 RSSYRx1jb7uTMvm/Ml1j4QviJIDMYjAmv4bF0/sesm1XsSLopxAyw5QUFA/G4DKOxYkuyFXYqLvvt
 S191vR45WTYcV25JrQu3ZSVcjtmrmrbQdcq4NSU5ydsEjdF4J2BgR0L6jbO/mcXIufOlFSlf6K7Bo
 Aoq83nYwyLKrUc2PtkYqfB/wxhgesjVrMjsw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798656638; bh=GCJxuS/wUF3pLtBZ6WFyG5z0l5xaPzBABG08Qtrj6FA=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=PuAH+Foqb4wkSr+lS2bEbg2QZjL
 AE5cWHF9X1L6ZxnmaNvHRRO4bKkcUbXCmZumSk8EqTxS7rMHydh4Nd1upAqzbIFL1gJG+M5wIrXGn
 8VBPxPHTHd2oEIqQ++JbrBNuxy1+6xYyXvWlobTxHv8NtlKgOO1k6QwLX1xlYqS34hvoLrhOm9LLN
 62DVqpvDtTeONXq0VV6ZSeTPvLpbn+06X6oHf68zeUIOHgS6L8VS8B4Z4boakEI3K3gqA772TZd0Z
 I3jpINlTv00+d9tkbL8Ytkc4+KaCAZcwPfqpzCJ4Y+AsVfkC8WSKh646MOBXn/0NW6aWBIftEgQbJ
 DlOyn4Q==
X-YMail-OSG: FEdsSq4VM1lFmS_p6C3UpshGRZs3T4EfhfGfN14P4hBtKwVFxqlupGwGgu0gN8p
 m0CJCjNMCFK08BgLkiPVblHyDLbnlTqI0WKwGQ3qv2YU2BskyyYTphNolNHgsAb6kQ3ftdR3vlFU
 NIdgFoevxHedrG6RHgiQrmGFd2VfwHD91yH_6rBZ2akQdoJ7pPloICHQQlJKs1DNT_LEx5gb.bxz
 L3cNFKZY313kTLUx0RZ9yM9N1BzT4ETE.UCf5Htfxe9QuPzhvO4UlTT85OM0.ucLq_GHVgHtrUaX
 raTIjvEItZGOVfsJKeonC73v7XzfEUkdnjyCPrOQC.nKZi4BXyipUgzFSRBkof5NLFSkZi_negz.
 JN0g.ZfmMHQcXZwdPaoPrMrzzmmuDET9MrERI5XKE7lRT7kbjvDARKKVyAFrfIezyFNAzz21MrDm
 4HJ3ayTEWD3GBUj5zAqIJap8r32taT_HAE9UQPTrBix9buRdykCzI9_z1ZR.mN15Kpg2vXz_2m2k
 MgEI_2Qw4paEtqe0504Y9tltavavbwRNdkjja1PIvfY5KkxsORMvSSy0Pl8yy_XE5XH9d0MBGGb0
 ojvlEJmxZyUH8_vQHlkX1QNH9Z.U5PTq8Z1hPfUQQW_eU6c0mHZCpHH.xahV_1KtsrXnT_PCTY0n
 9dYERoRFC3QWfADKmFAxtXYzLAb0jpMCSaAYffv46qMsrKaowZeTzEXXwwKB3S1PezuwsexKz2kf
 FVRqjBrPqxqmxCO6i2myojur45PsZC1KZn7549ap0C1OQIZGrPcBVWshJGhbCEl9c0ickEHvZNBR
 0DSydodjaeep4AQzL.IOec8YslqDcwN6aLFyqD0nU6kR4NbdevtWrABjIJLOxHBooVx8LukYd7GX
 .KC09c8HlGw_Xd4hqHBQRpqFuULerodijDnROP81kpL4ZbJUk0XzuQ8f8bzWVZHZBY17RZ.WfW78
 ANY..6TADIUTi9WsM2dPLmG_NvQRlZwbWsDwnhbIAwENaCLaq42XzoOosZSsi54U_q.CSwAZa1O9
 Em9J2COI262nNQvURJTtxlPWG7.t_Ujcu2WJw9m_G7AiOS00c_9LG4CUyV8rHi9qHL1.v2q.YN4a
 fy5I.bl5GkvzPPLyvvXM4ho6ywCZDJOWpZeKoYbaUhxBUYIL0zCWcBeJLms5XZ7qcmRMpcfUsLCW
 DpIbPK8ZXn4E.jboiORPoci5L9aqmvgIc69fpV3EJ5tFC1iXtuIYvgK5dFVSVyVHRiVL7bKsPblY
 hG1Qi0GTu1OJngouju.YX1iSsWCxWLZePugbM_ccIgmKW_uIMETZlt9nK0oeedcoUzIoG65vd4vS
 vlH_d2BDRgg.cI0.Eo106bP9ac43OIyaGRxrU0ALlM4ddEvL2WU7ZmlN6mZNCcc0fpwx0l6vEpSx
 8En3hfbMGRjlirBiCdvPe_CTXDdXqA8ELFtzCAhKrrvklGL5ygRjyS1H_GkHjcyS5Qe5mmfpiuo6
 9ZWnIr.ZUbnsusCmFO5qyCfWleybg4BInyeRi6kJD9uUzerqoPsFzMZb3L4ZLrS6rc4isysFL3xA
 VP1BVCfE._NLxjuqVYpxojt1xCAOsckKI93I.B3I25tvyx7o8a8RFURUdaa3tN4fu6b.Vjrbz3hv
 dJXqsjh3QZ58ygxchsuzGYaU8Njz.XUcNMQ.a6WlmHJCHoOaSMSIowXa8TOLZyFToTr8wsWqQjqP
 AATelR19l4goyIBU60nZ1RZBshBfRh9QmGcwcf1nMCSNuWwehKjkJW2EeI3Vwh6X7d5tajuneEai
 o6XOGOONI8sTsLUksZWeBi4VxwUo9JZ4oGhTUsiPULqQFOAb5sx185e8ENsy8US3iDBQPof9B_zJ
 J12JgCTJUIGGvEvgEUYo0HnQBdSrj826IrRiH9zuqSBEQzspJO5n5GGOjxSDtqI7FpJb.VXpNKVI
 F1T_N.6IsTmB.mwJ6EhDUgPq7QM8W9SrcqlmGJF.r7eHxYdfJA5uP3Ze47zH5Ay7V.IGiAupdcCU
 28Npha.kXq07yFkE1hJak7e9sKOoaSCm_hWlOvCFM91tjkV.96t3Hoes7SPMubPdeTB9AJYNrUMz
 qY.yw34QeiB0Z4lRUIZbYzbzUENrvxNBsOKTXAJViqsFV0MtG3z1ZIZ3FZvajBNw4tA3TL2WQ8O6
 Oh37dY3JmQNIwXrQcQFN2zMZ5aPaPamwtZmqTOXgkEN.sFgIqFypxH4GEqBg2EPDd4gP7W.PLhtk
 CjD8j4s_fwCwQxJtNiUE.3ZR5_ZNKL6WA9Y8WAEaMAmPqM3XSGqfgLzdPbPnZEa5uLTZt0cWDnpR
 olMB4Rvmn_jM3d.lLgK_WRIy9x_CTkXKRR72Rk4w-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 048d3b7b-3315-487a-8b00-8e8b5e5c550b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Wed, 30 Dec 2026 18:50:38 +0000
Received: by hermes--production-ir2-7c4859dc89-l8wgb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7e0e7603c99fdd561274aa80212c158a;
          Wed, 30 Dec 2026 18:50:33 +0000 (UTC)
Message-ID: <dd024519-2a3d-4654-b6e0-41b5ef1be28d@yahoo.com>
Date: Wed, 30 Dec 2026 19:50:30 +0100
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
Subject: Re: [PATCH net-next v25 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
 <CAJq09z5uP1NaP9GWmha06Xkpg0r_kOjt5oU9NCRtMq=yv45ebw@mail.gmail.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <CAJq09z5uP1NaP9GWmha06Xkpg0r_kOjt5oU9NCRtMq=yv45ebw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/30/2026 11:37 AM, Luiz Angelo Daros de Luca wrote:
>> Move the external interface force-mode configuration behind struct
>> rtl8365mb_family_info, so that family D can provide its own versions
>> without is_d() checks in the shared code.
> 
> Versions? I think it should be singular here.
> 
>> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
>> +                                           bool link, int speed, int duplex,
>> +                                           bool tx_pause, bool rx_pause);
>> +
> 
> I believe rtl8365mb_family_c will have multiple function pointers.
> Instead of forward declaring all of them, forward declare only
> rtl8365mb_family_c and put rtl8365mb_family_c down the code, after all
> functions just like other structs that reference functions (for
> example, *_ops).
> 
>>  static const struct rtl8365mb_family_info rtl8365mb_family_c = {
>>         .family = RTL8365MB_FAMILY_C,
>>         .jam_table = rtl8365mb_c_init_jam,
>>         .jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
>> +       .ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
>>  };
>>
>>  /**
>> @@ -1649,9 +1654,9 @@ static const struct phylink_pcs_ops rtl8365mb_pcs_ops = {
>>         .pcs_link_up = rtl8365mb_pcs_link_up,
>>  };
>>
>> -static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
>> -                                         bool link, int speed, int duplex,
>> -                                         bool tx_pause, bool rx_pause)
> 
> Keep this function as a wrapper (as you did in patches 8 and 13). Be
> consistent in your designs.
> 
>> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
>> +                                           bool link, int speed, int duplex,
>> +                                           bool tx_pause, bool rx_pause)
>>  {
> 
> Best regards,
> 
> Luiz

Hi Luiz,

Thanks for the feedback.

I have prepared a test version of the updated series here:

https://github.com/namiltd/rtl8367d/pull/11

The series is now split into 13 patches. I incorporated the suggested
direction by:

- replacing rtl8365mb_is_d() with rtl8365mb_get_family() and explicit
  switch statements;
- keeping the shared ext_config_forcemode() wrapper;
- moving family-specific operations behind family_info callbacks;
- consolidating the refactoring patches where appropriate;
- keeping the family C successful-path behaviour unchanged.

Could you please let me know whether this overall direction and patch
structure look suitable before I prepare the formal v26 submission?

Best regards,

Mieczyslaw
