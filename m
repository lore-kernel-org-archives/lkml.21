Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323017;
	b=cfAap6HmZvduR73iueRaftT8hnF84tD1x2jp7KW9JfsomXBfMZ7F/2uX9mXPk8UWo+xm
	 yArqtznYrEcLqBkaqjNsGgpDUed8GPbaKbovLdvq84OCEl3IFy7FiuqFMAGrBDiRrq+PO
	 VuvqaNcFyaKe/YKaXxcG1CMm/HBzacw/xkqyMaBFSJstRKl9m6/ohYHUJN6ur1ytOSTNJ
	 dKvnAeFPUZ3EGE2+OxO14kGI7TTkXX3lpA5/FxK/Cw1cVVSnp0rwhanLL3crSHaKSH+ra
	 YeZYX+Xlwh86yLf6vYe30rkzQj/PVlNjVUuEiTtnwvemphIzP1Oo6DAjGrIH+os8q0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
	b=h4YAOX6IEHMaGm2fcer/IMn25p10jUOqPkHbG4/HSmO9QdlAIvNnhXMpJizW/BUmk+GL
	 MZz36QBjJ4mCvCb8osBoh0U4Kdak/2DWcteh4Jw5zkZiRaUN1qmTTAPT7d+4wTobFpSDP
	 Kjrn6WycWprYY0gscPwv97ht0TteuUirv2JFSXr+ac0VbjYjM6ifIUfjLMfmPywgNeBKi
	 Ub2WPIU8oAtSHa9D5yo+RNszKLQt+3Jas8BK+IKNS/GithdBXErJ0PSj3ut36192TT7J6
	 Tfcm3r1oQAieAnjg5hs8A1E/ki/43gRJmE4BNt6+VuKagpB3ywNRsHvjq92EeqN0OCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtxfKjEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BA7606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtxfKjEI
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7aab0c1d0so80977b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797323016; cv=none;
        d=google.com; s=arc-20260327;
        b=d0ocu/75C47De3QHm51wTnUEwn6ftaLrqeDftLxR7wyZydNq6ehj2p53uIhdp2RsS2
         O01vP1FrHz6ljkrJcSqPCNMfrGXTA05SP+da0T0ViZOBSQxCcE5fu9lQhbNe191UaRik
         ity8pHGjOgQdHL9h1zZO1qnFuCfKMUsgR3Xf1HWre1QIppw8O7PQ03u8xsq9sB4nkamG
         zrjNXqLE2AWHLBjETpstXhHQ8bhG3OQwdniUpTM1meUBjg2PbortNjPvQcHSQDDCEfCY
         hAbZZ2L+Z1PMZ8aqcT6O7coMv5nXAtDQ74xps5e/VOz4lo3pzCWIF4dVD0w1GIjktLv+
         jzVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        fh=ZzWfTLMlYCpXdO/qvt/pKJMKzUtKQK5NdB/mkkDMLOU=;
        b=csgUHNtv1sPHfIxwNc1DM0F9zU4KhiqkMMm/Y5e1hWyUMm0Amr/uILw15deKDF5iPh
         smNaOpKnZhAUJ7Vt2WpIm+MmZSwbe0wn1vFrLa2q+daxDBrREn541Qr4x82uq01Gf/7f
         oLQMzwmnBBYPzzJZ3MsSMeIFJ6zTX+QjLkANywJy6Nv6wEv/TVFFJUE3U3L+I33pGBSv
         z2csN4DLfMKJLOyGdQ99lapnxzYMfKBeTfv3Ee1/USUxQi6UUmQeNhJwB+bkWIeXG+vG
         QGmVq+gUAB4b1GpRtH0A/dh9G2j8xH9k1lPyN6ekCZT9M4zkKbORZrEqELdxn50ULLYI
         kmrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323016; x=1797927816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        b=JtxfKjEIJ0Ci0yb3E3vvYo+s8ha3nsJx+5y7SXn1FQYalcYGDlzuK0tPHfHSS4Z/w4
         cfof+BuDmKGY9cEOESEz9JVvdWymXXd5UOVlhNDb1PWzt1iEopYx+4M2iBieio6xesP+
         bXzK/vmbrFsKpOtnbljZgE/kuwPm5wgUgaaHQF2J5XbQCNZoGtD4ttpmOu02gsKdqJ/D
         FPNKABSQ7pIluXHqZXDdLVTp7FWzcuFUo4Op0N7bzaxULJ+pDtPdWdP5qPHkhNGsB2ae
         mOrBQvFMojf53mrzm9i+xuvfZvs/ndqjRCfqnRMYfKt06T/7z5awnofebVURV/MdaveE
         opfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323016; x=1797927816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fq06cOmJQXO1755hpPcDPFtsNXE9k8Rk9bGwy3W4AY=;
        b=T41ZbwvG6jFnN259P6sqcq4hqrPsXU9s81xTAkbbKDxaIf11NZZLv+x/yOlsuctdkH
         frUHTgBz+5u02Mob9KRC39AXEiqOGyNgr2DgL2u9A56DX/4kr22IklMcXTOSoGUA15iy
         KIv/11ZFr1g7OdcNvY+KyE4OzVS+vnm3bxBe/bpOjhRb0GqQCoIOBYfYtprqaBxmisro
         6/f5k3RsNJ+DFfM6IjN/WulZDWCSuuCPKu9H8nbVNgUw13V10kLG4YE676WjbQJ+5o79
         MhJEvIH9A+ba6U+jq1usDgqwoE8cyFYxCqo5hkc6DSL6wwmUj3phvqRpQQQywkG9VNKq
         q9SQ==
X-Forwarded-Encrypted: i=1; AL+hErEfm90nt7Mk00udXyRcLHWkwpO+g5BWgb1YhJmepCjzK+28bAjvRL5axje6zmy3us/FKAplwspeA3BRBpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElnoPsuDUiFTrJ0CcfbcTFhuvF1WV/pa3PFAN2actA6aRFkfLy
	jinGiPpPIryNfNJAguMjeq3dsjRqQ+21RjWEc58o5An4WS3Y3s6MXtlwkGvn1Us4va5M3MSUnF1
	Ezy+0tsGdZOEsIfhu+ouqlTkRAzC+e+M=
X-Gm-Gg: AZFdTZcZj2DX+esSjC3VkNKxOFnv1cxNmRVgPv0GHjMS8XFTS9EJIJf3BXzEDO83Uck
	4SPItrQ9eBNXBtCl0a6kx04+Xm3im95Mfa4p+xRQWU+CbDPnoP30z38La77bOdCFqByE2/+fIe+
	mNzMWUq9P23Dya69NfOaksvObU6SnX4fbFb1YHidQWAUqeWq8kejMVWnXPBpCSmLuhXt9Ofp1BT
	Vsq2iAjBEz8DAC8oWUqWmFST6ZRQPzu6eWNcvxpu9yKvgihzPMvebdp/AwCJ2lH7O4B/OzYommi
	ozyk7YUfyziSSMsK5p1wBwF/JFF6YIV+zjDDMA8JcVC017pohUWyhkcqEzi1FCOIJg40nhsN+Sp
	d4DbA5AEbNlF1LFN1d7QRJ9z/Vi158V+VYeuWzpc=
X-Received: by 2002:a05:690c:8001:10b0:8b6:f56c:d548 with SMTP id
 00721157ae682-8b7a549327fmr8890177b3.1.1797323015697; Tue, 15 Dec 2026
 00:23:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215050512.547015-1-hyc.lee@gmail.com>
In-Reply-To: <20261215050512.547015-1-hyc.lee@gmail.com>
From: CharSyam <charsyam@gmail.com>
Date: Tue, 15 Dec 2026 17:23:24 +0900
X-Gm-Features: Aa3M54rshoH-_ak4N0qqZES7y3TOqt6sr9dgkyEQVW2WJDGKENheamFc7VabCz4
Message-ID: <CAMrLSE55X1S_wU1oa-iRGVwQoMZVyP_DupTz=zthcr4o2OStow@mail.gmail.com>
Subject: Re: [PATCH] ntfs: require the root inode to be a directory
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee.gemini@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cheol.lee@lge.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hyunchul,

I tested this patch by itself on b327e561ac1e using an x86_64 QEMU/KVM
kernel with KASAN, UBSAN, and lockdep enabled. A normal NTFS image
mounted successfully.

I also tested two corrupted images: one with the directory flag cleared
in the FILE_root MFT record, and one with FILE_root replaced by a valid
regular-file record. Both were rejected on mount.

For the regular-file case, the unpatched kernel attempted the directory
lookup before failing:

    ntfs_lookup_inode_by_name(): Index root attribute missing in
directory inode 0x5.
    check_windows_hibernation_status(): Failed to find inode number
for hiberfil.sys.

With this patch, the same image failed before that lookup:

    load_system_files(): Failed to load root directory.

I saw no KASAN, UBSAN, or lockdep reports. This confirms that the patch
rejects a non-directory root inode before using it for a lookup. My
corrupted image did not reproduce the crash in the Sashiko report on the
unpatched kernel, so this test does not establish that the reported
crash is fixed.

I found no issue with the patch in this review.

Tested-by: Daemyung Kang <charsyam@gmail.com>

Thanks,
Daemyung

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 2:05, =
Hyunchul Lee <hyc.lee@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> During mount, load_system_files() uses the root inode to look up
> hiberfil.sys. A successful ntfs_iget() does not guarantee that
> FILE_root is a directory.
>
> Check the root inode mode before the first lookup, as we already do
> for $Extend. The existing error path drops the inode reference and
> fails the mount if the type is wrong.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Closes: https://sashiko.dev/#/bug/linux-c99fd534-dc40-4d03-8dfe-0d19b8854=
2e7
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>  fs/ntfs/super.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c70..1e60d68e376d 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c
> @@ -1902,7 +1902,8 @@ static int load_system_files(struct ntfs_volume *vo=
l)
>         kvfree(rp);
>         /* Get the root directory inode so we can do path lookups. */
>         vol->root_ino =3D ntfs_iget(sb, FILE_root);
> -       if (IS_ERR(vol->root_ino)) {
> +       if (IS_ERR(vol->root_ino) ||
> +           !S_ISDIR(vol->root_ino->i_mode)) {
>                 if (!IS_ERR(vol->root_ino))
>                         iput(vol->root_ino);
>                 ntfs_error(sb, "Failed to load root directory.");
> --
> 2.43.0
>
>
