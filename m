Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528147;
	b=QeiBJq2J6ekw8iQgS0+/js3wVUIm29rZ6SX5Ku3jMw+O2hSAivUIWLad+nq9uAR+rV1j
	 vMbJzAAR2f7SNCYUUMp5LcgS2apA23OMfuoey1pFK4sgyPgSJX12+MW23LM4ZzwUH5WT+
	 n/IoGVpEJHuGVICnle9blsM2MSSLX63vUUglB+r8RWGFFooC/6wIv0SRSdxdf/yBR0CLH
	 +Jq2ZlJ9v/SYgvc3EjBNryvUxMe1XxZZfB1ulY2xHccLCVbMCBxjHa2VDeojYCVs1QSKs
	 MRBpaF4qG4BCvxPoOVsDxBThF0b8fJXignU7rwgXwAl1CGGAgiz4l486FN265PjPoVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=GC4kySxEOFFO2bUBu+wHNcmhazTON328nnjAnZO5e+s=;
	b=foCtAIu0n3S9XIh5L7LV18H5MkbLotsE/lj3pm/6+oDMH0cSyFVdblHRZk4JzAVlFwbG
	 Yhx3RwymsVLpWCIgBWPQ6VvG71BzA3WmrUXUoVkAXQKgOqpOA9OdIodi2Mnn6M4xO9n9J
	 j2ilLFzv1zbsuIW41s6Y23x6qmMl/B4XMbvNSda+4naNjL81JTAicn2h3FNIC5Hh8qJ08
	 3LHusyCegEr+p4VYyAxHMQLWpAvusgEuBK3dq0nsWD1bSaonDXrzndRLcehYtqZbm8qfz
	 Z3m1V/82ceJLxvsqaBPefkJmzi/d1ktm3e9oGmevjfOGqAlgqEYaK1T9P9uuEK2MgCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P074sbVN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BBF606A681;
	Thu, 17 Dec 2026 17:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BBF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P074sbVN
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7F3942020E6;
	Thu, 17 Dec 2026 18:22:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797528140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GC4kySxEOFFO2bUBu+wHNcmhazTON328nnjAnZO5e+s=;
	b=P074sbVNKvuHJJTgPcioXkmGICYyr6OT1F5KFBfvD+8CwffrlcGH6mqib4fPXIp/VuuVad
	0wdbFbIGTUqOB56ChMSaHy7sd4JTg0PSa9mc2rsZ8QTk9C0DfdQncDyk8hS69rFYkgUViS
	bDHjOYlxw8k6rEj0c4e1YsTToKeTk7pCAmFiCISjJwBgWyvspHz2uyF1i03aLmPulftLOO
	69vEnKv3pkGrurXK2MIEdPVMt4wIFtwVvknLIRxm1eBxw6lnHz4fcifswZjwr1B6uMbkIB
	DcyZIKV5l/AdGORy5Os2RTHsrH0TSlGRm+sCkxBBF6+SfkhjOc9hOIapE2gPJQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797528140; a=rsa-sha256;
	cv=none;
	b=ChCT25C3TwZmFkVDTOmMaBuIgDxV5G+w1iUucNfGzaLCRpWtTB47jfAsSjZTOgrLvjBGUf
	9KONfXNEIXmT1WIBRpyS22mKcGKg+iF8Yn4u/t2Bl5oSOx2M3pF43BHh1iVoqZQ692nXqV
	CXhr0UTNKKFyZSPj0Db0l5u0Z97QUQo2noXXbH/ktQVx+vWRe9R5bsBuCCXU9//rr6cXcu
	5rmj31HrjLJGbHhhw6XTyXy1NVFg3ZFaNSSFaT+Q/G2x28FPxgOTJ8kS2ZbyTf/d4iTLDS
	7bwfWD83pYvTDEk0Q4N2ib9vq7cETSoBoTU6KSMVtA5QTji7NBe8RaQ5xZEdAA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797528140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GC4kySxEOFFO2bUBu+wHNcmhazTON328nnjAnZO5e+s=;
	b=ajMfHQD6CwsxL37CUMOkvXl/O+ljXh6Zbwv3SSScDFdp8LEoJLm0w/O3BSTnblp1Eoq14k
	i19xIO0Lt304BHKW78EK4R7mGPAKVOz9GHiF6xhc2XI8NSKDCkZvoW4dA9JStP3UdGUQae
	znqcyXWPCnxzIavRu/CqOia6ZRXqe8B8Fc87Vv3fEv/HBePsTGL+0LhYSGxhJ8ZRWZJ7y0
	6qoL9VQqWJ46D/QTYJTBCmL7/Tftq/KJZ31b2o14qyQCfT79ks+u4TZe76d0JxY3g99wpO
	+IOs1urEfM9aH7MqY/Q4OKRMiXl1FKxQnMo/iwOTuvGWaGPsRlLH5jVdVIrc8A==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 61D801BFABC; Thu, 17 Dec 2026 18:22:20 +0100 (CET)
Date: Thu, 17 Dec 2026 18:22:20 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: github@szelinsky.de, kory.maincent@bootlin.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 4/4] net: pse-pd: pd692x0: restore the firmware state
 when prepare fails
Message-ID: <ayQaTF6HLGEy-aFL@pengutronix.de>
References: <20261212203813.2704048-5-github@szelinsky.de>
 <179742471675.3136.2831325888071336452@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <179742471675.3136.2831325888071336452@kernel.org>

On Wed, Dec 16, 2026 at 12:38:36PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c), a
>   failed PD692X0_MSG_DOWNLOAD_CMD exchange (pd692x0_sendrecv_msg()…

The last paragraph of your commit message seems to answer it, so a short
reply should be enough. No need to respin for it.

Thank you!
