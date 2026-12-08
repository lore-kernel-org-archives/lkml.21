Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701282;
	b=c7+5FbvW7Y+bsqKvO067d7LD2EC8eIHxT4raagZHkEYutBa3wVw9Msuiom8Fy6O94VnW
	 ha6a3GO5OmSkfBmLCK0DpClPyyHQhEQBVXOHmOdoytoo+qC3GMG7u4l/sQMKCjX7pk4WF
	 BAUqyIqrST7OmxMsACRsnrzHvaO4OpL7wumbbsbjDLy0lWpEYfEXWl4TYJPkpi+L4G+9V
	 4WMZdyVfj7Lei0UQytvspf2X3Coc131U0KbxrU7ZqXAPHiw8Ac55hUIfvVHy0BoqTSDcx
	 pMw5dMP94Qoz1RweGFQy5I51e4QMLQ7ZPBthMBX2lYDc0pME03tqLWxYa0n7Z939rHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
	b=PiswB2ChVXdR5KkHycyBtm9TFXQz9jM/nyT/df67zSrfj7ZxNW8TRVP8zmNM/xWNGm/Q
	 EhIkBQ4keAfuI8wLwr4LlFbL6rpFEQN3uo8UPmnhSm3EQdlhznAjmWqSbaVRUFlE1jesY
	 fW5ShbkefTUxvvWa/ft58LljwZ9uBHw3zg2IYTg7lFcN93zA5mdcfV3bFfMN00oSFEfyc
	 /5aZqcLRoH7HcRQ2NZv5sq3/AergQlVvF46ScEsKh7iC3k8sy5GzWF5H4L/JuKiwloXFr
	 68Avz3z2xF6LOQ+TNlxkfQRDsD2RpO5g7m7ECF7AAlU+7bU6P6K9vGcNnM4VkwHpZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC7606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14f644f55so741474a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701282; x=1797306082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=HaRDcPBburXw08nRLyABytefZCWvtSq1D0BoGmMwqnz8+1UpsKTAoQmr+cDPN7VLtD
         gyhpUQoxnHaTf+Ie0gTvDnDYkKyHFzhNCUg4z5Cp0NcvnmRtEW7XKKWEv61mgYQF7i/w
         XApHZFgQMQOWSpOKpwD8mYve2rCnBkpzjZvuEHVgW8eUidPaKJ5gznj2oIS68jad1mt5
         t0SSdKX5eP9KhSR8SK1JdpjgNKh4n1HqOyJdF9GigPaLG4hjlTnihm7mPP9+eBG1tYbu
         BpzbUYBOXqeKaGyDT+v6tY+F2Be9mTCAA1inWAUV71s5rhBlBt/qHgSUMUeCmYZj1KQ7
         P4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701282; x=1797306082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=0RVmOVUlf0iFWJecF0iBcp6nVBzo02x5YVGtF4T+U4EAxb+rwZ8+GgSWS1BCwihL88
         uxV/H8mQmtR7XOUyWbisjT7DuMtNjtTcV5TAQ5BxRHVcdBq3sabOh6+lAdUj9csOANMI
         QN6RnOOiDX+cND/zNEcrgQMshBIyDr+9ARqaAbsQ10K3wLM4OkT5wwVPuUbIm/g4FNjX
         Pcnij2hmsgpsk2Dyj4VzsfhdcXX0xv3imlpJjGsm7S21sbTHGlAsC/WM+qoKU0KO+10S
         T1pI19uzWhDnjpQ6TZy0z67oO9Szq/v9r1Hy6TXN9wHb/+2k1OqiahFv4qtmyWqSo2op
         hGKQ==
X-Forwarded-Encrypted: i=1; AL+hErFe9Vmkufa+Qh5sx6C8am08Ru/f2aCwCNEFvpO/seisgJLejr7ZUvsC8BqPBu+vFBCZKg+kjjQHbihrNsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z89mBsBzh4WMPwTj1w1JzqsWUvsIPptAiYbcdLcA7nGvcQooWuT
	6r7KIh5O21I9GbK2iCENv9WgeGe17dvhCiMwPI7QmGbgLSl4+jmQejGT
X-Gm-Gg: AZFdTZdUi8i3Icgc2dEEDw8Ad5jzLYb+7/Nf+nKZ0L+gK6Rykm7ee70eDm61TYhfZ6K
	QHAApdmKcRWK67GLSuICNUotUN+oBui5yYaHxi+5WeopoI/r+cwsuq980VjQhbDGpXOjW7r/KBp
	xZ8dsmteG7jz65WJPJ62oQkqW0ghmCXLtqNfuQfkDeG40/tTGVbQ1foTKFBcsV3KTAIBl1CaqlG
	txkAYt6K5+tMMx41q+QrcR3Du3r/JZ7RbQ40f4Vzx9qIBszFeT2SFnwFWKNeMGda0CVl042c1+G
	mFnwC01Xr52AQNvQZcKJOo4pNP/AbiK05nEXD3s0X0FztkdjBPJiS2FRxVAwVU+qU7iAVxSxt3g
	POg4ZJXhf1EqRy/sojyuXQY+4zPGB5kwfe6bImV1fQXQfNZZ7G1jPdEel/ZqWqYTjTBKiSDmSct
	0ImTOUdshelSPPyrih3nbj7vVMOS3h3z0GpvFVDYHZRBBV+ncPsI78DGCx8fe3yyfHXzuvVCvZ1
	E3KgscuwI4Rnxr6taYG8AToaZ9RhiztXQgpQXvXLaXySlyeLwXcDNCFfSi1oWaBNhFZ7uCDdulv
	NS3PwnrfKXNlH/p1bn5xobAJw0myL7Xx3DcF1hr9rukNib/SbYuAdbIfDnQV
X-Received: by 2002:a05:6a20:4f1a:b0:41b:5b56:2474 with SMTP id adf61e73a8af0-41b5b562821mr274466637.41.1796701281744;
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237bb41bsm5565747a12.20.2026.12.07.19.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: factor the mapping of one pNFS extent out of xfs_fs_map_blocks()
Date: Tue,  8 Dec 2026 12:41:11 +0900
Message-ID: <20261208034111.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201081728.GB26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-1-6d85b1388739@samsung.com> <20261201081728.GB26856@lst.de>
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

On Tue, Dec 01, 2026 at 09:17:28AM +0100, Christoph Hellwig wrote:
> > +	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb,
> > +				imap, &nimaps, XFS_BMAPI_ENTIRE);
> > +	if (error) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return error;
> > +	}
> > +	if (nimaps)
> > +		xfs_trim_extent(imap, offset_fsb,
> > +				max_t(xfs_fileoff_t, end_fsb,
> > +				      XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) -
> > +				offset_fsb);
>
> nimaps must be non-NULL here (I should have spotted that in your
> original patch adding the check).

Thanks. v3 drops the nimaps checks from xfs_fs_map_extent().

> > +	*seq = xfs_iomap_inode_sequence(ip, 0);
> > +
> > +	ASSERT(!nimaps || imap->br_startblock != DELAYSTARTBLOCK);
>
> Or the very original addition.  IIRC we used to have a corner case
> where 0 nimaps with a 0 return value could happen, but we fied that a long
> time ago.

The ASSERT loses the !nimaps part as well.

[...]
> > +	if (!write || (nimaps && imap->br_startblock != HOLESTARTBLOCK)) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return 0;
> > +	}
[...]
>
> Maybe keep the original flow here that leaves the alloction is the more
> exceptional path in the branch?

Will do. v3 keeps the allocation inside the if branch, with the
unlock in the else branch, as in xfs_fs_map_blocks() today.

> > +	error = xfs_fs_map_extent(ip, XFS_B_TO_FSBT(mp, offset),
> > +			offset + length, write, &imap, &seq, &update_inode);
>
> Passing the offset as FSB and the end as bytes is a bit odd.  I'll
> see if there is a good reason for that in the next patch, but in doubt
> we should avoid this if possible.

The end was in bytes only to keep the byte comparison with i_size that
xfs_fs_map_blocks() does today. v3 passes both in bytes, and the loop
in xfs_fs_map_blocks() turns the end of each mapping back into bytes.

Best regards,
Daejun
