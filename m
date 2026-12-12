Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057225;
	b=dwVJU7Gg2/IQJQe51ewNPBRyTM26Pn3nc4KpV2OGjQVeSZNU8h56P/cnL9nqjEyXDHJP
	 Zs0YCOQUzXvTyi/Xt1UfZaW1s2+jHJwRbg4o5T02HCDu/DnIRJwNWh5y4a90suPPiR5ZC
	 z1EtePG7wUV3IUh/nsquhL8w4yHBGAHYnSLCgC4D9n6U67mZrL073uSSkC4C5IuHABrgG
	 O2W5jm9uA+XrZGhElnuAOBwp73rvBJf1nFGDvYElNOdrdbkW0tzeCufNJRlKgyYz21cdF
	 er1EPlF/gYuuhe+9VD/KGoq90IORgFsZUSHk/3Utm4FOtbKAizgfXZBnmL8CtmANPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057225;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kObHHMwlzc4LoPk45huhUgFclpoOtI3hJh6XlSAV3ao=;
	b=N/prmvD0uVXDM40oJDlAykTAAz4cWt5fwydsi0i/SfQ8XfP1uLmvq18MP9L2GXpkze4r
	 1o17WjaRSvLBQQujRmgUJEBKbr9rRJp+ILaLVii7foHkCCmmIXtmvT2ffN8f77l62bTuK
	 QlwIqzD6zgBUcVOjMquadx4t1HdC3l1BbyC8SA4fUhwb7N7b0eGNleaZKg4nWa0KmdXAh
	 HLKxdPj5M4n1N4NZDeRN8IUVjogNLE/gE4MIdGesLkMolvLKXO5ue0Q2BQ15LTAaV/Azm
	 k4JIGeF2U1fVDCFhcrcLsc84nQ9FbJXUEnMbj5NYvaBVeFdUy7yMIXQNQvn0NQvJugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BQHRI64l;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820A8606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BQHRI64l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=kO
	bHHMwlzc4LoPk45huhUgFclpoOtI3hJh6XlSAV3ao=; b=BQHRI64lfAhrmabMdp
	G5+eRZdzbW9Y8Q4ut3YWchGRD2gIZNVFxcNcjAsuuhB8kjs+kNTvhGYagbzQ52Lh
	BJ2Cj1X6jrCyX4MkNrRQcUDCR2VU8fp+mAy5YUDANlxhhGHeZwAe8ASxUtsqOOsS
	XBU0Esrlz0YRH5jFvP79QVamg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3L4O+6hxrAKidOA--.30558S2;
	Sat, 12 Dec 2026 14:33:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: hirofumi@mail.parknet.co.jp
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
Date: Sat, 12 Dec 2026 06:33:34 +0000
Message-Id: <20261212063334.2374729-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87zeubuvli.fsf@mail.parknet.co.jp>
References: <20261210151312.577309-1-shawnq1@163.com> <87v750mnhh.fsf@mail.parknet.co.jp> <20261211160914.1801645-1-shawnq1@163.com> <874icjwpt0.fsf@mail.parknet.co.jp> <20261211213715.1869459-1-shawnq1@163.com> <87zeubuvli.fsf@mail.parknet.co.jp>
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
X-CM-TRANSID:_____wD3L4O+6hxrAKidOA--.30558S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr13trW7Ar4fCF1DZr1xAFb_yoWkZFc_uw
	n0va4kGF18tFyYkFs3Gr4FyFW5Gay7X34rKws5XFsIqrW8JrZxZrs3Kr9ayF1kJay5uw4x
	uwn5X3W3Cwn8WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRtR6zUUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R-L2Wsc6r92eAAA3Q

The image is not corrupted. It is a freshly formatted, structurally
consistent FAT16 volume.
`fsck.fat -vn` completes cleanly and reports `2 files, 1/4087 clusters`. I
created the stale EOF slack using normal FAT file operations, without editing
FAT entries or data sectors:

    mkfs.fat -C -F 16 -S 512 -s 8 fat.img 16384
    mcopy -i fat.img old.bin ::OLD.TXT   # 512 bytes of 0xa5
    mdel -i fat.img ::OLD.TXT
    mcopy -i fat.img new.bin ::LEAK.TXT  # 200 bytes

`LEAK.TXT` reuses `OLD.TXT`'s cluster; its 312-byte EOF slack retains the old
contents. On the same report-base commit and the same generated image, the
unpatched kernel exposed 300/300 stale bytes in `[212, 512)`, while the
patched kernel returned zeros. The control case returned zeros on both.

The reproducer, image builder, `fsck.fat` output, and same-image KVM logs are
here:

https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76

I also tried creating, deleting, and reusing the file through the Linux FAT
driver; that path did not reproduce the stale slack. The mtools-created image
does reproduce it without hand-editing and is structurally consistent.

Thanks,
Shawn

