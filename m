Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661099;
	b=K4xmOx3NQ4YCRVNbjZzu39EghJD7Ibk/gUgcFHZXPMPjTLMz1FA07/9LGU95yRPmeJla
	 PzF/EmHptReCgUtIZPtI58lIbVS6RsmK5zqvyaU/XSFisOIoP0RtDoTcSSraEecPwHsnY
	 aTHe0tck6LhKi16RlRtNqqGkwL4TWd9sXX8aiw59o+6T7s18dREhhHNddlvxKW7ZOX/uW
	 tyvt6g3I2ZQHQhzIwPrtJ9vysUsGiZKDMwf6aHkJwZT3wDJnNKU2u4fjXXb9yZsuDdpD2
	 7rgqx76ZRFiw3X+4FbJrE9Q4szJRH2lMO21L0cBRp1OmzG3HkNC0PsvjSui/quup3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2ttIgkvmK67VX+W+3/sg1w2ifZ3TdA6iyk8/unzXFBc=;
	b=GPuSGoQqF7cZDKerc5shUqc314irutuAlY19sPmLhekGFiFyhK9SojPlZxTD8JiT8wnN
	 HKUFyfJSMaiO8/xi2u4e6fDEbnRlJmVLGwb5I65xNm9zxHImG90i660Y+ZPmdolEdAmv1
	 7Db7EEGPshdZVNSW987XeVd9AiOxsNkHrfIr6wxZzHYNdpb5puy7AdpedSZ9bAE2/ulgu
	 ykvEpvSYVuaWy/YxKS88/MMm2fxApPJxiqeSLAuJCFWgmJ2od/8p2VhH1Soxv1YZQjyvg
	 4Lj5cl3ElbWeh8Wsx7w+l4pnxT70UcbXo8heD8RUlRnzzrlQpEZnkom5eChrJSoShKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PazSR0aE;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D38A606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D38A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PazSR0aE
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4386550a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796661097; x=1797265897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ttIgkvmK67VX+W+3/sg1w2ifZ3TdA6iyk8/unzXFBc=;
        b=PazSR0aESGtSzEnSTKO5KZXGyFHfC0CycELOU+mTc2WURkf3xfqL4DpQQB8rqqZqBu
         8oAgchVG+vLregjJBgrXxilYPXilklB+FP4orNaTWe9Vv2hX+vxFNpCLW4eSuCKebLTu
         sPLr/lyU/XZHohrwdlvlnyvaspnpLsfm8T6QixEGJw455DkaDpL9uff9AprP3xQCiXGG
         wdLvZLeci7wogR1UQWBU6PkYnx831AT9O8W2nO1s+H5GispCgXHlI8XvDKm6Gkp5VjOF
         spXm0/FT7voHZYvko8NvVWlzk4703PvCZLcHwOjVEek6dcZ97Uehjm1MocVMwqDUG3OW
         QLxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661097; x=1797265897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ttIgkvmK67VX+W+3/sg1w2ifZ3TdA6iyk8/unzXFBc=;
        b=Ed7lLMkn7BleNY+68b6I73bMvpp0a8pXd2sOYk9eRT4T1uUW/sxbMViI7Gao4UXZdY
         1uVpi6r1y6lo5sNySYmutb/Kiq44xy5FDO0mrxcemaPurAvnxYFagjv3qrBD5aW4vUns
         0uBeSW2jaArOc1yUWgLClFytO9tLD+aH5nln2vkyn9zvp+3skv0130qk6HETcC1FnRoM
         aVop5Y8Z5D/A5/8FSdwBPcZbKXYgwdZoWzeVe9qiuhXzhqohr8hH4k9l1M3x9ny7Ccd/
         B+ouyXQvp3vw0M7mjqjVHQOksNc2q4bd8ftVRXvPiNyqjKdJ2b9Lwe/D5faZBVDusSFE
         NtaA==
X-Forwarded-Encrypted: i=1; AL+hErEOf+bXnRdM00GOAHtgBUUCD5SONnmBNdK+59fCf+0FNYgiqxlhXObga1Cj8eU3qE9oT1x9X7JJmRPmoDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfeq0Fa1VROESIVZ8Uv9tEyPYiHYnZDnXiLnaP3YcM0e6aM5pF
	Zp0+7HQr7/wl5zZcL86bwPn56w3Fw9uG+cq2ZklqEJFyPO9L+RadubFY
X-Gm-Gg: AZFdTZe0ODBO1dHrYWXk5BHiIFAARoPr0Yr4I2qURz+V785LHp5yD7ma0tVze6kAXW1
	ptPTtLA1CkiB5vKW0gM0gKoMN/sm8SOXKJWZ12beQjpL+t0GZHK9nIEHoo76HHKzaXuMXluZngd
	69/5ZsXed1SyXuqGeuLj3Idn5y01NEA1qOv1N1XAO16vRH/CJeUT/N3VFcSRgL82icemS9r/2lQ
	600VQ8yHtaJqYbMlFXO9M520JV35FODlXGI2eWRoADvC23wVwl1W0ZUOLi2OJTs4+PROMTaxqXB
	APtIY4Ulfn3JJd5DeSbEDYzah7EyCDbMfJhLnMTL8jlKV9L6qSd9ugUFMH7IbT8hWNrds3iAAfj
	O3wKH/7cK+tE/HEj85Icpl2ZKuIbbJSP9uc2BP+J0Jj0lwrdqORvUFpISTsU35PsIzh5lSx0UW6
	iVXeuDZj+dAv7b9l1SXTQq1Z2pO6FWIGZ20ZU+Vg9Zx8mLdVfjeYBYCGQnJY4HHCV997NbbwpCB
	j+Qm6f5QMs5n9YQACcaGD1VAXm2FvWqQViikF2zjd3RBmNhEeyGH7ON0EO2+QuQwn2MrRg0U4il
	lUN8TmdHUnd0HaJGmAicsHcvVf2r1eBa7Kjn5F7bXh8jm0xoL2b9pMTFvR4oqFF2HQNP+EmXjP8
	aCSa+F72ddJ4yerqaA8wZzWr0mvzvveXure4LjSleQlR9y1dKCePAogspHU46VY4FYKmTJGxvPP
	AR+l2cs89adcPkLUd2Yr5zD+oDdCj25VkEMPL3wTxrcoH317PV2gxQ9YeEfZqM7g==
X-Received: by 2002:a05:6402:5411:b0:6bd:2fdd:4d2d with SMTP id 4fb4d7f45d1cf-6bd2fdd508emr1902305a12.45.1796661096594;
        Mon, 07 Dec 2026 08:31:36 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfb9857sm3271133a12.14.2026.12.07.08.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 08:31:36 -0800 (PST)
Message-ID: <092f7e08-a8f9-4ab9-9100-f0f194c830c0@gmail.com>
Date: Mon, 7 Dec 2026 17:31:35 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] jfs: fix use-after-free in write_special_inodes
To: l1za0.sec@gmail.com, shaggy@kernel.org
Cc: eadavis@qq.com, kees@kernel.org, koike@igalia.com,
 jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
References: <20260701024009.13822-1-l1za0.sec@gmail.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <20260701024009.13822-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Haocheng,

I tested this patch on v7.1-rc3 with KASAN and lockdep. The 1 July
resend has the same code as the 6 May posting, and it still applies
cleanly to current mainline and jfs-next.

The syz program from your mail did not trigger the bug here on either
kernel, so I used a loop that mounts six JFS images with nointegrity
(all of them then share dummy_log), writes to all of them and unmounts
them at the same time. On the unpatched kernel it hit the
slab-use-after-free in write_special_inodes() after about 280 seconds,
called from jfs_flush_journal() in jfs_umount(), with the jfs_sb_info
freed by a parallel unmount. With your patch the same loop ran 557
iterations, about twice as many as the base needed, without that
use-after-free or a lockdep report.

Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

The loop did not end cleanly, though. After iteration 557 four umount
tasks were blocked for more than a minute in jfs_flush_journal(), in
the wait for the last queued transaction to be committed (the
schedule() after add_wait_queue(&target->gcwait)). Two came through
jfs_umount() and two through jfs_sync_fs(). That wait comes before the
new LOG_LOCK() section, and syzbot reports the same hang, and the
assert after the 50 second flush loop, on kernels without this patch:

https://syzkaller.appspot.com/bug?extid=139671f0b42887d37af9
https://syzkaller.appspot.com/bug?extid=4c8d1f29732a21567e4e

Without your patch the loop hits the use-after-free first, so I read
this as an older bug in the shared log flush that the fix uncovers, not
as a problem of the patch.

One more point about the syzbot tags. The recent crashes in this report
all have the stack fixed here, write_special_inodes() called from
jfs_flush_journal() in jfs_umount():

https://syzkaller.appspot.com/bug?extid=c732e285f8fc38d15916

The crash in its original report came from the jfsCommit thread, a
different race that Tristan Madani's pending patch fixes [1]. On
current kernels that race shows up under other syzbot reports, which
his patch already tags. So I think this report belongs to your patch:

  Reported-by: syzbot+c732e285f8fc38d15916@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=c732e285f8fc38d15916

[1] https://lore.kernel.org/all/20260505123330.2822833-2-tristmd@gmail.com/

Thanks,
-- 
Krystian Kaniewski
