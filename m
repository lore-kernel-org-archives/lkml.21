Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584388;
	b=0P7doc+b01lENLazivh/liNRBpNRfBQ673eP0CGuc28j+jsPTJHI7duYPRMGAtLFjLwj
	 WhkHuN1ZI1waHAHynC+KcMLfEr1aZZ/t7szDjmbRBOJxVbP5EzCszJrUp5oIeDpYQWe9/
	 9UF+2kjDPYPY30N3gOq0zLI2xVR83bNawVcL7YpntbidsYXcYamrPq3J6Rzh6YnHck/ff
	 V0M1ckBURlqqJM7HxpFVm/NGAb7SHLIq5Loe/E5hbgR/FADfpgb4xt9y7K/4ZPwTivsb+
	 3lpzXPXO7yK8MpaFBursuFwtchUIjAN5Ov8ledx0B26liy8GS/NN3l0POoplDLVwBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
	b=p4pO/ZzdEsdtb8E/wlVi2WAXprp6Btsa13/VFKYzSTzrNU49o0pu9npwT62m8QSp630t
	 k3aozLGwWUMu1JAQAW++EO6uyTVthjIM+uaQVO6N4DozIsXqUOk88mCYwG7Lchxea9Af0
	 r7DinTxhGDWOLctS4RP0f8+jUWx6DxxFNqsgaLErnzmpSTEz7bzxolWJR99L83MT4y93O
	 O7elG6qboFZCiGKFKp9RV8hgG7lS3L7SjCXrt0IxLR0U0Sh8YcBbIvddXdxHjvuiwdq1F
	 8dmCaQEcAnQnALojBOlvFOAqR2519oq3zFnQOytTMNIx+LVKjIGQ7wKYRzkQnBLc8KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrcYQfZa;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EF1606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EF1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NrcYQfZa
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86210f31496so1723875a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584387; x=1797189187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
        b=NrcYQfZalIzi2+zWz3dFkd6/KNzSCq5nVkgbXmdWLV2Xt8RjsfaA9RhWciVTzTekjY
         06rfAfQhjPb7Os8t9hzJSs7wHV1SjVRpyIMYARri1sWapiP9tCDjVbR0GXzubUmEggab
         U4mzICuLx2DGtIiWuL+6vDZaVpQCKNPTFDtNpk5nRh/wnSxUrViPc3fzDw41wJ0e+Ftt
         8iEhb+15gRGS1Chz5HK7N6P1R0mrhA7a9xSOy3laSgSQC0Y39WcRuQWA47vli93oiUZO
         TIvDE7TMIsLi8kzONhkrEQ0BPdhufSZSu6wMwS4cz89cJTXpZXwirLuYfPIb6eS10yiT
         0n2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584387; x=1797189187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOK9R4vUE5dHS/oxpuZ8Z0XKzWF+5330TiM7E8ETy04=;
        b=W8NBBHJ7Vz2u4LqxnW0AiMr/qBObS4u2enVE7vAWaWRR/ePEwRDLidyaWeN0nyK+Cq
         C4xlSTew93nsIC/SCMmbASvs3+u5DEXYHP2LFhuP/R0RKgFajMLr+3mxf6xpaz1RTGe8
         6Esi9gjUk7DPO6eJIUb+kM9EbLLq2yF43eUpzaxDrq9TgXPbJNwUwiAboCBQ5WSDMTp+
         FBFGNw5Ce9flY2hqLVauxpfHqzt7wwhZ6yYARaDIjQRkRITPIbDZPbTKwhTctFoIKCaZ
         beyNNtzj3t+9Mopil3TK4It3z1cQ7BFDLjjjuKJvSXMpf8mjkoDNlbMrUCQm1N/bjQ5J
         Vw7w==
X-Forwarded-Encrypted: i=1; AL+hErEnHWEELLNIZQE5dPEqn+HLJhKD8VsCQ3LHxXapizgTJr2wRMJIemBsMWAYTqgBTkTVJnpYirln1+Cp2x8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+C0UtpTmBANuxjdq8zvKDWk7fLtrayDdQHiYZtwY2VvVPVuRT0
	j+dvhm1PVAEts9lxVGjBHbLQtPj0DFw5CK/Yv3U8OFbmJcw82qDFckc3vIB3iUIWaB0=
X-Gm-Gg: AZFdTZfFoy5eehw32pucUPdgOVdN1hBrhqC1GMQaTrxyI9Wxa3S1bk+rhZ0qKSqwM5x
	v7KtWiF0ntytjpXIr56c7nKpqc59Q2N2hT/gtUA0hRJ2GuZeWrqpw3CN0cguvVFHP2Wa9lPg3KA
	cTaYABnBIajkKaCmhpkGJPBX2dOKtH5Iv3zM+mWHYJ2nCivuhKdvFAkuLM+CDdhacDBtEfSZotM
	e1ZtW9vqE0ZaJ670i+5KTZ73Ilxx+Ys1xroqQOOF4bpGuPlW4El5oGU6JktArwc+i6s3ZXvAP1e
	M51sG1DvMiDHzm/9ZFYHfl5of2px50y+p0ZdUlnHvIxAgTgUjl+RhW8W2kEtlHhR5S0TEbGsj0H
	1tvVusPyqIx8FNsaluQX6It9Tg5Pd3hJso2LAXVdicxckBzMPNxcHHeun15vi55nnnuCL7Lsa7/
	wRBM0woLQIC1a8GyRkkcPRsLJzNUfWzYnTFPE8s0ub3BA3ZRhPxPdSHxqYNaxMiKg9+NGC9ERBr
	4OoOUVXsXQmivpd1htgEw/DdBgVjkMmax+Bcn6a3PpUTaL33ZuSBmb7FYd1kXb6Yb1QV35Qynrj
	bXq5XEhXb/W4nguGpO7GwsQ58q62VufXdcLOLP93qOqmIA==
X-Received: by 2002:a05:6830:640c:b0:824:e29:e00e with SMTP id 46e09a7af769-863f89bfa34mr8545591a34.20.1796584387180;
        Sun, 06 Dec 2026 11:13:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8312cdbsm8638151a34.15.2026.12.06.11.13.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:13:05 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v3 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Sun,  6 Dec 2026 13:12:48 -0600
Message-ID: <20261206191248.3615867-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

Hi Christian,

sashiko-bot reviewed 11 of the v3 patches. About half of its points
are about commit messages and Fixes tags; five share one missing
resume callback. Below is what I'd change for a v4, and some
questions for you.

My patches:

1. Patch 16: the comment on res says "0 = 1", but with 0 the control
   shows the raw device value, and with 1 it counts from 0. I'd change
   the comment to "0 = raw value".

2. Patch 19: the commit message says that the driver reads each
   crosspoint at probe, and names a force-set flag. Both are left over
   from before the cache rework. I'd correct them.

3. Resume (patches 12, 14, 15, 19 and 21): the driver sets no resume
   callback. After a reset-resume that keeps the card, the write-only
   controls are not written again, and a put of the cached value on a
   mixer crosspoint sends nothing. Patch 21 also drops the restore
   that the generic FU 12 control did on resume.

   On my iD14 MkI this does not show: on bus power a suspend
   re-enumerates it, and on mains power it keeps its state across a
   reset-resume. But a host can also reset-resume a device that lost
   power. I'd add a patch 22, a resume callback for cached controls:
   - readable channels (the mixer): clear the cache, so that the next
     get reads the device and the next put compares against it;
   - FU 12 on the iD14 MkI: send the cached value again, as the
     generic control did, so its behaviour on resume stays as before;
   - other write-only channels: unchanged; their puts always transfer,
     so a restore from user space repairs them.
   It takes a lock of its own, shared with our get and put, because a
   generic put holds mixer->lock while it resumes the device. A
   transfer error does not fail the resume.

   Apart from FU 12, this follows the vendor: in USB captures of a
   resume, its Windows driver writes no mixer or control state, and
   its application writes that state when it starts. On the EVO4 only
   the mixer is cached, so there the callback only clears the cache and
   sends nothing.

   The cost: after a reset-resume in which the device lost power, the
   mixer shows the device's power-on values, and the other write-only
   controls show the last values sent but are not written again. Only
   user space can write the user's values back, and the usual udev
   rules run alsactl restore only when a card is added. An
   alternative for the mixer is to read each cached channel on resume
   and write it only where the device differs from the cache. Would you
   prefer that, or the simpler version?

   I tested it on the iD14 MkI across a system suspend on mains power
   (card kept): the driver sent the four FU 12 channels again without
   an error, and the mixer reads went to the device. An earlier version
   that sent every write-only channel also passed on bus power, on a
   port where the host does a reset-resume (USB reset, card kept). The
   device kept its state across that reset, so I could not test a
   resume after a real power loss, and I could not test a runtime
   resume.

Your patches:

4. Patch 10: the boolean get now returns 0 for the channels that the
   device does not have. On the EVO4 this changes Mic Playback Switch
   channels 2 and 3 from on (unmuted) to off (muted). Is that what you
   want? If not, I'd read those channels as a device value of 0,
   which gives the old result.

5. Patch 14: the bot sees a race between the get, which sets a cache
   bit, and the UAC2 status interrupt, which clears it without
   mixer->lock. The iD14 MkI control interface has no interrupt
   endpoint. Does the EVO4 send status interrupts? If not, I'd leave
   it as it is.

6. Fixes tags: it suggests one on patch 3 (the access flags move out
   of the info callback, which also fixes a snd_BUG_ON) and on patch 8
   (the length check). I'd add

	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

   to both. Patch 8 comes after the rename, so a backport would need
   adapting. It also asks for more detail in the messages of patches
   3, 4, 5 and 14. Would you like to change any of those?

I'll wait a few days for other comments before I send v4.

Thanks,
Will
