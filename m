Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654554;
	b=uyOrkN9D8jPBOQ5LTSLqa3sqH9Taq1b5GbRq5FIJbozjClTmoryq1/AKW1IxtQ6sPuEi
	 +88dQRoHpPocgI51ev1ICJu6Fb6TRh3bre7RtbyGP7Nqdf5kWanaaP2CMy09cul7mJxa4
	 QfaQCH5sHOgSeAxKYpZYyqTMOtS1TjKBrEA7+BhFksX1WTlWWxzCVVCujAfxOwr3Oow5r
	 YnWADzkMxXOydqmCPKCBy4wgXo/fQyYBnS8tShSZ7HbVAWUd0TtBuFJfoLfKBn7udcwqm
	 nx/P6mGsmLLDY0fllvSdb/a5PiDQI7kKwLmxxr7VmuI2uteFH7dvHXLoe4gSPNA9D0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
	b=uSk6bg3n3zGKhF0vm4PAMdKN0sKSDO9LMdezDxKW5l7YTyc4NDn9VG3yjjC6suEkdPVz
	 PWVkLLLnJTizM5bbUlWPE6AECMIFxWzNEXfsBk4eGr6dRHyDQzrrN+Nxx2xhNqzftjUSB
	 cGKrr8LzrkHH3VME2KZrfTKhFq6RPWs0dLe3kjyvyvmkKyMdoSXimoWqg+diKXCtdHn5/
	 hIc0b3PsDKP2duI5fApoPBdvkuGEgT5H92CNauAar4mo4y+4fX2qhC6a11KLSbMMQKFP4
	 k55FRwDz7ByDv7ke8VtItyhl+14BJhLooYZcTs/SC7OX27CQl+/HCrAKM1KREyo0AzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RrvVUCtD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8540606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8540606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=RrvVUCtD
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so7089519a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:42:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654552; cv=none;
        d=google.com; s=arc-20260327;
        b=qRpXPO6abboiS/KC2/Lc65GaazAcsiGhaAC/8RO64++o6b42mag7dgDWiLwprR+vdn
         IpGVY7NHZDoEr8++aSSzwdmt+sEPG6NPTuPWDx330Y4wvIqDInN5NH1NH6jiv5+53CjG
         FDlaP19Sov66SxRMI1WCf/c/NiX2Lc0Q/xVP/ovN8//0uRa37IuqgQxaxKMsDOyQZ834
         qLS0/Kgv6eLvDve9BH+qbnYR/9PVchXGYLJwlmcbUVxahgZb5TE6gIuIz1XK6sq7O/Fu
         RtnEi0rUDL17Ly2X8mPRAAwiLihQxurJ57ps5Gwkvn3+uMJDAQ2V3cSCVTUTVtrK6Hpj
         3CXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        fh=eOp3QIzxqH1uXBifTzcMRgfWhLmNoiZA1nJZQK5BGko=;
        b=BUCu5ioRuMkaTovctSGvTyhdEaqCEqcvB696M5KqxHHcKm7L2DE9hXkyNWtDobQrT4
         hgu3MEu8YfctVscQgPbxJfw4piU8oj9ey1e/jW8tckdEP/aeNvBZx9Qtjs1sz0P1rW+v
         yRITPOq8gVqyyZb75MBdSAX1kNucqG6Td8+y85Wb/uoVhas816L6mW+N69+D4WwGkHCm
         Xv0iSZC+6KGWBkHfXcLEUEbZl60csflreGkJ6bDPFhWfEXzdufYMnyTXdxpThMMxVV0A
         17RjT4ElSYkyDlEz4fzyRwlgoCbU4KDXIHsjFNWr51wYZ/Lw/DvqBl6nMwJxBXbG/PoS
         1l6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796654552; x=1797259352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        b=RrvVUCtDJBzrUawMmaiZxu+uaM1TTOuM14/m29A+Yj7TWAA1o7T7S09+tMvPyl7LR+
         Yp/us7Tr4+oTq4vUzuKcb/r6vzXue8fFUW6abIu5FhN/3EXx2WjmlJ1jKy0A/xmtDAR0
         Ru/+IRuD2Qv63P2KLZLsB4biLcsJxcwEMg4sw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654552; x=1797259352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLA1OPIvUOyFUR3sK+uLFBKKRYxho9PlWCo6gzDDqKY=;
        b=gOXHjC/Z/le2fcS10m+RDHix/HDbe6N7cVe2h0GdCl+bE05dv3ow0MEcLInjMzVSs8
         OyZRoKMxYVVZ6H/nm4HJrLE9vaDKykeR/6qZVYBQyWfOppAi0rzCU555svPMRAX5mziI
         8FSP9zWpP63lSn03mTcWL4AFuWOhIMLFBel+4a5BC3dMaTkt4ihvEt9ntWLDxTCaehsm
         HfYl1siURDYC4o/939oVxzy3E/9JKx+DMCPZ1QPujOCSHxVB7+vukk8LDvdwIoWhfzPP
         kga0oBUtiosj2MM87EEggW9j/sRvW2XPCxWSz3jkfUw9NKlGMLbmkBLsqBMpdeW5oWMr
         CRIQ==
X-Gm-Message-State: AB4q+uFWtav4jeiuK+Bz8lCWluML4UdwMTxtqvfxWXy5HoB4hE/ghX+H
	xp6rb2AkGSvJqezGOKWLXdvPWaVDbSwD4Pg2f8oPhfkPl+1U5dMlOFlxnaSo2nWIqPO2nrX64Kc
	gQQ+2Uy2JFQjVVuiAKmtYAMCgzw1BR+0YlFxOuo66q+M4kYIYArsY+sUkCXqM
X-Gm-Gg: AZFdTZfAMY/Jwl5rTwh3652GTTIyEB4tYwisxRGtaWnpR23Ksxbq84nynTq9qCXetOu
	c6iKLFL8gsBKPz69mdDkCDU+jNzeFQdzWfP/p0tT+T/3d2eWS2gThSkAkr7y0FO9fEj5sWKCArP
	xnnQqGWdqYTrM7eghZVn7Zeg4lXAM0k1tX5crVR7+qoWzFyoxHSU/8PGFF9WhJiinBVqwB7xXi2
	baBk7tDd9aKlP94+E6ZgHY//q4XwIuou11D926xaSdOiuCBOmSb4elpZ14NXDJHJVmRa0e/ZuUH
	6YdY+PlwazO5PzhtGBpPzz2l6HYVBzYeTvoTqmU9+8zyFSV0eJRhTYoewHNBm2VfWLp/u33/7ps
	2SnyWRVoM/OudTXq1saDr1YNtcb/0i07yOlswL8eL0iPa/g/JOzZEd+Hvii7JsBy5xtB7G7RCxg
	s4p4nE2MlEylBS5DlsCY8+nwlCJlK5yJcU98FS4BY8oRDnOK/VUj9olWUo
X-Received: by 2002:a05:6402:94a:b0:6bb:1279:574c with SMTP id
 4fb4d7f45d1cf-6bc9c692784mr5734428a12.11.1796654552150; Mon, 07 Dec 2026
 06:42:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207143019.2691260-1-piyus@iiitd.ac.in>
In-Reply-To: <20261207143019.2691260-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 20:12:19 +0530
X-Gm-Features: Aa3M54qsfWzHjk86CKVPy--rixIx1miydCE7W0IZPTcTEo0R0OsKRNwG2A1FPB0
Message-ID: <CADq=QSxbMTk1bMaPE75y2GCDmkSfxk_fapTYSgo_BD2oN_Hsow@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: stop ni_query_ads() at a short copy to user space
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Withdrawing this patch because another patch that fixes the same
problem is available. Sorry for spamming.

Best,
Piyus

On Mon, Dec 7, 2026 at 8:00=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> Reading "file:query_streams" returns the names of the file's streams
> through ni_query_ads().  When copy_to_iter() copies less than asked,
> because the user buffer faults, the loop still advances vbo by the
> whole name while *pos moves only by what was copied.  For the next
> stream off =3D *pos - vbo is negative, and the name is copied from before
> the start of buf.  No crafted image is needed: a read(2) of
> file:query_streams into a buffer that faults part way, on a file with
> two streams, does it:
>
>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter+0x292/0xf10
>   Read of size 74 at addr ffff888022bb5ffd by task h/9449
>    _copy_to_iter (lib/iov_iter.c:197)
>    ni_query_ads (include/linux/uio.h:228 fs/ntfs3/frecord.c:3438)
>    ntfs_file_read_iter (fs/ntfs3/file.c:851)
>    vfs_read (fs/read_write.c:554)
>    ksys_read (fs/read_write.c:696)
>
> There 2 of the 5 bytes of "aaaa\n" were copied, so the next copy
> started 3 bytes before buf.  With hardened_usercopy=3D1 the same read
> hits the BUG() in usercopy_abort() instead.
>
> Stop at a short copy and return what was copied, or -EFAULT if
> nothing was, as other read paths do.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data st=
reams")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003 (fs/ntfs3 identical to mainline
> c3500c5ef648; the patch also applies to next-20261204): the read above
> reported 15 of 15 times before, 0 of 15 after.  A read into a buffer
> that faults at its first byte now returns -EFAULT instead of 0; a read
> into a normal buffer returns the same list.  Reproducer available on
> request.
>
>  fs/ntfs3/frecord.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
> index 16ac847de48d..d9dd05aba4bd 100644
> --- a/fs/ntfs3/frecord.c
> +++ b/fs/ntfs3/frecord.c
> @@ -3438,6 +3438,7 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t =
*pos, struct iov_iter *iter)
>                         done =3D copy_to_iter(Add2Ptr(buf, off), min(used=
, bytes),
>                                             iter);
>                 } else {
> +                       used =3D 0;
>                         done =3D 0;
>                 }
>
> @@ -3445,6 +3446,12 @@ ssize_t ni_query_ads(struct ntfs_inode *ni, loff_t=
 *pos, struct iov_iter *iter)
>                 *pos +=3D done;
>                 if (done >=3D bytes)
>                         break;
> +               if (done < used) {
> +                       /* Short copy: *pos is now behind vbo + err. */
> +                       if (!ret)
> +                               ret =3D -EFAULT;
> +                       break;
> +               }
>                 bytes -=3D done;
>                 vbo +=3D err;
>         }
> --
> 2.34.1
>
