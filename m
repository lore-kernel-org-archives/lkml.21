Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796411344;
	b=1LuncjWcvyY3T6ktx6t0RwChRjWRLMPI3QhdVM5vRvnNeKuSd1hajZCuIyLwKVAa5DrR
	 OLYVafWrvvzRxxfq2DBltK+eIpGiFDF+epry5bNMqfDCoQg3qJqtvODNIykZzwE51qGNK
	 Ms6PWvX7PjDyNP514Nx3emJw5umHp+13lkTYVB2ukfSyIFMFkFiJX+GWAPNxuoGHy6UHZ
	 HhPz7NVnfNyoiUp67/9YNkD1Mx561W8fe31HZfMYaxa477oKKEXvMQPlc+sQ15V9oE21R
	 zXXxyTGMv3tVPWCV7EgQQqZmUOSODD+lfoDVWkguqdikLUubehq5NnDsg9wDhAXvIIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
	b=XlXwZSqmY0BnBRC18QGAEAPWwVJkeShhA8DQXs2b0lsylwmxYLDs5thDtXxc+XjpqKHg
	 inxnwXHXWGztAwwt4KhDtG+AWz+saVtpwK2JD0QuvpaZSa1kMEBH9RXqyqH2+xN1QHf2B
	 kBSIvQjWvtTmKcSqAwDFyGaZgE/rovNSUOpuAkHscos0Lv5RsHXXuU2PnQ4SZXszizJ8L
	 UkNKqRRshlCsZx0m5YVtm77MdgL53VpNhum3xcAOQD6pOJJCkOHxneRjzkIE4J+ZJ6zpZ
	 cGZl1MRDm1sdUyo6G0Dn0DXD4sxAeCPk/O04DBoVqNDBOt72jKtbEsmwKWYHwKnO6FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPx9fr8t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382CF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pPx9fr8t
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b00e7fa033so1359031fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796411342; cv=none;
        d=google.com; s=arc-20260327;
        b=VR6jaUqwIIe+agf6tv923iqcUjAVuUQdMNWynIqOP+Cje4FHURIgm9BpVOH2A3NG0N
         s37c3IMyoB/NXZyhe/up2oHWHp5kJnAxmzBu002hVYramVHeSjKZXMTknvchMr9zSP+c
         EEHvrA2gO/e/u5VQ+tsSU2HdnLSZgR4VZjUHqoWHbnMLNFoumdQRcz4Vl/OVHGOoqk4K
         oIJkZzYrff609Nv13KERbr8F105bE6Ew6wG5AVbvbTm1oycxOFYqPLBx23LbsDTIbqkk
         XSPn33wD5TAMdbSGA/OH9FvE3ZjPYqbLHzt3N2CJU6FCx9zqdbyGvN2vSyyHpilFW8xH
         iDCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
        fh=KnfdmPGLONdE4UNF3AKgzS2qQAG2kPcrVqw00KooUgA=;
        b=C9rvrHIMqct13tybWXfME7qHgRHPM/ohBSrJgTBbH+HVoilihHxLCnUblmujUV5Yrs
         QtehArowBZ0MO+FvWQ8gK6KgmgQ+fF2qqeRkYu5kPw5M6GxMLqyk++1WJwoRRdV4tPZJ
         szSqVzbEJ6qKMsDs+l82hf8RsTxD63ElTM9InFcue8wRJR2/W366T0zRNetJRUxMy1HA
         4OZgUeyz4XLQb0EOANd66BC5LZff1Q1eJXuOv7sCX1bWCVBNvJ6OCEt+d+UR9ZdGYWtP
         pNLjAqgzJ/PffYIfM2Hfx1Ta5Fzajm5pO8B6gIB3etmYlsJ9+ojMlLvMFQaIa1vs/DLX
         i2Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411342; x=1797016142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
        b=pPx9fr8t+vbwi7bHwx35apX4uKjvRs4OJMVuO+Cz6xPRrmeru+9Y41Gr/AcHC2GWZq
         /eY8xFwWOyxSuvytwif7SxpMdp3yGMiyxShmb91FdwgOFBTlyWnGqRGY57mYuZgr0Qvc
         HR/wACezn3d9YH1x8Ecf2lnJnUwGiMTb1s76ErlxfBSaUG4xarTqtd1BzwtmZi6Btdwb
         ITFhmoU2mQT5pd3nvta4V5dkV95K9DOSxfH4BcVnRLkqn/YXULl0AcrIinBU7TzpN8KJ
         E2fqn/C/NJwkJYHoLYHifS5u84zyFhmdSdKk0a0QoteJNAT5UTPFW3gVyH8imYkKUe58
         4CcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411342; x=1797016142;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWA6c8vv2uPFq6ySMfJiQVZnmu+HYHKu25dn0j4JTJU=;
        b=DNqCQgv3UC77DzrHp3Cdq+DrBRCCsCqqcY1sbwjq8Zux7rHOICOorWRR7CSBT2PBdM
         KyPUlRLdhB37l//M/RSCpD/FaJ4JDYeY68OWZH9kkp+E8aiw7g5J6HpNSdZiD4T0jdnC
         ZikIhCnTapyWwaZu32JeVqL0yFhNeHkyGTtdmwDHbO6YjjePfSMqqkpgbV75/RYaTKvg
         3q0zO8nPHRnv821fRKuiU7ENQVrf0zzwxGqQVfGFZQZAE5eAVlOGQscfvmUT21X7QvKf
         TJEJ1MTkNfP/3If/I9qkZnLXII8mpfDqSl5p2JCVVyJoZYuFhlSAlfoAj+R1/3aKWT3W
         RFww==
X-Forwarded-Encrypted: i=1; AL+hErESRPpfXq5V2DWY1/WbicKmt93bRdCvDylFbwf0ej7MxdyUis0pmuYbOcq77Hw0mvU3QYgQsa90W9OkKXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G9OFgVwRSduA4+39PueKHumSe/UM4tHNAeTi0YIjVXxumx7th
	OfzVINR+U3ZfDzT0oGPjkJ/zyLwccrCkVe+ICmdRu25Vd3bLI3Lw7iUrVh/EMVnU3k72cc9cDy7
	GZ0Kx4FRntNcbhw7h9XuBaBZwVjsxPpA=
X-Gm-Gg: AZFdTZfEfCmkuDhWzmOSbHKqeC6FE/+7WVp232TDEByPlUoGapr3upYxo8X3ckVIey3
	/DvVn9Y0/9n9/OHiSpQfTnpk/JdQRExBbq3+xgUMmAzqAkS9FSbBewIwMVRMTk3F3NsAbYssh7u
	KxlRib0fizm4iBimd/qNYZooZvvkF9EJ2egmEGjRGXfHQ3XORX8iRkSiVlPCQ0FvejruTjyUlrG
	JzsrReO8TjBa9UawLIRQDwMMLJkYuk2COeoLKeduRxApEAIYWYI6IYn7u2BiRFe3ZdjMWShI3mx
	YyVPuViQS/qkP77pVoaCgAq570zU9LUEGS3y6zmSxeVbsQv/kyElAZ6UP3folmnvLc2x4XkSPoL
	CmqbqSM0g3KF65CPsv+tHxtbX21zRIT3ZMkrfddSx6YPX+XZufJsJ9y54d2JikjpnbUdN4DAY5b
	Q/p+oEq22E9ub4JCTNi1ntcvCD
X-Received: by 2002:a05:651c:3250:b0:3af:bc00:9c55 with SMTP id
 38308e7fff4ca-3b00443fd87mr7678991fa.4.1796411342230; Fri, 04 Dec 2026
 11:09:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179633219729.4059748.16018104700458170834@skku.edu>
In-Reply-To: <179633219729.4059748.16018104700458170834@skku.edu>
From: Daeho Jeong <daeho43@gmail.com>
Date: Fri, 4 Dec 2026 11:08:49 -0800
X-Gm-Features: Aa3M54pv0AwINqKzaIp8TUEFu_-2soibTQVC6v6TGL5OvwYDg1Kg-c7oO1GUllA
Message-ID: <CACOAw_yDvb3QdEqRp=HHAQhEnVcctwtYRFzmteFk5ahKq2XL3w@mail.gmail.com>
Subject: Re: [PATCH v2] f2fs: migrate all curseg types when reserving device alias
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, 
	Daeho Jeong <daehojeong@google.com>, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:08=E2=80=AFPM Kyuwon Cho <kyuwon.cho@skku.edu> wro=
te:
>
> F2FS_IOC_RESERVE_DEV_ALIAS moves persistent current segments out of the
> target range before garbage-collecting and reserving it, but leaves the
> ATGC current segment in place.
>
> f2fs_gc_range() skips a section containing a current segment.  Valid
> blocks in the ATGC current segment can therefore remain in the alias
> range.  f2fs_reserve_device_alias() then adds the whole range to the SIT,
> and update_sit_entry() sees more valid blocks than the segment can hold.
> This triggers f2fs_bug_on() from the reserve ioctl itself.
>
> Move every current segment type out of the target range so range GC can
> evacuate it before reservation.
>
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device al=
iasing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Describe why the reserve ioctl itself triggers the SIT assertion, as
>   explained by Daeho Jeong.
> - Add Cc: stable@vger.kernel.org and rebase onto f2fs dev-test.
>
> Link to v1: https://lore.kernel.org/all/179621419306.2665116.978188862426=
4863839@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/f2fs/file.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index ddf71ed6e41e..ce5b465f0640 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -4137,7 +4137,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *=
filp)
>         }
>
>         /* Move out cursegs from the target range */
> -       for (type =3D CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; typ=
e++) {
> +       for (type =3D CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
>                 err =3D f2fs_allocate_segment_for_resize(sbi, type, start=
, end);
>                 if (err) {
>                         f2fs_unlock_op(sbi, &lc);
> --
> 2.43.0


Hi Kyuwon,

Thanks, the commit message looks good now.

Sorry for the churn, but dev-test was updated after my last mail. The
patch which moved this loop under f2fs_lock_op() was replaced by "f2fs:
cover the checkpoint of device aliasing ioctls with gc_lock", so the loop
is back where it was in v1, and this hunk doesn't apply to the current
dev-test (029b14ff22f2). Could you rebase it once more?

With that, feel free to add:

Reviewed-by: Daeho Jeong <daehojeong@google.com>

Thanks,

>
