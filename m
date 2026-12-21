Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843080;
	b=WCgIdbBBLYfebq+Q1C3kjNfXYOVXBl3f2YqoV873iW9ABPqK3lIn40bx2yWye1QMCs3w
	 JlkhGmaeJwjbypndNGAawDLV4Sr5ADmgC9/BfZX9nPXkPhu7m+FraKBsl9V4Nhz31DTab
	 /FU+TSRpGz6vEyW6uAwCDIrr9jAea2BmX/wcP7EpfNoxUWjh6dbjxxjREWpYA2JIxRKgz
	 bjX01+ygWghmR752M2RCcLtncLbro2KsyhHl9VWDdh9T5W6i5ehrH7NzYfnsjmwGYlUsz
	 sR0G5tl5rHwXgsgDGyPRsXLzUMtRn8zY+5og44ZjugSj7KLvUgm73JTUyiri3WU/12A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843080;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=FURbS+8SY04zZ1oy9El5YwbePNufCfVYwPiXtIXLSF0=;
	b=kvONE9UYF4Ch0rmUy82iVh+p7181JuAp60vvtnQgCTDyfXCxjDwEJHuQxzGTjJnU21sK
	 iupv6rN0UDBZyuDgkzH+ggEfNTTn9xJtIkiEz+IbV8W5h4PoJxrlrKTJXuaMOAVbr6bkh
	 rDvsFh4LYW9IGGNWyT5dl+GvJfLU5/weBGb9Pu3GsS1O26exdWdqe3dIK5MCkx1siOIgn
	 6mmYg/3Hc7hZJDQXLhBz6++EWvA4R7DHhN68AFaUZ4w/YR2xY6RJAFODsM2iwBcceuLyE
	 Rnxjuwd58bFtOBdskhm8jB8v1Tse/OSZQrSN56oobw5xtrCtsHoValnEyOJGwc/3N6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b+NECwdV;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF548606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF548606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b+NECwdV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2BB2F4E41A71
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:51:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EDC3E60360;
	Mon, 21 Dec 2026 08:51:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D91AE103C1ABE;
	Mon, 21 Dec 2026 09:51:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797843077; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FURbS+8SY04zZ1oy9El5YwbePNufCfVYwPiXtIXLSF0=;
	b=b+NECwdVVsozJKAxTaA/Z9NeswhdSQLMpSBeWdm7bZzexcpifN8/9X42qKZsBUw0vzp0Vk
	G3nhrXmF1lzk1Pwzsl3ZsZLaac4niiGozqRqQLY96NM9Dmy/0LrQYtWTwhl4LkAXrutCSq
	5EgQCNQmcyMvGiVT8WaIvj1XtXt2tv02+XPDZhCaskjV5IHq8TJ1u+8TQFy481WWW/WCM1
	JkuripUQZr8/+mA0IZRqzwzEoftINo+ld7Z48rElabvDTVXUjlaiI43t/pdF1FhIlWGmYh
	BJVJUsCPZAiAmWvF1lNDQGlpP+mvWbuLzWh0mcbu7h6Z5WnP7TwQ/6VxBTwHYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <20261221074024.318639-1-zihengw03@163.com> (Ziheng Wei's message
	of "Mon, 21 Dec 2026 15:40:24 +0800")
References: <20261220130422.209542-1-zihengw03@163.com>
	<20261221074024.318639-1-zihengw03@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 09:51:13 +0100
Message-ID: <87cxqvauf2.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 21/12/2026 at 15:40:24 +08, Ziheng Wei <zihengw03@163.com> wrote:

> toshiba_nand_benand_read_eccstatus_op() passes
> PSEC_TO_NSEC(sdr->tADL_min) without checking the return value of
> nand_get_sdr_timings(). That helper returns ERR_PTR(-EINVAL) when the
> configured interface is not SDR. Because nand_choose_best_nvddr_timings()
> also tries NV-DDR mode 0 for non-ONFI devices on controllers that accept
> it, a BENAND ECC status read on an NV-DDR interface dereferences an
> ERR_PTR.
>
> In addition, 8-bit status reads with force_8bit receive every byte
> twice in NV-DDR mode (once per clock edge). Without doubling the read
> length into a temporary buffer and keeping every even byte,
> ecc_status[] only captures the first half of the sectors duplicated,
> so toshiba_nand_benand_eccstatus() double-counts bitflips for the first
> half of the page and silently misses ECC status (including uncorrectable
> errors) for the second half.
>
> Use NAND_COMMON_TIMING_NS(conf, tADL_min) so both SDR and NV-DDR
> interface configurations supply tADL_min. Reject non-positive or
> out-of-range chip->ecc.steps (> TOSHIBA_NAND_MAX_ECC_STEPS) with
> -EOPNOTSUPP. When nand_interface_is_nvddr(conf) is true, allocate a
> 2 * chip->ecc.steps byte heap buffer via kcalloc() so controllers such
> as cadence-nand-controller do not DMA-map a stack buffer, then copy
> every even byte back into ecc_status[] on success, matching
> nand_readid_op() and nand_read_data_op() in nand_base.c.

Please do not answer to the previous version of the patchset when you
send a new iteration. v4 should not by "in reply to" v3.

[...]

>  		struct nand_operation op =3D NAND_OPERATION(chip->cur_cs, instrs);
> +		u8 *ddrbuf =3D NULL;
> +		int i, ret;
> +
> +		if (chip->ecc.steps <=3D 0 ||
> +		    chip->ecc.steps > TOSHIBA_NAND_MAX_ECC_STEPS)
> +			return -EOPNOTSUPP;
> +
> +		/* ECC status bytes are received twice in NV-DDR mode */
> +		if (nand_interface_is_nvddr(conf)) {
> +			ddrbuf =3D kcalloc(2, chip->ecc.steps, GFP_KERNEL);

Can you find a way to avoid these allocations in each and every ECC
status read?

Thanks,
Miqu=C3=A8l
