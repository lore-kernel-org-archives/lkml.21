Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796555046;
	b=Ne4J9XyPFzOaT1SukPUb2AB0b7STAaAfkTxTu1a3t6lQkXv9QFMQfyxnDKm/MjDUtijI
	 n+2ZWHcRuspLGAMgfzaVkWj2RkS42fngGPYAaNXx3NV+XyvYl1NmefbIbUKK6PYuv+hQX
	 gPfmAZ0/E+NC+x4zvFSwBJvrxkz28W067COudI0EmPhxUX51spVI6rWADWkgfeVcXOVhu
	 W+XO2K5R00+GYsBG6S5x4eq6P24A0uNRzUXZR3yaLmna0Yv9j6+hp964wGcC342qtmENk
	 kd6UIYnCUV5uxl+A/1DaDZt3EPWrK7oI8Q8Zq3FwDBj5rZsiawAoTStSZ78lqHuxsaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
	b=v9Jiyt+6M8EFQZEtNQ5K9GsxdDijCL7gPpqPchz7UWQoCaGgO2jMwzDUBAv4+YN+Vh3d
	 v7ZjB8X1fKTv8X4AmGSlzZBWa2gD8ukhIUj5yZxMRNNBBUqNRiNZPKPumDw6j9A0wMPnG
	 uLRz04+b7RgFD7ZXkl9k1PJf1OpeZSAcW0hdlOGybWkvgQQWyA573VwkHMggXS1D/NvmC
	 pZyrMnN185Gpe7bh+Ui+wdsjIDGy+a4Na0Hu1eBIVdFbnrWeBALHUcIUFu9s6GRPBLxWc
	 hM6AU4uWTbEBeuJNHpaZi+kl4arlqCgfKY1IarDIppakvmwm0LMlQ5PlcYUsPGZ0zCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZeclsGr;
	arc=fail smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713EF606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZeclsGr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso23769195e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555045; cv=none;
        d=google.com; s=arc-20260327;
        b=fivXbkRoOkR47wzdO8Ku4Y0ctg+q92ce3zYzmZ0MbJXs8LfXyIQsh3eSgn9gbMP+vd
         9u1qjAqu9w5PJD1y2CCAJzhvC1fbGMgEY4HzIe+gumdKvbmDjol66bJ2c6OCdWbweMXf
         uADzql4iGJTE490tQsWRe4Yz3CvL1wUK8EfYUkl28d2yB3AJykP24nJ5J5zPdrzXYctw
         kqXl9aRb417uFkNdLBq9FsZNLsp5vr/9jdmET8YcCph8osggs/J8B5XJWJGmkU6CFgd5
         GO21iELsHZqaOgnPW1h49yZs3QquXmGc9yuAabsvN4oCMB+1Nr3l1pQzvYPOPf3fPQJc
         hiaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        fh=k7GCzgjsOEdjIyh/c8SoAZxFx5oqwrFDYVXpo+dIDNI=;
        b=W+lhyGA2AqiIQBt5yZ8lZxoK6BsdSoRJlCXOrPSexl02+M0OSpvFooYmiDIOE+oFSk
         IEyQ2CL9/p7jSJApmbEYMhADkboQUtDYka0OUqwpYwQ+0EsuX3jOtrVsp+OGb3JqQT4z
         W00heR7NKvqSSfSROgPv6kpQhWA0OF1T0gykCbLqhkrzcjP3hqcyM8Obp87y5ERAYUk7
         60kY0BYfnrgfSpQAc2XoRgRkywu7KoaDJJTi2vxis5KIX+dNdCLk8rgFBM644PN853yN
         0WqRxz9BmmX8xiFVEzjAeRdePkY6w4WziUD+bxTh+V6zQtQmi7mCnWIrnKVJnIctvJml
         XP4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555045; x=1797159845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        b=LZeclsGrdJ5UTivUuVgNIlBmz0oyedcWKntQQ8WheLxGTIKQWWnjkEwfEB6IFH7kLR
         LKwpqIMkUajtTJFzCRIFj2roPBrTNn9v1Nj+9S2RI8lF+wHM38ZWNClT7vekrzZSJG+X
         8IOKGsCx9R68UM56Q6Z+JmExw0b1SYz5kqJYggMRTIYC53Zqp0KAcNp+67tIlGfqtXtM
         ZokRO2YQHThbF1mEkyQvJNLfQGMmJKsSUI9Ba4aQ9juhMeMUhrv2fAPt75QJ7FVVcXQl
         phWyFHHCCm4AyyYdhjven/n0WKlYkBDnfC4UM9lPmN5KThD+3D9aYBY3vcI8SUwYPAy3
         rr0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555045; x=1797159845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        b=Vro14Jl72qfo7dSdilEjpEtiByxXjcNEMyABFRg8vUVno7IiUhFAzlOdfhFA2beiJs
         7yyCvF4N08ZpYX483nu8G3cMltgjMwmUeAsTn6jhBHH52GfrtxPRsi9eRUP4xMTEnz3a
         jbn1r2gKSFNogCZ0Ey6gj0yco69+IL59qi7UTp/UhbQTkUd+xOP0ZhyaL0jQKM9hs/3I
         g9e4C0zKb/OUL94CKxP1j8HubjWfpJPLf/+rLEn0Im1CYwk4+7aVH2m888uLSbBigmjM
         726cDAwlIdL5N+5FD0JFODuZ+zfvTnZw7VtxcJHBxbKEAQwna+uExL6JFlHhrMLhgwc/
         PWaQ==
X-Forwarded-Encrypted: i=1; AL+hErEQzllPwdEVl7D7barmksqqVzdf/RFlgUsIhjNrexPwoi8RdxbN0FbaC+sGua8EDkOSvNFTZq+5o+wOm34=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M96zKfLAWxlnz967DooWWusqYH8ya9XW7/1tOXpWCkTkSGwXC
	Kfaep6RtHuSTBevTle2rCsyBHatOMtMqFUCkrNouPrb0MllFH4/14LuMBh5VgpGu/JtoIR54bWZ
	j4w0JdWnFn6g0XjEUN4gYp6t7RnLx39A=
X-Gm-Gg: AZFdTZfva1u6f6IJ0APxAfMzWptVEHCyd7ovfOOon79y/2/1HU0LsA52D7femgPDOll
	b9v1wVYBJdQm3CR03SIcgnwiQgvomn0+lH0hQiC7WIwFE1t5IjZn7VuvWwiusMYDLh2KhOlAKmw
	vbiaBmUQ3Aa/eOC8SEqYY6zZE/uEjtf2vU+K+gdTnP/h6mlKNlSA2LxehvKJzEUhnWL5g0AHoUB
	5mXHiRd7/4x0hRJE2S9AD/12pgCsH6srp3O35LCiNSyCcHewpc7J2hpoDuGADdWwm6h9zfPYnlm
	LF1RWwwQXT7QeS+qnZKIGxA3nrgZC6tU2DS8ZDGNIpBDwqgcVILAafXEVOIxh0on5j1p36SduAA
	tosIQ2hFua3uNpY5DttEdhiTCuGBHXbPBhcZtPYYDZFNX8KEYMQ3fDDWTdko=
X-Received: by 2002:a05:600c:4703:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bbeb8c031bmr160637675e9.23.1796555044559; Sun, 06 Dec 2026
 03:04:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179653694340.214440.15590580887677535982@skku.edu>
In-Reply-To: <179653694340.214440.15590580887677535982@skku.edu>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 6 Dec 2026 20:03:47 +0900
X-Gm-Features: Aa3M54rn9r2yaAckvp8ako5P14B3QrYgZwVujx7yLd5zp8sKboqn-axWim4_j_U
Message-ID: <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
Subject: Re: [PATCH v2] nilfs2: validate segment summary sizes before recovery
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:04=E2=80=AFPM Kyuwon Cho wrote:
>
> Recovery trusts ss_bytes as the initial offset into the segment summary.
> A corrupted value larger than the filesystem block size reaches the
> BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can likewise
> place the recovered data past the logical segment.
>
> Validate that the header fits in its first block and that the complete
> summary starts after the header and fits in the declared log. Document wh=
y
> the lower header-size bound permits the historical format without ss_cno.
>
> Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Fix the NIFLS kernel-doc typo and document the historical ss_cno lower
>   bound before validating the segment summary size, as requested by
>   Ryusuke Konishi.
>
> v1: https://lore.kernel.org/all/179621427629.2668950.8242567196312880856@=
skku.edu/
> Review reply: https://lore.kernel.org/all/179643157802.1720721.3384841973=
123776085@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Hi Viacheslav,

Could you please apply this patch directly to the nilfs2 tree?

Thanks,
Ryusuke Konishi

>
>  fs/nilfs2/recovery.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
> index c384325a57d0..f5e0d86abb0d 100644
> --- a/fs/nilfs2/recovery.c
> +++ b/fs/nilfs2/recovery.c
> @@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector=
_t start_blocknr,
>   * Return: 0 on success, or one of the following internal codes on failu=
re:
>   * * %NILFS_SEG_FAIL_MAGIC         - Magic number mismatch.
>   * * %NILFS_SEG_FAIL_SEQ           - Sequence number mismatch.
> - * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
> + * * %NILFS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of=
 range.
>   * * %NILFS_SEG_FAIL_IO                    - I/O error.
>   * * %NILFS_SEG_FAIL_CHECKSUM_FULL  - Full log checksum verification fai=
led.
>   */
> @@ -217,6 +217,7 @@ static int nilfs_validate_log(struct the_nilfs *nilfs=
, u64 seg_seq,
>                               struct nilfs_segment_summary *sum)
>  {
>         unsigned long nblock;
> +       unsigned int header_bytes, summary_bytes;
>         u32 crc;
>         int ret;
>
> @@ -234,6 +235,19 @@ static int nilfs_validate_log(struct the_nilfs *nilf=
s, u64 seg_seq,
>                 /* This limits the number of blocks read in the CRC check=
 */
>                 goto out;
>
> +       /*
> +        * Validate header and summary sizes.  Allow the header size down=
 to
> +        * the offset of the ss_cno field for the earlier format lacking =
it.
> +        */
> +       header_bytes =3D le16_to_cpu(sum->ss_bytes);
> +       summary_bytes =3D le32_to_cpu(sum->ss_sumbytes);
> +       if (unlikely(header_bytes < offsetof(struct nilfs_segment_summary=
,
> +                                            ss_cno) ||
> +                    header_bytes > nilfs->ns_blocksize ||
> +                    summary_bytes < header_bytes ||
> +                    summary_bytes > (u64)nblock << nilfs->ns_blocksize_b=
its))
> +               goto out;
> +
>         ret =3D NILFS_SEG_FAIL_IO;
>         if (nilfs_compute_checksum(nilfs, bh_sum, &crc, sizeof(sum->ss_da=
tasum),
>                                    ((u64)nblock << nilfs->ns_blocksize_bi=
ts),
> --
> 2.43.0
>
