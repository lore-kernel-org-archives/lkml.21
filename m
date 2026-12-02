Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223428;
	b=4S67sBfoOoIeVIzg4hy7su1Qua+mVxqXquepK6I2GiGv54urSy7aQP/7Uz3RzNyvLMsI
	 RDRm0ocz+pHBPZrV1Vq6PIkfFXI/gzDHQzk2gJaR5Ji9x6KW7cKYHULZpvIBw1BJEugnN
	 YGQv3QNpb83Dx8I52YVu1on3To4Beyuqzx+5lN1oThoy6mznqYXZMCjadEbli3kO0ihd3
	 Qz7+lMe2ggjD7AiRIkbyBpSqIQJDHZiqOK+wzlazdxHw/TfEtrEA2LqvfSG83spd7N7OT
	 USTHbKzNbDiG5AYgiIf0UWMLtQeJa1AhZf4zqexorrCZ+cCITAXPOSnxQV7ZQozWpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223428;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UG1df1p/40ef7h5pyAWcmT8fc2oeFwspTj6Cq1idPKI=;
	b=Co/fDjqOWF3C/MvtwBoNWuOMxDs1ccI5wKd94LaDs+uzw3joVT1B5tRg2Gy8bOwQh7X0
	 nLlKGUjDeVNKutMQH9vdF2SYrPhUnl5uVRK9pNVbjLFuGxKsINdj64cdgGkxhCkEJogji
	 bMhzthYHSAvmc9isUv8ZNFuwnBGBqtrfybNuis5WBNo03Zu+u9e3X7pSiceMFC3TbD1ay
	 AG+zMGVkQ3RS51CmyCLyLyn4r2I1g24YbPwJWQxA/yAEjUdGFIsbUlDEotNofBIinRPnN
	 unDuPG+izJIYPBCJUg8g9LuIe2Ye0PYS3q/dCvHx+I6TP/8t+QwSNgx753HInD783tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pkZcwU96;
	arc=none smtp.remote-ip=91.218.175.21
Received: from mta0.migadu.com (out-21.mta0.migadu.com [91.218.175.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F404606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F404606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pkZcwU96
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XDacL/ldpbXTKr1UItDPSgKz92oSwp4ZvwbANJ51pOM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796223425; v=1; x=1796828225;
 b=pkZcwU96ZI95+GrBaAgGtJr0XOTQ3aAQ/sr/ZSu1Hh8XXOT4x1u878kFrGjaRx8hPT+Pa+43
 C55oEIxeFKXUtUvED62c1DGxW/hpiOtBLjOydl/Z4PCbht9mWgB4HC47AL81i5r+32/WGkapYAc
 krVLf/IGCzTMAO5R8gTG23i0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 28c76290317c4632;
	Wed, 02 Dec 2026 14:57:05 +0000
X-Mizu-Trace-ID: 28c76290317c4632
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5748e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:57:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEvTayECYwig2JAgbWxx7axFdOLdWzL/6YQ7/3r0ztz0I7AG4dDuN7i4rIYZRRiNf3k74c7eQR5xG5eYrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DSVIsWM9ffKt5KTrIbAyvh7tFLn2nxW7Z2HN1yIOG8msgPbJ9
	/EXcgQvjfb2hZ2QJTflYLxTdRqqvSvy4nbJhqiwl8rA7zyvj4T/A7ZKNbq9LHmJ+6l2QOOPS9ta
	chYIXT2tyIx+vCZIIgW3Sef0Z+yYdqhN83kYAtxIo
X-Received: by 2002:a05:6512:b94:b0:5c1:a93b:13c2 with SMTP id
 2adb3069b0e04-5c36e1c3c52mr155550e87.6.1796223424030; Wed, 02 Dec 2026
 06:57:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
 <20261130144438.3176276-4-fuad.tabba@linux.dev> <86bj73ye5h.wl-maz@kernel.org>
In-Reply-To: <86bj73ye5h.wl-maz@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 14:56:27 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
X-Gm-Features: Aa3M54pWzEBHxgWNBpNskGdNDbuW5ZYugeiTzHjr9fXRk7q9QmsWjXAxSXnXsqE
Message-ID: <CA+EHjTyV8473MprAkwG6F3sBXZU7ooMvsS-M4=CbBHu5Q43e6w@mail.gmail.com>
Subject: Re: [PATCH 3/3] KVM: arm64: Don't run a protected vCPU that was
 caught in AArch32
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Vincent Donnefort <vdonnefort@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Marc,

On Wed, 02 Dec 2026 14:02:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
[...]
> This is yet another weird difference in behaviour that is visible from
> userspace. Also, once a vcpu is "unrunnable", the whole guest is
> pretty much dead (I can't see how it is going to recover from a vcpu
> being gone).
>
> I wonder if we should promote the "red-handed" behaviour to being a
> case of kvm_vm_dead(). This would solve all our problems once and for
> all.

I'll do that in v2, for both protected and non-protected vCPUs.

I'll also drop the first two patches, since KVM would no longer clear
VCPU_INITIALIZED on a vCPU that has run, unless you'd like to keep the
first one for stable.

> The other solution is of course to wipe AArch32 support altogether.
>
>         M. (tempted...)

First nVHE, now AArch32. You're on a roll... off with their heads!

Cheers,
/fuad
