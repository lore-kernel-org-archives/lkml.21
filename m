Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514811;
	b=VSGDY/PB73/rFg9+9pJnWYyiJTtiVv7v1XlnVtPlvFyu4jmFFPcGRlg2JmVZGivt03ce
	 14rKFfJpRIX5PpjzQCynCarHmdaS/bsVRKwsfT3bdHhnAWEXnQrFEgu70xKnqo2dDEqtW
	 QKbHmRzp3CENfPTwCvXladyo61dpsvKCTUvcUFhiWKI0RFYsi8thKsO/gwEOr08EEjNVA
	 nZLN/ZDanbqjaGk+1FTnjS03DweRLyuXdqnUUW6IN3llIRgZkGNt8XEMRJErD50Xes9hc
	 DcuxIo5zpHoIAD40TL2if0blEmy8RvRYHdeVxtJ7lxsqOvxauLrYLjE/2+JPk5rXhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
	b=y2YPYRpaGnF37wjNB/QkbrcXk3vhWJnOiaxtFwBAtdsfgcu2EuO46PXPeTEakjXhb8rD
	 RdhPPoQ0OMHdp+jWhjguuMp/NrR/vEXqLuwP/Ow9AAY4qxQg2/DcPb5BD/oU3iYkF9WTO
	 DrjzUJWFnPmg03ZPw9iLXpG5xH4yJz2SSPVelt0b3n3kslHvdHq/2l2BljdOq1VFqWRp0
	 m6n7E8CG7b2BEn/DpHPaUKDpOCSsZ+8QEim3PvrTt24F6ik2oYLPq5TVCm50cOMLkAr63
	 6NcZjIk0+XP+sQcFADty6HQXMmjKSZvf1XRss13oS4koBLRVuPEx3twGrntQ/lyw9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSaKa0bK;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BAF606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSaKa0bK
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6173934b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514810; x=1799119610; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
        b=PSaKa0bKgrtWFNqkQ4qwxI6oJs6KvvX0Z2KrGAp/62rhKS9TiKYgYNdwMonpOGaijb
         GVLvtEo2XzaID6FNRNhf83tTF9EdNpZm8x8NNHjNjBJnL29s50KKaEkuBUaEUBYjbGQM
         PFqlN97A+DQC9puRV7ncZX2Oaj2OyIkGyQnq3zMHEsq4sPzY2+b32Nu1xfp6K1REbfUU
         fJQr3iVo6Fu6GkKMY7xpQ9yqk6BqJ4aVQlCOfejK9g8uKeYb19klOkRVLbrGP9/NaM7d
         JbzW1nXPW1Y7lDCEEM/5838bu6bp7QrRlSPzbbOL1WWQokbT8QNG5KUykLo3XOXQzUBl
         vNow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514810; x=1799119610;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrkjVn6ZV3bLUmCSukaFX8Ax+8lJHtuMjuAFfam6tzs=;
        b=w6BiPagybMI0trUEeSj/UeZmvDZMF3h7ALBVVr1uSnSyLXp5+wfjVvbCCjkP9WAljs
         gYK8yKneTeGP4BYFi5h5Ymt8minsuiMitzeo5W1Cm3yYF7J7P9ntRHcbQc3tLLLC/zlK
         d36xXN9snJT7XIFfWHgHS0OgWEyMCWB44gpzGu0UX+id7Dyr+MXOSi6SPf3lExdS+jrQ
         pbzrBpvRW8okJwJOC8JTgz7l8hTQGP9D7s8sDtR+QkDHRNJQqUDt9+rdOmj9NjkQ85Rs
         jDUmQyLNl1vBRPyBLNN1VmEN2/PCN/jxb/sqeuRJMHvP+p4ou+dDspfAwwDqRcXNi2Dy
         Bu5A==
X-Forwarded-Encrypted: i=1; AL+hErFZVma8MKf7pEY50kSwmNiiHpZcJkiATiP46TOzg0JHzFlKvVJa1Viz7yHvbTY4QOvDraz+KIOJHQNpKOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHanqZlXwyxtyjv5/Yg4iI6JajtYl4xsEumzvxJsaJFuz0+DiYP
	qsAWP6LIfofbvC1z8G/nZ4NXdSbTPPOjfrdSbaFsVkQOgi+pupRXkATP
X-Gm-Gg: AZFdTZeNiTKXCC+SexWB8IunijJAfBnq+2BpuXYgwtugCBNw3B9zuVoJlZ10dz3jH2j
	nuSEmYxM7Qe3JJcZdFWZBdFmyJsDzLBEskGB+46oEDh318mvEtIdSUQ0JXf1x73CdMGQpPsNjor
	rvpzTeNe+5peRLjshGR0HLRSva4ejeI6Tvwk03iEflsaE5lTyfAEU3ZxgMmF+Ct8PivQz5MbB+b
	99UpxCzgYuU/V69wBRZIl2Bu/YEM0qdM5dDxTTIdqW/nOKVEdNh9r1kNRwFqchJZKOqpkQVCPWG
	frsh2eOw+uXgGaF+cNEJQVYsrew5dV58MQgpldCMT0dS+tkpdOmyAGaqVUzFZ8jrEx48Xsx2idx
	ysKl3wE5YvGTdK1YSkEKNFwvE+hKQKvA2vQkwZioBcj0LqdljVu9cFl00LhgccFFXw/hd11qJl8
	kHvjdCb7xpxQwXUeEoCBvoyi7drb5WdJuiCQQ2quhTuFPRuSrP4ajDFLSAhvKbMP7vnaxgdcfxI
	S6R9ruHL94DtxfWdC2we05NxlRBqaF5JbXyzh4RQx+mWfcOGF7+j851rwoc8GUGH+jTDcF3QScX
	2cx5bF8Uncq3OCRiwo4pbCdBBEfntTep4csRIJfnM8GBmg==
X-Received: by 2002:a05:6a00:21c2:b0:8e2:ea7:b78e with SMTP id d2e1a72fcca58-8f274c0a279mr16110594b3a.3.1798514810299;
        Mon, 28 Dec 2026 19:26:50 -0800 (PST)
Received: from localhost ([2a09:bac1:7aa0:10::1f1:1f0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm21915751b3a.37.2026.12.28.19.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:26:50 -0800 (PST)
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
Date: Tue, 29 Dec 2026 10:26:45 +0700
Message-Id: <DNWWAFN67GBV.1P1M1V7HQKL7@gmail.com>
From: "Nguyen Thanh Nhat" <nguyenthanhnhat397@gmail.com>
To: "Oleg Kucheryavenko" <oleg.kucheryavenko2018@gmail.com>,
 <tiwai@suse.com>
Cc: <perex@perex.cz>, <kailang@realtek.com>, <linux-sound@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] ALSA: hda/realtek: Fix headset mic detection on
 ALC245
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>
In-Reply-To: <20261228225928.17700-1-oleg.kucheryavenko2018@gmail.com>

On Tue Dec 29, 2026 at 5:59 AM +07, Oleg Kucheryavenko wrote:
> Both patches were tested together on Acer Nitro ANV15-41 only, with a
> headset. Headphones without a mic at boot were not tested. The fixup is
> shared with other machines, so testing on those would be appreciated,
> especially on Predator PHN16-71.

I tested on Acer Predator PHN16-71 (1025:170f, ALC245) on 7.3.10 with a
headset, no regression seen: mic is detected at boot, headphone audio
and mic still work after runtime and system suspend/resume.

Tested-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
