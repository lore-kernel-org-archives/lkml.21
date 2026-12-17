Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506770;
	b=ZIiGcueaHHRNROI3sBzCYIWrEwgYwZ/Yq3fAz0cWrU+S8Xjqqk9hrzmCLkNswDq2x9eG
	 /hSFoR/I//EE5/lOhxUkjyIm5mn0mOujcg0QX8IKYBIIQX5kZAQ93iVApb7aYd+z7mdR8
	 d2OmUetWsxEy2IgtbGjOelGXwpB1jsyeEXdta8KHZLp1K14PubVdG+FqWdR83aGIqeRTG
	 YEAB2FmXE9jg6BXWFy/uHWt4PkC+0RO4OfRDzu7AJ53EQhRlcP+hnrx2bZ/y+pRLhEKym
	 bXTLZ8S04YvbsQGlvKOAZveHfSC+LoeB2KpyNkiKEg/vRF6/WZe/Dsnfw1+Wc5L4j5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506770;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bNGj7xTuA8AQZ/0T2WhkU12ffx+gc2pC/ngaWeJdRiY=;
	b=eJZGfe+cN5eU+RDrjYt02hn3xaKB1/Pzsn764iwdqSF2zhJgq2OxieEPYx7xqavfTxG9
	 bNRD48hCL8dRB1BJQ3FqJPcMvwEBbqFKVCYkO8k5Ty5PaX4bvpvaCvhgqIKa3tZ6fRmSd
	 2mgi3KYgINKQHO3D0SgXhBt07NAhXIsJvzxhRPGbt4mlIxJAcSRss9nfgkbjoxIT1CNRk
	 mp3WmR+f8VvlKjzBi2Lq84AlO/4M337yp3NTFBM62qn4T/cUm9OX6T8UNIUibwgqbzTja
	 8OtXt/Ubp7a2YNrnwGVqQwzAs5G2aKiZdRheAaLDldSiuIBerjKy9pWZ2QwwKkhr/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=McSNyC54;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FB7606A6AD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FB7606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=McSNyC54
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4C3141A1AF6;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 17C59604ED;
	Thu, 17 Dec 2026 11:26:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 206B4103C0B34;
	Thu, 17 Dec 2026 12:26:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506767; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bNGj7xTuA8AQZ/0T2WhkU12ffx+gc2pC/ngaWeJdRiY=;
	b=McSNyC548SK79LUfbMrITZNg6uZsfCeMu38VntJFx8OjyVanCRxsko1lNupecm0P+89avy
	ZInvbSzSqqlDQRIc34v6y/aOaUU5+i4+4Wk71zSxAC/2mXOqZiycbzjOjlXeDso+ajw7MX
	Zv4YHLDkTLPyUtnummJGzEvIbebyMrPVK65NdnYm0k+gvSA6dETCSmjfkiEF2U20K3ILSa
	HuTZZk31plJ0lx/mwlvKjVBafO9GgNYuvY8dnu4aTxhIJH4EqwXPNCjCoaF97jP7Z7RPFC
	k6MwqFz2+3vTM21vzS2Nje9eHhwBiTDSIjB49ZHSOITSynqUeonkL6BFTFd8Mw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Heiko Stuebner <heiko@sntech.de>, 
 Kees Cook <kees+treewide@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Aleksandr Dovydenkov <asd@altlinux.org>
Cc: Yifeng Zhao <yifeng.zhao@rock-chips.com>, linux-kernel@vger.kernel.org, 
 lvc-project@linuxtesting.org
In-Reply-To: <20261215154119.1005865-1-asd@altlinux.org>
References: <20261215154119.1005865-1-asd@altlinux.org>
Subject: Re: [PATCH] mtd: rawnand: rockchip: write nfc->page_buf in raw
 page write
Message-Id: <179750676400.120437.12114658045948411086.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:04 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 15 Dec 2026 18:41:19 +0300, Aleksandr Dovydenkov wrote:
> In rk_nfc_write_page_raw(), the driver prepares the page in the
> controller layout: data, system data and ECC bytes for each step in
> nfc->page_buf, but then passes the original 'buf' to rk_nfc_write_buf()
> instead of nfc->page_buf.
> 
> This leads to:
> 1. The page being written to the flash in a wrong layout, so a raw
>    write followed by a raw read does not round-trip.
> 2. An out-of-bounds read: 'buf' is only guaranteed to hold
>    mtd->writesize bytes, while rk_nfc_write_buf() sends
>    mtd->writesize + mtd->oobsize bytes. This may happen when the NAND
>    core passes the caller's buffer directly.
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: rawnand: rockchip: write nfc->page_buf in raw page write
      commit: 4b821264ff86af778e8b23304e18989640dfa7c5

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

