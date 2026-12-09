Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793963;
	b=guYLX9fIGgvKyPPu/jFp+wWvMUwwYOGkyNKD4FxPFi2px8CF5FuRPK1WF+RROm9dzM/b
	 aGWzeJsOw983D6eydUsQrYVANp9R5BxaJrvsplfSSMY3n8FaYaWHANKpn/CRYs6JN+BS4
	 jKdPmhOr0br9fsCDTN/clmk+3fK7uPEp+X75IpRzmFlDfjoTG/Opdu51kNzWEO87IRMAg
	 oxrytdcgeZHZ2d+B3GW69JkDJ48KiIqc+gDI0TkslYDQ/a45FODQL5+jevn6RncQy78s/
	 VXV2l5VSHzbY8D93uQ5IhU0XHBDLR0P8ULnZW4F9vm0zV2uIl9Iy97KcxLjgcrqZT6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
	b=GOPk9zKnrup/OUjgljtUKIgAWUY+zWmZCFdRr4kQMr/14FETGACRLvySuDyIBaZuM8UH
	 lBP1Kn80baBpzuQvZ/dFMBBClwLfVOvscI0F5JHwXnIc15oPMMXVvwUWdKZihpKLyLR14
	 Kr7nbStzmJ0f/LcSdu++GvvuViaG95BZEHr05w3G8c/lzHZZWjYErqPXRhDfvZk91D970
	 v13dMY7EvyK/i2ty3jodz6DAV74e42t+0ymkVzzprYvcKJ6pJcDx4C4HngQKO2ehB4Fmi
	 YE3qf7u9L5Qj93JMTJNbdXhnI/FUTPA5dqel9Q7kVrLav5nr0j+kVxaSkvQyLXw0U4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpQsBZbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4326606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4326606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpQsBZbz
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8479f46ecd8so165627a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796793962; cv=none;
        d=google.com; s=arc-20260327;
        b=qBgA+21XHgvXeFVt9hSy28cQw0yrphzIOVmxycQtqyQguq5Y7a3fxtGYiP0UImM1zo
         wBLymB0HOL13Ga74CIhcEKmFNbbjb8vgcNp5sHYyt/INCBnp6PX7p3U1sSpHWSpkKWUq
         F/2j7X8PzgHzliWD/UJbc0qPv1OrdDrz/pgWQMwuXut7vVEYh18+Z8JgMwy+ECWvnGYm
         chf8wAY0zHVcoAxRg+ts+yuCrI8AtYo+BwfoBnsGfsUf8aAVFgzIGVQfYR7nbIpstf9Y
         Om9Ea1KpxKyxz47+xcjC90KQmNebAWVxsk5ivO2iYB6pilR/uRq3uJtG7oZsc+tAKVBM
         9hcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        fh=eVIgvy6Tl5PTVQSD5YP9Uy0UubNGRLgErb0UKKTgM/E=;
        b=RZwnoaBXxOT5gMSP67WlaQGiaCMEHD3Ue6JQayFSegMfRGQbs0BbdiyoEpMTgqFp1Z
         CqYRaO5N8E5glDGxltlO9ph4ancDPB5tzxyvDT0UM6d86/ZvNycrZfxQ7MVr9mBLSerj
         kUWx6T6Gwi/wKG6B7q2RDBfW8T7zhDm1f43gydQ5JBoSAw+1W8TFnOeEFCveGG0dNKnO
         CpJT0GtaHNjqSv0z7gAV5GKYJOqpN3GzrSMNj8znf5NPALbd4ZO1irbChUbzH+aRnNIn
         gdTXF1wC5Pu1Rm1bp6vatWHl5/vLG9haXjwQBJaMvNMjR925Sgul9lyxqwchdPVYaFnh
         u4KQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793962; x=1797398762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        b=xpQsBZbzi3q5dkreoJEBTBxkl9b0Sgr5iNstdOvNfbyxfAg7xToXFpjaQaFdistSOu
         rttRvpGnQFxJBgwhpaZ1qcFBBSWVKtAvEnLk8LyY6J5smfPMOii7aWD0wwLIkSkkCTFW
         RP11rWGGBJvu/54enbFPa4gxN3Ujaggc7+IrVBgHXbfA+JroMOGMFB+ZGqOKJvdGU6GO
         ZjOXSRYpg6VCl++SU5aJ4CO4WxXDkcRdWOBgamlVlaXA73mSANCIJReWZuJeXVidb0j8
         fT+Salgv97/0kUdAoMO9kSPjvzteDwYcfdlb2berllHJkx1p1y4ZMGCxIBSRevEo/cdA
         6Kfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793962; x=1797398762;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGOa5DGziBuxczFFOHlfOao25hGGmVHg+bMCEsYKvNs=;
        b=D52+13qPIyt1wBjNdumD4lShpGukDCqRbgknPaG3WwRWBLAF1dx0C30BPkPv/6IwKh
         9BUVG4rlEs+upkkfem9BDecXh2eJpnoPvs/TIuVhdI3iL5/D4QgLdUG/8t/xzeNeY9Iv
         eVwvjLyZzQTophJziUPvAQPW0LOvMr1q0XyxIdPq1tzUShaSFtF4gJHI/6335Fz0+PhL
         qUayk1SQDNVaHlnlmbKWae5gsBAbWT2CJ3YjvC5V7ZMVbb8tZfsKeR77Cmh3lrjckfxk
         Ra2AzdRAQym0myQnLz/395RGxAGuCAxmQ519/irWZIturzTn4pFk6orZSKZW1HGRPjKo
         Z7aw==
X-Forwarded-Encrypted: i=1; AL+hErFVCL7anl5h8Cpd2dWLUPnZ10bxFDI5I8xxivZCMS1AZjNfteU6wIokugDFfMY1ToxK8YsDI8ChMN6I7DM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zKaw1VWthRGAewTnkWf/Xnh27LRiUN9dMxs/HG3hEpZhZdGdn
	4quoRxJvfL1kdluWtnGGnLsG5ZW0OsVPrpdafHPCyAM2IUoQi+akKCpSWsyQp6APMAl6DvTtJss
	84Wfz5eHL2oUi8Pdk4CtvASaDKhdW+8E=
X-Gm-Gg: AZFdTZeAcF54Ms3y0T+uy9Xx3Le9fITCGcWLx3lpM1ynwIy0I8y7tTHABNjUPi9njxs
	Wy18BwV2VGcraBBFEbayYrbiIehyGbuLzz1Lj5wExuVLTXRv6D0MnPDzOZJSYiDlGMQapVEIrhP
	IDKr5kV+a5wLGfGIQ0D7TDgRtAzuwD3HLaK0BTVm200wVos418eLqMiCxNqaKDpslpJTGWHwocG
	KA9MIqXr15r+WenDoIbpt241cIEhuTcQqkM+MEkgJ0tyuMJg5N2O/Lyv90iZo0A/klH2sQVV40W
	SAvUnX4VZqFe4JBNZ7WOlt8Mr88EJRLMDmXxBDVGM8r6daQzX7nHxqYFdplnQlmYiszUI8IP4nt
	SEACA9Lty0jxbLAUbs9mVOYISjAnMUKhmoyEfmD8J0PpWfO/eFOwD3eFVi3ja1hik2Jj2sA==
X-Received: by 2002:a05:6808:150e:b0:568:39f2:1254 with SMTP id
 5614622812f47-57f93f4c8e9mr1178805b6e.47.1796793961328; Tue, 08 Dec 2026
 21:26:01 -0800 (PST)
Received: from 320894214040 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 21:26:00 -0800
From: Brian Cosgrove <cosgroveb@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 21:26:00 -0800
X-Gm-Features: Aa3M54rAyrvM1uYTQmEw7tuT0qjTT5XZdOOO0LtVyaG-73bsK1lIvmDoB7ci1fA
Message-ID: <CAGKCzNDsB-2nKWvxW_HrvVQZed_BFom58irZPAc6RjpVNeJkug@mail.gmail.com>
Subject: x86/kvmclock: Task CPU time stalls after hibernation when QEMU restarts
To: Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	David Woodhouse <dwmw2@infradead.org>, x86@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

After my x86-64 KVM guest resumes from hibernation in a new QEMU
process, a busy loop measures 3.000 s on CLOCK_MONOTONIC and 0.000 s
of process and thread CPU time. Resuming in the original QEMU process
or booting with no-kvmclock gives the loop 2.996 s of process CPU time.

I first saw this on Debian EC2 when GnuPG decryption timed out at 180 s.
My test guest ran mainline a881f0a88e12 (7.4-rc6) under QEMU 10.0.13
with one vCPU (-cpu host, Ryzen 7 5800X). Run the loop, wait 20 seconds,
then hibernate with "echo disk > /sys/power/state". When QEMU exits,
restart it with the same kernel, initramfs, and swap disk
(resume=/dev/sda). Run the loop again.

With PVCLOCK_TSC_STABLE_BIT set, kvm_sched_clock_read() fell from
23.725 s before poweroff to 0.761 s after restore in a diagnostic build.
The guest kept its boot-time kvm_sched_clock_offset. Saving the scheduler
clock before hibernation and recalculating the offset after
kvm_register_clock() gave the loop 2.996 s of process CPU time.

Does that offset adjustment belong in kvm_restore_sched_clock_state()?

Thanks,
Brian
