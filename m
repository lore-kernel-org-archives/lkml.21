Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798821369;
	b=DoD7jp8UdgIcTc72UbJDLduEsq9GhNWAdLFTfj5/COmL77fZdGIcWPrdu/3E0qaY9uyq
	 5WIxuieo1UVMbUoTF5R46PSSkCqip/m6S98+MkbW8Hqj/yd1gL1u7FQC9LX2dEaMsxsRo
	 ErTChxHxSh5Pst2IPw4E7JNa1dE9cR4a/NpyMx3W36XsUlLj0uZBSjWa0hoHRRoyc/ZTM
	 7dxII7ahwlgSqXAnk2R7K7gAZoiCmNoqOQzCAHpZfMBDVaqrxUsjsgFN+13ctqKMCcONT
	 yEwQafb4DX8MfDG0qKe01izATS+BdNM1RL9zWPHAqQMXDVruo2Q60zCAz9mmO2sbNQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
	b=lwJskEDPKbmo1uz40CgmDzj1uO+vq+UnmmyoUW4o/vhH+cIdoSHPEW1i4Sd2uyIsTqZT
	 SUlivGHtuyK4jhI8qUwAmZBhVWcCcPglcoYmsjDlrzxpveplMy8ldMlrzUe4+cw7NWt08
	 mLRWR9lOp3enSMAPxyIclmdVTgCZJnSC8dUzmG/VPFf+vJMICtw8e0GYAuC6f8q4W71Rb
	 L5e3qqMors5N+tUXqdqP4norPJhLmAfPeSe0vWtuGY8YnemW9QTg3IWvERoyx2O7A8Wr7
	 WrN3yava6NXptXGxNq/veuDCT3+ORh+ezqybvp4Dywa1HLAcZ4MH/KHf+BmpzqJBAsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPc1ne5H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5D2606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 16:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5D2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPc1ne5H
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4647181f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 08:36:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798821367; cv=none;
        d=google.com; s=arc-20260327;
        b=Yl3Iai7SymuqORbExJj+auLWQQZqSKaKzZbJdf9rAej4DJI7kH61OUncQbWj4iTqLb
         OwVb3UIO0NWl6hYUmCywPK4LaLKHgLsh1xGCgumRY26BImue+G4UjQG0udUw6Mj3qJBl
         IiSDw9six+FS+wFnqBd08cBW9orV7LGZKSGRSBE6+rQbToA+QW2sb9xjvzNYw0sSrdot
         jlTR9+gy0RSyWXPXioLi0E8MONwQL7S5kfRKx5/x/DTlrISUnpOBKvZKzo3Ka065IQ2c
         PsF9m5Pp0Glv3NKAEVNaQMQycuQtM19450Dx56u3D+GGZpV/LprHXvNQckInKsm5c0nP
         ZeQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        fh=zdKzpixrjEGIik2EIV7J6IGl5zdwJTwnR4Z5Oo7AQwg=;
        b=HFpO3EinyMfPELdOGe6oSMZGfTB7Tyvf9/C50E1h/2XzH8DHeblWfe0vR7dIbsN2yg
         zwf8kzjOSr1b+PplqaV9dyb7A30UuVX2CUNLc6LBGo4Ri/y5RfolkHbV8BgF0caLNxzH
         C9wC1fFZFmufXCEq6IjCx+C48ImYrbdSxg4IJvGaWhH+ayzKLZAT2zxh8V9XDSzM8hov
         K6RQrgurEAAlWlNX9FxsqkNWOrIgkQ4MAPfpZIQLuK55MCkwr3OZbfIrbPndybHwqdMF
         fypgPWEJ3rn8HOkVnl1Opo/W9r7uiCq5ZHuloT9nBrvNu1c9v9XafrnmlJi/5kM/M1G5
         0d+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821367; x=1799426167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        b=fPc1ne5H8UyyxHx9CI0wjsm4Bv8sBydXXZhGIp/h/ne+0hhiIJtNck3P1CgZNGODDD
         6BzbfpAvTDQn6QdmTsjCN55D1GDX/Eb4t5wm0DQe3vTxCcaOySZBDkLX+O2IdGb7U2Pc
         UZAbMXr8lrJbUayoCWa1M9Vb005nCRnWeMQo6/M2aGx78jWW0231KTO6FlbXtyuTJIAw
         79/aPEJgCd9paC4MqlePi/z4B0YHBjL2/cAyYy8fIhgFPtGVHTHQfTglNmiN63KLBgSa
         7AsQvW0uR0B/q2wekp3DZ7Bc4b3pQHsYOmKetnh2PDzEr7mDvg+3DMOUAnDK72paeLN9
         xpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821367; x=1799426167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJpZklk/V9QffpNYSRqQ1ONLzeQNvmAGjICOVTj4oEk=;
        b=DB9hu7e2oDEF8WYMkMPcwL57KWtI6xIF7Xu0V6eEzbU1dHL657VJfl0rZT6QzJ2jbD
         PersGZFFptKLt3TRu+XRMet/qqoFTmHZF5f6wuHzBgsGVoEga19a7sm/za8m1AfBavVI
         //KE/gO/TG/LPjVVS9UpsJzaB7DH3nulwPGagJ7jbVbtgX2IONWazQiULZRIhLTJwrO2
         +k1mrbrQTma5/xcEiL1Pwhd3MtfRKycgmi9tFkf1iq73L2zq0hX99mnjLPziH+QqJk0G
         wF0U34z4g0djbGi/Tsg42loxuVtdu5ssoLh0kdeQZ1g7IpabUN8HdmKczEeJ+80gkQha
         wwJQ==
X-Forwarded-Encrypted: i=1; AL+hErEpVTZJhhdDLtkwWgqLs9ZZBym7aK/5rY7nXq4E9qTcMTi3wfepeA/8sDHRIVmJ1fewAQ1AlHsB20lmkUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZwffXGa+2ZUabiSMfAJb/E4uYuNaPr5lUsDfG6AhDvXZ9mJOU
	PzQE3aMAy067LPeanNSi0FNhaBEgDdqU6ye3PGe0W9drN0pC+qbjkRlrPhfiYkedZe6z4NALgXg
	Amhc/BRcQAF2JjqGkuU2P9eJFc3el2Bo=
X-Gm-Gg: AZFdTZe87ZurFNDL590pCEHqmaZ6k1jtR7H8g8IPVWRiIsU1vMnqjdv8Dgmqw5Nscfz
	NDLx3XK8Et1mg3/m9LlbxK4QtY2tiV5mQ4txOKL9ADKhDivHgCs555MbDQPbozB5nFEATmWL02+
	96rzjynnoo3R2sxFdHjKGsaNIEhxny6/gEQG7oTj36DqTGD2Ldyh2pUBULFG+F2PefwIU4r/pyQ
	L0nSO+np6rGdA1/Xj8DPSFwW5HAM4eeo5MxwUVGaSLTxkZy7uPyzk37DXr51V5pAawvJuas4nby
	VTnb++F+/O+0hP9Td66J0DTz2g/HAFjsWY/7X/Z4tscAdk6o9IAv9u9GtiKA9nw7O3dt/3ZnvpQ
	FiurnUBvdsNqvox/tBkrr6UOiv3+PZapcMGiRX94ugvPXt8nU6smfzo2g+5W4S19jnbmCgDFXr5
	NsCMAjJeRf3PCbDw==
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id
 ffacd0b85a97d-4f00dbfc839mr52293402f8f.23.1798821367069; Fri, 01 Jan 2027
 08:36:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Fatih Karatay <karatayy61@gmail.com>
Date: Fri, 1 Jan 2027 19:35:55 +0300
X-Gm-Features: Aa3M54pSFHxa5jkB1iVRhqWKt8Lu1pH5VSQ2nsKFxIUY9oF9uX_trtnBv2oZX4g
Message-ID: <CAAuFm2L-DeH51craUGuXjfgTkWHcGLJU2jw6aazsoXX8bufjEQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/1] ALSA: hda/conexant: Fix speaker and headphone
 routing on Huawei MateBook 16s
To: xiedada@xiedada.net, christophm30@gmail.com
Cc: tiwai@suse.com, perex@perex.cz, qbarabanov@gmail.com, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[In reply to https://lore.kernel.org/linux-sound/CAHB2gtTd7JCHWG3MCLe3KzoXz=
GapYXpXP57MBYKAxcjaWN0eQg@mail.gmail.com/
]

Hi Xie, hi Christoph,

Christoph M=C3=BCllner wrote:
> With a headphone plugged in, the user can still select the speaker,
> e.g. in the GNOME sound settings.
> UCM then mutes the headphone DAC 0x10 and unmutes the speaker DAC 0x11.
> If the routing follows the jack only, pin 0x16 stays connected to DAC 0x1=
0 and
> the speaker EAPD stays off, so I'd expect no sound at all.
> [...]
> Could you check what happens on your machine?

I can confirm this on a CREF-XX (BIOS 1.25, PCI SSID 19e5:3e5f, codec
SSID 19e5:3281).  With v5, selecting the speaker in the KDE sound
settings while a headphone is plugged in gives no sound from either
output.  The state at that point:

  Headphone Jack             on
  Headphone Playback Switch  off
  Speaker Playback Switch    on
  0x16 connection select     0x10
  0x17 EAPD                  0x0
  GPIO1                      low

Selecting the headphone again brings the sound back.  With Christoph's
v2 the speaker plays in the same case.

Everything else I tried with v5 works here: boot with and without a
headphone, plugging and unplugging it, playback after 30 seconds of
silence, and suspend/resume (s2idle) with and without a headphone.

Setup: Fedora 45, kernel 7.3.11, SOF driver, PipeWire 1.6.12.  I built
the 7.3.11 conexant driver as an out-of-tree module, with the MateBook 14
fixup (b57f5571a3e8) and v5 applied.

One more data point regarding the static connection list that Takashi
mentioned for v4: I have been using a local fixup that binds both pins
to DAC 0x10 with snd_hda_override_conn_list().  That works on this
machine, but it still has to switch GPIO1 and the speaker EAPD from a
jack callback, and it leaves a single output, so the speaker can't be
selected with a headphone plugged in either.

I did the listening tests myself.  The local fixup, the test script and
this mail were written with the help of an AI assistant (Claude).

Thanks,
Fatih
