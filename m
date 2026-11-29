Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957332;
	b=ARJ3XIhgR/vIXOEF3lFuD40AE4H8kHIHGePd71CAJANXFYjyf1FXxsnx6wKDZHVx2GnY
	 zYDWHNDMozkNQnOg2H3ZMJJFRRGryk4kp7tQ+lvuIAYmVn+JWo4XyRo2+HtTp4ppdOqnt
	 +KADy7oDPMAbYfkYMfJAl2ZMeLb0w+UvKb4nKlclt2+2XVgjX3x0LUgnSGs71HNPAe6P1
	 yPoMSvG2bfZ5yCu/ttZyvU8dWdiR5Hfi8vaRBWLD+AoIkk68+xVjSqkhS4TFfH8c5JCLD
	 +RNHt3L24hdYmj3ZutHzsIh4wsNCQJbfAQUz60lAQRjLZlnFDte0BfTcHbM/LCKweTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
	b=sIwVyO8HgOHEIj9H37mWJ55xttkj8hXtFiIy0e6R7Sv/Lt5KhfH+Qkjhxh+Lx/CNlBu4
	 s7OnRGTkm8w37lSL9lzyAPZiUroEa8aJ5NeSFX8jGaAFjWCM1UBZSiEuJ6JJ+x8FSMT48
	 s7a9vScU2C5JAmYIbOiTeewxbbN6RnSdyr+rRF+hPCwdg1dDc2fmyaKeYHigjLGEcsWra
	 +PmKXF/FwAfgZAxjOGK/pU4rWzI7ZG/Y4mC0v5t86HVE4lv8KhGu3bRFw8M9KRy/T1NG3
	 5QpEdbdE8SnNEQ4qaNJ55QJY2Y+8+No+CfifkXiVhKKVoZStI5Iy98nBk3+hKEXItjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvSsRz6o;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D2606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7D2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvSsRz6o
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so15662675c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957331; x=1796562131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
        b=uvSsRz6owCNUf8CkzSMxSF4GqqqHGOKREeh1AwonsQQXxTLWJQpW/L+qAokg7Q1LqL
         VuU33LfWN4BQgv3lPnpb+2dqRn0wWpqwnoGwf7xtckCizdYspfOqLppRUpGMXa60AW7L
         tTF4MVSSUxrq90qsRmQM1QQEz50Vq+TMnggC+Y+NnN6dnKzyvVjO/L66Ul6c/zKTI2nl
         6LS54fXrGUt/y9lZhc9mnm3l7QcGVRoP1HaWMs1nrEXeUDvYmLp35H+8JQqyUtwtBX00
         ebfmn/H8Tu6oJOm3G5sgbDqvUQExKHvucl089pnygKh0dIj17RK7zM0i71ZAedgcHpnr
         PM2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957331; x=1796562131;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKMEuAjNhqmep2ekXQH/rhQtFcUjmddYbvox6sdXOnU=;
        b=BPE+yIwpehtaQCQ6ZNubmC6BsvWpT+G7J0V/icErt3p5EXwFqkBdQLt8pu+jM8phvq
         Ss30b3JAMX9r3oanbdv18RRamxQVc6Jit0xnWSa3uE7Js4ZVsP3MFb13+xoLFW7i6pC+
         DEo9nwQ6Pr019JrcyOokvo5DK0b9B/VMl5WvFzwhSbOjDld9u97tS6kXJa0UxO1CYs/n
         H9e+1mueD2AizErpJ73N3NDesOXzM+bX2PzeoJaFv+MKx8IaG7qNyVDAnV/ogmXwKX80
         9OqsUi4F/6IVw0oaEFX6Jo1KfD8auXVvo8bIaPJaFmRLQcNER4/CkCi8WjsgsPRC/TOk
         wu4A==
X-Forwarded-Encrypted: i=1; AL+hErEKZMvG86T7tJXvJQiRHZLVuMMJH67VA39TjPrcU/vfa2MTDFm7FXyERRCfjknVSlf/0SFoWoMFh4+anv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4lGvOGAkzPI6ZEZPw7bvIeyiUiNZ97dGr6RzmUPyjmVWwJD/i
	WJ9OnZE7wYG+9bkHA2Z5821yvsEdS500ik1G++be5w0Nd90F+rCV3QYn
X-Gm-Gg: AZFdTZdOmm9iEgehnfQgtBQnU6NX1SEQkQ0rmIyfl6/FIufIwFuENK7lc8TJovHVkAW
	/NubLSWeEJPvY7LOfhAcOLMXNBHjlosRNixL+zfTgOcVAsGeLgWgLYwZt15qE9ezXc+XveLIdnM
	9ihIxOWGWuUAMXxq1WJDY6fvtOYxpgzgRJXmS2vpoXos0AScdmFw+9lAS/t1lGRjaivaDAwf0vn
	33YBXts38ipTPjbYdHq8R7ABcd3M4/vUfbl0hQOJi1w6MIoChiNlj5dTF3qzdm2sdzlu7rAnm+9
	9pCp2piVwrRtL44jGxBH0adQr2/Cz5JQEzDP4MNOFSkqqK1EfBqiUf9vm1qaq6irYmbiQM96XIS
	GCYEeF3tOEdJM7cE9jUWXLSenNtoBunrbmQcSqGsbXL4sFQPDZGqsFUIBTWsuo2QZ0Q/cIXvYaL
	FCXMqB6WRUiikwCS8AyCqyovYJNxnY4k/VgeC7PPQgwz1EdbeKfLALLshSfSjo3QH1H3VKkazF1
	QRKe/vJSCrqaxfrphCC+6jhYZ44VI4AdfbLOUry9Kq3MVANzSR9+3VO0EpqNVNMzVtOSbj0lFch
	hV3w/5QqCBFuTB6+2qBhfrK2j5t6Bb/dGwn/oKOG2QQtg/H14Xc=
X-Received: by 2002:a05:701b:2604:b0:1b5:49da:b93e with SMTP id a92af1059eb24-1b5568bc648mr29469875c88.26.1795957330292;
        Sun, 29 Nov 2026 05:02:10 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm16910802c88.7.2026.11.29.05.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:02:09 -0800 (PST)
Message-ID: <3d184aab-4bf9-42cc-89a6-25f27e8ddcc1@gmail.com>
Date: Sun, 29 Nov 2026 21:02:03 +0800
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
Subject: Re: [PATCH v4 0/9] docs/zh_CN: align translation paths and update
 guides
To: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Weijie Yuan <wy@wyuan.org>,
 Chen-Yu Yeh <chenyou910331@gmail.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261128064916.3481435-1-dzm91@hust.edu.cn>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261128064916.3481435-1-dzm91@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Applied, thanks!

On 2026/11/28 14:49, Dongliang Mu wrote:
> Several Chinese translations are no longer at the same relative paths as
> their English originals, and some Original fields are stale. This series
> moves the translations to matching paths, adjusts their indexes, and
> removes stale Original fields. It also updates selected translations to
> newer English commits.
>
> v3->v4:
> - Rebase onto docs-next and retain the translated process/changes.rst
>    in the reorganized process index.
> - Add Yanteng Si's Reviewed-by tag to all nine patches.
>
> v2->v3:
> - Remove unused top-level labels from the translated V4L driver index,
>    process index, and magic-number guide.
> - Update the zh_TW admin-guide README reference to the relocated zh_CN
>    GDB debugging guide.
>
> v1->v2:
> - Drop the unused top-level readme_zh label from the translated
>    admin-guide README.
>
> Dongliang Mu (9):
>    docs/zh_CN: update admin-guide/index.rst translation
>    docs/zh_CN: update admin-guide/README.rst translation
>    docs/zh_CN: add media administrator guide translations
>    docs/zh_CN: reorganize process debugging guides
>    docs/zh_CN: update magic-number to match upstream
>    docs/zh_CN: reorganize media driver API translations
>    docs/zh_CN: move GFS2 translations into filesystems/gfs2
>    docs/zh_CN: update networking/xfrm/xfrm_proc.rst translation
>    docs/zh_CN: remove stale Original fields from SCSI and IPE
>      translations
>
>   .../translations/zh_CN/admin-guide/README.rst |  87 +-
>   .../translations/zh_CN/admin-guide/index.rst  |  12 +-
>   .../zh_CN/admin-guide/media/index.rst         |  54 +
>   .../zh_CN/admin-guide/media/omap3isp.rst      |  95 ++
>   .../zh_CN/admin-guide/media/v4l-drivers.rst   |  42 +
>   .../translations/zh_CN/dev-tools/index.rst    |  37 +-
>   .../translations/zh_CN/driver-api/index.rst   | 232 +++--
>   .../zh_CN/driver-api/media/index.rst          |  52 +
>   .../zh_CN/driver-api/media/v4l2-core.rst      |  36 +
>   .../zh_CN/driver-api/media/v4l2-dev.rst       | 286 ++++++
>   .../zh_CN/driver-api/media/v4l2-device.rst    | 127 +++
>   .../zh_CN/driver-api/media/v4l2-event.rst     | 124 +++
>   .../zh_CN/driver-api/media/v4l2-fh.rst        | 123 +++
>   .../zh_CN/driver-api/media/v4l2-intro.rst     |  75 ++
>   .../zh_CN/driver-api/media/v4l2-subdev.rst    | 491 +++++++++
>   .../{gfs2-glocks.rst => gfs2/glocks.rst}      |   4 +-
>   .../filesystems/{gfs2.rst => gfs2/index.rst}  |  18 +-
>   .../{gfs2-uevents.rst => gfs2/uevents.rst}    |   4 +-
>   .../translations/zh_CN/filesystems/index.rst  | 112 +-
>   .../translations/zh_CN/networking/index.rst   | 238 +++--
>   .../zh_CN/networking/xfrm/index.rst           |  20 +
>   .../zh_CN/networking/{ => xfrm}/xfrm_proc.rst |   4 +-
>   .../zh_CN/process/applying-patches.rst        |   2 +
>   .../debugging}/gdb-kernel-debugging.rst       |  15 +-
>   .../zh_CN/process/debugging/index.rst         |  62 ++
>   .../translations/zh_CN/process/index.rst      | 109 +-
>   .../translations/zh_CN/scsi/wd719x.rst        |   2 -
>   .../translations/zh_CN/security/ipe.rst       |   2 -
>   .../translations/zh_CN/staging/index.rst      |   6 +-
>   .../{process => staging}/magic-number.rst     |  33 +-
>   .../zh_CN/video4linux/omap3isp.txt            | 277 -----
>   .../zh_CN/video4linux/v4l2-framework.txt      | 958 ------------------
>   .../translations/zh_TW/admin-guide/README.rst |   2 +-
>   33 files changed, 2127 insertions(+), 1614 deletions(-)
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/index.rst
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/omap3isp.rst
>   create mode 100644 Documentation/translations/zh_CN/admin-guide/media/v4l-drivers.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/index.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-core.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-dev.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-device.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-event.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-fh.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-intro.rst
>   create mode 100644 Documentation/translations/zh_CN/driver-api/media/v4l2-subdev.rst
>   rename Documentation/translations/zh_CN/filesystems/{gfs2-glocks.rst => gfs2/glocks.rst} (99%)
>   rename Documentation/translations/zh_CN/filesystems/{gfs2.rst => gfs2/index.rst} (93%)
>   rename Documentation/translations/zh_CN/filesystems/{gfs2-uevents.rst => gfs2/uevents.rst} (97%)
>   create mode 100644 Documentation/translations/zh_CN/networking/xfrm/index.rst
>   rename Documentation/translations/zh_CN/networking/{ => xfrm}/xfrm_proc.rst (96%)
>   rename Documentation/translations/zh_CN/{dev-tools => process/debugging}/gdb-kernel-debugging.rst (93%)
>   create mode 100644 Documentation/translations/zh_CN/process/debugging/index.rst
>   rename Documentation/translations/zh_CN/{process => staging}/magic-number.rst (58%)
>   delete mode 100644 Documentation/translations/zh_CN/video4linux/omap3isp.txt
>   delete mode 100644 Documentation/translations/zh_CN/video4linux/v4l2-framework.txt
>

