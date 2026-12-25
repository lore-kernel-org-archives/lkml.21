Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164948;
	b=Qv4QlwBKlHYJ9gpJIDLsjG8h3dkbn4g42CAdrDzcm5ouj2r1vKSQydMYJ5cenP7XBl2k
	 OeZ8eyNfVsFkyuW4e2pxwDr/ICW9rajFuAWQ675lhCKLP8TP6Ahg6RTrH2Fn52aty+ZBo
	 kQV9FIeRlwkv5v3mD4DS68t/AVhk/M0S0iZL0BHFWprOhCHOIKp3PPIYaDPvjEb1zdzOz
	 LOzlvjLkUc3UqR6FXHA1Trau0mNWw74qe6871LKLl76W4x6iRR3+eAH9Sjpxe/HCzosiy
	 hIc61Co59JEiv47++SBmA6z1Atq9LHMsTCJcOjZJeQntGQb4uJkfD9t8iNjgxUzjIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164948;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	b=CkZlGHVC8QKkxeY4/5beBjXJVCjBthJr1uQkYE+/TjlbY/lATFRN+ryhdhglwhfyh7KO
	 LBWjXK9Tqv1V/8YxMBl9LRsjWWK9G0FMnzpQtnp/tNADSW7KHXYsqRstBe9GRdRag3DPw
	 vlJ/nLj4VJ1GXVfT8HEGVXiMVCBty3Lqio4mfrddRa0tg3/eAfDDhCJ4dPA7dnJhoJW/h
	 QpnhnL8RprNRAxAT7ablB1zgd1NKQeNLfmCmHteO0REzKHEF0n6HW0TwwsMk/R5WJlhDm
	 V9lPl2e7x5YrZzsum0PXic4xsC4yyQhRDPwimKMeMNwQNqzdqVMnk5Nkz0EJf9B8rrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79975606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACCA1F000DA
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164948;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j+l1edSBqajJlpkyVeUw3VMMUY2jPnVpsHVYezmFBNZIlqDx0oJMGx919295GGzUT
	 TmBBpuVnbZtSRsEieDwkU1bAAytFWZkDPX6xF+kEPGZ1AVDgBeVFu0YZe0VMmjel9Q
	 WB9jmfLM9Oyzj7AObWScxmULnMGsO+qtRgnrhoespmRnpGCUQjkVLZb0A2MGMXlz5s
	 E90oKm6n0hMdbnsK2XVgka/6pklJKbQYpPNELVbUSz6+P2V+rX5KVd/jyk30it7J53
	 KXe5oBtE9mfBBaExQ/7og6dDN7aWVgVhor2OXCZGGUean7eTpdLYDg7TSlkNnz9zS1
	 LcSmE89eXApdw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55abbe80d3so480229566b.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:15:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEsYEPS8PmpVTbrQsQYHGhb1uReI1PtBH5JzmbwZ92xxqnateQBQawwfHw4BTcoCgIXDBKPx0YYyY3YbXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE063fOzvPGHyNTIJMSA769jL9kYm/FmPD36JGgLT3eFIY0xicZ
	ht8mqbZfDcvGkw1PH7pvQp2Td8UkcGnWApRshlEreEBW+DIdii+EyM2zwtIlQBwTlPFtWIGRo3r
	4BFsdcr4wCJKwKtbzZ3pBmP1GKLKQCJM=
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id
 a640c23a62f3a-c59ea818facmr696062066b.20.1798164946783; Thu, 24 Dec 2026
 18:15:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:15:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
X-Gm-Features: Aa3M54rLBsxBjpns-X3RIbYNQZsVAO9us5BQHUUyLk4AOmbow-V5104CTdBBiOw
Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: validate collation rule of view indexes
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:15=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com=
> wrote:
>
> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
>
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
> $Reparse and $ObjId system files, and reject keys that do not cover the
> file_name_length of the file name attribute in ntfs_collate_file_name().
> Pass the real attribute value length when updating file names in
> ntfs_inode_sync_filename().
>
> It is still possible for a crafted $Reparse or $ObjId inode with an
> unnamed $DATA attribute to skip the view index validation when it is
> loaded.  Reject such inodes when opening the view index, validate the
> index root and entries and their collation rule in ntfs_index_lookup()
> and ntfs_read_locked_index_inode(), and reject unsupported index block
> sizes before using them.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
