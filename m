Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624118;
	b=YYX75ktaaN7nnupW+jz6CfZFOEcbCxXl83Z1E1BcINcC5cvP0woezGt89z1T1XVbRhIM
	 XGvru2hDiYI4039Ra9HBiliRga1vw+yC1zK6/8yyNH5eJ8mXqTlqQpReD8g88gJ/HszFA
	 we8cdESn3KsgKdLsW24zecPo8FPxR8leszGOMxLA9nyR0plF0xzen8AoZKXAf00jWmdN7
	 rrsHjjki29pHV7Xry9fwsdI/gMme2r61fblIsYKhd9+kSH5mJ1qZmZF8YQMCaqOiVj47x
	 qXbUot1hW23OfvQY57KcnEtAaLQH0J5XlyrZ+g9AfkHo+xaPXbOETxTpKkem3OJ1G7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
	b=Rn6gKudDoIVOc6xql8CL2ZJdn0uQaNrwLD+BTQr5586uYCHhG1LSyeE6qL8DuYoMGJ9M
	 +Uba3hBiO9PYE9B/4BRtSQHHaXr18VcIsnUyYlMYUpJRHedFqHGHmrduJYsPypt8sS6Ie
	 BzNt6SnpLn238/24tBxaV9bef8UPWmL5Rq0c3fBCAssdvPQ8t1w8ZGPE7lZgPjjYydvQ/
	 NMDbO4v3WsfZc831arwo+sCt2QuEJ0PiOlskn1s16HB51zHZA4Xm7jl+yEsPt2RPnn23f
	 9wr0142Nwxz5KB07w9b9fmYamYhIQptQnQEtWgRZXfm6lvenlsBim2KMkqSfiaBWHBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E534606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E534606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so3502982a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624116; cv=none;
        d=google.com; s=arc-20260327;
        b=X8VSRGehNCK+jlRVlP/XKk9/U95Pesh0l7suwivDjHf9u/JYMBpf2MTXV8GgsPQP5x
         vxh5heC9jb/WpGBo529KDbDjYM8wbsA4/Ze2w8wp8udaaGijBC0Ghgm+kJd60xe2CdHi
         Tph3Kj4Q9BG9GAQlNUYwDgESOgoYB4HRbvAX8duwyK55kZhGrgjJyr1DOID/Q8ZSXEpg
         Ca9azuchV5bw2NVt26daOpwWMoMioMhvpruGixeDdXTyMQSFtU8CiSydr0wlFZGUqfZV
         9lcyInGOvJVqKHoqa4Mbg+weYmpjvVoFjkvjFPFswxSfeQmWLtUT43KJ75KqievvNy/S
         UjiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        fh=veoaezTg7bzxhbpEjjDQfGPwFh2Ohnpv9g7fttLKFqA=;
        b=SPr3ZDBDsF6bEYy1w5e4DNWvBSwb1k1CXNQmrelEZJ/6GkRL0hPtSOZ6G1RCA9qKQX
         XIdSET+H+5057yHmpLZdEslp/sXiWkmJGNR806bSnhK/DrzBuACOYvKf3lfUDX525Mg5
         g+GmqgIM+GGZVIqlqRIPKRCxofFx3iYmvjVT9mlThnjTw+yXyTKVUsX464XtL7CRpDPl
         sHOxDQSYN7htDjRESlg7y7tOeuHWU9PlJGaj8/0XbrJSIKkdzfZDZxZ5chMgVb1jEe1C
         Ac79P0QmkoVbD+NcNHrgMF8ZNygPZDvJS5BNYWtKjElVdQr5LMMfjPhu49N/kX7x3eMq
         pI7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624116; x=1798228916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=dCh6xXB42bO9nOr8rpqiLFdTjBpNI0JSMpYi1qs0R7Y3nUo4GbycX0aWP0HD2/FrZW
         sHKcQU4eTUj4HY9XKyfuNDn3sKgGFlas2O+QkJofbKPqIuJjweDYsq/f5fKRUbG8Mcvf
         dzdlwDW19Htp1T4cv8KGeZLmV/hcZaSHhZ8MdarcNO29rqRcQ16vz+zTBEsaA5mHinLx
         jioBNyB0JQsfLkG5oZ5Z/i8xzfEYzl+/3uff59iNxKVvwyCxWTKp3swSxHilWxijMzE1
         qpTCF+KUTEz6Wy1PugGzVQCrXJ2qW3vr2s/brTySF9vAS9rDZfzjwfxb8EIIc+U5UBk0
         166w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624116; x=1798228916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=fP0rVz4IMBRPVDhJ7z3Jy6ACaV8z8cwH5ZyDtyHF0mrtPOKTatTqKCUf/CGraIEuNQ
         WTqFJXiiM03EqQulyffpdX93H4olmLQgGBuR9bylcEz8yDUmkUEQtnO+ZpVOhvZS8V6L
         Oxxy1hsXUVKPU3/oowghKwv8FaD4TM3UCsPUKK5KMUJgZliWOhe8NaGQJCMroVkdtk7X
         fAgrt7F6qt5btjUGEFvCeS+31h73/VGM4zyNvRla0VQ+JnwcnAPHW8oTKg3y90G5p1zp
         p7RuPL6Os6gdrLUriUljKr9nQsYC7j2mkpnCf1WCsqQGHE33iUSM20S534cFNuobm2PH
         virw==
X-Forwarded-Encrypted: i=1; AL+hErGpYxq4jgtHKbWqw5SR4Oie6wxDM4mzlQFF5awLHLY8ybC7EQNoRq4XYOpQSyTdM1W45BHAH+zBLUPmGdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS3ZvKldgM4H5BYxS7xj1IsaPbk2CHSQjb2mO1vfwfGItXK26x
	FRoNIKxtDSls4MII5vyfvH5GFtbFP7y8s3LJUGhfGdNer0wt93rhlYLgDefUKkGMTo4kEksQB7+
	JNQpLOD25LGsEx22BI6U8FiZQqClVz7o=
X-Gm-Gg: AZFdTZf4tINQzXmtfMKxyDkOx+4F0rAcQdwyzRVjNhwA+7s7iYO2Ap8Kr4YRKlX9dTO
	S4gVk4vYP/A+ZO8QSyKtjTU6rbEOWqdPqPMo4me8AUv4dIx4hXDe7rAONTRpnIjVQNWcWdWau5W
	c1tHe9/E1LbaLkzwiUpdSywqIhr+/OvbZkXBKUFX4a/KGI3uvMUoMzDbtjeue9Vvdz7c22rSJHY
	iFuJJAlk6PYtwXJO1mdFXaVSQptyao1oaCS9a6zipanlrsmnjhGAhQP8FlGcwBSXJHcR1p6QBre
	h8BQuWJXn01I2FatBZADkIKzOCh/1QL+MXASIoM0u+ox7JIb+dXbvGXIyyLi1XDaL/H1iO9BqVX
	3lYmj+zofMGR/UhxLxQ+FQYtIxYTsloN4nDARvDp2l/Jg3lcmMzCVHqyHq2wXRgBhQdN3yAClE/
	PhEddlf3LtMEOPmnnhjDHQPKVlb+D5mk6OaItH
X-Received: by 2002:a05:6402:ce48:10b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6ccaf49830amr1693043a12.13.1797624116096; Fri, 18 Dec 2026
 12:01:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
In-Reply-To: <1797586802.7e8df8ff7dcb51c0@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 21:01:45 +0100
X-Gm-Features: Aa3M54qpixCJHo4zIzUBNoB5hzuXkzwE0ophY3jLl4cfJKzitTkEzf8vmvz9VDQ
Message-ID: <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > Leaving the knowlede of file system implementation details that can
> > change to the users is a horrible interface.  At very least there
> > should be a file_system_type flag that the auto behavior could be keyed
> > off on.
>

A file_system_type flag would be wrong for example f2fs with checkpoint=3Dd=
isable,
whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.

> Yeah, we had this conversation a while ago, and sort of ended up with a
> "play stupid games, win stupid prizes" thing, since encoding "this
> syncfs does this specific thing" felt kinda silly. But I'm happy to wire
> that up and we can argue about that first, then come back to this.

Josef,

Your analysis of why ext4 nojournal is eligible vs. why ubifs
is not eligible gives the direction for the name of this sb trait.
Something like SB_I_SYNCFS_METADATA.

Anyway, if we go that route, which sounds wise, you can
have one patch to add the opt-in flag and fs and let this
patch use it for auto instead of the RENAME_WHITEOUT
hack. and then no need for patch 3.

Thanks,
Amir.
