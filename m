Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391835;
	b=RhFMK0rGj6equJPB46cwQ4OnLUEb1424afFtyDiVsDqQrKUeVupA7ThTScuq0Vrcfpce
	 uYGq6aXhXafnqaH1XpEegE2BxBMP3+taTQU1+QbwubgQGudPXFGG7Po4h+dx7NnTYWYHX
	 EhpJmdbm87V/1PEN549DntgLns+z2kKkazKkCBZ+5cFg/cyM7FEJ0VF2ItrEXZXXdtE5R
	 gPj0qhpxNcCvN00YHUDjVqqc0Wcnfge3Pft5rhOuQg5tUvUUwr6yuLO8QDx+CJmbWYxu0
	 9Ov4dYiTK/maob1S3BXpPp1Ve+UyNvjslCBKyVdNPgCX8I14t7xY9dH2F0Vdh/aEUKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
	b=qwV3NWh9PftmPJl4TUR0ytxljR0wMO+4ilDHWk7umwWq1BSjz45KLwPbOhrsoQlnqvJ6
	 MLz63QVM2gN6H+jSHO5XXFO0CNHO+cQ3KRUFqe415c+bC6+ai2UKtNJT7Ja9s/4ZqW2Gf
	 79CJyVxK8HvdSVilYXDOFW82Muzn+Q0oB6dK5ImogXuXGWqkzSo0xDPs/B+FeBl3elljr
	 Kz1qA0UQ9r3casJE1GDzWIrzpWAs+t58PQoBsfr5vLy9xzyasUyEKGhH8I8EJzPkfZ+Zj
	 mxlmOKCXaDLFP8V5cjrv+4taF/sf17fckIfzijUySpX6l5YYwgfzc+XIvAexTf6wIiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5F5606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B5F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f03335ec43so1754235ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391834; cv=none;
        d=google.com; s=arc-20260327;
        b=VTi81n1Pkcxb+2PDuzeoWPJxA/D154+FsD8HON0YHuCO88pfMw1Mo5ofXKZlrrerMT
         umTOz2wuqW+T2/KI73E2/FK6D4hf+36R+R8OPJ8fu/BG14tWHpbVMZ/mZntySaCHWToD
         3Tg9zkBRck6cwU8x7ozK/0shc2KQJ+lpc/rOPb4qA1TukeHnt6rt36o/W8q1vhyCGUuF
         hoBLq0/j3leHtgYrp96Kjw8oho9c9uLbD/Zestk48DvFr14TvObR82DtRs0WSdzD9qJ1
         LB44Ebpc49yBY9YMZDM3yfKwe4boYRAdEeoB873PbffqT0YS8BK3Ugkwyn0pvafrrdWU
         fpxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        fh=XDmZ5AZxyjQgEsTkQ5bhdBIjqugqKHF6CRPP9BcBB1M=;
        b=cWgqbkjKOt9W3bO1k29NXlO/aNOVskVcHBjBExWaKvkbQRnWsbPp+WuQtcRPVdcj6L
         QNALTrgFWigPs3ofT8KGs9TkvYGm0Nkj1WA2jy7VYfseSJlpA6f1jEu8FV8pNzaFuIux
         JUqGjMTz2iGsFw3f+b1BJY5t1LIcWoh6j3HobHX3mmprVclvGUv+F6u2MN3CQPnf15go
         ZFFe4XizE3IV7LkVaSdqBDPxclO7ugSj2zmOuK+g61MF7daXUk3bnDrCIeJQvyvLVA0q
         GmQd+BzFrBMuJXXe60J9DFN3NHBa1CpZ7vr85Eh1/HfDfOQuZA5XwNDMAabfBlmav0bA
         BnlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391834; x=1797996634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=fPzcSO0JDTCdxVZL6Gr6Cih4LQYA6Dc8SFXEfqfPHUe2SyCcdB5Q/uQZ3xdGdmuBa7
         8n3PN2zNq2F/xKU3H62CP6hid6hdGOHESxn7A1pCQ+sFYA/mpjuF7mmerh0TeUPfoYl1
         tqq5U4xCuBEpuRovEOHVYGNs1UcbytdtwbxOVlPL/vOypawNeGHHZcGDCrbCOrVue3ub
         IOAkXp1lvEmhTXIIfN2QcyyX9F34KNGKEOxvXT/2XAzIvSqyDEof+nIivJnpNtYilb77
         DJD3btXLNAbAj7+iseipF5AaRwo7unuB6xicgrtETzg4UICudzt3lPQ9fA9NZfKvIT0o
         oAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391834; x=1797996634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=ebwUYdF4fpzg9mHip7aGM8x9iu68ZMuhu93U4NagvNFqwBtQEcMovlA+WNkg81pOSy
         LETrvtAOT+J+y2Bf1I47LeuJ2bqJ1wvLHkYXT6eWCidv4z26K0EfQ9f/f8tNp91uWSC4
         L7FDxp7YdTE9Ydh7tAq/XX/zZ5Fz2rz1rwthNHY+M5QNNarAz7Ne5/x2NDA4dmbnTJ9u
         6CYkAOuAWw8DSGVeKQ2oExYNL0hT8agLGrV7ifDEk1rPiR5vy65z+KIaLywFNJzvtMqb
         mwqIkb96w3HghzemyFW3EDp2JPNutvYa/+R6nouPH9CKpbJ5JOwkuHSJai3D1F0U/ZEY
         QbgQ==
X-Forwarded-Encrypted: i=1; AL+hErHW0e4Rfwm98DrByus0LcU1vHqljK3fV/mbLZ5CAJ/N7XTM5dUWqX3OR3AQeUl2sA1wjUX0KDWwFMRq7pU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjYI+XVPI6XitrwsIh3AOvhj8d5V/CQcULqdhBO2OKFi8nZZR8
	he7ArHMdgg1mEUbe2vxuvSYsyuLZv0rCWXBHC/mzGoO/vv6hUNZLq5tY35yRV/arNbACOM+N/No
	wIyZZyhtIIlnLFaLI4O62EAT43N2gxwc=
X-Gm-Gg: AZFdTZcXcqDphVxoKPsePR0g8KJr6TiSh3uYRLjV239O0KLz8TwC8zUK6UwRtPIZtrz
	MPvlKiMmhz/q87roR8JkYcQzUcKDGFSJxwEI6xioHos0Q0jo6H/zYWBy/rc0b5p0XCaUmZZV3jq
	+cg53acUNLvujILKKKORXxycosI+ZERtKY7jSTHiuiJ12OpFkltfkaBRgMjkpvQL/dMG91FC54M
	+sxiM1QhuCNX+5PqiZC7HkG/BV8qCpe0JZ//Gcl9mYyvRycymzoqdndkW5RfePSuf0lLPkB6BmZ
	BINDl4KAWZ//RQvTnKkQF31ZtY9RsgBJ94/Qy9thBvLSyyIzi2rv/oeKspi69e6aHYF3FFd3kHo
	63NTc23oAajkOghplEvKtwZGZcQZOnp7DrSHKWDDoj42TKm3f4XLJn0xaofIq5x9GTAU=
X-Received: by 2002:a05:6a21:e113:b0:428:53d7:1233 with SMTP id
 adf61e73a8af0-428614b2350mr955046637.74.1797391834452; Tue, 15 Dec 2026
 19:30:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com> <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
In-Reply-To: <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
From: Pavee <pavee.zheng@gmail.com>
Date: Wed, 16 Dec 2026 11:30:23 +0800
X-Gm-Features: Aa3M54oLfQDhNlkqMHBEHvXjlm1aCos9kgavLDAqcglN5RliuoweCQBCRKnkZkM
Message-ID: <CA+razEM8aBaEDTk-rt9J3FCSkrV9gfHVNgMCxppiJkZtZBjaNw@mail.gmail.com>
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	Baokun Li <libaokun@linux.alibaba.com>, Liz Fong-Jones <lizf@honeycomb.io>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 00:03:23 +0100, Christian Brauner wrote:
> Suggested fix from Jan folded in.
>
> ---
>
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.

Thanks for folding in Jan's idea and applying this -- looks great!

One quick thing on the Fixes tag: Sashiko has a good point that the
root-wb UAF goes back to e1b849cfa6b6 (v6.18), where
process_inode_switch_wbs() drops isw_nr_in_flight before
inode_switch_wbs_work_fn() finishes (letting umount skip
flush_workqueue(isw_wq) while wb_get() is a no-op on the root wb).

Mind updating it to:

  Fixes: e1b849cfa6b6 ("writeback: Avoid contention on wb->list_lock
when switching inodes")

so v6.18+ gets it too? Happy to send a v2 if you'd like the commit
message updated as well.

Thanks!
Pavee
