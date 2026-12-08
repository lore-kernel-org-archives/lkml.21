Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694418;
	b=ngktYwmlXXhlZJtxvwvCXE471NBeu54mCHGo5IA/u2eHPLO9WsRfL1hoQZmWeTf0TqMM
	 pN86EWjMcKzzokbFjBIHWEENsiWIK7TJSUJ/JS2Gn3E5j7X5VeZzZ9vGS81AaU8FuBNDB
	 qnuESJqahfCQN0RwEm2JZ9yUignVvhnoL+72mC4efmudunCkMeawiUat3UuMDCDHdiIrQ
	 MIZm1wkd7S2jmdCj3j6nm+w1RendrqnezIxsVe8B7+bLph8bUSLknXC7A4aQLxQL4wzG3
	 XAcsUBtpYJDp2XBPapKvsDa0gYhR4jzuDZPoNnW82yvb9e72fAy8FbbLjWGbBoYH1NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FdsVLvCXyEP1nMJNw4FeO3b/55jQTU7pNke427K5o3g=;
	b=yixCcwLGPoRbl6p2J7ic+mZ3SYtwIr++j0N8yxFb6LgsZdIquo78R5PiIko4BtrKiszD
	 MyLhRuSeBOB9/DXzC4SuDHsAvcvEXx/4ksqGHMnlMqmnv39IRiTIXMOdDmxhqELFZK+vI
	 +R9fW/sGrpFRl75QNJZra6VtgUNSm59LqXj72A64kP4R5A7kL9RaHAG6vZUsHbj4Lawom
	 tNxFutcXFe5NtQvu27zoSac4aJA5iqIskfZhETuLtEbPHG19tGkNX/gr0llTaeORqq5Pa
	 /EsdVFjhJvH90UBng+1O4nkTAU2D+6Fyrw2z5qLVVNekreUoNfXztvn7SK38PPKKM2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNYAMPl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448E6606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilNYAMPl
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-67bfda43022so680927d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796694417; cv=none;
        d=google.com; s=arc-20260327;
        b=Q5Fwl0uVKQFObWjelsWc9zyjLS6hioWy0UMsDQQfFvV6hGY5ThuiHnNYbnWuJWpAwz
         4OKeX95zGcUDnXWkRkW9k+Gl3pHHcdmDavH47YluILlyBQvWLWfofAWUHSXEl43cZM13
         lTPKYPaOX38IDDuJyg5JX+2pUrKt1MYeVM79YZewpJOUckTOmzc/ihjAfMOjFEzg67ia
         yzz0qv1seRV7HkZgn0iXlEg/FmEKgyi8W9QAJfHPfxvNMaP16sIIH9qtawmOJdhxkWQF
         HKoI77pWnLDejo+80GqwewYMlITQwabTqRDPkncLI91jn2IxlhpjgR3vfH+Huv8lQE7F
         MH3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FdsVLvCXyEP1nMJNw4FeO3b/55jQTU7pNke427K5o3g=;
        fh=lyTqTdhNzCbKZ70Xl5al+zClk7guP7zjSoPfryoy+Zs=;
        b=K/ol2rSC2/iPTpZ3hyiiY7SW2ToFkl5WZse4GSXN05PRbn86NCkEOz7/1q1w8MjKyL
         nFv1MitokG2VmUpOuzc3aJhkBMQy4lhRXpP9ZC2ID6oUxc+YE8mbE0x5fGI+J4FdhC9w
         h8UoiWK85AusbzkE7p4lVnpI/LhctivmHxixDO20bY7u/8UDW0Ia2e7zVi/r8p8Iq2ib
         Qz+B+r1WLTP3NFIvxcvIgPsZIO23druC+vOX1qfo+khKfsm+32hPmEVc4ITx2KZlmV+p
         bwC2MIY/ZR/K2yDk/3r9SDxHknojNlDUbRJzUuAlWDeOUorkkYgdd0/cIwg0HWSvUxK6
         3JxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694417; x=1797299217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FdsVLvCXyEP1nMJNw4FeO3b/55jQTU7pNke427K5o3g=;
        b=ilNYAMPlj5mn824eV5/yta5yMhpg1UVY7G8RpHTAJHFGY5CCOs4jra7p+lWDJmv/+g
         L2usfctMWL3TgLOohrf5VX0NhFO4ZdNWhHoQcRsXq3qAdRiKRoYUfK7ia9U8KaL0yIc8
         +oKqCs8yNMmMbhrcU+x6w47TBTvWJ+NZ7pLLBFWH817UUIDPdDt0Be6RZCzQpAFXqqo8
         T9SDkYgGS5J9eROUENWSlgxYhyld54PjNoRSKK4PlkRmV+TXgLnEbze1l7AsMlJ8PLIZ
         OIpXsynL7i1W5DvhDwD5R/ouZW+W2f0IEyTLsTWY2f6l/k0kotakrUUcFmRAI2ZETZlR
         z5NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694417; x=1797299217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdsVLvCXyEP1nMJNw4FeO3b/55jQTU7pNke427K5o3g=;
        b=0uhQe9Pd6HxFZFFKd8eUdi9wmN8RIT9jckXXZ7lR0cBbdtWJQtA4FyXoAZuHydQiUu
         qQ+fR1mxTWaPJWTySl4A4k4yCPftUWrn2jgP2/+D0RViuweOfRUJaanpYuFC8Iycgl2C
         5anX5cY27b/bptRR9cCABsK1Oi7fH+yVIJdAqw/uem5K1XhG7zH49Y/seb/vdp82ipQ5
         Q1sCprLfdy8r905Ghscv/Zw4Ae1tqUsd2ZVzAJXvCpgzJoQXQ1XP9Kw5++fco++4NTm4
         WqEvFCCTsMuhpMrTzgkTfws/JzXrnVbOGB1Fu5RTbdz5HHs9zK9iuDQxpmB31kXl2zsX
         5veQ==
X-Forwarded-Encrypted: i=1; AL+hErEGdjlwvOq9Enq/EpCOtyiBsu8qbbspot9CiTxBgr5GpIxYu9LJBqM1H9sgbBavMfuEfRCYDTbEBkWqfI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJxlH2Nt6fn3LpLyIuSICQrO6NBLfvNXhI58vaK+mlVOU12FbI
	WnWlj72SqB2/POsMswof85SRLgKvVvRLxgIwlVOT1FClAQahRWUhuWWr6nIHd9bj8GxV9aU+dbh
	DRVbDVnbd5tGKu/CvzE4TI7m08b5qftlMhj5FdWD41hdCigo=
X-Gm-Gg: AZFdTZccwvULQeTnGv+JucuoKJLUS0RnKBbX6YZcYTL3IHHWxsQSIyf73LFNGRy2uMO
	VQhJo86ukKcjEV79phtGvDWXgKFHIiBOZKLyGWoTT3LwZc8Q58mvJYMUXyyKxidUPw2lOh3NtHV
	Nce1wE4tItxUIXkBLvfG48DNAHGO2XChNhQow6hIUtvbO+T94SwOBZRbWQC+yDxw7A+hC78fuyn
	2tZvRtOj++UKu5l3BcgzRVruLFNm9bASnpqcXVBqoTkRBU7xwPAV2P08ZQ1C9Nnwz8CnsUoUpYS
	IBCuWzPgdS1uQNP4aAuDOj5Kqy017XsMUqfqfIfsLbSYqZUkYybUqyuvdfF55q07Kud6tBPrhtt
	yLlPjuF8WViLckjxkm3ajeGoslHOVm49YVymv
X-Received: by 2002:a05:690e:4385:b0:67d:c61c:f425 with SMTP id
 956f58d0204a3-67f724abb19mr2623422d50.101.1796694417135; Mon, 07 Dec 2026
 17:46:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260701024009.13822-1-l1za0.sec@gmail.com> <092f7e08-a8f9-4ab9-9100-f0f194c830c0@gmail.com>
In-Reply-To: <092f7e08-a8f9-4ab9-9100-f0f194c830c0@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 8 Dec 2026 09:46:41 +0800
X-Gm-Features: Aa3M54qj76ycFsSMccxmJ7QiRZWLr6nzvCKjfPEtB1I-apVqt3pxe0yD17S5u9I
Message-ID: <CAAwbnpfRPy=PBY+H8XV=W-EdA9gk0607dr2qeN__L7W8k6W8rQ@mail.gmail.com>
Subject: Re: [PATCH] jfs: fix use-after-free in write_special_inodes
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: shaggy@kernel.org, eadavis@qq.com, kees@kernel.org, koike@igalia.com, 
	jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:31=E2=80=AFAM Krystian Kaniewski
<krystianmkaniewski@gmail.com> wrote:
>
> Hi Haocheng,
>
> I tested this patch on v7.1-rc3 with KASAN and lockdep. The 1 July
> resend has the same code as the 6 May posting, and it still applies
> cleanly to current mainline and jfs-next.
>
> The syz program from your mail did not trigger the bug here on either
> kernel, so I used a loop that mounts six JFS images with nointegrity
> (all of them then share dummy_log), writes to all of them and unmounts
> them at the same time. On the unpatched kernel it hit the
> slab-use-after-free in write_special_inodes() after about 280 seconds,
> called from jfs_flush_journal() in jfs_umount(), with the jfs_sb_info
> freed by a parallel unmount. With your patch the same loop ran 557
> iterations, about twice as many as the base needed, without that
> use-after-free or a lockdep report.
>
> Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
>
> The loop did not end cleanly, though. After iteration 557 four umount
> tasks were blocked for more than a minute in jfs_flush_journal(), in
> the wait for the last queued transaction to be committed (the
> schedule() after add_wait_queue(&target->gcwait)). Two came through
> jfs_umount() and two through jfs_sync_fs(). That wait comes before the
> new LOG_LOCK() section, and syzbot reports the same hang, and the
> assert after the 50 second flush loop, on kernels without this patch:
>
> https://syzkaller.appspot.com/bug?extid=3D139671f0b42887d37af9
> https://syzkaller.appspot.com/bug?extid=3D4c8d1f29732a21567e4e
>
> Without your patch the loop hits the use-after-free first, so I read
> this as an older bug in the shared log flush that the fix uncovers, not
> as a problem of the patch.
>
> One more point about the syzbot tags. The recent crashes in this report
> all have the stack fixed here, write_special_inodes() called from
> jfs_flush_journal() in jfs_umount():
>
> https://syzkaller.appspot.com/bug?extid=3Dc732e285f8fc38d15916
>
> The crash in its original report came from the jfsCommit thread, a
> different race that Tristan Madani's pending patch fixes [1]. On
> current kernels that race shows up under other syzbot reports, which
> his patch already tags. So I think this report belongs to your patch:
>
>   Reported-by: syzbot+c732e285f8fc38d15916@syzkaller.appspotmail.com
>   Closes: https://syzkaller.appspot.com/bug?extid=3Dc732e285f8fc38d15916
>
> [1] https://lore.kernel.org/all/20260505123330.2822833-2-tristmd@gmail.co=
m/
>
> Thanks,
> --
> Krystian Kaniewski

Hi Krystian,

Thanks a lot for testing the patch and for the detailed analysis. I'm
glad to hear that
the patch successfully prevents the use-after-free issue in your test workl=
oad.

Regarding the hang in jfs_flush_journal(), I agree with your analysis
that it is a
separate pre-existing issue in the shared log flush path, rather than a pro=
blem
introduced by this patch. Thanks for identifying and pointing this out as w=
ell.

I also agree with your suggestion regarding the syzbot tags. I'll include t=
he
following tags in the patch:

Reported-by: syzbot+c732e285f8fc38d15916@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Dc732e285f8fc38d15916

Thanks again for your testing and help!

Best regards,
Haocheng
