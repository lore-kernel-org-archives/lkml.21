Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646124;
	b=0kx2Bv287A8wNVqntmvcWkXm5nCyleorLO+lderMMb1UP6OK+22iIbANEv5zZj7qDrh5
	 Cs7pBjpTvHJrMbZwnFl/50mmXUGeIBiZTt7Kv/W8YDQc/9ntII7hNOrPpfWGdcQBRBRx+
	 Gd7Rffwa0Pk8jensxVMKCFAf02x071MNkh7pzEMX++1yxGRoXfq5ni5Fl8fGjMvsibpM6
	 aM7qEeMYcnWkPy6D+yZ/NrE4KJLiOgeUAT9Cf8t3BM+NWVLWuaEQ/NxeFkQ+4iTV4vfaz
	 4I/lj/7LsVNL4Pp7VYMzNrKNgRigAHHgpZExfuM1PN6KUOVMiChA/YRmQkGtt5Syajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646124;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=f1F/ISfCIxVkGiNK2bGLCAY8yjvXGdERROWBLoRRn/Q=;
	b=3ZvqC04MykDVnH0YVAQgO7VKhe/0jmNuqqeigjigoTtUuVcn4xH5qlogJqTKElRvShwK
	 3BWxpF3h37yFUXwLIpnDmLhOsIaTifbGCOKrlWDn+7WqBoTWeQ7mQ4qbuI7I7r+PZ1ucp
	 Z6dPV1+zBV0GCCOVpjn5L2FNDk1Z5kltxunE1zqwD+iaDAMsGBAue/7Qoi/GPiHLmz8oB
	 UNI7E+QGMR9pwK66t49VRVBC2WUEWQXRhzthevZVxob5l+55+DE1lx3iV04VlFrmJrlhq
	 50tmd62jbwEe7orEAQD3dRhXecqI9JLLJ9ElCPwDoHQFW7yYrW1tMHTVXPiACbg9Tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=176tS6w7;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0C9606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0C9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=176tS6w7
DKIM2-Signature:  i=1; m=1; t=1796646120;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:HBH1WGh0YBnYv+YCQ5daMF//gQe7
   DnQdk7WlTKqSjtE/GVJ4sGN9nfAxtccLFRqD5GNwkZ1EuMQGX2C/WKgmzBMQum6TZQdQcnfboUa
   utzwmLHV+RpEuauMoTJKRwZ41q77lXjHomM5tH3dFBh58Awz9/ILnaInpPc7QveW49AtiEMBM2l
   ++hTnXp9viPqb0Uos9MlveMnYCdtYwHPDyty6i4u5Gc6TNgoK2/qx0DHOKDHfksVnlYJCYFe8Cl
   Nb8wAkE6Gf+VNjofZeMZ+bcD4PpgUCPKwdedDrsCNDlAaXAcXvHLbZ3wJU+GcNFLOY6Dyp/ADqM
   oJP///Ew+9nweg==;
Message-Instance:  m=1;
 h=sha256:
   8OvYiBNxYIzJY1NPgoiaAx2je0aW0tWK2KiGDdGMIqc=:
   9LQsfnmP4Eu7/219ceEJFBScOQBppkt8uC4v7c+J3HI=,
  sha512:
   nynKBki85ZFuXyabNbTKhY0twGk38xOM7/LambNYX+YKuNxbAabeNTcJ+hGNR+DJxG/340MAPiU+mLapu0ogDA==:
   vRgTIkxHCyWovZERGU8pB+rJjK3l4+RodmdMwjReZO4jS5LvijuIc/+63DcD8ew2c1QJbpQiVsWA58cyOuzAPw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1796646120; x=1797250920; i=jonas@jonasjelonek.de;
	bh=f1F/ISfCIxVkGiNK2bGLCAY8yjvXGdERROWBLoRRn/Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=176tS6w7fVgWE1/wxxTSlWjr41jK1tjfSftOuErgogY9ebsqnoKyHHccpS9rAEcm
	 VBDc6Dnba7npAeZXWKmIS4+2S+Ihd081xawecv6W10SMljfQ1k45yd+TXANx7PkYz
	 fqMypBqJMz2wckEC7uB1mHqQOJsV+t9QfpnT0hbVYm9n56NVUlZf79uAoJfv9rAL8
	 PF6r4Gprg9gAD55HnNFJdKbSV1rbEix+2jTM8JJZJ9pYlrJxsCxyOx8ftXfLi9Sfz
	 M35JRAAbuE9BbSxGK++tohcSRY3DcWicvtQ1Rs7CFw/+635Fbe+Kr4HfQ92kAD8lR
	 0cXtJRCAh6rzicDJyg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue109
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1M3DBb-1xbvIz200T-00FtIB; Mon, 07
 Dec 2026 13:22:00 +0100
Message-ID: <5d88d2d9-e642-4178-ac0c-43827160c1d4@jonasjelonek.de>
Date: Mon, 7 Dec 2026 13:21:58 +0100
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
To: Paolo Abeni <pabeni@redhat.com>
Cc: o.rempel@pengutronix.de, kory.maincent@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 russell@personaltelco.net
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
 <20261207121314.51890-1-pabeni@redhat.com>
Content-Language: en-US
From: Jonas Jelonek <jonas@jonasjelonek.de>
In-Reply-To: <20261207121314.51890-1-pabeni@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IcYwgv6E/o5E//02g2T0GbB/eBM+KFMBxb98WPCQe7a6/296kTv
 AR3IZo6S2I/F7UmGzqaqqcUm60ZnaCUV/FCVwxIxvZpbeGSxK+o+nbxuebKzyhYH+MR1nx3
 lXO8Gv34amx7iQBY+EkuTlkWcsYumCNPi2y/m6iK299pnzCqN+fuYa4oBcFiFv7WS0rFqcg
 ADV3g6Cu4eeoF5tsh0oLA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:I/ehhz8VYLY=;MmqfKDEP3jZ/tUoLdJJ1NdPFMIh
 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
 QDkMc+vLvM4yJJjROQA==

Hi Paolo,

On 07.12.26 13:13, Paolo Abeni wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.
> Full review at: https://netdev-ai.bots.linux.dev/sashiko/
> ---
> --- Patch [1]: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does=
 dynamic power management ---
> commit 7275aa2ad476a8b502987cb485c3135f0a78be13
> Author: Russell Senior <russell@personaltelco.net>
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
> [Finding: main-7-1]
> [Sources: opus-5-5]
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
>
>> +
>> +	ret =3D rtpse_mcu_do_xfer(pse, &req, &resp);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return (resp.payload[0] =3D=3D 0x0) ? 0 : -EIO;
>> +}
> [ ... ]

See my response to that in [1]. If you'd like this to be handled in
a specific way, please suggest so.

[1] https://lore.kernel.org/all/502140fa-a266-432d-ab32-56c8ce898f49@jonas=
jelonek.de/

Best,
Jonas
