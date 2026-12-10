Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912418;
	b=2ed0ltUHlsGHTQrCAGnE7oEkF452SwIhzl0wlEfDfeT6zWuKFGvDoAn2dZdrrOkZrELr
	 A7fEpQDuqydFSJYMANkbW7+q4Dmbxz6Ys1dYnWmWmx3P7v/YT3olpLt6DqHQQm2qEodjZ
	 NDDslshkAfjK5i2NKiyTcBziUVKHn8HlUiAosXJnxSXGA7e7soPGPCvkehTa5dRzt6i7P
	 iDxorlsvsmyyzQDC2hE77eimSwXmV4GInsydVFTCVox5StjRm/o4YrXVHQEiab8xuZvYM
	 VAKsdyaq/b8KMAbRDkdL0/PU1woFpF4BACPPb9zsJDXkVPqFl06bq5LjbNvi/U4X8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912418;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
	b=z0XsQnjO0Sg7ooNedf13hXP4hr5wQpPZEv/GdQgSE/mAppBQ14EOYdLipLL+Cyq03fA1
	 EajPLs2eTmTJjZWg/0Ih+Eaz39GrhTmKfmS38m+lX5b41liHQ9DjOH6gq3p+cTaJjqmmf
	 S+imItTWw2vJNsK0xRZXOVVBR7goDaOqxKLw9B6xb71cAl7jPXU2Fx68Ghq3yveHOoeSV
	 vWybpH7YB0Fjpg5rYsxx4TKHfWWd8eGGIBJWFZvYJWT9AKYKRfthcLgHM2WgzKiC2vlVw
	 uFKRGp7vIa/gTVYWGrNeCCHyPX6FJh4x7vfNJZhTKl4bRJt3biM+/WzRmSf1j6OHqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=debian.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175E4606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b3a39d0dso1190154a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:20:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912417; x=1797517217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sr6Jay/dHF8KYlp//WDGleK/5WXX1LbDOTaOBzNBAYw=;
        b=UG3vgRAqVZgooHGifU7Il1hctFG8GGGRCcyclk7Eprg7qDONULuFGE0iFlCrfBuKHI
         mfCSF5kBLLrDEfH2HY6KGgBg/HvfjaU8mpGOJ5BF3h9p/QHVeIQECVegGSREcl8ZcLXW
         8dD3QXc0okZkGxT72g5K2gvzdFvpLSK7NZWy4RFoMuKS7P3vwf9+RvkXi5/tUeYaTjjB
         UJDyQkZCaFYeZ4TBpmZ292c2XJAF//2cOgX6xajKieCbGCOzumEh+Y7IvX98lIsJ+wl0
         eOt3YcyvRtgTyEBLLyjUOXKCIDDJtshLzbZQJTtewQUv4Lxnb3ijVWtTKd9hVrP9OCx8
         INzw==
X-Forwarded-Encrypted: i=1; AL+hErEHy7HlLZuRzgovUZa2IQ3BE67WnsDNIqfBRvL6M8+gVZWZWOlGq4LeXvTB5dwPJnwv3bOcIvgyPIW3MlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+68/avZasXKaZgO1vgobBk/jDimL6ABx49mXBSJhgbzy45MyUO
	HqpQI89qfESBFaxLXIsfSSK3rvpleUJR1pQaNXIKaAT394yVTSEj4JmcVNSE
X-Gm-Gg: AZFdTZf4wvOmZ0SUHwHX8O/Njky4tWpigIjR/in5Ud2iGCO4+BmKM+qwoc6B+oVgq0R
	39U1xCksbNvYFF44p0NSVGcSX5bscq4gCgqKUBx/VJBrGaPzfki7rAS5sPhTnbSgDuQ0je+8mNu
	HeKESXyHSDI6Cv6IpPzsWZ/kl+5xJXSphcxawsaxurFcPmdzanqt3Ess4UxwDinFsy6wsUOncjS
	zvPMZd+Ij3Urujbyk54uw/z3VGdYebDPv2zKFOVv/GKZf2JI6CWpUWQFFdhpZMN4oPqY2DYmDI2
	Lw8bS8d19SB7u6mfE9YUsqz7VEZvT4MVdmRJamR0Bj0ttQlQePqfPx2fyTDQVrNj4f67kAXS36z
	PjIOB/MqOmeJ1j0gDLg7d51ibsNQbTUuyM6QXg1yEMXyyVxe1ROMjNMDI6VMrhvVq8YxdIYqPWd
	rTZO4w6saaDLMNPhCdOz/GZR1OsEuZV7mgoJygCJBPGsKHpWkUL1GXo8Yji49uzg4Yc0AYIM8Jg
	uPyCbC4NbdBIcbrMNBNnWr9vsF0xm8nPEStQ5hMS4te6bd/hmr3HAbIT/+LqbgWUN4r/SD1hDa9
	JNOk3RikfBxKrRVpI3dKIXGocCIXLcjs+zHyTjUo5BnU5jzgUlOxdsvwcCT6D2gdqoJstMPjkTc
	PjPK2L7Ifyefm588T/sNcCBlhELuLs8kPbC71HORZCUJeXQ==
X-Received: by 2002:a05:6808:6807:b0:4fb:6996:aac9 with SMTP id 5614622812f47-57f93de9ea4mr5749341b6e.35.1796912416879;
        Thu, 10 Dec 2026 06:20:16 -0800 (PST)
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com. [209.85.160.53])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d276csm3904801b6e.17.2026.12.10.06.20.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:20:16 -0800 (PST)
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48eee44b908so1231344fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:20:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhxN35i5woJtH0+npvtbaYyss0ZG9fV3bogjAcm6zFhUs+bZhN8XPto4HiBguYXrOxyLD7dgf9i7Ybgy4=@vger.kernel.org
X-Received: by 2002:a05:6870:f614:b0:4a7:4cd1:6f37 with SMTP id
 586e51a60fabf-4f510c6d034mr4820580fac.19.1796912415708; Thu, 10 Dec 2026
 06:20:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143431.19529-1-fourdollars@debian.org>
 <20261209143431.19529-2-fourdollars@debian.org> <87se058qa7.wl-tiwai@suse.de>
In-Reply-To: <87se058qa7.wl-tiwai@suse.de>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Thu, 10 Dec 2026 22:20:03 +0800
X-Gmail-Original-Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
X-Gm-Features: Aa3M54q_hLCpmVq6WTFTGOgmFU-RyrS6f0O7yZAMwNc5ukw5YuhLawGxoTRW89Y
Message-ID: <CAAT15mMz_DQ0UJ7a8fAmFKV5viDrRXoHV2_JPgzrGaMh+8+rjw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ALSA: hda: Fix unbind PM/jack teardown ordering
 and skip blocked jacks on poll
To: Takashi Iwai <tiwai@suse.de>
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, Andrea Righi <arighi@nvidia.com>, 
	linux-sound@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:59=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> On Wed, 09 Dec 2026 15:34:29 +0100,
> Shih-Yuan Lee wrote:
> >
> > Fix three core HD-audio codec teardown and jack-polling races:
> >
> > 1. In hda_codec_driver_remove(), driver->ops->remove() currently runs
> >    before snd_hda_codec_cleanup_for_unbind() calls pm_runtime_disable()=
.
> >    Because __device_release_driver() drops its runtime PM reference bef=
ore
> >    invoking device_remove(), pm_wq can run hda_codec_runtime_suspend() =
->
> >    driver->ops->suspend() concurrently with or after ->remove() frees
> >    codec->spec, causing a use-after-free.  Pin runtime PM active with
> >    pm_runtime_get_sync() across ->remove() and
> >    snd_hda_codec_cleanup_for_unbind() (canceling jackpoll_work again in
> >    case resuming re-armed it), then drop the reference with
> >    pm_runtime_put_noidle() once runtime PM is disabled.
>
> This is OK, but if we do, the coverage of the runtime PM could be
> widen.

Makes sense.  I'll split this into its own patch and widen the
pm_runtime_get_sync() / pm_runtime_put_noidle() coverage to start right
after the ext_ops check (around codec_bind_lock and the rest of the
teardown up to snd_hda_codec_cleanup_for_unbind()).

>
> > 2. In hda_codec_driver_remove(), snd_hda_jack_tbl_disconnect() runs bef=
ore
> >    driver->ops->remove(), unregistering jack->input_dev while codec-pri=
vate
> >    delayed jack detection work (canceled in ->remove()) may still call
> >    snd_jack_report().  Move snd_hda_jack_tbl_disconnect() after
> >    driver->ops->remove().
>
> This looks like a wrong fix.  Conceptually, disconnecting before the
> remove is the right procedure.  The problem is rather the core jack
> layer calls input_unregister_device() that also releases the
> resources.
>
> I guess this should be changed in the core side.  e.g. take the
> refcount before calling input_unregister_device(), then
> input_put_device() at the device free callback for the jack.

Got it, I'll drop the bind.c reorder and fix this in sound/core/jack.c
instead (taking input_get_device() before input_unregister_device() in
snd_jack_dev_disconnect() and calling input_put_device() in
snd_jack_dev_free()).

>
> > 3. In snd_hda_jack_set_dirty_all() and snd_hda_jack_poll_all(), skip ja=
ck
> >    entries with block_report set so software-managed or transitional ja=
cks
> >    are not overwritten with hardware pin sense during jackpoll_ms ticks=
 or
> >    resume.
>
> This has nothing to do with the above two?  Better split.
> Overall, there is no reason to mix all those in a single patch at all.

Right, I shouldn't have bundled them together.  Also, as the bot
pointed out, overloading block_report would break ca0132 and cm9825.
Would a separate flag in struct hda_jack_tbl (e.g. sw_managed) in its
own patch be acceptable for pins without mechanical jack sense?

Also, would you prefer the two core fixes (sound/core/jack.c and
bind.c) sent separately first, or kept at the front of v4?

Regards,
Shih-Yuan Lee
