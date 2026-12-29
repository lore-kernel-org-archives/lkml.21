Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798577112;
	b=1kOGZeJZMZ+G7fkp1HK0yZmno7IbZr8grglGqxsZZJ+4h0NgClLgdV+1/VmdYpw5zchM
	 LNtWu98xBjn65hWWpriY3jpvwgoqegtta7O5PcE4Oml/giUSw5tss+V6FaFEs8jmvPDXS
	 gu7WGYj5rj9lN0BAqEQzLHMTyUW94pc0v5t2iIC9tEE5KDKjuFO9v1N/cLojz6tFZHTxY
	 9v0qDsbXeijwTGPnM7dpsQumyfbL5a4FIOM/Yixzq3XUxHbwuaWANb0Y54WYoWhILYC1z
	 7dPk1TvfMnQiFp7I+Bc1r59r8dYfwiImNQPnYj8mAyRZj5EUIcVJ1mLhCrQx/Nevbhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
	b=r2obAFfQlQ6mxoirnO0P/CvnZi+YuYzEkKxKoOfD3sxpHzhHTvr9txTPvHbcvaj0Mrml
	 utJoYONjL2X5dz/5JNSmx4zyKnJg/0/ezMGbZE4wX8p25iBB9amU4RcTq6YQ2Zew4bC2V
	 0H+3S3jfyA81HdAKGJyEsqtITRGA9kbnX5KpSTpUlJmAslTTH9U2Pdo5UILJMXBqWHuJH
	 xNBFZqeg9obWiCuX7n5Ezp78zQdaim9OnRhvTQ1rR/+0NvCu2q7pc5+jbg55B/VWADJub
	 V1TZlgmTchekcL04P8WRlNokqolZqcq3dBp1mjE8EGx88XvUKPzS6C54nxH/HCTcVWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4afaNuS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D2E606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4afaNuS
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5ac734940so5398029e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:45:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798577110; cv=none;
        d=google.com; s=arc-20260327;
        b=alrMAkX+Xj3MvYYJsiwoSFaNPGF25gu4ORCibGKV+Rco90df/aqepeENkMrApbY9fS
         ooN2dBHinCYgU5L1GNJN5jWhf/4HoKDES6p4llyeDC+xH+AW80vptctXA707DDCOr1B5
         GJu05uwl1Yf27TNwbLC5LW8Ls7/HoYl/b/jumji8Bwigz27+12zn2Oj9/edvqenWnRa3
         TatFoyniWy/Yeo38atl7GFmzxx54/C9Cxla2QyJuJTmtad1dg0ImqHS5DhBfZkGG0LKc
         LlPHcPlOofnieyR5GCmeJJhWpv8GeJGz5z8oJbUYAKxKFBkJ+iwppqylJIMAs/FsNBqK
         AfIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
        fh=pqxGLK4MibPJbMQ8YTvhZ/BlIlJwYQf+ZviatW4+5zo=;
        b=fBcpDtY9mC8APLYibtyLhT5JLW8dNv/iWnhpC1CkG0C4wAsJZhCkNH2Dbusr2FCkRx
         INDLC9bcVrrbBjabTGA9WCteZ34Pna4Qjerlh9r6zecrL3vkG3iupRMKuWV49cXpHWy1
         tFLb//jomQzZ1Zz1ODp3D6xFSOHBSWjGskOOzinEN0feSsVVwhHQ7p0Rsx/eNCu+eA4d
         WsNcEAYatKOEXKboKXjfqTIZOuicmIx7LCWh8qjdoT9aQ+o54/6PKtpPQYegTo2NMAPZ
         WbeiJsr1VyhgquVykWhxU4qYdZZg3o3daumgDaDD2Qxs5X4AP5GroIbh2zGBGJf2JLXy
         nYpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577110; x=1799181910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
        b=K4afaNuS9FvnZanihMJU5HSY/6x49Z1IwFLulNwONyVjn2Z9QS3Y9YzQqeLuPm8eUd
         MnFsVPieudJsYraGN6Ed5Q8j/iP2/rfq+KDAPqrQZaYiGhFaqDznu+B0ZGCjGR/X3et8
         bVBuUU5sbCqaQREoQEEuzIsltnqFXkGPdQwccG8S14VXc177HZeMOqFshOgRaMvxke2i
         o98CKIm0x9HARuSgF2WeOgMqbQCF+dfGmbpuc9ON/yPfR/yRacTdobwXa+eOtM3scTdN
         iqNXXgQKfuzz9FYyue1n1ib3OOsGJ65WSy0V2kFH6hdg85M5V+78HNSPdt4mBxILJn9Q
         06gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577110; x=1799181910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkfADJqKnx6PhgCLPJVlgk55SLw5/j10cZZefeLVKHA=;
        b=OYiReTyrDZZ5NKFvV8ziJ8hP3vUEDcOR50zbkwxY6CcKDsJIjIo9+0ICSrZfxb4vi+
         MEaEzbHLSy1eaiXOKEIMnd6kCNSvu/tYuVN89YAFe2oSP0ANpUEXc6SMU1ZD1CgrjYZX
         nkyqm/dAmXO7wCU9VxhBOW7tCubyAzfOamm9YUZF6H8EaHqTEbIqd8t8xR3KGnlvdxpD
         7Pi6tiYje060vwrrdjyRcsgCiyqhcnymfzl45YtWdiaT8oerypQsrXwNKkSzsNzK5Iro
         ze2SNbHfiHo9DezqaGKBOKR15s5yj/yMoFst+4o8La2PAF0JJIjAdV/4Qn98QSu6LZZj
         O4pA==
X-Forwarded-Encrypted: i=1; AL+hErHm8RXVzIUOhFaOHS9AotWli8g+04xUVgkYbvnAQSrtyGEDqar1P39F1pUi0TWdmatburX3dhuVPyXChHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhyK7nkScXWCYZ4e/dTTu7wbAAhHUWtfBiZ4VCJX/mq8TeEaKz
	Yj+nDs/TcdC8a6NLNJxybMPDSDJLf2layixF+L/K6nCBQDfGNGVP2xYnCDy1rB1va9X/EiRyAYw
	JXbzWs4qryRflg9OzCsN1BWZy9CniiAI=
X-Gm-Gg: AZFdTZd9n7x5ARX/uny6EZICiOkECIbWLNEBY4O+Z4PGpzKgG/renBtIO7Gi7/wlFzM
	32Gc8AKUQFTG38BYSW7TtS56vNcJfOX3tIEx8fBgqjtLfvZlbWXR2VlT5sF0eTJtHMum6T6G7ie
	Xjz3I8tbmJV0F3aRVC685mvMWil3KPsgaBOnFwRlfQTnt4Mrd2wMSZX2UZraE70qDVXaGqPPe2L
	wy69TiHBHO+EKOuElG7o45blvLnWm/px34rSU249VKGsQ0M48kOVem8UYpvdgoBS7MZAcspGqbU
	HiL58cMk+M83aIy+dJrvTmKj0CQMqV1THAka3jTvrUKK8+KEmWKrq4nx+worE9XAKnwXT+qbWWa
	fpTfhm7nEuYUb8P01jfofhfv/AhM2dQdsd1mcTJzEzflR7Rt5ah4QxFjJM+rziMCDeAGkE7rfh4
	ZrAg+45u+uyaqgEl+EXIR9zLyyuVarUjN1m151r6SiYF3hM6I=
X-Received: by 2002:a05:6512:3b8e:b0:5c5:d202:c2ec with SMTP id
 2adb3069b0e04-5c5d202c54emr3507393e87.9.1798577109822; Tue, 29 Dec 2026
 12:45:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120110213.68391-1-dennylin0707@gmail.com> <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
In-Reply-To: <CAGEkeHc4+qMch8oRv1iQdXrOHPpr5OLtkUgXT4-2Sby7j7eRjA@mail.gmail.com>
From: Daeho Jeong <daeho43@gmail.com>
Date: Tue, 29 Dec 2026 12:44:57 -0800
X-Gm-Features: Aa3M54oeawJ4PRtEwnwiUz_ZewIlHTAk0YAizjrC1n2oSSL_oVR9kSLorGdp0t8
Message-ID: <CACOAw_xFjVPztPFXfWRYBGujfNXG1KPE81eqxQN-g8qgNVr-cg@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: read atomic replacements through the
 COW inode
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org, 
	daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:03=E2=80=AFAM Hungyu Lin <dennylin0707@gmail.com> =
wrote:
>
> On Fri, Nov 20, 2026 at 3:02 AM Hungyu Lin <dennylin0707@gmail.com> wrote=
:
> > Starting an atomic replacement drops the page cache and resets i_size,
> > but keeps the original block mappings so the operation can be aborted.
> > After a sparse write extends the replacement, buffered reads still use
> > those original mappings for the skipped range and cache the old data.
> > Commit removes the old gap mappings, but the cached data remains visibl=
e
> > even after reopening the file. A subsequent partial write to the gap ca=
n
> > write those stale bytes back to disk.
>
> Chao, gentle ping. This is in the same atomic replace area as the fixes
> you posted on 12/01, and it still applies to dev-test. Could you take
> a look?
>
> Thanks,
> Hungyu
>

Hi Hungyu,

The fix looks good to me on the dev tree.

One concern about stable. This relies on f2fs_abort_atomic_write() running
under the invalidate lock, which only came with "f2fs: support subpage
blocks in atomic writes". Without that lock:

- A read racing with an abort can map the COW blocks and bring the aborted
  data back into the page cache after truncate_inode_pages().
- After a successful commit, f2fs_abort_atomic_write() clears
  FI_ATOMIC_COMMITTED before FI_ATOMIC_REPLACE. A read in between maps the
  emptied COW inode and caches zeroes for committed blocks.

Could you note in the changelog that a backport also needs the invalidate
lock in the abort path, as in your v1?

Reviewed-by: Daeho Jeong <daehojeong@google.com>

>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
