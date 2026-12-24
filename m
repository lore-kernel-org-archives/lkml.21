Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=YRYgbmfs4a5/RQYj1EcVGHRUAIIE4AVPVACn07J8HOZqOPtwKofmc7VBzAXCakNyluS+
	 Gc0lU8KS0Vn7unE9QPQc1GdWKIxWV1cZ8BqCjBnFNK0EGtvngkHKomD4th7hDsZlYC8jl
	 GsSzl+HJwqoZZVyMqnSRWHuEbEszViZ6zVRUnc7fFKEZ/jlJUAy3VRBTs/71cYOPN8rnM
	 g2l7HSVtvzA2fApvaDbtxIKighg2mWeaN/pY+uNGUMNnrBWEJhBln65m23zgSfjIr8Uu3
	 4AReANapQetMm0bky4OyWspGw062yl5TiMdm5zp13HVYpeF/OVSwl/hrcWnsPtbUFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=BH1Sc1D+kWGGycKAfGMASK+jgECiD4Ds4+xBeJf/1dOixe/+EMIutxUWc9y2ugnpIvyn
	 OsI6zrk+Q2E1xqgxaWcI4lJnfHHWm3NZAFrJEASYgWN+XXauMAngTz2RvxNp00nBATdM6
	 iZOIM7cK888KHI0+ruR6g1oHv10baDWyblz65fdQbkPSAs+6l74n0jrrWkWErkRJU9Tp6
	 L4/nM9OB9FoScVsFjIr0n8eUK3GeynnBX5k+yk/q1JCQIwGuOK8vGc/TOOtXIgYt+UnPW
	 hfk6tjk7cfTG+cN3iX+AshWNhkHhPO7UO0/NgmhzpcVzuz0GpKQgqMEgVGzG7uXjW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5553A606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5553A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f402a8ae66so2897705ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=YL5ovXRhhqea7b2UjO0GojEfr83L/qJzZOIN43lJuxWby56hPHAaNidvOhXAnAGXYt
         h8Y6ety0xerALLSK0mG6KWuWu0jEJRWCYb8GgLVQ70mxJlWvqT3NwtSR3O/ywLLqKx6T
         fHofy+TrhMMmprHEE12AOlU091bRbAJztUEYFO0w5spTfRJFov3EBi6+c2c9m9VlNSAj
         sdnlYmqRlYXbBnvvA81090Snbnj6fExvAp/kzJB47myfSUiDFo+mJK0fvEqMdft9OArY
         4FUTyah+0XbLcDl7JilpNBa7/p3f7+E2/JPxRns8jubOHTGYO1SRaZNJYTOUx0C2ZRFN
         7lcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=RWFtLUtzY3dG+b3f8JQhYz+KnCDO8FTl/m3s38Rhhh7u+0Gz73FqCKNDc4wgdHaXvJ
         pvLRTu2RQBOzhYVbwiX2VMcYeVyJYfHTjnGSc/KJOZc86fnaM/6ynxIbu30R1OE1C3yM
         8/gU5tbV+WbSJk8cgim/d+QwehjyBhhXp0hCamOc+qC8nWIRUrJiYergQAWajVW5ufX3
         B5gwYBVm8xSR2vL6ZP8nj+4poDpCOXXns7mnBe872yEsi0t8RUdDQdFpRQnQpWqbyt9L
         rdI6JG6BmgsYc+jk6WVFji/wFLzN0Nez2+x7rJQPCu0YEAbzH3BGCKhvjGzj/T9QhjxQ
         Z02Q==
X-Forwarded-Encrypted: i=1; AL+hErGZ7gUFWC8MDBI4e0AfU+6Gker3BUtMpAQizswytFUwL0MXRDOVNzAQUy0B4GlFj7DvjNGy5nisJRKLcO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs59lddFuGT5D5bUKF4Z3qxVPJbMVmpu5xuRkPWFB+WRQsliIF
	UwhMpjoK3RRpAPxxf7u47CdXG1xyrwR68fhf9svwGABaxvEF9q1tDeKB
X-Gm-Gg: AZFdTZcwFn1BFZF/v0XXevkdMCwRWK+Gyqhsr2sb17NY/yJNi4GPMLdL0BcVYDRxWRp
	jwXdBf4pAilQZMdK0L16yUh4JvOb8No7fM+ukAugYx2icKjgLIrjWMjBD29Kj+JGqe6T6QqgtOw
	iPOMuFDOJ/DryXPMVxS0eJL6LmJs1ZLn1lxp4fJl3UtAn/i5q/dDXHKR8L6MsiPaCcgl1RfGURO
	99dUfNI3JU9X69sfWfB/ytuMYTvaODiVeVSGe/9pZAQknnPNhKWvaK+EQbOpsZe6ENhY+pftAVl
	NSg8EQ7TCBkldTd78OV9Ezace6n8sAurWqiTB8qmZVNHOKgv3zvdxytyleSKek4do+Vbz1SG17/
	NBrBHmyQ2Gus3SrPuUaDwJuZll9c5r7xZlGV4XrFIUN6l5w8v5dY9tB/JCHkowK9KgahE2zyjql
	Sr4eBkA+SFXaW+fLW5YCyMYs43W1fEcq3Y3mmOF2Oa3uRD+RlaOGiRU6rfUArPyDm59I1bwHyy5
	IfkAfptiqVDkhlbha18CuMwNXZO0kvskduB8rtVSdahencf1hbeJ1xNIc/BLQZlzbXJsPVwlY81
	+JHGD+5bVXFCnsWgFMI6qFNdQu22rFpc26SRtv1Beuz6FfqINV/oilLTqLaJ8oD0EQAHlHtU/du
	LvgubaP0xU/y9endLu1+qHpKNrqg+w4lALbBrEr7Jpwv4EIdSQIX+vc5gWbl9dYYXjw6AWQ7YzV
	KHuCWd1Q==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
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
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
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

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
