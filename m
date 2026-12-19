Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=Yx0Xd62r5Y9HrbR84YvswzgBYm+AMU25qPBypk71Ab3Zu88rTS1EJyBFAywZ4EhAJrAC
	 +xgrFb5BVaQhxec4Fp/aR5LDgFSn+CSwmeUCE2t6r1C0QFZe0ktatNDuZoOte/GF8ElWW
	 cEawno9dKSaT7sc8BziRYgtIM6ruw2gSRw7+yD7855r+/ChI1wQURZ0Q/mf1inE3pIh29
	 IGmP1/paT2uijo13B96KkxH3FF01IZMegX0YKbp9bIhpthF55/VxMdqQC5B5yDYWlT5hY
	 BHnNWveB+JURZVR5ayM1zMTZk4zjB4Xml+pwKU3qbgFOriZphHIAGbx5ivc7S+njvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=1xEm4LZfFB10/IvgoYbU2/R80nf7vZT1bL1wlHHai8H5a4hhcQqEOrUiTqbGA+HULQ9c
	 DV9Y7NmZZXY7N6CKouPKP8JzM7yGemthDTmHcrR6rjMYXdY6I8npiGpM3r9JdKAd2mlPh
	 pp6yClh4GE/+4I/YX9FlMhxHbjqpYolFs8zvSPdXOOwVaom+FQm7EvKcwEjPQEhbdG1EW
	 SvITDxqIlTD5CeEp3cDXo8z/XfWcdhiSeqTdiVA7QtB67+rEC9TRU3mBdynCtKT7Y4cQl
	 GlLnzHyHrVnmKvJeATCF2GpLQYlQ+mSGZrft3qLYRwsLgABc6ohAEz2FQ9SqXoP51hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF87B606A33C
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF87B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c28596b3so15513a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=rTZw78C8b5oVnVSIllBVkZZsUwoiGZgKwlWl8Z5e+f84N5hmD3Uqx1plgF06Ol7haT
         JZqMmhUucPq6UCfjQiOat6oKrowFE4fbz0nxRq0kJEyCXqE/F5mRObcIskt7uKJ71MSc
         A8WvwzGSRPVc6gzEW2GzrPIUXdOXDVtX6hY5EVXiMsJUIfItNG4przfUQlmsnKjX4pes
         PdDc62p3FPM8Ax0rjSpW3Iwq8T7xwAhQCIt6D0I6pPcHPAZ7c8bI+3vxD3RpFAxjAzdA
         R9tajDTybk2XcFar8aOWCmDI7KDtY2u426s7ymBRongF2r/TVF9lUj9jlSlhL5q2pTx5
         9Afw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=R34bjBajNWc+BTALjS6idm0Fb44glnLUtZiBqLqu3CsiF77iGHyZ766mudXPFylZEh
         OV+QuyuiFUdPIX1K8EgIi4sYMgUh0OfrLuDLhfcVeJntBmWeR0ssLmvocAfHcK2/TREh
         izvfHikN2qNgUoZ7Im2VXdnWUXO3os3WNdwpJQKieDfKfiNPMRt3R36oKdU0EHXYvbEp
         EadKFEK6ZVZqta7lkXmDWYzyZdtuEX9pre3z5qKOo3zWvBExWhYdEBX/vA/3g/XZzZne
         txLiHfloMRVEv0nT1CnKzT/J2GADgK+LfmVoo3w0WSj8Y01TUA71g2f39m7HZqMKNSxs
         80qw==
X-Forwarded-Encrypted: i=1; AL+hErF9txYcUnuw7YQA1OlDZ0cmLpF1Za/KQ6uaNfsLaGL3reuRmF5f0ZkuxKuyY04qi7Fveh3wBhXq9oZY3QM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfp8zDAeVZKERtxkTMW5dksdGIRGdnZIDCxp3lGC83XcB8E0c7
	GsKy+YWOnTl2gLimHEzXJOzfCAQwtEwn9ZiUVD5D+s9VxZ6U2MJdN2OQ
X-Gm-Gg: AZFdTZeHqPkc1MgOM6JINnv0+pSwZ8N1NRXHky7t98sBARwAa/yp2Q1QnXlF4wXbJp9
	elYw8ZtA4cA8zS8TIHZJLYN8V/jbhTq+N1tKBVPNymdNepPfp3OEpBD7TexoXiWF2AZa4X0WpNc
	7caz3vRHkZSByVwtsmHjSXbdF752tkh4tifan+v2r45EF7hMvpwS/J8fpNPjgdNp9/JPRHvPsDe
	sG9Nu5+r+4MuCnYvnGhreVeu2N5nA0JtglkCjF7FYcIWuQbUyvcaNX+14DnbpV5I1QShTnVO7Tb
	frrTu5Py9MpRzSjbpt1I1uy1+CLhwVJyu2q96jGfPdb/tr65j7BICyXoyKUVTeMT/O0QWL3bSrR
	cCvrxdEQDhl/Ow4kxYSUYxWyI+3jl+AZMxIEvETvrH8ILlGJ61Lh7tL7A78oqK/XzBpIOrfg+xD
	T1349wo6f02bG5RxuveXOsOm/72teVbgABBXWhxHUqJ4TOo8KWBUGx6a3gmjgDE1tA72MIktI1+
	EUhHN7HSw4WVOfcMBJC+Kj7OuhHKoW2jWn7W6n8KSHTQMpy/st61upK97Rmi1ggFCSw63fDBtyY
	FBGq4MOwX9gHCUW9cV8jXFuVDf8fzz3y5IGcfcwSn3sKPS2Hw6n56v9sCTvdI4jAFoZWF0Rd9wS
	ALLYfyKKz3qPJYeawM44mhth2FCrLJjZkbz/q
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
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
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
