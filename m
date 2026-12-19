Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713541;
	b=jxwR8uNgsKMZSKoQXGeE9G93HB+CmEnJGSFBCoZTkXFaTubvxdmymQs4JGCRBRHpYa+2
	 tlxz3ReKvFaIB8VkceUg4LbWLpjj5QVCrjLbNWuM2tKuDWwpfMMy+EgMvVoymAAgjCAtG
	 Gj6knqjYQR4c0nJYFob64KNl0ZfAhPowIVdDiQXPAe10bQ7uio9BHjTcEE8aeKJgTWjKB
	 CqF7DCzMA2m7GaBGAUDYUHgJTgiUVyj0piy+JFDruxbuzMXdZvKbRCkSL0Yd5l7P12D4c
	 /Xt7aulN3j45e2Z3LlqxiYTrEd/h4AWQENdeAoqjoiCimk7T66UynenBqq+idR1OhLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
	b=3/88URs4A6MbvQf3eGdnBYm14rE55i1LuvwxGb9rqGDVIGocjrmIhQ/6CXjI5YOM35vg
	 JyX1IkC71Vv6zzReV9Z/lUBP8df0JVGG/iCPCJKqCCLmQha+zMGGG5MHdV50O41oSvi2N
	 mAO80gm3c7bKrvwm4xcfdz+nPek+OD/it4ucHsKgbiP2IbKHbb549mX2AxqNhM/lGeW/2
	 FLf5fa4LHEPOA2y/F3mUT51F6xPTPrnCruzOMDBlNReSmd43eL6MtMzgCscvwpLAH7p8C
	 7X6sPUchZNErPUQ8loF9DwXDTMYHYfotZuj6VpaFlfI+0utvMujECFN8dkTIxf+N1jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZMioaqf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF672606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF672606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZMioaqf
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e647b688a3so993877b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:52:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797713540; cv=none;
        d=google.com; s=arc-20260327;
        b=Lh5vALGrtofWf92GagSlzj7uNOIuLK3moppcLeQgO392UZwNRFwatUiyj1lLXh4sa8
         C45j0gJJt3n2U62yU8PWpx5ENpjX45NuKzPS+DzaHG82Ns9gnYQPzatL2xLwLrAjMPA5
         r3bbbXtKUbYr2Ga7lfM/td9BGzj1Q9rSrdQ29/pcVBQqqnB7Z4qDqEVHQ75n+peFx5XM
         07mV4ksLw1j1M7r5mBuYwfdWMa1q8RvtNTOyw9fXRPZPjDtpWVryoc+vnuvvOFV6mnpI
         pD2+0cSc4fFyHgZBsGE1E6C1p4mTvkbQloiOIvRr4ELznTodYYvywTCWg+BybET53P2i
         tB9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        fh=I7WarWINPyK0dkMVHQClUBLmE16Xmdhz0CPjNP9snNc=;
        b=KuhwitHcBmRtZKzmtFDQeAwutbK7eBKN4iRn74U6b9cR25VWBSGh/8EDf7XjNuwapn
         VoAntfubOS+0YPBQJn0TKqxnb0cVSpKoSznEgZDwJWzs/isX7lj1qDxC8nl61OqIcSfC
         GcTAZ2M8kIm/M3o7Gj3srVUSSznlb3W3gevwV/XUbz6frsFQ9r2Dxc+yQ2XmpSpy8ncZ
         9CBIRXkcrQACU2AR+YU2TVfPmzZan+la4pzbI1l7DZBb1dVLel0jFKK9DoGLhq+Uv0Im
         E8zUR57IPiLBbdrZsE74Skd2P99dReVAbuoEVv2Yi0AgwGOpBX3zJACLakPYEuABZXVl
         GilA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713540; x=1798318340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        b=BZMioaqf/xv6rWUV64jGiFQNT9a9V3pOrJ4JyqFSZxxFSF/T7iLlnhYWmDwn5G6u4q
         cLymnN3a1SMazPziy4W9S8otJpBnkkzD0FyK7WFsv6ja5cFj9Sq4VOZf8AeOJ1NUQa4i
         NcLwHHKSbQ42VWTbVzreCzaPpwGHWfBo2kUsSnsGMlHzRyFihzBSyhfOwk0hC4m+c3KF
         EnUnwmE22/G4U953sCQx6yKb+1HuOjCqnvsuXfkaQf6FxTJ6yHrMAJi0FmED3caECPNS
         Wqcl9ig80ixQQ+SVAEQjGuXb2Z1ZnDhnh3Oxx9TImrz+LDbh8/q5+gP0kblWg7AP/wOk
         gn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713540; x=1798318340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlH+y54MWnqL1Foh17XUPrt7zB3IydEmpUpBB8da7B0=;
        b=Ar1iHnhqQunRrEKaMF4lea/780ymiNxtJKeeoBoVEc5Mzxjq+HBN1dZ1xq7h/g/mt+
         ss9Ea0qz+EN8sENFpUiyjyAGjRg4Hngdf2p+eISm4va/oSTNuQwzXWjnzbMaQTk/Xteb
         WHy2f5fdUHaOV0u2YS96fVSFJolSdQcXnKlzL3AXLpVDjUM1wBCo+oX6BiH6a3NlK6nD
         1fU95VG9G5noad9UGUUec8YDPRx44w8uScU/0cRwMR5Wp//IU2TW9yPAq/2OP2p9XNKD
         +eHHuS76JnhlsoE+vNvgYuXiCkORTE92q5WLm35YKBmGg9bCs5yrzCcsoH2seYTjb2ti
         6nxw==
X-Forwarded-Encrypted: i=1; AL+hErFrogPeURxmDDJZ/Nw78AWC9++FQVNmEx2OuFJnnAMAqwe/xq+i9+G53kOH6vmGgfgG476gy0ceMxf3+tk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtFRkT3N0OcOvh5PHrMhap9TVscClUu9Qj58Q2+17yxPaWQZUZ
	pwd7r3LPPM0XSd5TzYR9pk/Gx+2vjgv9n3SgQZ43uwbsNqzLgc+a2qptCEl9f9q3arnyz7k+fUw
	fB5Ev39CJEKx4LoeUGSX+mryphEmYMKc=
X-Gm-Gg: AZFdTZe48WX5rXSFi4laBjuQ0La+l/NXg+wRIv6KCfXh9Xg2cYVrpjtYylhi656viZD
	SR6v1zZvTDPRNkBTpaPih3UT3FjLooOwckdS2oVlkXPB4VVxBsbgetHqVcfzdYtW8Hu1TAclm6z
	sLw8N/sPUmuXUdvOVXqv7wTk5c03tOBICSxtgFeJikHrHvY+bn39XsLN2OqJdtOllBoigiQboqa
	mE82C9um96Mj0GHj7jnaRJOSOnZyefKT253/5jaJ8Fu4r0L+y2kwIlm7fnmspyddc5d74kTqqhm
	oqQRzCIbjdi/K19EQAUIhBkrG/+BaN+evFMUD5loABXpXRuceFXDn4471++BBHkoU9AVCgALylm
	EU8VBz2+39fAk0fSlWx22nYw9IXypbnQy2l9CM7QyzNNdo/rG/rnhmXfy2G801ODa0lcGVUxjTY
	KehWQh
X-Received: by 2002:a17:90b:1fcc:b0:3ac:a6a5:5757 with SMTP id
 98e67ed59e1d1-3b9b3f0f16amr1639960a91.11.1797713540271; Sat, 19 Dec 2026
 12:52:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com>
 <20261216104519.1032985-1-kenhou@kenhou.net> <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
 <20261219155948.21434-1-kenhou@kenhou.net>
In-Reply-To: <20261219155948.21434-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Sat, 19 Dec 2026 12:52:09 -0800
X-Gm-Features: Aa3M54pZ_I1XbQxqi1-czPzDXqIY2foNJ3TqfQjaI5ttzZVzCjma1ARSHzT43Wc
Message-ID: <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>, 
	Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:59=E2=80=AFAM Kenhou Iijima <kenhou@kenhou.net> w=
rote:
>
> Hi Derek,
>
> Thanks for rolling v5. I have rebased the ACK guard onto your v5 series
> and sent it as v7, with Ana Cc'd.

Hi Kenhou,

Looks like you missed the message about be sending a v6. Not a problem
but there may be some more churn. Trying to send today, but testing is
slow. I'll let you know if v7 applies clean or not.

Thanks,
Derek

> The two hunks you flagged moved onto v5 cleanly (__claw_hw_output_report(=
)
> below READ_ONCE(drvdata->suspended), and the -ENODEV && claw_removing()
> early return in claw_rgb_queue_fn() right after claw_apply_rgb_state(),
> ahead of both the -EBUSY re-arm and the retry budget). Two small notes
> on how v7 composes with v5:
>
> - Window-wait exhaustion keeps returning -EBUSY as in v6, so on v5 an
>   RGB update that hits it takes claw_rgb_queue_fn()'s 500 ms -EBUSY
>   deferral rather than burning the 3-retry failure budget. On hardware,
>   routing window exhaustion to the failure budget caused a ~5 s burst of
>   back-to-back SWITCH_MODE writes to give up and leave the MCU LED color
>   stale relative to sysfs, whereas keeping it on the -EBUSY deferral
>   applied the pending RGB state cleanly once the stream stopped.
> - Since v5 9/9 documents closed errno lists for button_m1/m2 and
>   rumble_intensity_*, v7 adds a sentence there noting that writes can
>   also return -EBUSY when an earlier command's ACK stream outlasts the
>   wait bound (along with two minor commit-message clarifications).
>
> I also tested the v5 + v7 stack on the MSI Claw 8 AI+ A2VM (0db0:1901,
> fw 2.30): commit-ACK latency measured 559.6-563.4 ms with subsequent
> profile writes held off until the quiet window closed, concurrent reads
> during a commit ignored the late 0x06 without completing early, queued
> mid-commit SWITCH_MODE ACKs (~16.0 ms burst) drained cleanly before the
> next write, unbind during an open window aborted immediately with
> -ENODEV, and s2idle suspend/resume replayed deferred RGB updates after
> the 500 ms gate.
>
> Thanks,
> Kenhou
