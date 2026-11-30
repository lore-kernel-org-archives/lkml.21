Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=meZ2ZFR2ezhDui76g5xxt5/GNT29yjJK3isBC3tU0N1CZb5rgxDq6XN2Uw473px7s7JP
	 mgk0SdnRNnVSBLdSaoPM7hGZFLESLSc5H2C6eZP3V2UTetbU1xDYB307r+2s6n5pyB4uB
	 ih3unq+4BWP7T3kiehXUSP1tsYje9BIjfJGxM52TrRyJ2hGZ7NtouzFiYES12jrgBNcmE
	 xAF1Qj59VfFqs6ajMzzmEfdQF8/0BEgZWBnM1tv7F47G6cwJAAyB5A8BjVlsY8+9yNU6E
	 F9Ic5HSkOQdOeRE3PryK4oJtwm/uLIbdwWrIqeaJv6SX50FVnHeQ5Ki5ZJ7z8MsJg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=XgdZ5uKvkoSzChDwo5ARwCBsiNVklkiDavra1mzLuCBHcnzHnR1/G9OgdfcCXMUK6Vx8
	 FMt+xpGTiSZmPZTGLepatiqjX0Rc3ZKEO7NTKeKo2dpwVleFuAwJukV6soe+so+B/QTFk
	 fP1x/9VYqBn/n/RHdiDlfdTmXk/a6L9xXsF8bo9kos1Kg+BmChqRS4GRukKa1quVqo8P0
	 f9eGRPM1nYTje3I/txi4zieZAaM+UZT/pRFew8Cu0OW/LIiV+rrDEZuw7Ue5PtVyzrodF
	 JbN/j0PBUyzGrYec/q1kZqGqTBzpXVGmme1x6yDfnmb6GCyUYjguw3887wuigpAHj1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90A2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ace304021eso107060691fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=wPXtf/Cfwiy1S20emxiS/93HcqYCN2gdXGerqIhTTncvpYX0WwqZbYO7o6TNMOiMc2
         C/tFaozuckWaLXCbKeurC4PkQIY17kxHtkY+1irCajdPYyoKBJOo160IfCXVg9DkhbKe
         +m5h5VEnjyBGdA9clq3FO/gZCf2EeBwOrvyfu1DMtF9Ra1TySluJTL1rvMvDc/8OtosG
         14jTvDimuUMsIUWzfNtrwUVUIuyFu3jwSA/SFUOw7P2R8JvQmQR43F+flZBwDWfwlzVZ
         FqCWNW8UTwFxVHImiAAzTc8OYrju3pwelXPhztfMkgtu2fIkoPsJgkiuIcpQA+W1SiwX
         8w4g==
X-Forwarded-Encrypted: i=1; AL+hErFR7wFjo/0OXzZL1sAn4Q38YGZzRdAKQCkzRIuLyICUv5EHWoPj44bpEy5/nMH9SroaagiqFtGhksX/CjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+mDLmg4Q5mdASGm/N6MpIvhi2+tGKV+ApTqpoEMP+B1jNq9os
	OhP7aXtqJVhv53N7jk7onefedsM2IKkvWCf76Z7nbBaXZuClazr+//k6
X-Gm-Gg: AZFdTZfFS/2X3iUC0pawB5vTPk3jb9XIffBAIv6TqscX04nG762F0mLRU88Ua4buCT5
	w9vqsAygskcOesI6NJsorNmrGU4PL+gtes9/i3a5N8ZEBhuB96rsvj5dTHMfnr8np/m9cn3pulg
	2MGTtAdqOpKNZaDcJYyx/NbG6WzZ62g3mH3nONnOqJ323VDOFRqNO70qpMgvQryZTHX/NCEex7v
	chDQ9dmvUXGAhOPCHNsG8P3T2+ZLQCOPYakv4l4vyKlqKQSvMOeKpULJrhgrL9IO9OaHudesswv
	YM/xgjdukZ/E7OBcvVIHIpR20P9iiM7UX6uN31UIKT8hYJVKDRmnBDZmVkNjgNCDA6cCFT3PS5c
	NDtOCD05n9J0sUtRpQGUYCn84Opzdo8vWK2ppcVPy9k/QJ8VzgktCQVwRz8LQIRSW6e+pwJS7sX
	CYcmF01jzbeIocjI3beZLnWNaFtP9he0xyN5We6uELABg3lA00ezdnawMKGXDcKhiKQm4GypivJ
	18RorpDEuCI9FRtksppCPxXCsxGCVBn/yT2pi311LeW/l5REcZJEQf1eM9WNFOEtTZ9xj4tivb7
	Xv4BaSde+5vq1gKZ8hN1iOGPNGY1umxxHrmi8hElPBQQKGMO0yYDk6efE1eE67/P3inj92Gd8ga
	DWRxzfXumesvjF4PtfTEtuamC9C+PWVr9mwjI2bjO7aIRE7gMy2OM8IkPoZc=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
