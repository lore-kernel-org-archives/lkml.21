Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=mneTHooU4JkgYNWmJ4t+8/sbo7BXHOEU3UiOf6R/+HgVoU2we4d2d6WXNrMASk1cY0Ld
	 1m+d0TvUglbISnat60o6XRpxKHBfO53TqRw6PCZTEu99ap1/0AnHWVnNTNj0vmsegxgxX
	 sARpZ+OMSta1azzCyDIsYRWTN6pt/BdmB9tE17asN1YiZRSjmJLKwwNueoiWHWSxFUfvl
	 +Ql4OODD4d2K2/nptrk7XSyLH5GZUcZ69VsmldmB8yKMJDV5k/GF29J2HaMY0/f1y8pgA
	 kWaT+VKJ/HQUAbFnLbgw4ZxVK8ErODkWLgFt2esUsFktsouiCrV19GVbTQnGeJw/wvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=JQ7IMefOvjjgQD/waFfgV2XBPQcpmNuFeJktzWAAi2MIFUWQIx2JiTbEqc+iGHa8dkNH
	 9hti+O5uf15ftnvTlmCD4eMyYLJUGF1uE9O5ILueXpfIJwU8VN/DEKUdO+JIdy/c9GbcK
	 NMTfwIQj5GhDaeMcqcDd2ItMkTvhsqLKN7Dms9CYIEwvvC/ou/Mo98bTF8Zqbn/ZWlH8s
	 iaL1gQqRO/vChVgUuXwCn9E7rTvntAwvEA6nxHv+ZPtF2e7kV0KQjynjC8cvUwqH4fsnt
	 3pzrQwnC6Mv+mgasekJWZunNUWaf3EqkPCQuDagOHKqIh6PPBn6FXSRvXgbwVVfAWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C0A606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C0A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b541ca85easo77732a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=nB3SNSmcfPVGd+214esvK471jYPPllGtNGpyAA2us6+BBorPlLtlKb2lCd2mjRHQCt
         CkpIm2RZ04VfXQINdzQ/b7T/iHeEw68wI6hT4UJjYBTQb0PNA7e52sbEUWnCgIuV3OCk
         p0hKWYpFonrEIC2qcVIsAdD6KM+OMRtg3W2LEtggYo/Lq7W62/DgDPBiAtCpm+QutmSX
         0I+r9z46n3BoNcGbMuvUOBwRqPoi11XsecNPYCL7pNsKrdobz4dzb8xZdKe5HMKRyNe1
         CHoafnshByf+iCDrZgNvDF+5gns+0xjFZlR/W64WaMyothUb/NDVD/m3aoP+srHRo7Vr
         liRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=gu+8B2db93td3fLz2tRLs95dQg1pDvlA4Us7lbRC1ExHsiUOnYRED5a3RQm3HHDQri
         5pB5gKCGo5G2QIA+ftEdOsLtCbu10u7eu4fpHH+I1bz8OBXQXScRFJM1u4GBOHQMkXo4
         DonZH3yMpfEFMCwyCwOPEQ15QDD7YPthwQO36yWpiNjCst/Uj18NInmfvO8u4dDDqMBh
         OH+pI5ZxBFS3LbHAdcjZ2nNbnmDdsXQlUmLL/YSRL8dnRNXUaQjaOKJuGReSMWD3f7Br
         mCSiU3HvlEa8H0QvXDLOT884ev66HroJtk3AuRZ8O+d4v/qQrjJFcFVVL5URmiqjpxL9
         /FKA==
X-Forwarded-Encrypted: i=1; AL+hErHEtcs/42nf2rVQXr91h6yx4WQRQYmUV/Ow5ne/LcLQdbbOtlzhYr93IsuQUXjVAfvOCAYGC+Jz7XslKas=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYXTm4ZsTmotQ6jPGuDx9M6CBPq2u+H0vGQbSsrv6T2+S6M0c5
	3byj4TMI2wRxn/PkX+KFyuh7hD8w/AxXTx54/bIWLOHIig+oMYRkLIFI
X-Gm-Gg: AZFdTZe6R5qnnYjAEzOBsXStmNOfbytoAvHN8feIOnKEZ2ho0ng656eS+syf3BLqjr2
	y6m6TIo7N0q/DwS4QOgVro9+OcZQn2ttNgBeciwmz2WtXmg3c0XrufCw5BMLM6IOv9HpT0oexOc
	nHu44NSyrk+8j4FcQF2u6tE9RdF3xQwTOXoJ9yUFQTm4VpMKPr9ahwDDTK2S8l5epCFn+zaWuSv
	/UzCd6SBUR4B8n96SkgnQkAZo0Xu4Lp4rMm0k0WNw4PHphy9xRBJqhyMFoHKjSZGEXtvbD82FAw
	FdEYrsHsTNhDEl6Y3Pd8ze3ii/GNGp/aDxflO5L8+bjC97mh1taqQ+UkVDcvgqBOi5w1lBKEYb9
	t1qBY6fG5bG1ZqGYITUEmxA2QNMAPyCsEJItjxO+QhaNmJ4SYa5c1TJ+8ffbvvTTlEt/A4qtbNR
	zHZ9K8zLS5YUgeINZ2Q0y+777OWXqNTbXS0DfglLxFQZ5v9IEc3Dh6zurSnKMv46DOMVGXEcXWK
	D9oRtOaY4fp5dEaKye+poQXemAv5UYP4YCzTZiP/7byKHU0zYqc42M1H8xUKjmGuXe342c7EQch
	+3bA0mvb5qSl625ivwUa1WcgvBtsVaLj2jkYXkcUnFaMr9VorhIepQ1+EZWD2lgHYufUv/OTKie
	IFg7gArDv7stzeacdf9Tk8X6C6PclrsE8QYsR
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
