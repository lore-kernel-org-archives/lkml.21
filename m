Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502114;
	b=NDjB3+KQBQ1Pr7KxLFooTFjqFByUHwj5gKB3J8hAev5SjQRP/0zeiElCExo3xvJ8DP/3
	 rfdwmAFcR8oy0kaI910m9IrQq0ClJYhFRF+pIpMFlr8Ergbk4AiC9QN0e92wXthjkBtGZ
	 gr2B/9uUwP94qvR+c7NlapDKY8+ScmuojGAcxVpzEPMfNOuyYsDe3tbUaQORvVKUmRbI0
	 R6iZzxBJPJbRADF1EiYvaVlhr0ShTahQCRTdoojYsGxrdnQtUauESb4Xc1F2ULHKhVLKB
	 pGOMVIPoTOJ85b4YOHJrKs4uJEeul+3kfVAQjpMvAUZ1oa5QH+G1XujvYfW2QRmtyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
	b=Ee5D7N0rXkZq+uhgZRqXwMpd97/3WVQnJ60Rb2OjNMobFkPgHUJdOEe9lmudkK1a9J0S
	 0sYmakQulynF2D7cL+7Uppu8kpa3v0c9rAOsgjcwnHkci+xNFiERp/TFdFOMCvdMp9eqH
	 76VY115o4tw4PpBBQA3bRsZUMAs5+IMQg0ZCkGxgx00Dn7vs2n5pgBujQ4QhTwCy2e4zu
	 Os7hCNDKgL1AX2oMw429TFsiA5mBq8bsJA2o+o5aKq/5HJoXWysSCwldF9BnuiD3ANwPB
	 J8sKTLmQlpy+4xn0iptVvQsElfvvlwNkZeXSFWXOkWzcRAVkm/E0UkDShlhAbW1KJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui48xVC9;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF8D606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF8D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui48xVC9
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52748f6330so84919466b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502112; x=1798106912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=Ui48xVC9qkFnXLHt6CMFvKvD5Ify94WsxWSrK49ZUpt18VIsMU+HTu+GosdHpeBIee
         3TdbUdvA8L+0kIpFdLwJ6URm/mlWgArjIfXJO5Jw6XXHSZe5fIFIANYRAq1i30UdUaw+
         K6KJHiGMlJBtsYaHakrlqpULWafLN0BawhG/wBDX2I2vqEOK21qz/Lhc6SIEEgoRTnLA
         A77JNfYoqyc/ydSIjADvQoXM0plaGMdZBVRES9yYVKyI7GlpYy369zByIC/kF7pybOvb
         zMLOFIcWonx/AUcNsgkIm8O3JSpt5G0GpBE+olaRd6iKmIzKYVy77a4yFyrcNg0JMByi
         nGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502112; x=1798106912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/vrWqklRL4CTArgF+trlLo1qJzC62ff5azSLutD/BA=;
        b=1MFC6emSHoB+59iw81vcH/X7FxDwZ9SRd5W5YB9NtrAROnp6t9t2Y9We0oiWXQ/hI6
         4Ybc4WAh3Rsh+Woc24qC4pnPUsgTdzgVYnaMBm88953uJpjGsxlqZIf1iyPUfB3zTmKS
         AYH8x3Z5AW06NfDWaiDOm6XH6ziqozR/wVlf63sARYWQbpVA/S1EA4y7Koq0jo9lRf0Y
         bAv+tsm75s2qxAZ5aOBTRQxP0zv1bBy2lJK2+784ny7LA4dFLizqgyGIDuF/VqALujGY
         WI3I0SdqMNYw3HzDf4ppWa8/t5HXTWi13PhvJ6Gws/nnFAtaZLqgBlNNvnhWsUdxdqOG
         XtkA==
X-Forwarded-Encrypted: i=1; AL+hErGePU45tvF4FaCFB5c89PAkNTAaC3KvYpNANJEdf6Nc8RAkS5QF0mjh1esfkXsYZw+I9PARwnlyXanTins=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY7D4IvYZTgwh/FqNho6cmtvNAM9FE85dcYjxVVd7PolKoChOX
	6va6cv2UYu3XQoijQPkuW+z5/LAWwP5/0FmQ/r3f76EI14nWQUj8KS0o
X-Gm-Gg: AZFdTZehk99xSFytAVAqbJ5QfFFFHRWEUk4hSpybOAaxl9OPHne0pUYXTOQc6wtbIdB
	t4ifj6Oyuwt3mCcitAqiiPJPHiEMJbrHfZTBDV2jeyfqWzxYfAbnUVLs0fsK6ErzsFJUwKdzXNz
	eNCMreI7cpea5c+DG3SocAfUV65NAhoRva8b2WYmA0pDRIE5oX+eyIrhMPxpc4sfZdI0FD/jeVl
	scha95LsYtv9KClXPSXNEB3dG5Q5K0AhR/pbYT7cr2x7zxvM+2rxZi/5p4dlfySBMULupzmQzSD
	0STvCFg9vo2l4nqh2Pg6l3IGTznbO2siKQHYpz1V+BbSf5CWjmybIZ3ht+v/ZbZHuqfX1QSE3rl
	a0+cYE43TY+SaFWKql5pCiNhRyvQOJrtRmvTYFu2jYeK7fgEljW9vyeiYTb3VAv/azipWKg9tJb
	e61VdOW7msiC0a6ZxTnVUgUnWW00mrsBhO0skAPNMaNr+MypAS3CGrkSC0CfzkwPnWAzx0hs9I0
	jNSog0w6FH0JFVEED93/u/B1VAco2c0Hvd1uMmiu+kk+UTDYfq3fQYTdUmCIvDfjXhPICmrDurH
	gpT5nwLENnltKU17DAPY/GbMYQXN3191fP51vusHwIVE23tkcaK3OkAsCnaTXBV6NMkk+MDhFl6
	nbIC6I0+sc+e77zB1Cr8mnwqwRqT8ariJQDuQwIPCV/+UmhDq1Pro6R+8RFPXtp2nESlboP/2Hy
	NLlSCxsARxYoVz0A8ccBaJ8a1zgHdwGYG+plhGIni9a0Q495sxxtOs/u/Ab4fC1ylL5W+SHMtN7
	Xg1ilmHNTBTrsD/YPgaKkd6
X-Received: by 2002:a17:907:d16:b0:c56:8a24:7b8e with SMTP id a640c23a62f3a-c56a379e580mr90604466b.49.1797502111899;
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada2esm159715766b.1.2026.12.17.02.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:31 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	syzbot <syzbot@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Thu, 17 Dec 2026 11:08:28 +0100
Message-ID: <20261217100828.64336-1-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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

Hi,

I reviewed and tested this version. Adding Neill, who maintains the
gadget code now, and Christian and linux-fsdevel for the VFS side.

The fix looks right to me, and the syzbot reproducer no longer gives
the lockdep report with it. Opening a resolved path with
file_open_root(&path, "", ...) is what open_by_handle_at() and nsfs
already do, and Runyu Xiao's nvmet series [1] uses the same kern_path()
and file_open_root() sequence against the same configfs recursion.
Xue Lei's earlier attempt [2] stalled after Alan Stern asked for VFS
input.

Two things to know before applying it.

It conflicts with 897b6ce67386 ("usb: gadget: f_mass_storage: refuse
files on pseudo filesystems") in vfs.all and linux-next. The merge has
to keep an error value in rc for the file_check_backing() failure, for
example:

	rc = file_check_backing(filp, FMODE_READ, S_IFBLK);
	if (rc) {
		LINFO(curlun, "invalid backing file: %s\n", filename);
		goto out;
	}

Taking the vfs side of the hunk alone leaves rc at 0 from kern_path(),
so a refused file would be reported as success.

Sashiko's review [4] says that a configfs or sysfs attribute given as
the backing file is still opened synchronously, so the configfs
frag_sem or the kernfs active reference is taken a second time. That
is right, but the base kernel does the same, because filp_open() opens
the name before any type check runs. This patch neither adds nor
removes it. With 897b6ce67386 such files are refused only after the
open. vfs.all marks configfs and kernfs with SB_I_PSEUDO, and ecryptfs
and overlayfs already test that flag on a resolved path. The same test
right after kern_path() would refuse these names before the open,
either in the merge or as a follow-up. Its remark about the empty name
is answered above: open_by_handle_at() and nsfs rely on the same
behavior.

A store of a name that is not in the dcache no longer waits for a
frozen backing filesystem. The wait came from the write access that
path_openat() takes for lookup_open() and drops before ->open(). An
open by an empty name never reaches lookup_open(). Neither does an
open of a cached name, which is why a cached name never waited.

On ext4 with quota this exposes an existing ext4 problem in one more
case. A writable open of a file whose user or group dquot is not
active starts a journal handle in ext4_acquire_dquot() even on a
frozen filesystem and hits the WARN_ON in ext4_journal_check_start().
In a QEMU test with such a file on a frozen ext4, the base kernel
blocked the store of an uncached name until the thaw. With the patch
the store returns at once and ext4 warns, once for each quota type.
With panic_on_warn=1 the first warning panics. A writable open(2) of
a cached name gives the same warnings on the base kernel.

Ye Bin's ext4 series [3] makes quota acquisition wait for the thaw. A
deadlock reported against v3 is still open, and there is no newer
version yet.

[1] https://lore.kernel.org/all/20260927082011.638723-1-runyu.xiao@seu.edu.cn/
[2] https://lore.kernel.org/all/20260729103245.3744500-1-Xue.Lei@windriver.com/
[3] https://lore.kernel.org/all/20261126123611.2517017-1-yebin@huaweicloud.com/
[4] https://lore.kernel.org/all/sashiko-outbox-274879@kernel.org/

Thanks,
Krystian
