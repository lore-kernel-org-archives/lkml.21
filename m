Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796361115;
	b=VW2Fxg9i8+PwEXrI/wxmYZ+OTGKvhDGKeHDxs4TL9I3m69o3/Mc1Sm3Ynla1P8sBD1aE
	 lhxeK9cWG8AizX3I+/hmNZ1jnsLbKtGhEAWMxq1l4tENNd8wQFCwbN+Y3Gwoh5YSbQsIN
	 ZNXn5VFZ/DX5K3BuakJaRP77rl2KP4UIjNz0vCwVYJyr1Jc3jEnfgRsne7gyYEKISwpKq
	 18xEqUQQDMPaZgprTzDKWmoK65hyRGj1VuPuHK0LGLYoNq1V+Q+eYYO0Y4G4M9iwfcMSA
	 ut4ctYuGcpLL1/HWyvUTsBdrGRXyW62hho58MmqRj9bTUvp5ooO4sg0OPy+dS+RDFGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
	b=kFVaYgy9/HJkNP/iYSujiWMz9qKv3ARACJ/bgXtm7jpqHAEBSE3hxQNsKIWhfUSkhfsO
	 vL/Eai2yV4Vixoo3eXTQ4Tqn76LqxBSKVo/ioVQXObl/BbrMtze3IvxsOBRcf67/QjsQt
	 UPYnEPmxuJgOf8VaLElG72A4UmGr8lyAak9k/HWbOWa7vDosFY7y5JJ8FeDBI1CBjUhqD
	 wD75KPcRrJdqsS1c6WggFguaToB5U7nu/HHv+eSDb1PyO+rrZSyTgCyGG7Ji6iSGj2EsL
	 INvtQUgnAEDWJx7TlpHGrmoMnwwbi9e87JsPzB+3dXgKzZnfEFrxvUEpUpQmtCBsaUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtS2xm0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09735606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09735606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtS2xm0D
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so297536c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796361114; cv=none;
        d=google.com; s=arc-20260327;
        b=EHKa2F+CQJwOzMQKlMii7oEibAdLf209wu4/iygxE0QMmry5DHORr3rGGB1kNjKmaL
         BB3fnC5wZsULufr4rPU2vguEdL7kMQmfVIrY+jWAJM71/JlgN2W88KcEovbZSPz60yjB
         gqxkIY1VzS76QXsMJLSX88HTpoU+Jv+ndgWQFfjIvKiccfG002oCrG1Z13jWIYpU17Pa
         xuk+u/i+1rtHS1+NdzcQNLQ25paH6Txr14B7l9Mvs+xC58eckPKoPTQykodICCq3vz+W
         L46pyTpKM8DXGEHJs7CGFXdeoBhPAy5M1LycQXCKTQm63uGKWhlZLxX1OVkd9Xe8EGst
         nnFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        fh=q/SLNl8KIUtT4RNKmP6EnpWEW/ri2ktOGw/JTHpT+94=;
        b=RhciH+Gk7h61kWb3Bg1VWVR5eD+oStkNtc8NLKMDAaU5nGhviyQZvGOD2Qy0t9RSWB
         1QHL32dNycC3jf86WqJFRRimRNiYlJOuzBp4Tl7lkhKLQirIVuxMIN4nbBkctMncCQvn
         mr3mN1ucbJrIx0f50gVcLHY++fo3pCufzYsuK3sjfyycfRRP7JSND0kR96xshAoyPitK
         UFv6R1dqwEIY5OSZiBkfX4CN6HGxxnDNe28o/NP2c3m1WOnHQTraJiqpAKGgFKNRZ7lN
         NapfxQj/GYVmPLL9haJZsi/NFzRZUVsyMW6jVW4b3cyBo0//lYnoX34mzVktLXHi8IN4
         n25g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361114; x=1796965914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        b=RtS2xm0DBLcU2kTeHIEiSbJRDlto070axJiMgGCWogSSiL4WjqAVY/C0N63z4uH2di
         0zasrhLWQ0KWY6uabZ/WwnIDLXSKtv2O51dSOBJ2EHIFmqlG4zWsKqN4KnDjMY6BtD1j
         LKuk0TercUisZtjHQWLz3+FeE+Thw0wX1YI15B+sQ8HlUBiBVO6hJuVzONQY3BWDBz9G
         94VmrkRX7AQzrr8DUhdC42GwAX0ArjLha1PfrMTLjaC8W1M60pWDqk4YHXV6RifxppYy
         XaEN4XaAdoVNBwArJvlDeIX/bHBTdj12pdydKo0vDMeEtKuV6h9HMXFPLYJdXyF90fQK
         FjRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361114; x=1796965914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yILdyYF+A59IdbA2Oz+Xuz9bAbBQBKWV3VBHzDIfoio=;
        b=nLXNBK22UKRKBdafxxVgX6OjwxaB+VC/e9Y7oWZbuVirTu/SlXVgw+by3tRro/8M1m
         cW3kspgvk2uTUAxn7cdwTeXk3N7E2xHbrK5qrC60tVb0Rg3+4quXmtEXQ6/AKhURMQE3
         FA6Ghz97Eq7/zcRakOMC2rz3vWU31ySj40XUofg6RpEiT/I/enH7o2o21pN+ZrK+EG/M
         YicmGhI2zMzJTaBGAwe/XRYCLKEJaTN6bLms8Uk4ght/52vl4DktHWGr6jd5LFVvpPd/
         qEtRuGElRBPccc+oj58c5rxMJcGHiYvMEPt3rnICniL24fxRh1w16DMpTHSBxNnXH2mK
         Dx3Q==
X-Forwarded-Encrypted: i=1; AL+hErGLka4e0tJlhVbFuIAb56fqo33nUg6H5Jbv01yDEYuBxQQtoUg0F3muS0yj1rrP+dEyrJFX9/NKaYJesNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GjDFCXHqlIfhJwXzbo6kMJxJclQW3Mcx6mG17Jh8bd1abBL+D
	HffVqmcGh3xKBw9+O1ZSosmaBpOZ26XPd6G2R5dlgA5O9GI6PR6+6Fye/yR14wUuO5AU/DNscx0
	6xinPf7jvYxOC04Qq3Ag85GuZPQ4wsRs=
X-Gm-Gg: AZFdTZe7qYnFkL0tZf1tHtpNH50BwOet3BhB0hcPNroMiCklrKdt2pGlxqrByCAiAzP
	52vW9DJzj1a8iid3RHfZ3A3cnLYjS1aBCG4WUswt1hw9yCCUJvXIDY6hIbqxR3GdDrshqaPpM/e
	ESoOVk8qRiP7WZMT4z+AE7QhAgHNfVjmJ+s6NUfshe0afhzX+fTZT1FKItXNc0WPmPweC13XAbY
	6CqFRfRsxjhR6RxpAB2/bW85PeGSeqn8d8zT1CFzfp4DYH+EfaSR+tsQmJVgXZZ6Vnlv4Tabp/Z
	jz4qZyL1hbcr15UQ1vcauaVdUi+TcvR7UVkx6J8kGU/L0+zM6NTEqdUvrBPRnaAWRITvyvq4uYC
	/rvtZyRJuE95X5E0SnXbXqVd2AZhN+eMm6UQauA==
X-Received: by 2002:a05:7022:f905:b0:184:992:c9ec with SMTP id
 a92af1059eb24-1b5d726bf91mr947571c88.38.1796361113934; Thu, 03 Dec 2026
 21:11:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261017013956.2440130-1-derekjohn.clark@gmail.com> <q0185s0r-7nnn-88s1-3362-850r670n8n7s@xreary.bet>
In-Reply-To: <q0185s0r-7nnn-88s1-3362-850r670n8n7s@xreary.bet>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Thu, 3 Dec 2026 21:11:42 -0800
X-Gm-Features: Aa3M54rNiaJFogupCmhCBwQOLzyiexIMbeqeelGqjhWQfHmF_Zu5Wv1BuywtZQc
Message-ID: <CAFqHKT=h6P0i3ihoW=ca62UPhQYZd4aURufNS=FVUwB16giEkg@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] HID: hid-lenovo-go-s: Fix various bugs
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
	"Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:54=E2=80=AFAM Jiri Kosina <jikos@kernel.org> wrote=
:
>
> On Fri, 16 Oct 2026, Derek J. Clark wrote:
>
> > This series fixes various bugs in the hid-lenovo-go-s driver
> >
> > Patch 1 fixes a dropped error on return from mcu_property_out().
> >
> > Patch 2 creates a mechanism to ignore stale responses if they timed out
> > in the previous command.
> >
> > Patch 3 fixes a deadlock if the device is removed while cfg_setup() is
> > running.
> >
> > Patch 4 adds missing pm_ptr to the reset_resume function pointer.
> >
> > Patch 5 adds a kobject_uevent notify during reset-resume to ensure the
> > os_mode return is caught by udev.
> >
> > Patch 6 adds a suspend callback to cancel delayed work and re-queue the
> > cfg_setup if the device was suspended prior to or during the work.
> >
> > Patch 7 moves attribute init to the end of cfg_setup, ensuring the
> > attributes can only be used once the MCU is ready.
> >
> > Patch 8 reorganizes hid_gos_cfg and renames it to gos_cfg_drvdata in
> > preparation for later fixes.
> >
> > Patch 9 moves the static led_classdev to become a member of the drvdata
> > struct.
> >
> > Patch 10 moves drvdata from a static global to a device allocated
> > struct.
> >
> > Patch 11 stops and closes the HID device when probe fails.
>
> Some of the patches don't apply cleanly any more (sorry for the delay),
> could you please base it on for-7.5/lenovo branch and resubmit?
>
> Also, it seems like some of the patches we'd like to have still in 7.4,
> but not all of them.
> If you could separate this into two sets, one for 7.4 and one that could
> wait go in 7.5, that'd be appreciated.
>
> Thanks, and apologies again for the delay,
>

Hi Jiri,

It doesn't apply because v1 was already pushed to Linus' tree for 7.4.
What I'll do is post a new series that contains the delta between v1
and v2, plus feedback from Sashiko on v2 rolled in. That whole series
will go towards 7.5 and I'll CC stable for the fixes so they land ASAP
after they get pulled in. LMK of you'd rather go in a different
direction with it.

Thanks,
Derek

> --
> Jiri Kosina
> SUSE Labs
>
