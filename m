Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657902;
	b=dMDzJAF4a88Z5Vh9II3GPkPy/ylWwCCCP/3eHL8paATl/Z1GBHI43H8oUxtC1ESsm2hA
	 JBkiO4RynX+bD495exbOSMCxCFG/fTO9w9/6agVU76JuDtvEiP1IxM32j0GTv6LGYAjDK
	 sdE0/zp0PKFRhJayL1GlzopN4zoqb5udohTmYDMiKYZj7A+pVylxaG9/oMLBSZ0XRvKra
	 G6i7s1ViQhFA+mb832ZaS9Jtfp+fdyvQWNoDrBxNRG4AQz1IJz/6iJp7sA601JFStekag
	 A2O5YgVGsgGDKcDnLBRHSPOUleZ97jySxklRqBmMWfiQDBMyPsWi8bpQLz5I5XH56Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
	b=gLK8bkwq4/OHaFJ6aNvyLYF8IowzlQ/buoPITnmwR5yxf3j3sXEK8U95AmD9uECmREvF
	 NFzk4JaCVD6I3iKSUq43HYWKztQk5oUeiLqcuDgjlJxZzsEGVz1uYRjK8u9D4TwJig75Q
	 cf/Y29+90ZPdp57vDr3ghUQHkmmqYt/0lV8+TUq1tstQZgX32s1TjBYnHbpRbOw8iUqFw
	 OsVL/xTrLTabgt+YTzlQJ85lVc99jd3PoWeO875Xkcz3n7jKfySqkj/Ea8wEUmrEdx67S
	 KwqWF4xJYUSOwAnD0Q6ASL5kFk+OBORhIy1j9WIyvpfDLKqEbfiB5s9tGuWmfGrExBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="GKTE/4x+";
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015D9606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 015D9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GKTE/4x+
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-68226988f6cso4918480d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798657901; x=1799262701; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
        b=GKTE/4x+BxkJcuYKtDiQ9opJzR3vU8F/uMdPJjiwHBkGy0K/DVv/NHIvzTdCle/F2t
         VZw66khm8BKIybwX2wx+Ly51RGD/xlgzoMKvmrzbRqS/n+FSaEDm7fu2hb8xIj4sflbJ
         4yvLdm2wmhDhPv1wKNuOPay0bDzbMtYKLzTAyW+lcA8/PM4/QqWkzUzf48w671cVM9DB
         mJcMZAIDeN1u+R3f6pjQK+9bg5MWnUY7YcfHxBpwFR6wXrym4IO2iJm258jhv+VDDL0x
         EQ/hKLAsYOp0xVtxYgWkrDNQuPRqeZercSx2bK7ysPwso/0lORp7hfq0CqyZx0Vsx2ci
         /+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657901; x=1799262701;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
        b=zQq4D3mRhoPYAihhkIWtiDGSjEabmpqwfi17RkAf9+AXjmNhF0PSacJI5wdRXChV+3
         KSLmyhhCq+2jPkv6Da0XIeUTo5Xpy7hME3MwxUUYrI9SCiqCI1aZk568XjFpYFjAPPJ+
         5m5PVdNLAJef2N3rJ2oUFeNrdCc1nWdiWSrUK6JCYAZmT8TzDxv22F7CCzKLUkFA4xs1
         n1UQse/Y3XZK4u9uiAkkhNpCT4ZxYPdypkwZ6uB+l+8O+BMM3Wc0ONQNzYKKb4Y3OsDb
         KeUgn9j2CrC8GtoiayB+5jD+i1jLX5SMe1G4d0Qb2XUWNCt/fZGedBJkQfiWcvarBhVJ
         5W6A==
X-Forwarded-Encrypted: i=1; AL+hErGtRNZ4ikItnFVo5GEGsDtQ1Pab3S7XZ3lScLlY6/dr66oFHAT8vEkegk1LiAD9GOXNSyP6jivHqueadPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZjCumUhfhW0gmogwdihTVzOjV4qfbgIC2d1V1/djLHLhUZrYq
	5b278ZwVt2jYibvivi0Atd23w0Ns4P2DxrDXgtMhdBIr1+00b2htTNasA7+ng+k1kfM=
X-Gm-Gg: AZFdTZdY8nb3Rbf4nB47Oi/NAzzPp9N1qE7D11kCQl2bSY6Oe8TTK0pY+hAMGRhdL1W
	1sVf8zCwQ0Twu7lUKzsUkCCF/zFkQWJOXHVJkhR5ouYUXAcHOi8vDNZk7ILHWLL+OC0Xeflw53e
	naMkfTILTCmJ6TFXCY+18Wyq8Tq1+3TieVtGB97X3yKRGv2kiepvOZPqfifsx4awowJYVgbjvzn
	OlQZPGYh4ZcIAR8jjVpOpdEuPNOAb9qkCeWGbprEeqm9kG3JNO3f4GUKsvH4CXXS4u2WZJbKG71
	h4onjqDz/EDVy8jT0ldaF4mMLFPHezD/4jVyp5yWmGFaoYtuIjjb/cw/OvAA2A6ad/PRSTUutp1
	/vHIztZdKLSN6PjtzATP5THUAWnmqRkhYQyHa/yf+1JuDm9i28XQw7ClBwcg0VU1jvHxm+JzpSs
	DftHPCtKM0zesuVlRtFlDFR8FWbfLeNjtLgUuXVR78cZRV/W3LCFrcxeSBjcwVXdSAAFBTIrnRH
	U/g4xcnIGCmvhxu20JE/xGkRJb8iQ+3PviLpxd4DipYGqGpx3lAVcd/5lmK7nKCkgzjWXpDr/uE
	z+Mnj/85g9C9Q9Iy3U65WWgyLu7ycDIG6R2XAG7RdAGEabNC8mY9ztT+CfDc0U270DuILqKKddc
	mg6230gHrf3D2tXYT+DvSdJha0Arc/cJ2RObr/dpYv0yuqo0fLuSCGNoibkZ4DwvQcKkD/IQQrr
	5Fcudwr/hbmY9fwT1/UR4GRSBEeMwhBYmcdFzj+Q==
X-Received: by 2002:a05:690e:c85:b0:683:869a:5bc2 with SMTP id 956f58d0204a3-683869a7238mr634145d50.103.1798657900594;
        Wed, 30 Dec 2026 11:11:40 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4277:a497:a903:152? ([2600:1700:6476:1430:4277:a497:a903:152])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm15193560d50.2.2026.12.30.11.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:11:38 -0800 (PST)
Message-ID: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: release allocated blocks when extending a file
 fails
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Davy Felipe <davyfelipe34@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 11:11:37 -0800
In-Reply-To: <20261230113823.200-1-davyfelipe34@gmail.com>
References: <20261230113823.200-1-davyfelipe34@gmail.com>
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

On Wed, 2026-12-30 at 08:38 -0300, Davy Felipe wrote:
> hfs_extend_file() reserves a clump in the volume bitmap before it
> knows
> where the new extent will be recorded. Two error paths return without
> releasing it, so the clump stays marked as used and belongs to no
> file,
> and each further attempt to extend the file leaks another one:
>=20
> =C2=A0- hfs_add_extent() returns -EIO when the offset does not match the
> end
> =C2=A0=C2=A0 of any extent in the record. Only -ENOSPC is handled, so bot=
h
> callers
> =C2=A0=C2=A0 fall through to "out" with the clump still allocated. This c=
an
> happen
> =C2=A0=C2=A0 on a corrupted volume, where the catalog record reports a ph=
ysical
> =C2=A0=C2=A0 size smaller than the extents.
>=20
> =C2=A0- On the insert_extent path, hfs_ext_write_extent() fails while
> writing
> =C2=A0=C2=A0 back the cached extent record.
>=20
> Nothing refers to the new clump in either case, so clear its bitmap
> bits
> before bailing out.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
> ---
> Hi Slava,
>=20
> thank you for the careful review and for testing it.
>=20
> Changes since v1:
> =C2=A0- also release the clump when hfs_add_extent() fails (Slava)
> =C2=A0- Fixes: now points to 2.6.12-rc2, since that case is older
> =C2=A0- add Cc: stable
> =C2=A0- new subject, as it is no longer only about writing the cached
> extent
> v1:
> https://lore.kernel.org/r/20261229135901.763-1-davyfelipe34@gmail.com
>=20
> Tested on UML on top of mainline (not for-next), with temporary
> module
> parameters forcing -EIO in the extent insert path or instead of
> hfs_add_extent(). Two files are extended in turn on a 20 MB HFS image
> and then removed. Free blocks, starting from 40305:
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 no error=C2=A0=C2=A0=C2=A0 insert erro=
r=C2=A0=C2=A0=C2=A0 add_extent error
> =C2=A0 without patch=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40001=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 39985
> =C2=A0 v1=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40001=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 39985
> =C2=A0 v2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40297=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305
>=20
> The "insert error" column does not exercise the v1 hunk, as it gives
> the
> same result with and without it. What leaks there is the second case:
> after a failed truncate, hfs_add_extent() returns -EIO by itself (74
> times in a run with only v1 applied), so it can also be reached
> without
> a corrupted image. The v1 hunk was covered by the test reported with
> v1
> (39969 without it, 40297 with it) and by yours. The 8 blocks still
> missing with v2 come from the hfs_file_truncate() problem, which this
> patch does not address.

I see the hfs_file_truncate() leak too. If every write of the extent
record fails, the files can't grow beyond the extents in the catalog
record, so hfs_extend_file() fails before it allocates anything. But
removing the files then leaks 512 blocks, with and without your patch,
and fsck.hfs reports orphaned blocks. So, it will be good to fix it
in the next patch.

>=20
> I will look at hfsplus_file_extend() in a separate patch.

Sounds great!

As far as I can see, we have pretty the same logic for HFS+ case. Could
you check that we need the same fix for HFS+ case?

>=20
> Thanks,
> Davy
>=20
> =C2=A0fs/hfs/extent.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
> index 03f8e974fda9..feb216eba744 100644
> --- a/fs/hfs/extent.c
> +++ b/fs/hfs/extent.c
> @@ -453,6 +453,8 @@ int hfs_extend_file(struct inode *inode)
> =C2=A0		} else if (res =3D=3D -ENOSPC)
> =C2=A0			goto insert_extent;
> =C2=A0	}
> +	if (res)
> +		hfs_clear_vbm_bits(sb, start, len);
> =C2=A0out:
> =C2=A0	mutex_unlock(&HFS_I(inode)->extents_lock);
> =C2=A0	if (!res) {
> @@ -468,8 +470,10 @@ int hfs_extend_file(struct inode *inode)
> =C2=A0insert_extent:
> =C2=A0	hfs_dbg("insert new extent\n");
> =C2=A0	res =3D hfs_ext_write_extent(inode);
> -	if (res)
> +	if (res) {
> +		hfs_clear_vbm_bits(sb, start, len);
> =C2=A0		goto out;
> +	}
> =C2=A0
> =C2=A0	memset(HFS_I(inode)->cached_extents, 0,
> sizeof(hfs_extent_rec));
> =C2=A0	HFS_I(inode)->cached_extents[0].block =3D cpu_to_be16(start);
>=20
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


Looks good.

I tested v2 in a KASAN/lockdep VM on top of 2c73838e66db (hfs.git
for-next), with the same test as for v1. The error is forced 5 times,
then both files are deleted. Free blocks, starting from 40305:

                       no error   ext_write error   add_extent error
  without the patch    40305      40285             40285
  v2                   40305      40305             40305

fsck.hfs says that the volume is OK in all v2 cases.

xfstests -g quick on HFS gives the same picture as with v1. So, I don't
see any new failures. KASAN and lockdep reported nothing.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
