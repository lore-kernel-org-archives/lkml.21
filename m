Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234895;
	b=GeV0dsQkHSAW5MxMcTfoDFLfKDcKJK/8OPCT0XAuSBycKbjkgaCE4lV0b37aeCtF9Uin
	 6jFDEBpq/pIjZl0i2ksvFrrDOKM4AQl5P28ooohtr4mJiQK7tCH3KzX/vqOawf7RFzkI8
	 4uyy3rmkkWtyhOrjIcfUAaRwmKQryFAau2I4tJchUeqjBoxUqYVPCoGaacpVCBgr8xVdi
	 yO/8elAlZ2AUGjSml7VdHWrVtaqH1NCVzzH79m+ZAbsf+GoimY4yeDOSC7sdbISH2dTQO
	 5K+a5llWWf/mecBfLt4lwZZ5l6d7cY7trw5vhmgNap94jiHiNw9/gKR5J+2CQS/Tb3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234895;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=;
	b=AWl2SOSj7xvNw31ZsVQLlS2S/Im5TVX0x38azm+/3v77e2kzr0493097fR/TXnUwweU3
	 N7/EIiGRpZLry95i/34p2N2WXJxSvXWGIFr925ga+bcUfUWoKM2kKG1kh2Y3nRMpV37ds
	 otuV8TVdJSdfinI7piBZmHR0Bwzp1rfnITU10SaPeBCkwlmuhTo6aiF7toh+xvGSVhtOD
	 98B/DY08VWJE6LHCnBqXj5R0O9BoWU4Ft5OZ62lt3xyzE//+rbvjimn2hnRPzkVplOuKI
	 0MMeJk+gUSQJjm1w5qIVFNyDyN8CPn2kiqKLzbYARo5uETyGOcDu3gJLKB/SggdmtaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IVblmZvp;
	arc=none smtp.remote-ip=95.215.58.252
Received: from mta1.migadu.com (out-252.mta1.migadu.com [95.215.58.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC08606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IVblmZvp
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797234892; v=1; x=1797839692;
 b=IVblmZvpvVZiDzlTNBeMeK+NGiBDZLsxnuVKMavU7XSA0nRlM1sS2VmJLvxgwCrXsMj6WVR/
 Pqlu02ILSt3wBbJu2lbZRz4TZOhJIis9+bzG+O8g5g0EKPFdNsT6S9q0n4EuHHRNAaWzP2sRI6Z
 5dvIJLQH0eXPYLLYe5SR5d30=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1bdc9472c215dbd7;
	Mon, 14 Dec 2026 07:54:52 +0000
X-Mizu-Trace-ID: 1bdc9472c215dbd7
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c35549daeaso9309e87.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:54:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGuZRrCHZebH51HQgpZVw398XZSBhZ8KDT3b6aBedCFkjsq86jqH1mT7gNlzHaa8fDTbfrYL18p+XnkJ7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVwFj57O0+qcXPBNhffODjIq+/AcTGTCXiG+ckMDf9iEPLc1q7
	XxmXs2Aey1jb1+PxNeCrhMNH8BUZSTqX3UVEsjtQtcyqPetaByusvRTcxFI9G297kmkCD5V01e6
	Emx7Gh+YgE5n9voUWz9TeJATacNVYWY7BxZ9HcyhZ
X-Received: by 2002:a05:6512:308e:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c5133957famr107511e87.29.1797234889685; Sun, 13 Dec 2026
 23:54:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
In-Reply-To: <axx4FRMNEwMseO3Q@willie-the-truck>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 07:54:13 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
X-Gm-Features: Aa3M54oUIVADluQFfmgMRS2hFpRfn9U01DwuMEqxlr7y6K_JxC8MaRTw75_SOeU
Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Will Deacon <will@kernel.org>
Cc: Vincent Donnefort <vdonnefort@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
>
> On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > on the page and donating it to the guest. For a page in CMA or
> > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > holds its pin on the same folio, the migration fails and
> > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > That vCPU's KVM_RUN then fails.
> > >
> > > Rather than return to the guest to take the fault again, which would
> > > repeat for as long as something else holds a reference to the page,
> > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> >
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
>
> Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> Which serialisation are you referring to?
>
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
>
> Yes, I think that's a better fix. If the VMM tries to map pinned memory
> into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> to stop making progress when it tries to fault it in, but that's on the
> VMM and the system itself is fine.

Ack.
/fuad
