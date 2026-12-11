Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004278;
	b=cnJg6nR1xAB9t+KZrv+dXcyUflZrgso5OV9pOux7Pt72SFk8ZW0d/c48KIedJKqxHFiX
	 s+Ub2HG4sE8757Hk4oMLBkmqL9TXA0M8xg+geVEAC0BevhH1IYGS81dJGoRwjIQaPFPuO
	 5HA7eAqO1EaB51n270cxU6gnCx9rVVrME9fZ39Uml8FGa8w8YlY7KwX6H/6DurzQuf6Hm
	 FjWq4oDtb7EBvRNZpsuCXakX8iDngIhUP4lMCOUawNyVZJFbg79sYBMjxm7JPJgy9uoqT
	 TwPEL4k72rWp8XIPSghY0tZARx0liTG4d671BPTX1FQ9J63i5CXegcZq6ATXqC4LOHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
	b=1Qj9LxIVuh3/P8YGP+at9FQ/MnPBZV4Zpfk/c6J615hyMI2tAA6oZCi4oSTO6+f3RZLL
	 2Y+c7H20KuVSe21ltHAclQvGAsJOLRU0LS9aMIVyYZdUEgadKpUByYDDgdtLX1niw1vxh
	 3dNlenOK0VSfnvPwc+Bao6omWiI6dJGh6/n/gEyWx9MScXkIJS79oNTt/nfCLlP5nksXe
	 MljVHWevLLJAhYo1mQ63lLQePMjLhLJLbTd9FtYDdMiYYpWRt5cfDSazmgDFcXu64Ahyg
	 0jKctztmOMO4Ydl3Ce5OhIo0eMMrAWW8vuuJ19AMoXspvzo8KiYyGREXPZ2HlgH+xSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+nwdPPt
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2254050c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004277; cv=none;
        d=google.com; s=arc-20260327;
        b=QuB/AO6oskAStomkwOcEjDUhCT3dkx/2UX7ofIfVmzZJoIPGgOWjXE0eJEawL6Gl3q
         G0DjMlJx+AsC94bAEfsgcfXzwr8kcUdnlp1VmMcBZz6FXIdv14b8B1F1mlFlSrCyuNHf
         5oqvOq4EraF1/Cy1dA3HDTaid1BCPrQZ92WfA162TjDM6bhH0IHWm3JmyFBJUaEUnFxb
         CzzyVvCgEsJRQtNSJJnb9FUc06dzs/TveJCPyE3rg2i0P4Xi4sH+nXLlaP9fagO7D0Ux
         HEOuvK+J6YJdzSxDx7VXGtjsGNAqoJltOQKIqqPo+J2In7vxbHFfZrdo0F/7lnDjIZT8
         BwBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        fh=AN8EC6kHe80zBo96BbUS2EpUNz3brCM5uNfHnAQ+CLQ=;
        b=soqDm3uHi4LcU5rXJKlh8QaabhsXbQAP/LkeI38DrLxY/9vuGxaLa3rftb0JxHom4h
         Htopqjem0mP2Me0vjD8hCc6zkdhfxxVZXXo51bNUtYP5aIh58R9E3LMtyU2bwWnimlwH
         HR5kW8Csj9WdIJdcSyOF5rLgAWQCmeEBh529vyhJ/adv8qgd474y6YuPHVyPdK7ImUQF
         Iz8CJOdTTIpdnrU5/g2Zz9IN3GmKjPRSQAvMs2KQD/zBt30uin+smmrZJ0FqmAV3hT+u
         8d3eKjOk+DnojnvdtvxpbQt1sdyYU6xm101sm+kpBulGFls1BMMIWd2Jj6WopHMwBWS9
         HV5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004277; x=1797609077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=Q+nwdPPtVFUlAEXG6Agrkqkj5KXj2Z2tdTCyd5X8Ms96USNtlIfNFlZmPuypWWb5Jp
         e8fjq4LbnvK8CLo9pt49YJwiVBopoqc7e0NrPyqPyMar8vjoykjA9M6zs3KvxYot7g3Q
         GZbkKcgO0ej6igm4fbNHGcfYtcBApYcVjJNOA8cwriSnUOgQFxN9UgbDVm+BE43lCpZY
         vtum6K9is2lzlYB1W6GFnyOjUazZHKl1W26TVafGjswRbGjVw8+a0lbgcoYNJvRbUPuB
         GWbHVwYZ7HwC4lbvRphGB3gqA2FpxJAM6O0e+rLSWJZR8NWASBAdvLX9DI8QO41dXxWW
         QJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004277; x=1797609077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OCfHgt+kp56282BRv5JsPVZY1CQw++IBK8Ati3s7JdM=;
        b=hk9RCd4qm5Vu5l91TBJhr2xsBdpIKsr/rJ4gjzJhvVzo+lc9ePsTrydjjyRQtqQXhd
         1GW3PYQR58+PFTHd9oaica2pF+M+2JekAAl1dXjzCWoQnpEwzfOH1yI+oxDM3YKWOSF2
         aH23R3GHeVk8nG/Sx0FClWYLaH2HQhc5vRVZl2owD1z8vvB/Gkq24lLNSVVArRxk7FJK
         yHWAO97DlKM7DkAuilRRu/0UTuoiN+rmJ/NZNkRlU03gAh2/lN58lBNah+6P53MwY/f8
         qipVpuRi6mbjVrKlwf3KwbY6Eru44JC8SgBLYFd8SQvxDmUMJKYr7/UAhWpfw4MrE7P6
         eEhg==
X-Forwarded-Encrypted: i=1; AL+hErG7YoEbHDPR160rVtfgOmptWb17aYlZ7gJeUVrNMvm4r4bqbOa9AslNyk7C7m5CS3cVCFNnJZqYq0W6rtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/92Z07bfbegBbvKpfcrMHGNvQOjlMMgen0FTZ/ErrrS6/OCVC0
	2RtWwAqRdUy3VhrRaiiSjScDuFTBebJ8wRMIRBs79YvNQDeIRyted8WovMaZ2U+T1+sr+Ad4bOk
	Pku8cP83XCZST8oycb+tO7PorrNzHHM4=
X-Gm-Gg: AZFdTZdNMcRxcctkJtXnLTF27CTMdrV6d+rEwE8SeQpOz7qtupmDrs7+VYVkaa+xJjn
	dMKMLxLon2Eoo/LQdaxisGzKPCB4Gz09ITN0KP4Qqa/nVsT03HqYHFP0Ci/xQUj1EYlMU2vND3U
	mdi82UIe///C1wGRJCClr8JQpJyEzycCyn5F18elet3fiRT3xj/LGjLdcf6/rcdB74Ulg5vRFdd
	tHO9PJ6SzvzWcqomoYhiu3KHDN62wxpMPubGFfeFnWaiN3ufGwl56HBA5lcBCQMIlRuhZzZ32j1
	nhtShBCtdYLiQzKJuFRMtBcI2HzbuOEn05xHNcySQVUVoLOV4gCY3SNRqcNJsNRAmF9omSbUomS
	eyTgyVvhBvL53WpWVkiuoocGcMsVPosWFb5fIjExQMbDhnLOMTvcHZjMuBFneIsObKR5sZltHKx
	48alfuFa8d6cH7VgJbReg/40vPeGrH
X-Received: by 2002:a05:701b:2301:b0:1a3:87c8:7efc with SMTP id
 a92af1059eb24-1b614e0c5f0mr2225491c88.39.1797004276735; Fri, 11 Dec 2026
 07:51:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 16:51:04 +0100
X-Gm-Features: Aa3M54p24R5t2gpwly9pvLid9pWiUEwggfwp9SyeoluCkaFlZdcu3fsXGPAZPGM
Message-ID: <CAGudoHGZw_sqrnUaq-+iE5b1hNtTWGALfbCgZiJR4M5Wa85rOQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:41=E2=80=AFPM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/f=
ilesystems")
> > Reported-by: kernel test robot <lkp@intel.com>
> > Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-l=
kp@intel.com/
> > Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> > ---
> >  fs/filesystems.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/filesystems.c b/fs/filesystems.c
> > index a09f4fd95ac0..319fd02e1667 100644
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old =3D rcu_replace_pointer(file_systems_string, NULL,
> > +     old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.
>

I used top of master, at the time:

commit 0d159c10fe7d2c1478a399b8f842757a8ba4b87b (HEAD -> master,
origin/master, origin/HEAD)
Author: Bart Van Assche <bvanassche@acm.org>
Date:   Sat Oct 3 10:59:53 2026 -0700

    ci: Add Linux kernel GitHub Actions workflow and build script

> We also have lots of other rcu_replace_pointer(, x, NULL, ..) calles
> that all seems fine..
