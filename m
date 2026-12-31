Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702652;
	b=JAcBi27bpYCgA+/kx7iAlhu1Fgv9yk5k8jJ5O/U1NXJqknAmCZRRpCSapHJiMH6pbiPY
	 nxjvP58wcLEK8ZwTkTUXfaKfqgDeOQsRjfjO5zAwNIemJnL7QWIfhGIBJf3GQZv/BI3/a
	 ww0NJ08fnJ61v+nRah7exb3l4jjbXqfHwPmtPknPChPmlTHVQVXIt0MYFPR+5lM6V9g4T
	 DPWRFTCE18Pr6w2Vv47bSQbiSfywjcnWYMqJy+OIkrpu/6tB0FLK4eV0x5vCflp21eEKi
	 yvIaLbrRIWD0ZB9utjt+KwNYJCD9B8HBEWIAThZ0/+t4OxImsr/npxL9zerNTpz1iPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702652;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=1mbeg+dSlEGS6TRFczPcWEbfaGcim833m3juYz987kg=;
	b=2J/AZ2afdJ05vup2biOAAME97/5sKAVm2YKmMM+PUMWJoLLgLFVcczzm6si/MZQtSriZ
	 aTjJEb6HBsyr9KclSXhg0W1K0ycsp1Z19aRX4SA6PcdqGdxGoIkZGj3O0ZXrzLZBdM3bL
	 iU8GNiJznIRQzxC+z0EEb8eTX9WqILvrzPPdIhgKofuWHcuwFINUEoUKSzwwOm2KxllOV
	 vgVHwmdh39KNjol4fmYcE2iP9T9OnyuUB0ClvR8aOk8ZR9nwL+JUC/k1V2FRx440qvcgN
	 AB8MSmXmBvar7QumgOAbPnTUqa4b2h7yK1LP8vlgOZlna/Bw5kQkUG+aTM98ub1MDNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=P1AlSp5A;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AD1606A696
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AD1606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=P1AlSp5A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798702641;
	bh=1mbeg+dSlEGS6TRFczPcWEbfaGcim833m3juYz987kg=;
	h=Mime-Version:Date:Message-Id:From:To:Subject;
	b=P1AlSp5Al7i4yhkmhWSpMziCf191waUgmM6r/JXc7Adk+S5cRKEbXLKLqBL8ari+p
	 fCUK5hE/7+4TccsAqgY1gfia971oxfxtQXrKipc2vLYEXQrxZ3deLnf1aCpUJRoHy8
	 XJZjNA/pRfnV2SLcRc7J0EARCkdD7qggIGx0Up5Y=
X-QQ-mid: zesmtpgz8t1798702639tfcdb10a8
X-QQ-Originating-IP: 0/chxjOCf2QVb0H6PGqcCeQZQaEu4yIFQD8HCzblqiw=
Received: from localhost ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 15:37:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16835464174678263911
EX-QQ-RecipientCnt: 13
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 15:37:17 +0800
Message-Id: <DNYQVCBJ633V.27Y7XDJ4OJX7Y@linux.spacemit.com>
From: "Baihui Liang" <liangbaihui@linux.spacemit.com>
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: "alessio.belle" <alessio.belle@imgtec.com>, "luigi.santivetti"
 <luigi.santivetti@imgtec.com>, "maarten.lankhorst"
 <maarten.lankhorst@linux.intel.com>, "mripard" <mripard@kernel.org>,
 "tzimmermann" <tzimmermann@suse.de>, "airlied" <airlied@gmail.com>,
 "simona" <simona@ffwll.ch>, "imagination"
 <imagination@lists.freedesktop.org>, "dri-devel"
 <dri-devel@lists.freedesktop.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>, "troy.mitchell"
 <troy.mitchell@linux.spacemit.com>, "Brajesh.Gupta"
 <Brajesh.Gupta@imgtec.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
X-Mailer: aerc 0.17.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com> <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com> <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com> <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
In-Reply-To: <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NIzMBgenmFvt0CoXQqi4UyjvU1NoalvyO/2Cph0a8sPeN+yFMRcDOtV8
	HCGDJ7FtUknCsDvQGnCNU7JNk9FEpvUHPQ6RZfOYEcml1kX3P7OVEwlTVq6dMk7xd3bdCTr
	v8IAcSWhez8jGdf6JZX444ZvFfrB+p5G4G1NJIJ3bf0YAVyZYlYL1wcJUbYWhEmZCX4340f
	/DEX4CE9BzmxJyxzlT5ja6ESmTkX57EXE5m+AOwAExMWfoq5TdHUrkXvmfYxwHFnwVohDcO
	28MfbqHzyuwEbDGX9s2chkR/kKs9lqCp/4mqLLsSWt6thcEFlyv9R36GpUeRcMEwJt5Vwbo
	bDVzqueFPVlSM+JFXBloTpcNWJ7N89uVYP1AwzLXlbrYnqcBSCEjhEPH1Tqd0cNpJ8QBbYS
	GVbsKl/6WDLXT0glcQ6C7yvyD3QHthLr5v7U12hNxuzpsGZDUmoXsD8Bw6dSYNb5E9lOMqY
	AjfyE5w6xND0IL45mcULmDMq0CVOQTx46dHQblWeUuQvqyMk0h74x1zh0Fp+B+GZW5j7Mcs
	1PToH/42OWUwNATm5GI1t3gvR5HZDvXYrfi1yOI0HrcVn4hxrTEUWZW9ssN35kI1KDn5CvD
	G5ojktjl52uw3igiGKdgyQYXyavEu0OJjxIJeaSmdfztjQ19C1FHcfRtPmGl9k4fCrRhUdv
	YC1pm6kFQwq/FrhiqlMqJhpy70faWN5OnycD9B2Qt5zIl/j7Tm5ZNKfLydaNbdZGq09vdYt
	tLWf7m7FbGemAsTh3ERVumHi/EQ3vhPHMsC7zTTutBquuYpavMVwF8j4qUWJRpXEwODKXvU
	c0Ly5NzEtS3E015xSvce/wdQuX7IIVfWy1u6Hbhc3XEhWBfDdPNyzmwlFQqPeTnl8qOeHX9
	jKl8G2yIVe+2A+NcOM0dRgl6pkr+20d+mChL6CsZFVfVLtgOBG46Frrx7BStmkYlB9sL/NP
	+RN4kAEQg17WBmuKCdqFVEDQ1txSiHzZwz1VzG0rPGOL677/gb6N1Z9UuUDHTOZkCfb4cBT
	wriMh9dpuEMEXmmK4q
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Hi Gyeyoung,

> > Agreed, and I reworked it to:
> >
> >         WRITE_ONCE(pvr_dev->removing, true);
> >         pvr_watchdog_fini(pvr_dev);
> >         drm_dev_unplug(drm_dev);
> >         err =3D pm_runtime_suspend(drm_dev->dev);
> >         if (err < 0)
> >                 drm_err(drm_dev, "Failed to suspend device (%d)\n", err=
);
> >
> >         pm_runtime_disable(drm_dev->dev);
> >         pvr_device_fini(pvr_dev);
> >         pvr_queue_device_fini(pvr_dev);
> >         pvr_context_device_fini(pvr_dev);
> >         pvr_power_domains_fini(pvr_dev);
> >
> >         xa_destroy(&pvr_dev->job_ids);
> >         xa_destroy(&pvr_dev->free_list_ids);
> >         pm_runtime_enable(drm_dev->dev);
> >
>
> I've only looked at the suspend part so far.
> My understanding of the planned v5 is:
> 1. The suspend callback is guarded by drm_dev_enter/exit().
> 2. pvr_remove() unplugs the device, then calls pm_runtime_suspend().
>
> These two seem to conflict. pm_runtime_suspend() ends up calling the
> pvr suspend callback, which will have the enter/exit() pair. Once the
> device is unplugged, drm_dev_enter() fails and the callback returns
> early, so pvr_remove() would not power off the GPU.

Thanks for pointing this out. My original idea was to use the
removing flag to bypass the drm_dev_enter() check during removal.
Sorry I didn't make that clear in my previous reply.

> I think 1 is right. pvr_remove() is the side that always unplugs the
> device, while the suspend callback is the side that has to check
> whether it has been unplugged, so it needs enter/exit().
>
> So 2 seems to be the one to change. I think having pvr_remove() call
> pvr_power_device_off() directly, instead of going through the suspend
> callback, might solve this. What do you think?

That would bypass the runtime PM usage-count check, though, which
was one of Sashiko's concerns with v4.

On second thought, I'd prefer to keep this patch focused on
autosuspend and address the removal ordering separately.

For v5, I've kept the original removal order, with
pm_runtime_suspend() before drm_dev_unplug(). The removing flag
now only skips the firmware idle check, leaving the DRM guard
and runtime PM checks intact.

Does that sound reasonable?

Thanks,
Baihui

