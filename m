Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575805;
	b=PYZofDqMrzJ6fQikZDw71Xl8allLqXjzkhPlytPqH+bGoL27IggiOhEe68rpLB2L19WT
	 vel5SoYCl015qAD2LJWTTzLEwlxwuIAVYwAq1fbhSUYpRSAdAam+eciaEXURDzREPQSZx
	 UlChkBO+FsdJyjI7e0zZCt9jEMG4KUZZFWbSkkBBlOszcBL5ZAMOV899+IfsKHZ2TB0wn
	 3kZ7h0VsKE+AXnr6/wsYIG5UnEpHYctH05gynm0GgpF8yBEWEusT0wFt2WjDAIcWnmCYh
	 bKUFswyDdjUhY7t/Oh6mA0wHC6r/Z1mVBw7ouagTXABuxZ5NvyuVtypdiUYrm+r0MDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
	b=CCSjJzhdLO5C4mb7OwYIQ4DpCRnDy4qzo2Z+kWaMAXGZdZQRF2fGseq+UEtraUXTLzn+
	 f2ET5qSJWysFNaTJZ2jPaYzogrvvO5tg1vZRYY1FrG822Kz7jLX622YGWzcHaE4ohWJgn
	 4SRYkJAcpKedLidoa6zWNSW0Io+WZzWaER0T8UssIfSdLwW6ZPBJ6Ynm0qthMscChg61w
	 F4cchZ/Ohs4asJapDwiV9Mi+5LGpV5maPT/ILeZcEpBMMB/+d6ggqG6Da1nc0UIsv+yjj
	 JJvExtoSUzPxRXKwn5/EHS0tL01gLzIF2NBl7U8m2LJhGP2osbDHm4gv+iNGLELXoLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9ELPtf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83877606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83877606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9ELPtf3
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a574bffso401468766b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:50:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796575803; cv=none;
        d=google.com; s=arc-20260327;
        b=GwnZYRvadoEXOZ13/BPXNOmMtHPXOSkvozp2sYcGf0pSwUPfDvP6lxKRuwVqlc6zEs
         jhbwQqKPYaV+jav4WDTBkDqQm0drvw4bQf+8CpRJS7zuoBGNEneNhdIimOSuy+bPExMT
         6JBz+imblOOcLoxu1g3Ij9H53RLNlOZKlGewNxXetp4DNbYzuNMUbIIcwEXhmqQHQV5Q
         26lQEUESaXm1ojLIPi5eXnzOVTqWd/msAU1DgIb9hEDO8nw2FLsCf1246JZ8yZToUysE
         0h6Ng7aAg2CjBFCMB8LQXEOom52q+ltx9XLksVnaUUjKbIDg02PMm592RuR+cfj1xpbW
         PRWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        fh=c+p8dAzVR0mnsjgEvFH2+SCtYAo2+107tanA4ZxZxCs=;
        b=odsKSuFEKOej31wQV3GvhNKr/yTPh+hoe1jzQD4nleovbTdQQ5fwYAg4JYQiQT3e1s
         fvuyNzLp2NKbfzHVDaAioyEv4INSgP3uRTP2ytAwLtpkL0r5AE+KxmW3+vXLMKofjrBF
         w6MYO12aFJsMvK93xohrjZJN1BklQt1Tumysy7ZAkxgILYUjgvnm1f9QsaqbDrfhuAza
         gRSZ6L3t2eDc50J6i+rQELPT1Dh7rlWhGz/Lo/reaRUtR6UoKcm3evUOXLZTPKXXyd/n
         1uynbFIVpz8mf/HLiNV+VsiLblq+Iwl1Bl4RGyKOVU7T/ygckgDOxI1KQGbD2BqWn2tA
         ZrXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575803; x=1797180603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        b=x9ELPtf37Q0n+VF0CZ4kMU09BaHgOtAtlN9Poxh1RLhhak7djcqxK5MP4VByjKWkIA
         upjXU6yiW3bbeSryvjpD+kIZLJ2rBuDWW0wOe8OXFK/IYsPqXJ3qTLllqdi+UT6WcEpT
         waOeSTWeGvJoL4ACwGoNcyok5myY0UExevQwr9OXuz2O0y+n/Ju+6YjWdCen0igqYHrp
         i1ikoEvIMEK8s31cUNt2R38b5mrUhBHFZrsX/rYp3h62ELSwwVLEMaU2/P1pRq+qKQ0M
         IjxxZ04YaWqn7oiB4m+YUnipya3BtyD3zCs6EEbQcF9T1XY0FwFK9pGbcJ+vrrOgf8d0
         xOeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575803; x=1797180603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S7JV8bVrGccJfCPGi0dEZDjWWEvmXrjOrdXdYDt/ajI=;
        b=HKrLFU+ZItuMO6t00guS0fqKiGDa/NXsK62vSP/XbglnnHg42u9wR0ZKPZl2/pXgbO
         6if98FBlbkaWmTAy943lSOKdwSwLdq/NDrkfmX+gLOU2h2WCK7w7ylFNzT57vTvOctHH
         aHoNjvzbQc7zRBeLp0FRsViNMEIDNBgmZ5V0b1UNA3oytgaxZxY5NCLJHL8ZFeTOs5he
         /3dJq1lCLzF9lkXlqNvwHT1iYO/K/+mA6zPoaHPxv9qHF7KM+ij1VYweQig4F8eAMUCu
         kbyJYmpN2LwjZKA2rw2EeGhc8dJAaJP5R6WN8o9dtV58l1gQvpzxTRx4b23MgBwld+ik
         HVoA==
X-Forwarded-Encrypted: i=1; AL+hErHFFFqWCq2RSklF/9Zt7QdnjAJDnu8FtXsR4ht5ADZj4GT/3ct2apIOKr2hx6WqJ8/gzecBoNRvJ06EfT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s73+2WCy1PiuOiCv+BSu+FxpzTcs6KwtOsLA4N3ZvTAHF4qKe
	qVDUUV4++Pr5LwTASJiu2LpQgeLvqz2hllc+ubOFEWb23F85YeaRfab6DoCv13SKw6048XQ2rsU
	2ZJOMg9uSpkXm+KnAIUoveUUntnuh0jI=
X-Gm-Gg: AZFdTZe3G1/iHFuUbGQr+gBOl6GwYYtP07Jvn3WNZmNOfcjxRawpvglJFDf9yD6NAse
	9jePEoSe5oHD4bczqZkTNlDGiDrOg8iwHf0nWqOezz2COk0eIoiQ9SIzrN+heTDQIG3Q972biNT
	fZYzn+9CrWYTZRLv4TsiLIO8aVgzZpw65sU1SRZ9ZZ5zcqLkNZsN1bQIg91GLhSM5f4M3O2AflY
	laNTnCrMbOxlKC5Nbjc99GBR5udoAr5jySUxblsFDabW4pevuROkMEElLUu7olkhmxDwwOLmnet
	PK62nGs7Jm2fGxHaafw0DCUbRdpcLhAHlFmiH0T6pxxWbe7qnCOR7XrsyoksNadqEzgN3JrcuB/
	P2ZT6a9mMt/pzs28Xgss0Gg4ebLPWDUwJ+WxNNA==
X-Received: by 2002:a17:906:f106:b0:c55:36c9:5907 with SMTP id
 a640c23a62f3a-c5536c95b78mr164137566b.10.1796575802733; Sun, 06 Dec 2026
 08:50:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206045505.4051381-1-r772577952@gmail.com> <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
In-Reply-To: <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 00:49:25 +0800
X-Gm-Features: Aa3M54oOdWDXSmS7c_blQ8K1T_w50QJnSuFuQJQfOuXubb5s0ezRdF0RM_OsZ5g
Message-ID: <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is missing
To: Borislav Petkov <bp@alien8.de>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Eric Biggers <ebiggers@kernel.org>, "Chang S. Bae" <chang.seok.bae@intel.com>, 
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Borislav Petkov <bp@alien8.de> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=A5=
=E5=91=A8=E6=97=A5 13:22=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 06, 2026 at 12:55:05PM +0800, Jiaming Zhang wrote:
> > On a CPU or VM guest advertising SHSTK without XFEATURE_MASK_CET_USER
> > or XSAVES
>
> If this is a contrived qemu CPU model, we don't care.

Just to clarify that I didn't use a contrived qemu CPU model. During
the reproduction I ran qemu (8.2.2) vm on ubuntu 24.04 (linux
7.0.0-43-generic) with Intel i5-13600KF, and below is detail of qemu
command (mostly follows syzkaller's qemu command) :)

qemu-system-x86_64 \
    -m 2048 \
    -smp 2,sockets=3D2,cores=3D1,threads=3D1 \
    -chardev socket,id=3DSOCKSYZ,server=3Don,wait=3Doff,host=3Dlocalhost,po=
rt=3D27617 \
    -mon chardev=3DSOCKSYZ,mode=3Dcontrol \
    -display none \
    -serial stdio \
    -no-reboot \
    -device virtio-rng-pci \
    -enable-kvm \
    -cpu host,migratable=3Doff \
    -device e1000,netdev=3Dnet0 \
    -netdev user,id=3Dnet0,restrict=3Don,hostfwd=3Dtcp:127.0.0.1:2324-:22 \
    -hda "$WORKSPACE/image/debian/trixie/trixie.img" \
    -snapshot \
    -kernel "$WORKSPACE/kernel/linux/arch/x86/boot/bzImage" \
    -append "root=3D/dev/sda console=3DttyS0 ftrace_dump_on_oops"
