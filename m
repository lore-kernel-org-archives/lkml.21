Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068069;
	b=hlx9zpwMy6QR5nE+0TU1NqtKNzRJOSE++kgJqbQDEyRGStttTLHt+QpxTA4Ud+ZTvStV
	 /ZcTyk/cM42bSPATKsTjjA8P5DAsQ7Az7xlu+aZEHzbFtojNa4XfMikNrD1QVyJH5Ryve
	 NBRgHLfesYx2fgOyTLhq3OBaAayAyJPcpCF2sxU1dXFMKJUQQ2CFOcXDpxMQjZtegsxeY
	 O7TenvXEcwLtnhBA/ih5PMPkSO4X3LXJSIv08xZhw6GTB0T8V4TT+opI7Ra8l4I8BYxnx
	 jzyNdcDlrUIaOskkLZ09N+1P9SmyriXvYAapZOiwnECvkg5iPBsCYFYKG2yYonEwHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
	b=lW+1vfuj/HSSigyMCpmQd8sXLlkyjZn2FmVIXxWnnyLcpghoj3QZwzIcGxkKUByvAXTG
	 ut5PwSU11jyZPPg9b0VHsqIiK2rW9XTA3YRcK/j3AzXtaE6P9LOXKstEJLaW4g4MYe2BD
	 LISLvHfBjw82nE1XPVkZMQxNpxhue2c4V8C65HcDNWo8enJOX78nyr2ms8IXSbq1r6mBK
	 2x/DrA9qiIo4mI9TWGZrty7TZXuXw7oZVyWnFYC5YEpFsECOFVq/cclBNeUnYuduPmtT8
	 WSZe6IfbsXdV4JAiiIS94o7mbfy6cZOVlVVzS5q/ODf4O2uTxZy90CfssqvVyZODHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I6NgcqGn;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29410606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29410606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I6NgcqGn
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db89857abso11375917d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796068067; x=1796672867; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
        b=I6NgcqGns8ygEKzt5C9dq/Sp9fYT2of7/wy8ObM3aq6JpJhWJPFjWz7I8j7gAsTBTa
         TIpyMMBTwQCgIfGp01Kn9vXgH4yISn9h5Fd1sombSOceNN6MK+fXlDVuAnvJS/WVOTgL
         s1F8sBfTlWGYzI9ItxPRxBqyQKk+Gccj8ApnuWUgNq1hHOB+AXdUzxguuzTnA8P3a1+B
         ZHqMo/3SMupCy8iaD17j/j2W+ktnkPW5+jCmfAIj2GMi1ku2Sb4VpfQVwNWZZSpaLsq8
         0emkAaZ7fIiz02c4KbcWzBmLRJsGFTwQBPg1GObxOlysFXzUt+lCGVIPKcfbn+Lyk3Pn
         z0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068067; x=1796672867;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
        b=dcPleHfCkjh4i2bB9P03Rdu8vWpOg/YU+hSUJ4ZuYtAcv5sFi1irObMyHkR5NuVCTR
         ZWxhFguvNehpotYCLeVNwGOZ3EDoKo/CNoHQ0/oFkFfq0aWEDNbJqmdhBNLfqvxSHix9
         VFxZyNFypvcPvPhWkpOl3JSG38Rtp3UOGEy5WMEElboCZzsCKRGAjbT0oX5GsCNMPh3b
         YtQDESu0YFQuKYdAnO8QgMBFaGSq9Bn0+H3YDpvLpLta4v/L1nnTkpxFSED6b6CZ1aBl
         qLdVVuUBXskU4fY9gITpFT7yPuS1A8gEeD3WZvwYE8q1NmStBp5KntsNer/BRGLBrDdK
         4Nrg==
X-Forwarded-Encrypted: i=1; AL+hErHeueJlaTCSeR7v31EckYuRNGNjhTscPSGHrpLksJDauSiKTjRVB2MLB/CpIg/yn76r3+CxZ7RxGiZLV8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G7SZ2og7mR8Hx5MkFDXPxKH/YUkSAAwqyF+jN7AtA8r7ipeMF
	ne7CmkgwePQhg/kaj8TQM4txGDanPfsF89yVZ0UAJVcRUf6aMOiIzz/00N5VxT1KU2s=
X-Gm-Gg: AZFdTZftRPqwF60WMAZzyKJaUU9tkL6rq2RIelYy3Gxtqx9imEpofVAbrjk6oTnxClu
	slXvPuj5QXyNvfotYUJly0E9q9OS4kUdZ7rt+cQ/xwQN57YVxpT1wgq2RhkzQqvACRm9sW/w8HY
	+XhZVORIE/tLGjdBvazn06pCbpHBBBGVB1OpBrbAGIcZ8aaGXHsjQPZ+Uum2x+o2pPBG2J+uZ+W
	ONuaaUFo/iw4POVqZ8Yvqeu+/FkQ4qf9g6ytYAOul97nHjlskfeK1WpV50B3/V4JSBHPFqSbFKM
	r8+cwc8z+Qg60OZFQjKle+OgnM2zBC0Nqi1meMkEjbqZ24CZTYY8kqo2WRkIr6YHrpvEfzWOvjw
	O25TlEGvcSB8inXoHY/Xy394z2jNdAMc4aWxfY7zUkksvrLak2og0Gezdns6b2kdgOmGoZOsgBW
	iUhHojhHqOq8puZA/KOBKqPCo3jCWhDBIvdorpd9fgbq2blRiWLsTlJ8WetW6eH3t+WRLnXIFYR
	knn3CQ/eHINclMWcDLg85bpfwopVNj3fZxxiKsI3YJjwOwB1pEvVp8UE6a5+YgW5E2lSN37g2Y9
	mhsb2+y953dOUs4RVVsP7hKhKnyjacZhmi9OtW5B1BsDbUMEIyKiYAnQH7enY7+za+Cj5Ynkkj0
	7BIxC7xBgXrWXXWgPgLgstN0rIrOeb76sLqfW8CyZACRQ6ucgj+BjM/VSPjkDKsJ//uJp5/A=
X-Received: by 2002:a05:690e:440d:b0:67d:bb89:acd6 with SMTP id 956f58d0204a3-67df447a9damr7708196d50.69.1796068067093;
        Mon, 30 Nov 2026 11:47:47 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:2180:2437:3f85:6ff6])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm15850082d50.18.2026.11.30.11.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:47:46 -0800 (PST)
Message-ID: <fcb208044e60bbeb29eb8a6f7eeb137fd83227b0.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: reject empty nodes in forward record traversal
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shawn Shao <shawnq1@163.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 11:47:45 -0800
In-Reply-To: <20261130065609.2165939-1-shawnq1@163.com>
References: <20261130065609.2165939-1-shawnq1@163.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-30 at 06:56 +0000, Shawn Shao wrote:
> Hello,
>=20
> A malformed classic HFS catalog can contain an empty leaf whose
> `next`
> link points to itself.=C2=A0 When `getdents64()` advances from the root
> folder-thread record to that leaf, `hfs_brec_goto()` subtracts zero
> records and repeats the transition indefinitely.=C2=A0 The task stays in
> kernel context with the catalog B-tree lock held and does not exit
> after
> `SIGKILL`.
>=20
> The image mounts read-only.=C2=A0 The issue requires a privileged mount o=
f
> an
> attacker-supplied HFS image and causes a local availability denial of
> service.=C2=A0 It does not demonstrate memory corruption, information
> disclosure, or privilege escalation.
>=20
> On the patched kernel, the first `getdents64()` returns the 48 bytes
> for
> `.` and `..`; the next call returns `-EIO` promptly.=C2=A0 The close
> control,
> which changes only the empty leaf's `next` field from 2 to 0, returns
> the
> dot entries and exits normally.

Frankly speaking, I cannot connect the commit message explanation and
the fix itself. It sounds confusing.

>=20
> A related public report discusses malformed records in the separate
> HFS+ driver and its unlink/writeback path.=C2=A0 This reproducer is in th=
e
> classic HFS driver and the `readdir` path:
> https://lkml.iu.edu/2606.3/02410.html
>=20
> Tested source revision:
> HEAD commit:=C2=A0=C2=A0=C2=A0 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> source version: Linux 7.4.0-rc4
> compiler:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gcc 11.4.0, GNU ld 2.38
> QEMU:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 6.2.0, =
x86-64 TCG
>=20
> Vulnerable console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/a1b616ee6d82742ae58cfe2ec23405550f49e257/vulnerable-cycle-console.tx=
t
> Control console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/066ea9864657394d6d6e728c68ccd3315ffc088a/vulnerable-control-console.=
txt
> Patched console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/948aa7bd9c9a9a4b3964bfd1fab61544b6a3f401/fixed-two-call-console.txt
> Kernel config:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/664d72f164fe325e8cc97119c3d592692e9c3357/kernel-config.txt
> Reproducer:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/cca14b4b603fe8b0f12e72d2819f4bc02ff7be80/poc.c
> Image builder:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/b858d02dc8c97a5b324771bd134f1c0b2603b3c2/make_image.py
> Init script:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/b7dd3708e4a4b753e9de8941b4b2d1ce38afd934/init
> Initramfs builder:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/fb2c2fb32fac59b77f7bb3ee9c23fe0d02ebb097/build_initramfs.sh
> QEMU runner:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/44e5decf5788b8e73da0fe4d01cf70f41f6289b2/run_qemu.sh
> Fixed-kernel check:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/18041ca2ebe658179b5de4e97e6e0d62c4ed75d6/fixed-check.c
> Patch file:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/80c76dd1dea20d6ed3f8c67d2e64ec042e880535/fix.patch
>=20
> The Gist also contains the fixed-kernel positive and control logs.=C2=A0
> To
> reproduce, run:
>=20
> =C2=A0=C2=A0=C2=A0 work=3D$(mktemp -d /tmp/hfs-leaf.XXXXXX)
> =C2=A0=C2=A0=C2=A0 cd "$work"
> =C2=A0=C2=A0=C2=A0 gist_id=3D06dc92e4840aef9766cd82b8c644fe16
> =C2=A0=C2=A0=C2=A0 gist_revision=3De7630526685aa318b25a981ea5044014607f15=
21
> =C2=A0=C2=A0=C2=A0 gist_base=3Dhttps://gist.githubusercontent.com/shaos26
> =C2=A0=C2=A0=C2=A0 gist=3D$gist_base/$gist_id/raw/$gist_revision
> =C2=A0=C2=A0=C2=A0 for file in kernel-config.txt poc.c fixed-check.c make=
_image.py \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 init build_initramfs.sh run_qe=
mu.sh fix.patch; do
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 curl -fL "$gist/$file" -o "$fi=
le"
> =C2=A0=C2=A0=C2=A0 done
> =C2=A0=C2=A0=C2=A0 git clone \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> =C2=A0=C2=A0=C2=A0 cd linux
> =C2=A0=C2=A0=C2=A0 git checkout 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> =C2=A0=C2=A0=C2=A0 mkdir build
> =C2=A0=C2=A0=C2=A0 cp ../kernel-config.txt build/.config
> =C2=A0=C2=A0=C2=A0 make O=3Dbuild olddefconfig
> =C2=A0=C2=A0=C2=A0 make O=3Dbuild -j"$(nproc)" bzImage
> =C2=A0=C2=A0=C2=A0 cd ..
> =C2=A0=C2=A0=C2=A0 python3 make_image.py cycle.img cycle
> =C2=A0=C2=A0=C2=A0 python3 make_image.py control.img control
> =C2=A0=C2=A0=C2=A0 sh ./build_initramfs.sh "$PWD/rootfs" "$PWD/initramfs.=
cpio.gz"
> =C2=A0=C2=A0=C2=A0 sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 initramfs.cpio.gz cycle.img cy=
cle.log
> =C2=A0=C2=A0=C2=A0 sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 initramfs.cpio.gz control.img =
control.log
>=20
> To test the fix, run `git apply --check ../fix.patch` and `git apply
> ../fix.patch` from the Linux source directory, rebuild, then rerun
> the
> cycle image.=C2=A0 For the second-call check, build the initramfs with
> `POC_SRC=3D"$PWD/fixed-check.c"`.
>=20
> Reject an invalid record cursor before following the next leaf link:
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> =C2=A0fs/hfs/bfind.c | 5 +++++
> =C2=A01 file changed, 5 insertions(+)
>=20
> diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
> index d56e47bdc517d..c0af468651674 100644
> --- a/fs/hfs/bfind.c
> +++ b/fs/hfs/bfind.c
> @@ -211,6 +211,11 @@ int hfs_brec_goto(struct hfs_find_data *fd, int
> cnt)
> =C2=A0		fd->record -=3D cnt;
> =C2=A0	} else {
> =C2=A0		while (cnt >=3D bnode->num_recs - fd->record) {

We try to execute bnode->num_recs - fd->record already here. If the fd-
>record, bnode->num_recs, or cnt are incorrect, then we should not to
execute this check because we should have not correct condition check.
And we could have any of these values incorrect. It looks to me that we
need more precise refactoring of hfs_brec_goto().

> +			if (unlikely(fd->record >=3D bnode->num_recs))
> {
> +				res =3D -EIO;
> +				goto out;
> +			}

This check inside of the loop looks like not correct solution.

Thanks,
Slava.

> +
> =C2=A0			cnt -=3D bnode->num_recs - fd->record;
> =C2=A0			fd->record =3D 0;
> =C2=A0			idx =3D bnode->next;
