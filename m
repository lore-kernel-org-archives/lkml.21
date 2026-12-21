Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868110;
	b=nXDCC73K/wDghkqYg+QvAfmkO4deO6z5OfJmMn3A1y81vznRaGkk4tyKkif8Fs/cTGRf
	 S09OQ7hr5r12aYNeHp//Zn6/Twkin20bYq2GssVoY36NBknSMbscc6uqf76aIUUcpGrtT
	 nJGnsmp3O4fcZ5rPCTjhV7XeswTdTAT9c53hrk8TwXbO+zEHEG2zg2Md67yUrIpmba6fl
	 AVfm0yqSc7lKiFgZVtOBPPZpHZU3jfvLb14OUtJv9SsTsZjZ+FaghHbyFYQG3EaSoBOPR
	 Zg20g0WJ2oaK0r7uhJgdKSxhmhAJ2vR8GLqSsE7kwA6fNWwNPO8qnwMn8a3d1Zvhg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
	b=mNQ5A3zke0s0IuOPP67qLGlzUlWIUogoWreSpl6PUBn6pwjw+Dud17MYrMjW+WOvxkXu
	 74XfJclxHwnPGk5qmRZA5C5KOhozt5NOygubOSsPA/wC3e/q+D/vob4A1DlzdmmFbOyAQ
	 Xb+pDfSFzZBw8ednUye2IABTqgPuzyeIURmR7Tz59cL4gKRtoYODz+weEfqjlRkefhXc8
	 ThBGr/VWrL7ZVVB38WDSAYFkAfSZe3nQKAGCB5d9vehcy8Zf+lvVjtodR0kJHBALpHAHW
	 Cr6i87mqeJdDUtQRn4I32lkjJyL4QRxh6FhM8gurU9vWljapcYJh0lRoE7CUyJz3sxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lumi7qdV;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3AE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lumi7qdV
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b324c797so2480177a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797868109; x=1798472909; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
        b=Lumi7qdVteiaU1chliqAb9pOsKle6uEn+BALYdfn2wwqKICSKs7YI16Y9LZLx/HFz+
         k/67vUVykLzIu72V4J/vVdKRrrvaVfhlaMgG5XMHcRpCKp7jBtMOlFJO/e1utIGNJrTw
         p7iIqDcbRhsCY3MKaZQpcWPKjZuTARNsFzQqzAHWaIqY2jJWAsYbSiTnfeZSIiDpw496
         SfAHvga+hij+lXFxCZ+txyToT0COJ7bfqUSzrjP1xpm6//AA2xJtDxBMp1zHtuCXop4l
         zgGPXUwM5LbwOz05ym4XNQZpdLm22zHPgjagdRoeoO7OPfwrdaPq7HGBph26sRL5jL7w
         1sUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868109; x=1798472909;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aZR8y7KvEM3EKH+9xM5xCt4K6t4rbckiEQM8CF/T6No=;
        b=bWeq8lRKzSkmp/pAB4/BSsqCE+0KgLK/qXKpNoEmRhY759KvX7m0do4QAJIJlw1LpT
         SuAr8PBP6rtRyZxf4zTqLsK+DaaPLS511f/v6tlGCyCLBA8HrD27DKu/zbO4l3TJwyuN
         vGpo1kYyCBnZVYCXLjwCUPvqEGLqrJ2h4iQBa9sgOrAtcpyBJd08P/yEnftRxxzfz6Zz
         nqEIjugYBE6LGMTkmFETQCR0u+8hlXnaOoxyP4JGquZj2PhB8TGUHZNTN+YTzfRoBU+6
         H/DBoNdreRH643WSphIlyNqXpulkIdCR5f7ewFZXTckCA9IcmKCZkun6mZnpXIG/tJXU
         wlbw==
X-Forwarded-Encrypted: i=1; AL+hErE+/Y9LPvbLuedn+KHhdC6pbS1ejjoM53qgDG8U/bk9evtDRIFo+kcDxkX3gYW/sLhqrQhsKFAwGwwVVnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVgfh7gPrsGv/kgc61ri7R/gMgZWCHbaKLALTMXTSAm7fPGvNM
	8yhvSR1K/JZbKxHrPZAxjSWTUFXwkuWigZEdk2wtfwX1y0WEOWU3oS/hHoxzhfiN02tWoketHaQ
	4j6SZOQ==
X-Received: from pgac28.prod.google.com ([2002:a05:6a02:295c:b0:ce1:c6bf:9254])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:9192:b0:42e:1cc0:4535
 with SMTP id adf61e73a8af0-42e1cc04815mr3662503637.74.1797868109132; Mon, 21
 Dec 2026 07:48:29 -0800 (PST)
Date: Mon, 21 Dec 2026 07:48:28 -0800
In-Reply-To: <20261219160828.4102526-1-amirmohammad.eftekhar@cispa.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219160828.4102526-1-amirmohammad.eftekhar@cispa.de>
Message-ID: <aylKTDwfDt2MyD7W@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: x86/mmu: Track host MMIO mappings VM-wide for shadow
 MMU roots
From: Sean Christopherson <seanjc@google.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: pbonzini@redhat.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, pawan.kumar.gupta@linux.intel.com, 
	amirmohammadeftekhar@gmail.com
Content-Type: text/plain; charset="us-ascii"

On Sat, Dec 19, 2026, Amirmohammad Eftekhar wrote:
> This is the second hole in the MMIO Stale Data clear on VM-Enter, next to
> the one in "KVM: VMX: Don't disable FB_CLEAR when doing the MMIO Stale
> Data VERW", which I posted on 2026-11-24.

Mails are archived on lore.kernel.org for a reason.

https://lore.kernel.org/all/20261124180613.1693632-1-amirmohammad.eftekhar@cispa.de
