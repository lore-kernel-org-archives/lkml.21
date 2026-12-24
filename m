Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083464;
	b=iZH6387/IQnUunk9ZeXTFPwBefKL0WEpf0zr6Voq1vTlvyj8J+ti51YzOwMBjU2dspKA
	 RN9cuIEwPnJAIjRRZV1cEa617eCTB4TPcIFUKpEibRVSkf3zqjnuDbcC+F9/5TEZjPqwI
	 IbuNzl8UHAThguhvQZVYyZxsCT5w6d2wgtj3iRWm/ZT2bCA/tUzXGR7CvcmI8pjyA4r1O
	 ZP4E077nriHnsHThHCHB/9hVAwp1H3M5oCzYsYzkd2KOq9fC5JqFkaeYEaLIbsb6i4XOs
	 1NlBBnyua/Hv1FcrQaWbZHyobuJr8yG8co+jrlKEH31ez+X+e93pDB0Yv+Vagygbe4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
	b=eeU1/BzHBbcAQ/qzJvXNUkgMvddliI2WdLnQ4fnRwHG8lHSS5EDd4k+B7U03tiGH5pjk
	 PDSfWvWwCb8P1/IRwltjEEjKMXKJyhWvn3yk0x4yZqlffOn+VDzlKrkOb0j1PU/5j1Seh
	 pUkK3wIOpDZcoC33rUWJ0AxmfcJ+aGMB1xbDXsfNZmhdypO0GwCuxZ1ynCgNDoWOus9nu
	 5oXGKdNrUXT3IAMtBVKq/vL3VjHU6VuuiDpG+IgiPqSBr/H5S1roOt4hTYoW9c5AEE2D2
	 a2r8AjRK/NUAqg6U8W1yfK1hokh+U8eeXxtaQWARQf/dDqjgc3pQ1ttt1AdBQ0Wo/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="oq/RUfwR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A24A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A24A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oq/RUfwR
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-680a563013bso339870d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083458; cv=none;
        d=google.com; s=arc-20260327;
        b=FI0JKsnJqsi7/EEVh9NuASjitenfNi9ea+o28TUlt07xUgLP0K4TnkT0BmPXxACr0r
         h2C2v0L9c2FTrk4/8ZniRG3OsQxShJObPwO+OmmmLrGdFJnX11TBds2ARaOvqNHWBbHv
         78v27jIG5zY3yVrjU3rEgO9yxmX6qexyDVVnEpnjLIbW561JxffsPVJYAPXCa+4FXBQ2
         H+BlRLtbUCjDndlMVKcRbd850slaA/izD1XD4vHCAFRbpCdV5yqSUv3Z+kKK9J80ioaX
         QkKcU2Ev9pjQMqGU2I2dKdlNEQF6BM256OlF0Vc2SKEtPUkiqZDkIwPLrCLrc/93cNvG
         7NwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        fh=lv/qdsDQiYx8TLpPnZF0mnjo8++R9CgAZlShnSvZCVY=;
        b=hyTv0CSKfWtVVmgVCLLg5oiM9TP2feU4sGnKVt8104QwouGeXpVT1EA6m9Fk8yumbn
         iG+T6LhEVValxYC3P2NaXP0NMDnyeynzzZasXo2fk19bzFRXxOtDqD5LIb62TDZ4uL2d
         T2Apj0fbW9Cb+6FfaMbbyuqJMde4NJPlQZH0XLd5FFcUoVhnKDYAfL7g570QKf8Pm9+4
         G8lfbLy9mBsX+rN2ph8x3Oxdsm/i8bey5rS5gmnEtVpWbMLXfkzBMC8GDahuzgyYunSR
         3y2NuGIJUWtylCNh11g6n1u85vbQEbmRd85xd58L0iiv7IGhd7AiZTQVl9eohz59m/qQ
         vdMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798083458; x=1798688258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        b=oq/RUfwRme8xMooZDLjyCqcxFcw6Qb3/sb29GLWliczclGQOgEozUoXroATMwh5PBx
         rXCcO9/MGIbHW8JHesvD6ZZQlSplqmh6ln/8gEab9acuyBFmcDOdg7KB6dIXKekDQvCH
         ExA9Sriuy0f4fIr6CRcemeXE2tMZ86WtAvP8rsLqnWLLWnrsfDTh3JirP5Bac1PvKUhI
         wq6+TDsmeTexRIi8W546lmkD2r0jLFid4wzU5WNwpl6QSxCV4Ero+5bWACQp+IOc8+Xz
         1k6tzaAlWhKP8AeY5ZzmA01peLJBku/1fPF0PS4kTDcZDSDAtk6OC3rl2nXzM4HnsfJx
         et8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083458; x=1798688258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sih3zvHf0wFd3bxvFIyo1DL6KvsrkxYFXXYfqQeriNM=;
        b=gMuEq66qlp50BxtneQlFe5WczVAA+9Q4SI72EHXB8jRIj0BntuhkU9ZcM/NoXoDjMU
         AyOKCV4b2DOXUMiFUkcVVE3QtSr7XCsErV60wt7myeqoAOs7RdZx7gfn2XpXuNpaSV1n
         aYWv72GPyvmAbDdzEMmI/Di8UFZU7bgpdKjRShewJFAJhrtoG/0hPnSlQc09CbigSV9k
         CJrHLH/EOpl72MrBEbmLZ94Wp8cX2IOAsgZC6ezdg/0pwMcVxdJv9TJQKiRT2mI18+4h
         PcpZylkCctAbBRle4U8IOp6cldDSThqchvcbd5lgW+mDJ+18yOvJMnNhJG9ZTZjDjVxs
         BSmg==
X-Forwarded-Encrypted: i=1; AL+hErGsnP8ImFtptpeVASuhJxVv5Z1thRjX+zLLx/A6i7u8HFzJYlnWoG3BP7jq7Q5vj/y3tOcv4dlLcVAoRs4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo2M5R6f/yqfRQdjJX9dm8t3N7uI7V1smZ2QpPH2Azqxwx0cSf
	vaA65iSTS0m1LPqNvfY3tV8KlLPHQGrd91IqXnG021QXv/Yfx1HVpndDDNXJdpuXIPbaF/W1t+g
	juEanBpzpQtGZkEv+wrU1dDm++jbBzFdiYxGQV7P44Q==
X-Gm-Gg: AZFdTZdCU8JmL5LbvVic2wBdr3FYGmhT6MmbZuU2X9I9c+/3OjqSvorjOT1AfKmO85X
	zULRVIjcmQeqZvSoQj/gnrfpMxXR+y92DRn0ec09d7B2WWm0PxowKQHLoWxio50cyUQXifh3e+a
	RG5JMPUHKiY2D+ljBYAefkIsFDJPfavA90zfURKU23cxj4RGb6bfdcQsWrZz/ciYT+PBVCy4Tfo
	U8OlW9TZ7bI8nyiHZYiTGFAb+wcVOhJY3tPf9spcHf7TjA+xjjL7Dixz7eNrnNywXqzdAKxbeya
	ma08s76y4Z1flmbbwaxF4zC6W5WPKTtSUY10EPvWJNmFdL23GRLxzeFNSddSrER+zmg95SIXQwQ
	h/FU28ReszAtnW1izniWOtLEHc/ALLOloWyUvaKKbvULMOjMi6NzAY0vesg==
X-Received: by 2002:a05:690e:b82:b0:682:2069:9fba with SMTP id
 956f58d0204a3-6822069a416mr3132426d50.2.1798083457876; Wed, 23 Dec 2026
 19:37:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-b4-ufs-wb-v1-1-b1067b70486f@enser.io> <d9c80e46cb122a1641e7f820cfa5fc31b37c719e.camel@iokpp.de>
In-Reply-To: <d9c80e46cb122a1641e7f820cfa5fc31b37c719e.camel@iokpp.de>
From: EMCP333 <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:37:26 -0800
X-Gm-Features: Aa3M54oAQEtDdovdX1r8ueVVUytkfuXErdg1DS_u1g4DubrvX3H5YkCq6S6F8_U
Message-ID: <CAOY-3nDpCdNM1FPsWwL1A8f6E1pOq=4NL8EoUAvufv4DZ4V=LA@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: core: Stop reading dCurrentWriteBoosterBufferSize
 once it is unsupported
To: Bean Huo <beanhuo@iokpp.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 03:36:36PM +0100, Bean Huo wrote:
> What is the model name of this UFS device, and do you know other devices =
with
> the same problem? If it is only this one, I prefer a quirk.

Hi Bean,

Thanks for checking on this.

It is a Samsung KLUDG4UHDB-B2D1, revision 0090, in a Galaxy Tab S7+
(USA SKU). I do not know of another device with this problem.

I will send v2 with a quirk for it in ufs_fixups[], and with the
commit ID you gave.

Manivannan, that replaces the runtime check you reviewed, so I will
not carry your tag over to v2.

Thank you both,
Erik Peterson

On Wed, Dec 23, 2026 at 6:37=E2=80=AFAM Bean Huo <beanhuo@iokpp.de> wrote:
>
> On Mon, 2026-12-21 at 07:45 +0000, Erik Peterson via B4 Relay wrote:
> > From: Erik Peterson <emcp@enser.io>
> >
> > With WriteBooster in "preserve user space" mode, ufshcd_wb_need_flush()
> > reads dCurrentWriteBoosterBufferSize on every runtime suspend. Some
> > devices do not implement this attribute. Since "scsi: ufs: core:
> > Fast-abort unsupported Query IDNs" [1], ufshcd_query_attr() returns
> > -EOPNOTSUPP for it, and every runtime suspend logs an error.
> >
> > On a Samsung Galaxy Tab S7+ (wManufacturerID 0x01CE, wSpecVersion
> > 0x0310, LU-dedicated WriteBooster) running next-20261218, this logged
> > 240 errors in the first 28 minutes after boot:
> >
>
> your device is UFS 3.1. WriteBooster was added in UFS 3.1, and this attri=
bute
> came with it. so I think this device does not follow the spec. Normally w=
e add a
> quirk in ufs_fixups[] for such a device.
>
> What is the model name of this UFS device, and do you know other devices =
with
> the same problem? If it is only this one, I prefer a quirk. If there are =
more,
> the runtime check is OK for me, but please explain why in the commit mess=
age.
>
> That patch refered is already merged, so please use the commit id:
>
>    d1fa5cea5dcd ("scsi: ufs: core: Fast-abort unsupported Query IDNs")
>
> Kind regards,
> Bean
>
>
