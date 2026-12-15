Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344611;
	b=cw96NXOdSoCqSpNmIuxMtBRY7v49YNc4wWgc/GNwuQ6npGqgDH4GMLI+pM77q+yfIBI8
	 ip/RwGr05pCLxeAVTlF2L49InwZwCzOG6saK6ItlSTcTrsjiZLgvgZbJlkN7bOibeEB6e
	 37G8SYp+4ldfGo62kpix0ijltghC2z96N2qBX3PGmhEgZUQxI6E/i+c66RC3H0HIMuFXV
	 dcHgOZlxK17/JTFDw3yYu0b7B1aAy1seHuCmHugmlv2h/X+Lk5t0PqvhA6oj0VwlZf77w
	 CikkfN47woDBXgLbdnvSWYKk7XE0qiexoamLU7zCCGSXs7aRIgEFOi0EEUwEZvCFIRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
	b=AfiGajI18RBfV4CriQNyvylW3pKg5Cc3qa7MzozvDGuOAHXZA9MnJkdMZpkiqIBhKY6k
	 42dxEkI59/U3CwzqXgF9jsU9mk9xi4yi023F/hu6d08xeIksaF1Z2rIFbaKjplvvM2pzn
	 QjRg5xOQMCp0lwF1mjZeVGEQ4ZZ9POXiHPTVcZvtecNTYFv1qQ1TEmmT1bZzfeHlwxaRq
	 RH6uA6MaEFaKMYuHUf0Fau1dAJeM5MTSdgJq9JyjkXWx/AkqNtP90vCsobYnaj6dt4z6o
	 WtECZkymr97NFbTSzFov2W5FCTclUuU7lOKUZ5q7qRPQlyhajmCiecTNjZYD8JMQqfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt97p+13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3637E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3637E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt97p+13
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so711936eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344610; cv=none;
        d=google.com; s=arc-20260327;
        b=cohPDrb+BCaTqeLzaINXD1yfUfamC29y2soJ6r/S90jHYagpLD23w8Wf98AKmNwnJR
         MJipT+D5+LnpCTzL/Py2aDAqKS4JZhmBgXSOclbA8pEpAZJHOdkBXUKoKiNKjpgnH6eq
         Bg/+KaubJE3YmWndr/852M2vwqE9RVa4LmxdXxDqRhjcfuZNTmXuT2kYshjzAie4wolP
         1si3ur9sktOAiy+vGKiGZf3bjsxGv9BswiIr2to/02DBaLRDwpLO0ncjybsJ+14TpGS3
         smH48RX2c8FTtyqszDWlsOOCV4zQ93X9Z7adEM/3pBmKYluZuY4SaWwhsDQEFiHO/Z+d
         cH6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        fh=bZM1o2f4Sk0vb4Tu8M1Q1WaijIb/AmlqLgzelXMOQcE=;
        b=XnUXZtWnYGVFdWmgQW+Ube8WGwx6tS6UO+w3GjAPyTScgToSohWRFtsWV11Nc+walj
         eYJai+ZOI7bforcH53lA+5Q76FkMdKNqNLQp1iz27DP6khJQZc4unGoXnAbmhsjWFkh6
         3H57MRCIw2HPg2mhjJ/IJ2Z0F5f71PZfdcfAOd6cvImlojcbCo1OLQOHn1OqpdfOHOyZ
         4HSdhLnFikn1Igs9Y9gtkw9VWr0R35zfs4/upEclriR63iIjgPR05AyMGxvOLfua8AuX
         I+kb6eRGIKwnfanUdxJKvntehERrRoS14gSaX2SSH3tROEc379D8JihJpxV/eJFV0QJ9
         1n6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344610; x=1797949410; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        b=zt97p+13INrXeJJbesehp2xZepLnxpl4CbwlpFSRZ4a3v2T6Rm3PTue6u0DIH2Sh4i
         BZ8c97QuY8GSiE+YHwrQ9niQyMLv+o/i1B8myXq6KwMwuto9KAK5URdfRUz7DVG+qwvy
         sWqsIIKvigh4UHpOz9IyEjr8AeSAJodmQmk0wT7KubvwRg7BZUAAW0W2XDtIO2kyEq+/
         FCj7kOevDVVR3fRDiS/RjuJYH/PfZmWnMEpTzB/9Xe5GMp/6dy+g/vRo4WRsCwlFaheb
         SSqVUSAc6xMLn0eYbapDp9mxiXxOyGiOUAnTQV0UCKu7gJlttHWU2KjfmvPLGfQBVuuq
         Rs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344610; x=1797949410;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        b=hcD+qHAxZDKZAx8oWfy4KTkb8/Am858mQyLqEzOeQdS4BdujGF7ovMdaPIL/4ebovW
         OIZyLp2yChWupeqzxzi9UN+O4bleugRFAxGHTqXb7QZ+PyG5c7f6mxF5V1vOG7jlNark
         H8Uhtu5lrmwvfbVN9zVD/4dYnn6VMTBBpnq6XpZL/H51S6xbsKqTNsGi8TfPb6/4Ep/d
         CLnVasGrbTvdH1heXZL1yoVHlxvnn/QT03N4lopHZR6y/P7DO0KB2g+7gflPXV/zbbz+
         vj+cd6udHBy73tgN7hOqRI/Jmyl6CLTHtjhDMj6pfFE9Q92mkU0tZORDE7ectO/0pHW4
         ceFw==
X-Forwarded-Encrypted: i=1; AL+hErGiia11cIFb3W2i81R9MytjhotReL4YCp1cXizU0u+bONtKENrRiaVTSxX54VYoY8iMPbCJSzA0wc3pL8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x3PhBmj9q1Mm/LbWo/AyxqAwxPuRzvXUYVz+Sg7A1nTj3aH+x
	SeRIb4GaZ7My9/ytlIASz7s8p+qI3RO5ZeIQiTjS4hWzOAVhjyhSes3GQC7NIYUdM4i0S/v0IKw
	94OxYRcR3zSNJa191W02ypk9cPO5qbS4=
X-Gm-Gg: AZFdTZdi9Er4qkcPGOFeWG7MJbDXiNzV4IhFcQFk/UW+M0qCpnOYyKqdaOlvbpzhlpN
	q7IhjHytmqO0mgRcAt+qGWkEOrBGRM7iGOUYkYWLjldXRBeUNoRvlTHdZO9ZcFD2Lsu/1ZMapVH
	d/pFfQ9TuhLrwKC0WALMhXfTGY8MtbHivIiNux+qe+4dmKmh0r66hKxdSZGSXGJcSM46HM/PC6A
	R/kAaj2wIlUeMwMzqgRk8aqxew4AAEjJ8EmbEC2t1Z4mh0Vo9voeda7IsJuV7TNNpzeCakKD0Jf
	nWv+4gn6WY9ZJRPoZ0nptU4Ur93DR/9+FaG1jStF8xVerTOXa9Jk6aEk+f8sExzBmZEnubPo83q
	YGsXh9IcY8mv76lAezKoML3NCmL3Nxb4UKLrMX9mDyY/F9LH0N9DIiNCAF/Bw9+KoVC55wKkGas
	iEvLExnTy7K3RJ017QTtCI
X-Received: by 2002:a05:6820:708c:20b0:71b:3f10:c4ce with SMTP id
 006d021491bc7-71dfa176d5fmr1244375eaf.41.1797344610022; Tue, 15 Dec 2026
 06:23:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214191639.58031-1-shriwand@gmail.com> <44f92269-fc38-44d7-91f2-045e72852953@kernel.org>
 <ayCE2-MasvOopBgL@ddadap-lakeline.nvidia.com>
In-Reply-To: <ayCE2-MasvOopBgL@ddadap-lakeline.nvidia.com>
From: i sh <shriwand@gmail.com>
Date: Tue, 15 Dec 2026 15:23:19 +0100
X-Gm-Features: Aa3M54oBD8c_TRCYfNrEf2bXsmKu_q8pC5Trm8Sbn669cPXqUF3PsTljtT89G_I
Message-ID: <CAPe849hKxgdu=WC8zXeRtLS0uqGESQUuWBLDtbXU2HtLAq1oag@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] platform/x86: nvidia-wmi-ec-backlight: Support HP
 OMEN hybrid backlight via CBL1 quirk
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel, Hans,

On Tue, Dec 15, 2026 at 12:07:55AM +0000, Daniel Dadap wrote:
> So if I am understanding the description of the problem correctly, this is
> distinct from our usual "the WMI interface reports the wrong device, which
> causes Linux to register the wrong backlight handler" problem addressed by
> the current quirks to override handler detection. It sounds to me like what
> is happening here is that:
>
> * The backlight driver is /supposed/ to be the EC backlight driver, and the
>   WMI/ACPI method is correctly reporting this.
> * The implementation of the WMI method has a bug which makes it completely
>   ignore what's getting passed in the WMI method buffer and instead gets
>   brightness levels from a mailbox in the Intel OpRegion.

Yes, that's right.

> Ivan, I assume you had already done an experiment to establish that forcing
> the backlight handler to "native" doesn't work around this issue? If it is
> enough to just force "native", maybe the CBL1 issue is a red herring, and
> this is just an ordinary "detect" bug.

Yes, I tested booting with acpi_backlight=native in Hybrid (MSHybrid)
mode. Both intel_backlight and nvidia_0 are exposed under
/sys/class/backlight/, and writing to either one has no visual effect on
the panel. In Hybrid mode, panel PWM is controlled by the EC via the WMI
path (unlike UMA and Discrete modes, where intel_backlight and nvidia_0
work natively).

> So it's possible that the "backlight proxy" we've been talking about might
> help, but that depends on facts we have not established yet, and we might
> need to enforce an order (native first for set operations, assuming the
> Intel iGPU driver updates CBL1 indirectly somehow). If it happens to work on
> Windows e.g. because the Windows driver for Intel iGPUs updates CBL1, but
> the Linux one doesn't, we'd need to update the Linux driver accordingly.

I checked this on the machine (Arrow Lake-S [8086:7d67] running i915)
and in the driver code. Even after adjusting brightness via
/sys/class/backlight/intel_backlight/brightness, OpRegion offset 0x208
(CBL1) remained at its BIOS boot default of 0x80000064 (100%).

In drivers/gpu/drm/i915/display/intel_opregion.c, i915 only updates
asle->cblv (Mailbox 3) in asle_set_backlight(), and doesn't touch
Mailbox 2 CBL1 on normal sysfs brightness writes.

So with the current Intel driver, calling native before
nvidia-wmi-ec-backlight in a proxy wouldn't update CBL1 yet -- we'd
either need i915/xe to sync CBL1 on brightness updates as well, or
handle it another way.

On Mon, Dec 14, 2026 at 08:25:23PM +0100, Hans de Goede wrote:
> Please coordinate with Daniel to see what you can do to help with
> implementing the solution which I outlined in the second email
> linked above.

Makes sense -- I'm ready to help implement or test another approach on
my hardware if so.

Best regards,
Ivan
