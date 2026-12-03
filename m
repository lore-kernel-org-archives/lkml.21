Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307291;
	b=H32m7u1DsHQpWtzQFjiHea02XAkz5/eHAryT846oJSqUvARf6eSgFgaZ3DLgnVz3gRxn
	 FG1FTX1UYCISLvs4Maai161Dl6r3Awgs8NM8PLIymgX+3gPxEs7B8Nk2sXeKBQmPWL28I
	 oFpaDBNVFtpeWJdCOAFtOwmMy3kcAQD4wp7yWLkOnpAkoocuqxTBrJaEzdt834DuCmyqu
	 QpmZS10tpF6n0W7ZT261qqx4vaX89esprqcsTiHoWhVjWcq88jMsuTCDmJ538CLrQZGk2
	 8PPMAca+pmhY72zzwqVJY08Xju+hmUNSjwPnbwHmP+yrOCclnJ3SJrIf/z8I+4WEycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307291;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=igkmOKvGSZQdZuA/4izYb1wUZ7YOq1Ne8IabnMSKV8g=;
	b=Kf2Z/uBikHeF4QEAH5mpfJp1tM6wANQ29BUmjyz0XjW+zgxJ0ONjJ60s9aJI3XbbsTHA
	 /02oLuekaBT3aCKhqU8cXthsbr3jBvyoj5rY8+5OFy/Du1BtvAY94nuSQTxKwPLu3FuKE
	 DlKyKGsrSFBrr1QwXaHePpmURxMYwlrnwFTiOWJm6H4fFZuN69kMKyGHWsdumL2i/sm/v
	 wEMlfzH0idXyLcjAvs/XBCTDeb7043t3V+YxH+ckX8AlmrZ7xkqHhstm0h+6EO03ILVYq
	 F7bPJhBUEicMVmMhzkercUaOMK7zQVUfXCNiH9iTGu2Gu+TiZ8QmfVzZKz4jyPyEuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qexj6nDi;
	arc=none smtp.remote-ip=91.218.175.70
Received: from mta0.migadu.com (out-70.mta0.migadu.com [91.218.175.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8047C60A2619
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8047C60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qexj6nDi
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7114iyogNex2yvzPuyYGNvUFwkXNsfBSlH7/yHayufA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796307288; v=1; x=1796912088;
 b=qexj6nDi6pN8Ov3vJx3Ac8Fw/8N5RMNBxcxhs7dz0vVKGxHYcsDFBm5X7r1qCbDQYF0SgXaX
 o7l/7cFlZUoIBxVm5rWuNkaBmjPyk7GptDUEsTrIL5hQp5KoF6ZztjMaFeH+MkEpA3p+zW0L8uz
 cHl1tMtbIbzoJm6L0zoCoaTk=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 085b3d489a78af4d;
	Thu, 03 Dec 2026 14:14:48 +0000
X-Mizu-Trace-ID: 085b3d489a78af4d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 22:14:32 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2 0/8] irqchip/imx-intmux: Fix and modernize resource
 management
Message-ID: <axF5SLiSMQkIRSMi@fedora>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>

On Thu, Dec 03, 2026 at 05:29:12PM +0800, Peng Fan wrote:
>
>---
>Changes in v2:
>- Add a patch to avoid creating parent IRQ mappings while counting channels,
>  using of_irq_count() and lazy of_irq_get().
>- Rework the zero channel count check for of_irq_count().
>- Drain in-flight chained handlers before detaching them in the remove and
>  probe error paths.
>- Check pm_runtime_set_active() and enable the clock before runtime PM.
>- Reject malformed interrupt specifiers in xlate instead of WARNing.
>- Correct the devm IRQ domain lifetime description in the commit message.
>- Document that the teardown relies on fw_devlink=on/rpm consumer ordering.
>- Link to v1: https://lore.kernel.org/r/20261117-imx-intmux-v1-0-189e7e0ad98d@nxp.com

Sashiko reported some issues, I will fix in v3.
https://sashiko.dev/#/patchset/20261203-imx-intmux-v2-0-a6db1eed3b5f%40nxp.com

Thanks
Peng

>
>---
>Peng Fan (8):
>      irqchip/imx-intmux: Don't create parent mappings while counting channels
>      irqchip/imx-intmux: Dispose IRQ mappings on remove
>      irqchip/imx-intmux: Fix probe error path
>      irqchip/imx-intmux: Reject zero channel count
>      irqchip/imx-intmux: Mark input interrupts as level-triggered
>      irqchip/imx-intmux: Don't WARN on malformed interrupt specifiers
>      irqchip/imx-intmux: Use devm_irq_domain_create_linear()
>      irqchip/imx-intmux: Factor out imx_intmux_teardown_channel()
>
> drivers/irqchip/irq-imx-intmux.c | 70 ++++++++++++++++++++++++++++------------
> 1 file changed, 49 insertions(+), 21 deletions(-)
>---
>base-commit: 799dd936553182df5770dde7f38d94c8337df75a
>change-id: 20261116-imx-intmux-7bebdcb8c20b
>
>Best regards,
>-- 
>Peng Fan <peng.fan@nxp.com>
>
>
