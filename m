Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586446;
	b=2ZmCEjFEHX04pUhapp49VH7waaEfRhBehlVPTON6SQyPgwDJlNUlSCrQihugBT7UUdAy
	 oXUW7ehcXugNYx1Yz4mLblSpiqUcy6J/mRHXMtIq9ZKUkFKBG3WROO4CvHDX1tpoMLssM
	 eQHGSzQfLN6yihEh+mf8rzQwC1i9LI6lyL7mgjjIHLICFNiT01U2qKx4edcUzwe9QqQYw
	 00qDhbuKRK7FDhdoOMG4PfLidFwBivIQbS0iUH5MmPvJurjDdsKw3/81Qy2KpVYnngBFV
	 1Mkxn8c46oWznTJ9pR2h4/oV5GzRprb9wpbkNF6dDZZ6xZ8Px5RPIR6qqItMVtbG/Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
	b=eyy/v9EzqQloGAd9w4Q59MzTEzXr6CyptTA6aYZoW6aTXjg70HvGdVcA7zEI8yqzl9C6
	 kc78uaqzuhLnDOx6scH2mezX2X0xcD2f3CYgoR8NfheWMfa544x2p29J/7Fa639ozXAhp
	 TxuT9FuB2bVCZbw4haIipsYcxXHLXABZLy6tBF4YgFxWMkD4htXcGzOYeDz1aIXmVDEF3
	 eoRXmGNy+Wpuy0Lb4mCEXmwhvjR9/53oZrz5Ft7yIjQ0gT7FG3naHkNLdSS6o2xFNEnAx
	 nvMqiI40Hka14uD+PgjNJSl7HOPRf5aAAfzJTJmSqlaM0BxnyzX4qMMgfuhtv7wX/sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPesvFvY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFA8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPesvFvY
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so16736551fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:34:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586445; cv=none;
        d=google.com; s=arc-20260327;
        b=E0PJZun+m2itig5JvzkBF9ZEH3vr/0mtWpnxjsuywZyNgGglrlvElcQFlhsf0tEOWg
         hLQGyhQ7mQNcdjqrYnRm7hL8YkpHD2wbC7qY12XwJFGM9k9GDkhGcD9hn8QjQlXO03/0
         KKGDGqsHfwrKjrdFxS588CyKfMVB9TBEfhbmaASuNSmN5rgJh6yNLsPADSZYS/LzgQKC
         ftKSptv9+HJLWkZgQ1OmA7Bic5Hr/jp/PSXD66u7zUbh+5b35euAad+TiQOiS8f36hPk
         UwWnfX/SK1VSfHaS5fRbYT9kyggSYQw4dN9qNH+kW69rOAoiiNN6ztj+Od7lEphK+FlG
         10EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        fh=BrzZ0UxoCE6LAL6/n/ALGOWZSBA42aV7DUIN+jUy7h4=;
        b=Vh4jUM3AaIESpvEVcNPGyp6o6Hy5dTXPlvMsKdOHfCfR37CNZIR17yLsVi4uaCR5zo
         /n7psGV0lLPCpi9Bmsb0SGftxFA9ofcKpIqTzAtNeOTbz24msn13fr16S2wMmtR0NLiz
         syXBmM8pB8XEJ1IsNxJw06l1zoPfANYpqQrNNlSOKdrQJxQqtsx7fCsbJgN6yIBL+Bmd
         BSJ+CKop9hO1x7PUp1eWStedWapEjoYhx3Kd4+ODI7QfPTEfX955eyEREmlB+xuvE81J
         w62AUCTqx0A7TPHhGOCvl5biYEUmc2MT/88FKzhQ3ujsU/ayeijdNawwuq3D5smGq3Ik
         /d8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586445; x=1798191245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        b=UPesvFvYsCo4Se6qmltb7phaTKt5r0UejY/e1dIuwGA2RANhynBuxhaz3Csa8FzQnj
         +Hy+zD2+5fJw18zoNG5VJ6VTolkNey1+ZGmsEL/vBLtKnC1YlRfXCgwWxRQEwdHW/oh2
         iLrklWzlXiKxlXeO/Z4BvLlprRES/5AKOSG5amaO9DTLT+MBtJM3TBXm+IsK2AVg4Khx
         RYjv19p0JixTCIkfJ2mzvu6yQHppt6+ZY/JKoxQdANKRghDdh2C8O1gVv5Kurh2Tcqln
         FWqkBTPTzzr1X+h1i3Db7gqFRaufBTjNV+NZBIM9mCev5MEKHTqUMdU/UzbRza71nMo2
         I/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586445; x=1798191245;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F47rHiitAyYcsTYHJwzToVFpEnZWgeIz+BRSPXAEtRY=;
        b=waVqTECE9y1oEqn8OyZn87pWfYDSLb9dGJghcdA455VtOA1r1IjxyJuCvywmwmrl6V
         zcm5DwmddgpuzZnrSL0a8f2csx4iNiDYNfrvjRG9/FSmG7FgthsYGm5k/JnibwMwn14H
         3RXIG4c5Cp9jn17O8oP3x8YYsJVtxZ1SizGru3Dk77ppSyZx5LUBkGcIV7zFXCBp0hML
         4ziT0U3Ph2g6U7mPW8IJs+BoLjjWkVCPMj1V77xx9YcTwOEK/pvMODIW6wPbJs6Yka0Y
         1vMB61NuLNp6ptH/vk8OeRdn+zKGPrqGUqtnA+DQTqztKWQTLQXYVoAa0bo3sG8nAuWL
         zicw==
X-Forwarded-Encrypted: i=1; AL+hErFz0fRpoxfmO5aJUpUMt/rLn4elqs7v1z4SV+ZDxBWGkK6U3KB4t9TtiqAQaXYBaULau4fPbiLCuLtwQZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXZKwvgpfHqbQfjPz4xIYTIa037Qt8bRuHfhLOm06seN7/9qx3
	fr5UeIfxGZBaOotuETcabDIr3prnnToG6ammK1sN1SJnhqnHvysgjpbX5ZE48gXqrqlBDwRxzcB
	NMUzjlSLU+nIurZYMAQJ7Q/lQcr+5HlA=
X-Gm-Gg: AZFdTZeDXYNL6C0yOqRlI1LJ5lEAgaxm60Nt6tKFbrb3XW8fX1cow/WbCmIB9+BYM2Z
	AezH5Jjle+0jM1VmGeQ6npaB0QFlcizCa7syVKX3x7oqP/+GTdZoj6Y5qKZVMqggOFfR6WHGJKO
	k4fTSnqX7YljietqJsgEyAV2I3PPZ7Xw6uaeOzTtRvG5Q7bJxarnX3xN3ZWlQ5BOETh5QBkfwFv
	926f/d5vb0zhirD0W3HQ2MxOWZy2ssLzhIxqyoTbebnjOTiKPFXF0w5yZu2QQjNZgl0LZQpSXoQ
	ZWuMDxkgeUrdbSFSATbns0MjkhSWdGqzSyxD7uZWfpP3oOQ6omFFWIrzp+mOpR8iiItUvmsL5+w
	c9gJC9OPy6POeLlh2W8palCmjCAm0leUaW6dVHTwpWwCGg0fAkxmJN/+Y17nmnPS/8R53/qh7Zd
	RRl+qx5nXrl7VI4iA+FKSWsUncjG3oagNbMk3BURR4rXxWnykj83SpPsj9A8BZueuE1AWKfnJ1o
	hnAyz+y
X-Received: by 2002:a05:651c:50d:b0:3ab:4f5e:3edc with SMTP id
 38308e7fff4ca-3bcdeae0a0fmr4064201fa.15.1797586444309; Fri, 18 Dec 2026
 01:34:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Fri, 18 Dec 2026 10:33:52 +0100
X-Gm-Features: Aa3M54or-IfHHL9U2BFVRpnIVsoXSbLwqNsofPN71p4-CIautHpSQwK2ebWproo
Message-ID: <CAHB2gtR8C7QhwZZ1Gw2nPOH6ppJ3=Sggbnh5WunyD-dhW-jt=A@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware
 power profiles
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>, 
	Zheng Shuyang <yhshzh0@gmail.com>, Denis Yakovlev <mfthesun@vivaldi.net>, 
	Cian Ruane <cian.ruane1@gmail.com>, =?UTF-8?Q?Ren=C3=A9_Fritz?= <rf@colorcube.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:30=E2=80=AFAM Fuwei Xie <12313607@mail.sustech.ed=
u.cn> wrote:
>
> Hi everyone,
>
> Thanks for the earlier review comments and the FMB-P, DRA-XX and
> CREF-XX test reports.
>
> On supported Huawei and HONOR laptops, users can now select
> balanced or performance through platform_profile. The desktop
> can also show the mode selected with Fn+P. Existing hotkeys and
> sysfs paths still work.
>
> I based v6 on pdx86/review-ilpo-next at bc1e05a16227, one commit
> after for-next (e3a6a03b2eae). This includes Cian's keyboard
> backlight support and Eren's charge mode patch. Eren's later fix
> for the MateBook 16s [1] overlaps with patch 3. I'll rebase once
> it lands. Until then, please test only power profiles on CREF-XX.
> Patches 3 and 4 still have the old charge threshold behavior on
> that model. The profile changes are independent of the fix.
>
> Changes since v5 [2]
>
>   - Patch 1 sets the input device's parent once and cleans up if
>     registration fails.
>   - Fn Lock, battery sysfs and debugfs now have separate patches.
>     Patch 4 explains the HWMI status byte and data offsets. Patch 5
>     moves debugfs to the bound device and keeps the flat byte list
>     from v5. As Ren=C3=A9 noted, honor-fmbp-perf used the older nested
>     format.
>   - The driver reports HUNTER as performance. It checks the current
>     mode with GTUB before skipping a repeated request. This keeps
>     HUNTER active.
>   - On battery, the driver returns -EBUSY if the firmware rejects
>     both attempts to set the mode.
>   - If a read fails after a WMI event or on resume, the driver
>     notifies listeners once and retries on the next read or write.
>     If a write fails, it keeps the last valid mode and any pending
>     notification.
>   - Normal reads use the cache. The driver does not poll. If a mode
>     event is lost, reads can return the old mode until the next mode
>     event, resume or a write that rechecks the mode with GTUB.
>   - As in the current driver, 0x2bb is logged as an unknown key.
>     I don't treat it as a mode event.
>
> Testing
>
> Each patch was built with W=3D1 and tested in QEMU with simulated
> WMI replies. Tests covered the keyboard backlight, both battery
> interfaces, Fn Lock, hotkeys and device rebinding. Patch 6 tests
> also covered delayed events, failed reads, rejected writes,
> multiple readers and device power management.
>
> Ren=C3=A9 tested v5 on FMB-P, Denis on DRA-XX and Christoph on CREF-XX.
> Since the patches have changed, I haven't carried over the v5
> Tested-by tags.
>
> Could you help retest v6?

Hi Fuwei,

I tested v6 on the CREF-XX (BIOS 1.25): huawei-wmi.c from bc1e05a16227
with the six patches, built as a module for 7.4.0-rc5.

On battery:
- Writing balanced while balanced is active succeeds (3 of 3).
- Writing performance returns -EBUSY (3 of 3), and the profile stays
  balanced.
- Fn+P does nothing.

On AC:
- Writing balanced and performance in any order works, also twice in a
  row, with a notification per write.
- Fn+P switches between the two, with a notification each time.
- Unplugging the charger in performance: the profile is balanced within
  0.1 s, with a notification. It stays balanced when the charger is
  plugged in again.
- Suspend in performance: the EC falls back to balanced, and the driver
  notifies and reads balanced after the resume.

The hotkeys, the mic mute LED and fn_lock_state still work. Unbinding and
binding each of the three drivers five times is clean, also with lockdep
and profile writes at the same time. I didn't test the charge
thresholds, as you asked.

Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com> # CREF-XX

Thanks,
Christoph

>
>   - Ren=C3=A9, could you check profile switching and the debugfs helper
>     on FMB-P?
>   - Cian, does the keyboard backlight still work on MACHC-WAX9?
>   - Christoph, with CREF-XX running on battery, could you write
>     balanced when it's already active, then try performance?
>   - Denis, on DRA-XX, does HUNTER stay active if you select
>     performance again?
>   - Eren, could you retest suspend and rapid mode changes on CREM-WXX9?
>   - Zheng, can honor-fmbp-perf read the flat debugfs output on FMB-P?
>
> OpenAI Codex helped with the rebase, code, commit messages, this
> letter and QEMU tests. Patch 6 includes Eren's work and his note
> about using Claude.
>
> [1] https://lore.kernel.org/all/20261217-charge-mode-fix-cref-v1-1-a9f322=
259551@protonmail.com/
> [2] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-=
12313607@mail.sustech.edu.cn/
>
> Thanks,
> Fuwei
>
> Fuwei Xie (6):
>   platform/x86: huawei-wmi: Bind hotkeys and key data on the WMI bus
>   platform/x86: huawei-wmi: Share Fn Lock encodings between ACPI and WMI
>   platform/x86: huawei-wmi: Pass the controller to battery attributes
>   platform/x86: huawei-wmi: Use the bound HWMI device for commands
>   platform/x86: huawei-wmi: Use the bound device for debugfs calls
>   platform/x86: huawei-wmi: Expose native firmware power profiles
>
>  drivers/platform/x86/Kconfig      |   1 +
>  drivers/platform/x86/huawei-wmi.c | 938 +++++++++++++++++++-----------
>  2 files changed, 593 insertions(+), 346 deletions(-)
>
>
> base-commit: bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a
