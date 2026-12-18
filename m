Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634645;
	b=cu/KD/tPVQd0OlgBwMnxXaj5kb/oUr4NTLbXLfJqApTDAUIDzLSnk/fiVMXEJJmNQvQN
	 Sb+EhGPeUWO/Dcsm/Mmk5N8+yJcAhXhOuvPul3LQv49DddewB2GxEKRZF9QHANJOrv2MF
	 n9U6cavUcPPuYFRLM6ZCaAToHjdRT0ZBpIw/ep4Bve/bUrOT1/Zb8I871jHFOyPMeDBvB
	 fMXhn5u4FCUrN6LHuvPKsWcYkV59OoJVdgNLY1wudhGeLhb0hNc34AQ9ZRGQ6kYRAk3uq
	 FUxRA57D096STyfPPgIUPNMg0qluC1uxHE+yaqFFJijM1YM9DvEJEcfzuIzHdP37Tcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
	b=DD6x/xNaJ3isyC02ncXGU44ZRpIouMWoq8wA50n+V08lc0uRg/SfivAhsJeAgmBzj7w9
	 z0RnDQwTVqFUxM0CwvLwN/vcSH0iJGM8ra83cooV/KfMlIfxeC5ySv08yrgeqRKu/yZJK
	 UxLioNLv6khs6tgbNyQgtKjNOJijuNi9evgYksHvBgZ+0JqdEvs186Jgnf6NbYVwPpATo
	 2o3aQ0Tyi26SIV4JWBw+vxayulJLTCBjZoQ4tECPooZPpZgnjYU/ZjiOWWzSxNC4My+hm
	 7KXx62xYEksXz868PH8YGAPTboQd/x1W3ZDXsFmSro88e05RFPCRNRuRpNpUpsda7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=beFc7Eq6;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D51606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=beFc7Eq6
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7a47e4595so11486937b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797634644; x=1798239444; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
        b=beFc7Eq6rqR9lOtvsqjiYVrSxP58ty+TZGa4YEnWKALO43nUtOQinJKHzU12mQAiHI
         DB1n+1ao8dR3m8hY7UO2osLaGYgVerueRaj/w3kFyBySDXrIqf7Cix9wmMkX2c0jbXD/
         1qf33SdqqVbMZHL4X6E1EJZgr+t6fXxaB/iSRa8uMbkeNSjccRnSI3G7buFXkyB8o9QX
         FuYI81U4CMSL7DPJIhYTy5DbBSGYL8Dh24DzoZlahRgOeFmNAByOKckRbJgjUOxroBDB
         V2OxSIaJ3SjOqHU1IooCX1z0k6VZx7XHG09dREWcEf2COkDgQG5CuveaJibNMeaoeg+u
         z+ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634644; x=1798239444;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Eoq5MDJCgXlD+rLN2Z3YJUnB9y8gjCTa+o7FG3A8z2w=;
        b=YhcMCQP2eox+Te0UlkE0nUHkt3w0HcEuIrQcDtADnpymtGTq66HfL4rzfKnS707qlF
         da+y1QGs1aVoAtVBJFFb71FAFFhovwOMPMJCNV6n8wmK6JQ+YRzJSQbkVU8Cy5PEZBgF
         ldBSd3T1Ej+g2b9fKp91WJiHgZzrjQbHXrxZfrbMafmOe/8mmWurVWc516eobtBe+dz3
         vgMWIHAPo0wBXRi5/P6Y1IyBS1NeTmVeM5QaJ32vlQZc+v2fUCThZOBSErcL/tX09Ezo
         LUGFGSkv7rRjZiQhaBcLUNG96+WNRNPNeprSHmKMnMqOhT5bX/8tlp7PT68qrSomNRKP
         QnxQ==
X-Forwarded-Encrypted: i=1; AL+hErFB6BLufygPIUhf+LKuPXC9y/dy8yzrbKRe0BiIx/kcWHfVMVVdeEmvISzUHnmsMpc2MMWZVZt8ap0X2bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsgKqJsMTt43MvCd2pEEHLVQeSCYtWdRgZ6C6rLWE7TPyHGhfO
	XuXAh7WwdP53LS6CTNoS8C6RH0nRPC8Rhxew2/FjzUIZWck3qEdkUds+Ybau7BUZSS5MmhtRTgD
	yule2PmU=
X-Gm-Gg: AZFdTZdzfB2hCPkRqYnyjqQh0CgqwNZPAZVHeMLWwFLEbIlQ1qPsMD72THPVOP+i72G
	1GOjAb8xklh1ISSrB+QO3ZvcqTh/B9kEgCr2P9S0e+HsJ8jOsYETLaEn+IKtPxKRonD6++jay2z
	JS/1CJrNfXR7dVUiZg5ike1mq2BdE3f5TmY/YXtsiXT6FxM+kQxxlbrUsAm1UtefinSCm1jpi3C
	oQViNqT1ybuSeOFYIfJeH06lOR/d5XeYp4W1MmP7jIqT61TRSPkJWZLc3nCgzyUf/qGrJsuoQ2S
	dxaVo5XFWAqFfAdQBfI8CSynZmQgX0vYcrmtLe0fKY5X1IIPdY7NKJbFaNTIQRTgSjuw9h3K8HD
	Udl1JTLKOLYmGu6+EBCWGH83x5y0jWR4N7lckBgUMPokqk3VV3Wqg2/IGLZ+ULGJSdSvcifFb5i
	XUz+ZVDoAqngUn8cBRcQYUXtRw7VzSvS/whYgcVzjdiRyQfsOQd3VqIe431ZITLcpjQWdu26fes
	ptpnJcFGuT6Z8cZgg7A6+A/X4Nj+00jfAQ1x0X7ry7hA97c9RVnLosAPhDIdl8R9fHywDm5hs81
	A7gAJMjl6F4SH7zzHbm5sD9hmc2eyyJTK9z3l2xtiTNHV3xFygxSMdXlC85I9WsAUh6G5v9n+Ri
	U0Fqj3iTblVkCLOdC1yE3ZzcnxSUZpAMIZfbmikqst8uuoPC2pBrV+uc5Vnsl/EZ4JvAbF8z2tb
	uZzm23ZzR4ne51CTKvjYm9t27MAigbdruvoqc=
X-Received: by 2002:a05:690c:f09:b0:8b7:f009:2560 with SMTP id 00721157ae682-8b8e341f1b0mr564017b3.24.1797634644307;
        Fri, 18 Dec 2026 14:57:24 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31eeb5bsm987337b3.41.2026.12.18.14.57.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:57:23 -0800 (PST)
Message-ID: <501e9e131eb8b3ddf2f6539f707d4b414b0dee3d.camel@dubeyko.com>
Subject: Re: [PATCH 0/2] hfs/hfsplus: update the index key after inserting
 the smallest key
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, Sergei Antonov <saproj@gmail.com>, Hin-Tak Leung
	 <htl10@users.sourceforge.net>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 14:57:22 -0800
In-Reply-To: <179746709772.4070357.12365738004690428673@skku.edu>
References: <cover.1797302738.git.kyuwon.cho@skku.edu>
	 <c031d8db2888a85b08e6f386c4d2f86aa63d882f.camel@dubeyko.com>
	 <179746709772.4070357.12365738004690428673@skku.edu>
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

On Thu, 2026-12-17 at 09:24 +0900, Kyuwon Cho wrote:
> Hi Slava,
>=20
> On Wed, 2026-12-16 at 15:48 -0800, Viacheslav Dubeyko wrote:
> > Could you please explain for every patch the simple use-case
> > (reproduction path) that can show what is going wrong? I am trying
> > to
> > follow to the long explanation but I still don't see the issue. If
> > you
> > can simply explain how the issue can be reproduced by a simple
> > command
> > sequence, then it will be much more clear.
>=20
> The sequences below need only coreutils, hfsprogs (mkfs.hfsplus,
> fsck.hfsplus) and, for the xattr case, attr. Run them as root in an
> empty directory. The volumes come from mkfs and see only ordinary
> writes; nothing is crafted.
>=20
> Patch 1 (hfsplus)
>=20
> Files B and C get 600 extents each, so the extents overflow tree has
> an
> index node above several leaves. After a remount, file A, created
> first
> and so with the smallest CNID, gets its first overflow extent record.
> That key sorts before every key in the tree, so it goes to the start
> of
> the first leaf, but the index key above that leaf is not updated, and
> later lookups of the record fail. The remount matters: the driver
> knows
> the parent of a leaf only after a lookup has gone through that leaf,
> and right after mount none has.
>=20
> =C2=A0 ap() { dd if=3D/dev/zero of=3D/mnt/hfs/$1 bs=3D64k count=3D1 oflag=
=3Dappend
> conv=3Dnotrunc status=3Dnone; }
> =C2=A0 truncate -s 256M hfsplus.img
> =C2=A0 mkfs.hfsplus hfsplus.img=C2=A0=C2=A0=C2=A0 # its data clump size i=
s 64k
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A
> =C2=A0 for i in $(seq 600); do ap B; ap C; done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfsplus.img
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 for i in $(seq 10); do ap A || echo "append $i to A failed"; ap C;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfsplus.img
> =C2=A0 mount -t hfsplus -o loop hfsplus.img /mnt/hfs
> =C2=A0 cat /mnt/hfs/A > /dev/null
> =C2=A0 umount /mnt/hfs

It is very, very, very complicated explanation. Nobody can follow to
this. I am sure that it should be availabe really simple reproduction
way. I cannot review the patch without understanding the use-case.
Please, please, please, prepare very simple explanation the issue
reproduction. What is the real driver of the issue? It looks like
you've found the issue by case and you don't understand the nature of
the issue.

Thanks,
Slava.

>=20
> The first fsck reports "The volume untitled appears to be OK".
> Appends
> 1-8 to A fit in its catalog record, append 9 adds the first overflow
> record, and append 10 has to find it. Without the patch:
>=20
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 10 to A failed
> =C2=A0 ...
> =C2=A0 ** Checking extents overflow file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Invalid index key
> =C2=A0 (3, 1)
> =C2=A0 ** The volume untitled was found corrupt and needs to be repaired.
> =C2=A0 cat: /mnt/hfs/A: Input/output error
>=20
> With the patch, all ten appends succeed, the second fsck reports the
> volume OK, and cat reads A.
>=20
> The attributes tree has the same problem. Here B gets 1000 xattrs,
> and
> after a remount A gets its first ones:
>=20
> =C2=A0 truncate -s 256M xattr.img
> =C2=A0 mkfs.hfsplus xattr.img
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop xattr.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A /mnt/hfs/B
> =C2=A0 for i in $(seq 1000); do setfattr -n user.b$i -v $i /mnt/hfs/B;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 mount -t hfsplus -o loop xattr.img /mnt/hfs
> =C2=A0 for i in 1 2 3 4; do setfattr -n user.a$i -v $i /mnt/hfs/A; done
> =C2=A0 getfattr -d /mnt/hfs/A
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f xattr.img
>=20
> Without the patch, every setfattr returns 0 but getfattr prints
> nothing, and fsck reports:
>=20
> =C2=A0 ** Checking extended attributes file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Keys out of order
> =C2=A0 (8, 1)
>=20
> With the patch, getfattr lists user.a1 to user.a4 and fsck reports
> the
> volume OK.
>=20
> Patch 2 (hfs)
>=20
> The same extents case on HFS. mkfs.hfsplus -h makes an HFS volume; on
> 64M its data clump size is 6k. An HFS catalog record holds 3 extents,
> so append 4 adds A's first overflow record and appends 5 and 6 fail.
>=20
> =C2=A0 ap() { dd if=3D/dev/zero of=3D/mnt/hfs/$1 bs=3D6k count=3D1 oflag=
=3Dappend
> conv=3Dnotrunc status=3Dnone; }
> =C2=A0 truncate -s 64M hfs.img
> =C2=A0 mkfs.hfsplus -h hfs.img
> =C2=A0 mkdir -p /mnt/hfs
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 touch /mnt/hfs/A
> =C2=A0 for i in $(seq 200); do ap B; ap C; done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfs.img
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 for i in $(seq 6); do ap A || echo "append $i to A failed"; ap C;
> done
> =C2=A0 umount /mnt/hfs
> =C2=A0 fsck.hfsplus -n -f hfs.img
> =C2=A0 mount -t hfs -o loop hfs.img /mnt/hfs
> =C2=A0 cat /mnt/hfs/A > /dev/null
> =C2=A0 umount /mnt/hfs
>=20
> The first fsck reports the volume OK. Without the patch:
>=20
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 5 to A failed
> =C2=A0 dd: error writing '/mnt/hfs/A': No such file or directory
> =C2=A0 append 6 to A failed
> =C2=A0 ...
> =C2=A0 ** Checking extents overflow file.
> =C2=A0=C2=A0=C2=A0=C2=A0 Invalid index key
> =C2=A0 (3, 1)
> =C2=A0 ** The volume untitled was found corrupt and needs to be repaired.
> =C2=A0 cat: /mnt/hfs/A: Input/output error
>=20
> With the patch, all six appends succeed, fsck reports the volume OK,
> and cat reads A.
>=20
> I ran these on the hfs for-next base of the series (6ff40fdfc7e4) and
> on
> mainline (741be8d29b7e) with the outputs above, and on for-next with
> the series applied, where all three are clean.
>=20
> Kyuwon
