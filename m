Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371672;
	b=cAgfAYnBnRj99aLK7z/qsg0KMdaTL/gCoKhRd/ZTEXD//9g0AG5kYPlU0+VM6riAQ+Od
	 BLi66wajcabMlEA8julhRNWCb4ShgVuwMuFsdQBiEF/sQM0tFxiDq+m0uRVlmEG/arUOw
	 fAZBdavxEGcGzLwuAIbK5blgl4UQB9v6jahuIvk9UCkY8RkWtNWQjQZAm+RAw4pxTGjXn
	 BBUAxpnVOkz8SizWAQIoyOykXH1y+0AykS470fTD4vcj4PU7QKlQ+4Lgf7q+Ni8oLY/dh
	 knSJazwsVa2FHHog6draNIa6l53dtzj0Pge0S33Lc4UEq0xHJNnknMLr+JgRwP9Xb3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371672;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=4Q5hH5fyoZ8Zeto+k2HwGRVA2y3AmhqfgP7Gqr1sDIA=;
	b=coORF+ITBNM44zj25YTBDvbJQAeGcH80ynwzcUcTDkgv0vZS3BGcnYJLA8rMNnTA0w/9
	 0HeENDr7zO89UMIdBlu7kkKSAKAJsi9ZsNtieoJetIzc+VS+iXgCHmfZ8fHzvUl/6HQMW
	 BXQI9WfjrhBkRhwxCDCHITHFyLM8NZIN+W6Z1hE2tACJCPoZGJmlE0k51Wz+gusNX8E03
	 BBdAgkW1Sy0BajE49yAhGlC6YhMTtvsf8T0AqZNSTySkKlbIl6+daI+Ksda+zNXO3Mklc
	 Zw495Oyp7h9seH5hpNGkKsAntf1ToMosbw0o8/m2lsi8kb7P6ppGNH1O8byWGi/2zjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LrBMUQo+;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352C6606A320;
	Sun, 27 Dec 2026 11:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LrBMUQo+
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725c013ef;
	Sun, 27 Dec 2026 19:41:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: radu@rendec.net
Cc: tglx@kernel.org,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] irqchip/renesas-rzv2h: Fix potential stale state on probe failure
Date: Sun, 27 Dec 2026 19:41:06 +0800
Message-ID: <20261227114106.1498491-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1efb1571c28144ad5ea5604ad7e7256fd254c260.camel@rendec.net>
References: <20261202-85cdeb22ca-irqchip-renesas@mail.sdu.edu.cn> <1efb1571c28144ad5ea5604ad7e7256fd254c260.camel@rendec.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2b74df00903a1kunm92d5e94e286069
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEIaVk5PT05PQhhMHUsYGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=LrBMUQo+lvp8gV69s3X6ZJnn/8NyJuNTb2CK1NCYfN4QDHpttfLlFAKXCKbr9wVN9iGNai2j8a3jdevbrpQBRluEOYE9b/JUlVjlAD7EFNxfu2A+eV5caPae5cbqndbpjcYqputhUvx0+JuQx3bK5u6bxolFXU3VZZ+odnxzluE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=4Q5hH5fyoZ8Zeto+k2HwGRVA2y3AmhqfgP7Gqr1sDIA=;
	h=date:mime-version:subject:message-id:from;

Hi Radu,

On Sat, Dec 05, 2026 at 09:30:06PM -0500, Radu Rendec wrote:
> This has the same problem I flagged a week ago when I reviewed your
> other series: it removes the domain without disposing of the irq
> mappings. When it's called because probe() fails, it's probably not an
> issue because no downstream interrupts exist at that point. But the
> devres binding survives the probe(), so at least in theory your remove
> callback can be called later with active mappings.
...
> I understand why you did this, but I personally don't like the
> proliferation of explicit devm_add_action_or_reset() calls.

Thanks for pointing that out.

Checking IRQCHIP_PLATFORM_DRIVER_END(), this built-in driver already has
.suppress_bind_attrs = true, so teardown is only needed when probe()
itself fails.

I have sent a v2 that drops all devm_add_action_or_reset() callbacks and
instead unwinds any requested CA55 software interrupts, disposes of
their mappings, and calls irq_domain_remove() directly on the
rzv2h_icu_probe_common() error path, while publishing rzv2h_icu_data and
rzv2h_irqc_syscore only after rzv2h_icu_setup_irqs() succeeds.

Best regards,
Guangshuo
