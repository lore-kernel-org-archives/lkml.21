Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645609;
	b=J8nlae4KDGh9Dokl41EQDrv8qMTIknxK0ttGYDJ5qitlv7ZSg+Xs15LiAzelsemWvQ7Y
	 /kZIbmSOgwtez+9mn3PZ9LfTl8wnAONBwR6bpXcxQxWiJju/NPO8GchCsArZPezfahOJV
	 kjW2pLIKv/Jft2Tf0MFTsscS+0SyH8MUnoQQJxlnAeF1MXLs+EWHKQj69HR5IatvZJtmF
	 JyLqtKcls8TpSA5hY0omi4tF9OWGk2nl1BvV0WSX3/q11b5SJ0aApWBOxTaAUipAEDdBO
	 RwVaUhKRVIeWyPtckxS74J8hgn2qdbdPaHQ/EXTbUWFzWX78bpz1Ma04KOjEHct1emw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645609;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=GmYlCc8Ztv9nBqotB9TzwCykE5srwqlcyJWonLkLOzA=;
	b=Ix0NvSKSyjZxt8PdB2TxZk70jcOZB4EzOaf5cZgoZoUFe9xn2LTha9rfdHNQZOzdftbW
	 mzIOgS5IBADKanrqa0TXwZJlnfHKUA26C8KOCfcSWSD17aYrb9WrwhxbGnxKP1B9rYvrE
	 +MOmRDrDRbpEGkeaJv1nc6kpA6MIFF5iLeHDZrmDvHuWVYPZO8Ja8Hq9vXlbvtTOITqZj
	 QdKhBrSPe7MxBik6YXpAVooPb9HghExEerCTihotbTRT27r4orLF/bmgViS1+yBq9iEYO
	 C/ZFX7HlohUsuJjuDPvPks0K93+UzaZCXGte/8/f5JpnpGSSCYCi03M7dCgAKnAUsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zcjtsk6K;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8706C606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8706C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zcjtsk6K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796645608;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GmYlCc8Ztv9nBqotB9TzwCykE5srwqlcyJWonLkLOzA=;
	b=Zcjtsk6KTu9now3n97LrYo6TbFuDgjWCBk8hENYbhve2GBahThOXvaOFVM0pyi4hAcnRTU
	qFeVn1Yz4xlilQ/GPSDMPgs33balOW4zVmokygRHW7Ro9q1fVNbCyAHmRCQM2h0QdYYaL4
	xSCk/A0YVGOmHNLlTFVfDe/h/SmAtLQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-20-0uJuQ9sXMEGC00ce2WDhWA-1; Mon,
 7 Dec 2026 12:13:25 +0000
X-MC-Unique: 0uJuQ9sXMEGC00ce2WDhWA-1
X-Mimecast-MFC-AGG-ID: 0uJuQ9sXMEGC00ce2WDhWA_1796645603
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5F5E018052F7;
	Mon,  7 Dec 2026 12:13:23 +0000 (UTC)
Received: from pabeni-thinkpadp1gen8.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 62DA53000397;
	Mon,  7 Dec 2026 12:13:19 +0000 (UTC)
From: Paolo Abeni <pabeni@redhat.com>
To: jonas@jonasjelonek.de
Cc: o.rempel@pengutronix.de,
	kory.maincent@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	russell@personaltelco.net
Subject: Re: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management
Date: Mon,  7 Dec 2026 13:13:14 +0100
Message-ID: <20261207121314.51890-1-pabeni@redhat.com>
In-Reply-To: <20261129234635.3357243-1-jonas@jonasjelonek.de>
References: <20261129234635.3357243-1-jonas@jonasjelonek.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
Full review at: https://netdev-ai.bots.linux.dev/sashiko/
---
--- Patch [1]: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management ---
commit 7275aa2ad476a8b502987cb485c3135f0a78be13
Author: Russell Senior <russell@personaltelco.net>

net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management

This commit adds a SET_POWER_MGMT_MODE command to both dialects: 0x17
for Gen1 and 0x10 for Gen2. rtpse_mcu_register() issues it to put the
MCU into dynamic power management with port priority (mode 0x02). Probe
fails if the command fails, and the mode is selected before the
disable-ports GPIO is deasserted.

> diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/pse-pd/realtek-pse-mcu-core.c
> index c70b09ca20122..e382045932e9e 100644
> --- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
> +++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c

[ ... ]

> @@ -369,6 +373,26 @@ static int rtpse_mcu_set_global_state(struct rtpse_mcu_ctrl *pse, bool enable)
>  	return (resp.payload[0] == 0x0) ? 0 : -EIO;
>  }
>  
> +static int rtpse_mcu_set_power_mgmt_mode(struct rtpse_mcu_ctrl *pse)
> +{
> +	struct rtpse_mcu_msg req, resp;
> +	const struct rtpse_mcu_opcode *opc;
> +	int ret;
> +
> +	opc = &pse->dialect->opcode[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE];
> +	if (!opc->valid)
> +		return -EOPNOTSUPP;
> +
> +	rtpse_mcu_msg_init(&req, opc->op);
> +	req.payload[0] = RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO;

[Severity: Medium]
[Finding: main-7-1]
[Sources: opus-5-5]
Is the global power budget that this mode checks against ever set?

This function writes only the mode byte. enum rtpse_mcu_cmd has no
budget command, and neither the Gen1 nor the Gen2 opcode table maps
one. In the Gen1 command family, 0x18 (next to 0x17) is the set global
power budget command.

The only budget reference in the driver is in rtpse_mcu_register():

    pse->pcdev.supp_budget_eval_strategies = PSE_BUDGET_EVAL_STRAT_DYNAMIC;

pse.h says PSE_BUDGET_EVAL_STRAT_DYNAMIC compares "the current
consumption per ports compared to the total power budget". It also
says this mode "is managed by the PSE controller". pse_core does not do
its own budget accounting for this strategy.

If a board's firmware defaults to a non-managed mode, the MCU used to
ignore its stored budget. With this patch, every probe makes the MCU
enforce whatever budget the firmware holds.

If that budget is below the real supply, or zero, could PDs be refused
or shed? If it is above what the PSU can deliver, could the PSU be
over-committed?

The commit message says the driver should "ensure that the MCU performs
dynamic power management with priorities as advertised". Should the
budget also be programmed here, or at least read back and logged, so
that the policy is actually established?

> +
> +	ret = rtpse_mcu_do_xfer(pse, &req, &resp);
> +	if (ret)
> +		return ret;
> +
> +	return (resp.payload[0] == 0x0) ? 0 : -EIO;
> +}

[ ... ]
-- 
This is an AI-generated review.

