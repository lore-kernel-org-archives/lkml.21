Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513146;
	b=mU9cjrLeGhm0gTtv2IxpP9tY3H7YdHVVZ0pKHBLGQuXviazBEwANOhdxMQfGsNgAdf36
	 F65NuCoYlYBaA6dQxwQtydNM9C40SUf/N9P+4Wzc/8U85XGxWeeN8C9/yhRSphajWCqjo
	 R/53cEqQJ4fa9zXVkig38R5iqbLqaDKG7lPWuTOXbTiX+eFYQRGUv4qHFUDvUg3HEYkdk
	 yzOtSRBWFF6Bqv/9/B15CF6e9lmdgCorCAP/JQnwOwdypPjS2CV+Dfka8gOS4MN+jdrhx
	 Ibz+nRAS6OcXt6qtgfKyNpkTreo1bznbRD5NBwPjQCP7UF5iOn35/qW8Ya2HBoxUEYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IBRIf5UXynFV9uMd9369XeenfRZ38KgEmpkBKXq/sRA=;
	b=TC/PWGLWu/74EaitnVALAExEJe6/lveh82NkbvHLzKkfxLMaG9RY8f5s1d+vYtj8tTXN
	 kG6rDyx7Awa8rgc9XJUrSBaFdQzRRqsE/f6SZTulkGzV/6yCTZjCy+r8bqjpvMXrf+qnT
	 gtk7+PACZ9mcCSduyjiJ5FIXA2Q2HbYwLm3Qm8jhQQhk1dzrGxjgiLoEP26moGgvXdyd0
	 UOzmDagHQddFnH1pATUrQPPMo25j9Wf1S22hTHyCzv6yL6LXdqDz4ezIN65B568vhrX7O
	 ryEDZvQaSJ49lDl3VUXSndj8beEPZ2zwASDGQiLKjFy2XJ9IlRvp4Hr1eHtiXRlfNBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BnKgrckf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C2A606A32E;
	Thu, 17 Dec 2026 13:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C2A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BnKgrckf
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CC0F4200035;
	Thu, 17 Dec 2026 14:12:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797513136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IBRIf5UXynFV9uMd9369XeenfRZ38KgEmpkBKXq/sRA=;
	b=BnKgrckfGkTH4x1RUf2Clf/G7XsfB//7pnXqEws4yKySYdOzEAKQEpTjYPXpscQ/NUvehx
	/WXz1JKitsCltoQhMrRqC3XPNVPE/0IabxCzxaSsdkeCnL25t+guI3GspL3qe4eiVHHnLB
	vnn9X5EZq3kOxu528rvLB8q8EWxZXKL9tpr76qpkJXcSeHx1uUQBLZxOnAstgZBwqzuSVP
	YIUaoNJe0WVBjWyWg7QcLAKccRXGTVX1vYscgW4n7GM/72JEiwJfBX06bJPL7iW5RhtBgV
	5wFiMYVSrrsxJehQpFczOtRw59XOOzxBhtEaBg0kG94NDzOFqhE/gz7E5X1Erw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797513136; a=rsa-sha256;
	cv=none;
	b=ARTGk7CuplQmDgB7ZuVvWJjDDxcngfpLApRMehQjiLG/DVYEK4Rvh75ZzL1T5+qJ/MKZjc
	aGbkB+RNM6WVHD+IBcMH8+8blIHc+/9IVdVu8BnqUJ3NwyTbH+VizWa+1VQ9LH1iWqdQEI
	8QEUZmK/mHCRQOchWjF9vZgAO/Etb2c8GwsQRbLOW2G+YUrnMjIu0xFc5WhHDzvHnWD9e6
	+bGHh9Wwh/Jx19M0LIDetM3PV+nXjPi8NzQgEteU8P2SkMqdCnXH4fF3rED8pxLKBYC+u8
	iLB+4foDKFbiLIrpkgNvVJHRBSpHGhOmLkw3+P07r0hu+eRfFrJM9HLwQ/52mQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797513136;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IBRIf5UXynFV9uMd9369XeenfRZ38KgEmpkBKXq/sRA=;
	b=SgtiH5/II+gW+dT9sMmKA2vK0mya+Oi3i9AKrvkvnhqPNaIzelKZHLOLkEtFSg4P7d0mbV
	Aby1RYOdzwaHKUb36xVHQ1b9Iq3O3L4xFzfP/of4MkGjZbh7vlrNwFrE3Ckv+dCzDZnclO
	GOb3ZuvQI7BFBw1lrbrQlaNN5YYPAYQnwcN4s7YKs2oqesrWz27j2zPx5JSCLjk6617smT
	L+1OFdSD8wDlX44MQyvSCyBQX87zOwwX90JqsbBwuGQNV/L9m56UeExbKcLhs0IORcwk0t
	gveUDHfBpfacx0jbbdtH5ez/jx46eYNu9p+ufNq2bwAbGC0pMswVpU9jpK6SBA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id B84F71BF719; Thu, 17 Dec 2026 14:12:16 +0100 (CET)
Date: Thu, 17 Dec 2026 14:12:16 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Linus Walleij <linusw@kernel.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/3] net: dsa: realtek: rtl8366rb: preserve
 per-port PCP in VLAN member entries
Message-ID: <ayPfsHrSvNCV-T4t@pengutronix.de>
References: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
 <20261216-rtl8366rb-dcb-v1-2-fe0f9044c4cd@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261216-rtl8366rb-dcb-v1-2-fe0f9044c4cd@kernel.org>

On Wed, Dec 16, 2026 at 01:25:37AM +0100, Linus Walleij wrote:
...

> +/**
> + * rtl8366rb_qos_set_port_prio() - set port priority and default untagged PCP
> + * @priv: Realtek switch instance
> + * @port: Physical ingress port number, from 0 to 5
> + * @iprio: Internal priority as an IEEE 802.1Q traffic type, from 0 to 7
> + * @untag_pcp: PCP assigned to untagged frames, from 0 to 7
> + *
> + * Select a member configuration with the requested PCP without modifying
> + * entries selected by other ports. Preserve the port's PVID and whether
> + * it is enabled. If selecting the member entry fails, attempt to restore
> + * the old internal port priority.
> + *
> + * With QoS enabled, newly inserted VLAN tags use the classified priority.
> + * Store port priorities in PCP encoding so that the default also produces
> + * the expected PCP when no other classification source is trusted.
> + *
> + * Context: Process context. Takes priv->vlan_lock.
> + * Return: Zero on success or a negative error number.
> + */
> +int rtl8366rb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
> +				u8 untag_pcp)
> +{
> +	struct rtl8366rb_vlan_mc vlanmc;
> +	u32 reg = RTL8366RB_QOS_PORT_PRIO_REG(port);
> +	u32 shift = RTL8366RB_QOS_PORT_PRIO_SHIFT(port);
> +	u32 old_prio;
> +	int old_mc, mc, prio, ret;
>
> -			vlanmc->vid = vid;
> -			vlanmc->member = vlan4k.member;
> -			vlanmc->untag = vlan4k.untag;
> -			vlanmc->fid = vlan4k.fid;
> -			ret = rtl8366rb_set_vlan_mc(priv, i, vlanmc);
> -			if (ret) {
> -				dev_err(priv->dev, "unable to set/update VLAN MC %d for VID %d\n",
> -					i, vid);
> -				return ret;
> -			}
> -			dev_dbg(priv->dev, "recycled MC at index %i for VID %d\n",
> -				i, vid);
> -			return i;
> -		}
> -	}
> +	prio = ieee8021q_tt_to_pcp(iprio);
> +	if (prio < 0)
> +		return prio;

If I understand it right, you store the PCP value in the internal
priority field. Same in the DSCP and PCP setters in patch 3.

PCP equals the 802.1Q priority only in the 8P0D row of 802.1Q Table 6-3.
In 7P1D, PCP 5 decodes to priority 4. If such a row is ever needed, the
chip's PCP to internal priority table gets new values, but the internal
priority field still holds an 8P0D PCP. The driver then has two PCP
numberings in it. The same question comes back for DSCP. I would keep
the neutral traffic type as the internal prio instead.

I have CPU port priority patches coming. The CPU side brings more
priority axes in, and mapping them generically in the tagger becomes an
adventure if the internal priority field holds a different thing per
chip.

Best regards,
Oleksij
