Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450409;
	b=qZm23RBT1k2qiJ5kgVMgDv7V6ONSZ4EdXitzuXs7CS2FpM6B3ymtHq/Dd/rQFiwna5T+
	 6rV/fYEjWU3brIj+8UTy/nONy+GcNVCOSmeLzt81egSzeyZfVXJHUB/huAgIHWqJ+u4hr
	 MamlQCK1JB5F5bvrnOgBFB3LbS1AqUNT7J1QpD1Mi2lBIaZ6te3roN3Bm1Ey/qEFWKiZK
	 Ha6lE/AEj0V0bmaOddUXmbdqvb/2UA8aKB+9B8zEcKn4veFi/XqEbD2QtN6+QPAW/+UNd
	 vb3v/mpdHtpZ3cS33oaj69riivon0ZEpeHYNxRz1MnrMXDNwynZPKbEJeuFMFtJEFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450409;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=QcX7YUrfu3o0Jclfm6z9AygZHv0N/q60oonDnyMyO34=;
	b=b5x2DiEf6IEmoLFgFqZljrToGdabT6t1RZYEmyXZBmPHwRMNOgWYyGkthSk0ixID+htK
	 1YslgbxS8/BGRocftH5rvGl6MvqdZ2eXhnk69lutg+Z6XUlRdG0f54dd8oyiHkhgh7dL8
	 M7j271+DVd3zLOjNTHwAOiSF4mL1bN2o6T38IXJoRTNEORJNoBHyQqaSAPDC/WLbugKzG
	 X+GTLWfPsTS+3ZIo1eosHBDIJaowzMSyiCWigmaTYZ27oJZnSTv35WsmiCxHLLHih7E1u
	 LWnsXCSiG565aXDFegy+eYsFv88jVEVgkYWaJb/1sry4O3CLBmSrGxg3vgTTe1cFEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=MZYLqLG0;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54F8606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54F8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=MZYLqLG0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798450390;
	bh=QcX7YUrfu3o0Jclfm6z9AygZHv0N/q60oonDnyMyO34=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=MZYLqLG0t8f4a3cHpHCT+JNI1vJvhYnMDmMLFp1h+ymt1XAHBfLV1Eoy7y+WF7hbX
	 K7eDYA0y+ho+NZvJScvYTSlwhL9k+H1YroV/huCWZwMuBzIYyENCfdZVfOakjOENQI
	 hoHaVsU/CPTYW0nyA0N1a1AGTZoq7Yut2OqOtYgE=
X-QQ-mid: esmtpsz18t1798450389tbfcfee66
X-QQ-Originating-IP: LV8eQMfgvW1pfczQvRS2ey2EUhlMslPOvTHqMLvOtiE=
Received: from localhost ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 28 Dec 2026 17:33:06 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14725689287304622146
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
Date: Mon, 28 Dec 2026 17:33:06 +0800
Message-Id: <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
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
X-Mailer: aerc 0.17.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com> <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
In-Reply-To: <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N2K7JO7TcIoEWJo2+J0O79XSR3NWhUvbmGLi8aoKSrlgkhE8F+VX72VY
	oKuquKzEFDYu3jmsBKsE10E/ZoOZaiZd+REjL7XzDZGTK2APMvHDBmTVCQ+VXb3Y4x0zg2s
	Yy2wTz7zpjPcxQpmRFV2ctYDS1yxi18jt6hQOsZ64t+cROdsImG3ZQVlrOUhhRnXSCh1JNY
	B6D7Q5Im/v+ZStlffwZSgH1BcN9keR3wugKmtrBOq7coEZW6LdZaCvEv996YdNey7GhKgMG
	OWnQsDrMeIilyFxcQYFGmb4gjrpdHOORVzSTWO7QPTlMab6fpTPiqyub7fclaggMxBhHvxQ
	PYjZTeguyc3dPFcsgjJCJgvJedM8p7152VVGxvu7dLMPw10K+aVdZMCtlyMRAwrXPalyfZf
	rflQ2ZNZk5/I7jEnMbclCWZzSt6ovB35GTuwW+IlbWwPEQjRsq8YZ0eBj1jlP9exmzC4k4N
	8995fZsUgy2hUh6hiLvcPgkJEqt+7trTkQrJ4Ge7mG37JBY7gj+672MDKBbK/prDQZd27LZ
	OLwzTBRwcPMht4y6s/B7rBgD4nHYNswUbDCtfR8S4Ib4RCjPemv5lc4SYfW7Fq3jmPH7gFj
	piw54yamijaKquR3pvpzlLqiQ2lAZzh7OprTLtUI0KhWFmzVVwI2WKSTj4uA9Mhwcmjyvw+
	qo196Fnrq7yMVCotR//eoR7o1gqgxjf/zjLSK5g8csGXpUXfBQ3n7Rfx6LBUIVvBF/0nx2w
	mC9cnuf/03xXKYTuxmjVNYrA4kwUkPcO7z60pwbe8fN5ix1CSKs7WN3nSt6R3cLY/WSszUv
	JiM4Wqxdp9DFhBHhAVe+KISWhN14LL+yvjqpyK7ujQzo1RdWC5aKdnBgxIERV5BjujdSzob
	coa3OVe3tXSiYdnIpGWcxLJbOFmRNi5VHvzwhRPDo3G8Dp2UeMiOobcY2C3/DXQ08F0+EBp
	Ln4tE+aasPsHcDkXSiLEZn2eMVxZnFg67EZ9nN/BkG3jL1RYsEJkq4iqUJa6qOhs+OgQ=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Hi Gyeyoung,

Thanks for the review.

On Sun Dec 20, 2026 at 10:33 PM CST, Gyeyoung Baek wrote:
> Hi all,
>
> > @@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *=
plat_dev)
> >         struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> >         struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> >
> > +       pm_runtime_disable(drm_dev->dev);
> > +
> >         WARN_ON(!xa_empty(&pvr_dev->job_ids));
> >         WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
> >
> > -       xa_destroy(&pvr_dev->job_ids);
> > -       xa_destroy(&pvr_dev->free_list_ids);
> > +       /*
> > +        * Power the device off before teardown. If this fails the IRQ =
may remain
> > +        * enabled and its handler can still process firmware commands =
and look
> > +        * up free-list IDs, so the ID arrays must outlive pvr_device_f=
ini(),
> > +        * which releases the IRQ.
> > +        */
> > +       if (!pm_runtime_status_suspended(drm_dev->dev)) {
> > +               int err =3D pvr_power_device_off(pvr_dev);
> > +
> > +               if (!err)
> > +                       pm_runtime_set_suspended(drm_dev->dev);
> > +               else
> > +                       drm_err(drm_dev, "Failed to power the device of=
f (%d)\n", err);
> > +       }
> >
> > -       pm_runtime_suspend(drm_dev->dev);
> >         pvr_device_fini(pvr_dev);
> >         drm_dev_unplug(drm_dev);
> >         pvr_watchdog_fini(pvr_dev);
> >         pvr_queue_device_fini(pvr_dev);
> >         pvr_context_device_fini(pvr_dev);
> >         pvr_power_domains_fini(pvr_dev);
> > +
> > +       /* The IRQ is gone now, so the handlers can no longer look thes=
e up. */
> > +       xa_destroy(&pvr_dev->job_ids);
> > +       xa_destroy(&pvr_dev->free_list_ids);
> > +
> > +       pm_runtime_enable(drm_dev->dev);
> >  }
>
> Looking at it again, pvr_remove() seems to have been wrong from the
> start. It should stop all users first, then power off, then release
> resources: resources are still used while stopping users and powering
> off, and the HW must not be in use when it's powered off. sashiko's
> High seems to point at the same thing.
>
> Currently the power-off comes first. As sashiko mentioned, the IRQ
> thread and the watchdog should probably be stopped before it. For the
> watchdog, I think moving pvr_watchdog_fini() before the power-off
> would do. Does that sound right? I'm not sure about the rest.

Agreed, and I reworked it to:=20

	WRITE_ONCE(pvr_dev->removing, true);
	pvr_watchdog_fini(pvr_dev);
	drm_dev_unplug(drm_dev);
	err =3D pm_runtime_suspend(drm_dev->dev);
	if (err < 0)
		drm_err(drm_dev, "Failed to suspend device (%d)\n", err);

	pm_runtime_disable(drm_dev->dev);
	pvr_device_fini(pvr_dev);
	pvr_queue_device_fini(pvr_dev);
	pvr_context_device_fini(pvr_dev);
	pvr_power_domains_fini(pvr_dev);

	xa_destroy(&pvr_dev->job_ids);
	xa_destroy(&pvr_dev->free_list_ids);
	pm_runtime_enable(drm_dev->dev);

I left the IRQ free after power-off: pvr_power_fw_disable() disables it
before pvr_fw_stop(), and pvr_device_fini() frees it afterwards.

> > +pvr_power_device_off(struct pvr_device *pvr_dev)
> >  {
> > -       struct platform_device *plat_dev =3D to_platform_device(dev);
> > -       struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> > -       struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> > -       int err =3D 0;
> > +       struct drm_device *drm_dev =3D from_pvr_device(pvr_dev);
> > +       int err;
> >         int idx;
> >
> >         if (!drm_dev_enter(drm_dev, &idx))
> > @@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
> >         if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
> >                 err =3D pvr_power_fw_disable(pvr_dev, false, true);
> >                 if (err)
> > -                       goto err_drm_dev_exit;
> > +                       goto out;
> >         }
> >
> >         err =3D pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
> >
> > -err_drm_dev_exit:
> > +out:
> >         drm_dev_exit(idx);
> >
> >         return err;
> >  }
>
> As far as I understand, drm_dev_register/unplug() expose the device
> to userspace and pair with probe/remove. drm_dev_enter/exit() seem to
> be the guard used within that window, by paths like ioctls and
> runtime PM callbacks.
>
> pvr_remove() does the unplug itself, so it has no reason to take that
> guard. So how about keeping pvr_power_device_off() as a plain HW power-of=
f
> without enter/exit?
Agreed, will change it.

> > +int
> > +pvr_power_device_suspend(struct device *dev)
> > +{
> > +       struct platform_device *plat_dev =3D to_platform_device(dev);
> > +       struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> > +       struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> > +
> > +       if (!pvr_power_is_idle(pvr_dev)) {
> > +               /*
> > +                * The firmware has not drained the GPU yet. Refresh la=
st_busy so
> > +                * the PM core reschedules the autosuspend and retries =
this callback
> > +                * until the firmware becomes idle.
> > +                */
> > +               pm_runtime_mark_last_busy(dev);
> > +
> > +               return -EBUSY;
> > +       }
> > +
> > +       return pvr_power_device_off(pvr_dev);
> > +}
>
> The enter/exit pair could stay here as in v3. That would also put the
> idle check inside the guard and resolve sashiko's Medium?
Agreed.

BR,
Baihui
