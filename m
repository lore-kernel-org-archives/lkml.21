Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260887;
	b=Yf+3CzX2C/633i4FGGnq73rM+2VLo5lwAzN9ZATXBlH/TV8X3J5nhUGrAG/K/fC21Wjw
	 cDgPNGsK4ryA3I86ipTrhCFDbPFemgHm+f+b9hSp7PhPWt+3Wp+Ew00+ilUsaPs3rE6a6
	 KCW2Y7nO83/G9VrpJHWQA2Nez6q6s5dfrqI5rUnJtopCm/VIi/7KPc2VU2lMZj/edQuP4
	 yTZdxkzGDNuZOOaoQHkonEwPKvkF/swy9pR3Io1ncoNR/czxOszQ0RF893p0TayOrwnJr
	 FAUj/vnSLCYsM67OpuFtcxcZyd7TljybCc3HKou5FHJ3Xl7QbyFHZCXxylFd7Xvc9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sdAaavmVsSktj9avY30g5r5Fz7XNTW8VdyKtHyBoyX0=;
	b=UFkSxBiL07+usNZ1xgqtwfFyhmR0UDyfY3WODUeb5jcfPhEO7ulgc6QehQTzmRvI9/Rq
	 +z+av1SxqgUg5CQB/cYhe5YZpPIcPsyAyE1DZTohmVF6kkq+NDr4KWnF4fTY6QN1JvwxF
	 RcZ8hpSQX349wipfpDLZaB9Q2KJ8qwkgWdKZVBX3kA7QlB0bSvlSV64EclL3DOVLGP1DG
	 uEaiADgbWdP8etDAUUtNJHe+fig8VotMlbTNoa9Pm0bBn1nf7r/qyXOUgseIkKMKyBoRf
	 UoxhWK/EiLDeVx66rSlakJLR2B7aQB/cQwR89vn7AM/7tCdvnftp+WRSN5851t42IUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Un3OXo7b;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2A1606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Un3OXo7b
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2246129b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260886; x=1798865686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdAaavmVsSktj9avY30g5r5Fz7XNTW8VdyKtHyBoyX0=;
        b=Un3OXo7b31NZAL+f8k0og8syTzpCxiaxJykvyuL+kGAaCYAb1sEAF4MJX22AmCdbeC
         Piam7HFRrlbrvd3RTCnAlKfgVaohnSUa9keBdmun6twqQVGdvPOcXEQ8C8dtRu8iVlGD
         3waFH2eFI7GWPX834ONEkBnPNW8ATXSaOIpCZkciy+C1mtH+uIyFqy6tXF1kXLR5mR6F
         egYArYKZB07hLZINR+YNc7nWAi+4VxWc618pWkGIR2IHeE4gxewusOCXfqvrtSGb476r
         DQwPbaZbyPAfkzVH7nY/I/GgyS8S9UJvulxo9rWAh5z4rH7yxJvvFQKGAWLvHc4gm9tp
         Skiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260886; x=1798865686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdAaavmVsSktj9avY30g5r5Fz7XNTW8VdyKtHyBoyX0=;
        b=kgjBoQx29TmK4bo0LZC1dC23PwbY1otF+TDTPdQc4OxV99R+Z4cKdjOVBMmrJuNjI0
         Fp5hH5/rjbENdcINqRfTbbY+PY+IgdDw2XkDd5weE9dq2ww3C4MbEK1S9C5xGU1aeSvn
         qQu+DPd0LlVsqYYWP1SOzI9IyUI9r5nSJBeM/XE4IPTbwhyhC0RftCgp3ak8Ltak+IBu
         PzUmJz5Z5pQ//enLLWQmlpC+9CRA9rG3U2dBWk3rUfH0/eUSQF/oeJldAitYvhLHwjcx
         jujkgk2JLg2gU4oYErUIr0fyRiwlXzu+R3AQLQUVlXzQobWA94NPuSQiEf40ozy293kl
         C4KA==
X-Forwarded-Encrypted: i=1; AL+hErET0tf6wGkOcWqIZ8kC1wPgxnqXiqGOZXQvjYsuKJeEQJsoqzRcUh81kj7nn09cEqt6iWbNUYKgSrIEIuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzkHlqDIuYryPnAduiZ5KyLoJSYFp/Pg1lRFVzJZwOxyfvRYp7
	9AM0yGdAsX/icrCEclN6UyQ5P+Dhftrtqe+1kJsty3YeTDHccNjeEFeh
X-Gm-Gg: AZFdTZcQKkFd8Mn1xhzjt+oFPIoLZYMLqlYuZDZitPzU7t1eBZz+uUpc7T7zclgDRqz
	RFR9OGq2nXQeEMhNeygZTKOmEuWNMGImz7/iui5vqwMPghEMrMqhbf7iJvdZ4fRFEyiRcckzx/Q
	QlJDVkTJzOHrOdn4VVkRzKP8F06cmSY+q6sYM8tCNUkRtFyBO6jaUppyG94CVEJi3bo70JlckK3
	WYcrfaCM7dZTeDdOkfKmaK6UrDKjOgzPv4hgLlXnvcKX5STyhG/5Lc46sOYqjqexHimq5CvEn08
	p06uJz5NmglNpkc7sott+HPREQzLyfUoIEOjOHgSWm9dcUgqrOKBdLVBpolpjymB/znd2iVRj0v
	0dz9za+RjagnoEfKhk42PqnFCUeShKZpNm7DW3XqhGh2Da1su9fK9AyvP8rUyI6RNXBcxeupRLY
	5yMHwhmn0vnJovFlIprzmxyJa0HrOx/bY0Sx+DTdp4uWX2tXhGKypd2RySGiiQG1VFWrxMPE1gX
	2+vb1ihpVFACm863UaIxKGL4WKCLu/rqyzvb0hI0hGD4jokBKU0RvP3vKsC0GmFkCgDh4NA4DMf
	K7uViZAkS/ZQlXWBV1IFPdmjpCc41+KXoRYEdfruwY0kC4e1ddNEhI0VoXMsRUA5jvBoMLSGYmC
	3AhiQ9DJoC5AOnTxl8ttCicRhYc2DgXwRoRn0HZ6jLHd6
X-Received: by 2002:a05:6a00:a244:b0:8e2:de49:804d with SMTP id d2e1a72fcca58-8f274dcae85mr10810403b3a.31.1798260886218;
        Fri, 25 Dec 2026 20:54:46 -0800 (PST)
Received: from localhost.localdomain ([103.87.56.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm15549776b3a.19.2026.12.25.20.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:54:45 -0800 (PST)
From: Madhavan Sahu <madhavansahu@gmail.com>
To: Shuai Liu <847807867@qq.com>
Cc: Jan Kara <jack@suse.cz>,
	linux-kernel@vger.kernel.org,
	syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com
Subject: Re: [PATCH] udf: Fix WARN_ON in udf_truncate_extents() when extents end before i_size
Date: Sat, 26 Dec 2026 04:54:18 +0000
Message-ID: <20261226045418.563-1-madhavansahu@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_B4623413B4EE66D27A2CFBF2DE4D95B81408@qq.com>
References: <tencent_B4623413B4EE66D27A2CFBF2DE4D95B81408@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026 09:44:16 +0800, Shuai Liu wrote:
>  	if (ret == 0) {
> -		/* We should extend the file? */
> -		WARN_ON(byte_offset);
> -		return 0;
> +		udf_err(sb, "(ino %llu) truncation beyond EOF (i_size %llu, extents end %llu)\n",
> +			inode->i_ino, inode->i_size, iinfo->i_lenExtents);
> +		ret = -EFSCORRUPTED;
> +		goto out;

This also reports corruption on a healthy filesystem. ret == 0 with
byte_offset == 0 is a normal case: when a write past EOF fails,
udf_write_failed() truncates back to i_size, and if i_size is block
aligned and the extents end exactly there, there is nothing to do.

With your patch on top of a79543c10b20, appending to a file on a full,
otherwise clean filesystem prints this for each failed write:

  UDF-fs: error (device vda): udf_truncate_extents: (ino 345) truncation
  beyond EOF (i_size 2048, extents end 2048)

The return value is ignored there, so write() still fails with ENOSPC as
before, but the message is wrong and is not rate limited.

Reporting the error only when byte_offset is non-zero, and leaving
through "out" with ret == 0 otherwise, should avoid that.

> +out:
>  	brelse(epos.bh);
> -	return 0;
> +	return ret;

I was preparing a separate fix for this leak, so I can confirm this part.
It does not need a crafted image either: with a fragmented file, whose
extents spill into an allocation extent block, 1000 appends failing with
ENOSPC leak 1000 references to that block. With your patch the count
stays unchanged, and so it does when inode_bmap() fails on a corrupted
allocation extent descriptor.

It may be worth mentioning the ENOSPC case in the changelog.

I used an AI assistant (Claude) for the analysis, the tests and drafting
this mail. The tests ran in QEMU with KASAN and lockdep enabled.

Thanks,
Madhavan
