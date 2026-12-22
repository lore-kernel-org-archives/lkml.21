Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979181;
	b=40TRnFa/nOnCrAx5VShT95qb92Cr4zGm4WZUe1Iop8Qv9XXIA3NrPcAcuJADKJxQpt/8
	 jWmP4txYMeF2kzfg21zsReu1sYFEVBvR+hdh4Ks42oJflat1+jlVHP7Ac+wJQfdfBNuHV
	 vQY2Bfet3FfMriTKy3sxEZCGrG1Jvspuddsjs8PrNgUUVg6a8cmIMCRa6vZo4jPOO6YlV
	 CkiGGIcENgtQ4kHW9fBPUd+r7Y8jHcXTcMbGRKwAophdqY8xSHjcm6/5BbuDs6TbKveX2
	 l7Ra22+iVoVGwSoJXGh6+8OCrDveQpMQJtdD8WCYyEykACEga91SG1ZnkDS0V3gDGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
	b=e/VT4Y+FRkrKdQseuZDEh/uKQTcLxV9UIPKSb6akluz2TLo5UH0mTzKQJC+hJwK84S9A
	 JfaxOjaVI7iQ5sEbWvoLBxAWI5NoJA6sT1tx0GuvyzkmY2Il2/jwAfeH5bbGXmWnoaE5i
	 sJEv1Dr3HnYVy8XUSU0SeRmtKB2WZuz/hLF2mygEOJJjXRSL6MDbHMSLtT9bO4/lQ9JNu
	 e1mpQa1bR6deUOpPGlLb1vYWnHZDENxkTSGV4wA6Hk/9gPAV0/jSD7MEQvVZIDGEGvlzI
	 rTU4Kb4fnP1qaBrje/2JWmxMaL7ovsWXTFrihgyzeMhGX4ZNrB4965uU1x0MMy9Ucvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvFtBdip;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EC0606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EC0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvFtBdip
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56077e73778so11558551cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979180; x=1798583980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
        b=xvFtBdip5fnau2bvZ+usV6T+236Cg3c+4GkqTofs0RnJ5AqZHFyh8I1mB1TVDJu/6u
         8lVONQonpDaxMWFGo3ykUhRfLHxpD3j3oq+JvZc9eIy+NrtlZrL4XXBlS4Vd69vmdFm9
         /fSlHU+gpKn+nJ7bZr47tqwSLqScH6JvBmehBtvpofy1cL98tg6vtC1tZ/bckc5tO5WZ
         mbEUOToKYmcjJctZtFt0qVkcmNzoyF01UMOaRz18ky6684F+7A37ertAG81C4NQKV1TD
         oCevSQOF4cQgDzq9tzpjLnJ5Z+qk4nut8VXeTzV6r/5abikuHi//gzgbb86koxyWbaFT
         7qZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979180; x=1798583980;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0tmn3iAYg5SbJOcYp4h51R3UfRZEoxMCRaqCjRaBEs=;
        b=180yqUdOW/9SuWZLfRQAn1QboKhmrdpoff6d+MqapP3Gmd/l+ksn97s1W2cSfXQJQj
         gb1kHGLwN87n9xVoqeWRC9xH+amqP+JoKIH5pTc7YyElEmJFutnyxjoDBFKTqHpcy3VG
         txieNg6e6aldatawJQDel7G3TCN8fF2QmzQVSC6X4iRia1/+Fhz/Owq0ua2rI5y6Jf6D
         OBJ4x+PbbkQxtbO5enLGfbcrQps9V/M+VGPBfHt+C3geobNXxjmDW047aVtv9CNmDAGZ
         VXKEyARM2goBUa64xlf8H2WhpRww53gMkqs3ac2gMSLYzClY1JOYzqbyLo2ob2o+QMvh
         180A==
X-Forwarded-Encrypted: i=1; AL+hErF8PPBWnuNrs2A6zcmftS8D4fqw65hb+aU+s4OY2B/s1XbzvkQW/DIE3tp2Km3OjkNK4+esEm3cBFQU84g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX6R9PiTVmxXjMfWM2kvidX2FRYiv5PcDjt8+CClgKPiJGKbVO
	RRy2KRfHsILiOwv0dkWRne5Mpq5scE7sKPJfKwDCGplk6f4akTGMkcKnCFATKp8K
X-Gm-Gg: AZFdTZf9soilVjDeTAj5gBECyN8zipLcM0wBayypccLOa1EqMrnPIoPi5GcYP0NsoCc
	inCATZraxzgNZ80FPv1acLX3wZh1qmGn4dILF9TRkUjpi28TbFXgzBeuNDr+XvpQGPLvOR+oVMQ
	6H6KczMIBzwScSwQW7T89GpIxYpGi6dPcpZ44QGoxgomkrkCzit8UlFWvEBZCltZGJ0ut/F3TNX
	SVjcG8yU4vAgf46uYFp9SgbhqsVNns5TuqwSg98iE/iXwQQAw2FLuUCAYpB0z1vyO+ptcDnpUB8
	VK6SRXUK46XiKf8ag716aWtskQ3usR40ldbHL0BwdKVwcRhV1Bt50TGx6M6iUXtIZpUPDvtS9s/
	bkW65oOvupSKngunzFFehyeCYhy4A4VMeudF/bg5HAFz32vS0IGPVUdGPW1AH6DfX5azbxyAav5
	uSRv4gAVoAkap8XO0EW9xctWnTrRLkvNiC4zvPdsHMFYc0JYJies6/nEAzM40wjiK217lBM0pNX
	VPPe3H2OPc/xz+wXa/Px0iDXA1uAnfw610tS6TKZcG7PyYBrsd/n4AeJUlj+ZAsP+DE9/Jvtl6l
	05bFDggD4iM5mLcFWdRfohv3X0nE3ljOqq0q0Hmf1lnZj+BZHwwrMlm04Feey8R+BXp+IdrYKwl
	hzrkJ7Q6xU0wtmqBlPDP4POLRIPt+UipzzlpI6OdjcwDr6BfYnNMnW9rGJcj49o7ult6bYvKurl
	ab
X-Received: by 2002:a05:622a:54a:b0:560:2779:5487 with SMTP id d75a77b69052e-5608f491608mr63466461cf.58.1797979180278;
        Tue, 22 Dec 2026 14:39:40 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm67998351cf.17.2026.12.22.14.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 14:39:39 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Keep the size found in a bridge memory window as optional size
Date: Tue, 22 Dec 2026 14:39:34 -0800
Message-Id: <20261222223934.65512-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com>
References: <20261221221534.54405-1-evanfengff@gmail.com> <fda03a07-762a-aa5d-b9cb-de84eb9f67bc@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026, Ilpo Järvinen wrote:

> Kernel saw very much correctly that the window is unused. For future
> hoptplug reserve, we've hpmemsize parameter. If that parameter doesn't
> work in your case, then it should be fixed.

Thanks for the review. You are right, and the parameter does not work
here. __pci_bus_size_bridges() adds the reserve only when
is_hotplug_bridge is set, and nothing sets it for this bridge: it is a
conventional PCI bridge whose slots are handled by acpiphp, and acpiphp
sets the flag only in enable_slot(), for a bridge it finds in a slot.
With pci=hpmmiosize=64M,hpmmioprefsize=256M,hpiosize=8K,hpbussize=8 the
card fails in the same way.

> This proposed change means a window can never shrink, doesn't it? Which in
> turn means some other cases will break.

It does. In my own test a 512 MiB BAR below a rescanned bridge is
assigned without the patch and fails with it. Please drop this patch.

> Too little information to actually see the root cause. This is just
> secondary effects and the root cause occurs earlier.

The setup is QEMU -M pc with an empty "-device pci-bridge" (00:03.0,
bus 04). I remove the bridge through sysfs and rescan. The kernel then
prints

  pci 0000:00:03.0: disabling bridge window [mem 0xfe200000-0xfe3fffff] to [bus 04] (unused)

and an e1000 added to that bus later gets no memory for its BAR 0.

> Don't you specifically ask for this problem to happen with hpmemsize=0
> param (that no reserve is left by the kernel)?

No, it happens without any pci= option. hpmemsize=0 was only needed for
a second setup with PCIe root ports.

> In addition, I actually would want to do realloc=off such that nothing is
> released or downsized, it would just keeps the sizes as they are

Would it be acceptable to set is_hotplug_bridge when acpiphp registers
slots below a bridge, as quirk_hotplug_bridge() does for one bridge
model, so that hpmemsize works there? Or is it better to wait for your
pending changes? I can test them with this setup.

Thanks,
Yifan
