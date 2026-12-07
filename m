Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681722;
	b=e0cLN9XaStCBFlIcPrtI0Hxuk4SAsr560zs5S6qJhL2P58mnmqA437j2R7FtLmvloaSx
	 lNRjDO9ovH7HnkWM4z+6OdvLSXj6pa3oBwjWC/I7RZJ+p5Tjdo2tFNRkeJIdWAewFup8q
	 4UdwilEFNHIpQd8ngFHCoRMPUH7gTNixPT6IDX46HHZAipXcc0EKMnA1SBjPuQ3agM2nH
	 Szc+uF2DDtgFbvA+cnc79XyGrZSPCvwHxffeZL1TWM/iVfd7BWu/r8pXBcDv5C/aoeDKz
	 AtXF2FrYYFwPj4743m2y+/ioQ8/hMxrCgoxA59Tn4kNRZVUbLQ52qJAQj1KYNlF+Y5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
	b=UvfbZpkgij/ixy864wPsQWLyZu7lqSphiV+CfTov2RV6BvZz0JdrjT8KPhWsrdcRUIpZ
	 qVuEF25hD88hougvdiEJfVYKghyfo9ml2woQJnR64CYmz6SJSZ+PRLh6vYvSv6V0FFBwO
	 mGs1qInGrsN6RTuo/8YYp3Lux3HLUrsskt4nszfxtfcv13HUKNNyL1zl0mHl2T7XYnm/J
	 Yok5nyMpe9tduw8uzJ/ubwy+X4XZqFsMF/WSA8cArIzZZ6HoYwe6zNQ8amUXsfyjopNnc
	 4hbqUawnCWviXwPII7qejbov1iE1/9rZaQPAyibOHsBGevjdlmmU+JPXKgn9Vc3B2AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HQJCLwHy;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF53606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF53606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HQJCLwHy
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso1967594a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681722; x=1797286522; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
        b=HQJCLwHyUOgHbQzGo3/fzocvNNjf4ypBcYueITTwhu37l/pNhNrMtYUl9Bb+TiUgfg
         p+KL3qSU3OYUosbbiT2+f10nI2h9GoXNkiUkHPXoMpa31wsSYQqvqWCpPNljBiOhM7LD
         teEnnrV2/ydZHaSs7FdHy7iu17ZmT5ByOGtZzPrGOQa1C9S5tywWDwCL8D37SiWUDoEV
         HW2oI6k80hXxaX++X8MnAOrAGunQjzVL3XZ9AN/lLi1BNl+Cmy8aw7llTp3ZKoTgnE8q
         nRZoBxR3IG8If8Hrlr5tYHx/AuO7/U83sUoP02knoTPZuhHG/QSrwjBupcYx+5zIKTlj
         VD8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681722; x=1797286522;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rroEowV5QSoEUDPHpt4ukTM6gpVDaAELKgP6d+aqODs=;
        b=UYvt9YhaqJXuj3Nafl/pFud84KNHb/ZlIfu9mvg7CKKyqZdvDomW9HIkFV7uTOH4se
         hToefsYocAU90mXBbVqajhjABAO3GrEq8NUkLiaMD0+pTPOWj/E9+/6m79EgX6egjWKj
         7IuxRZ1W/aGweWS5myqZB1Yfuj96F/HywxV/R9sVef5NAhhYtDvmRAv751kt2IdScpu4
         6rKjHfz/Mr5kSgG3/Z9gn8Pz1QFxCVeuLjMehL8Cm+Wy+CWqIzCEY2qn1TLJ+sEUF97E
         V1s0DD+/fpz/5Iv49IsyBP7VzttNIVD6xS11k6cPIuYt5mpyvD+RBxlZjzW89/3E6GF3
         DnKw==
X-Forwarded-Encrypted: i=1; AL+hErGzLSioF0jlkcIsv/oZXFClhT3V9daX4+eZlyA/IPAuCuyZ+bfbaU/KQxjICO0qOlSeJYg1wXyNbyeGYco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFneKhtf+fAVhW/7JXhkkhRQ5nnr7YmZvfNuJXKlOuX5G1cmNe
	v3H3VOrM4hfbAK5rDNTE1IXcVhhecGUjR9rWr5tH4mNF+fMYyyZV0FnW46hgq1kFDoUDR2RfkJ+
	IyKxEJw==
X-Received: from pgcko10-n2.prod.google.com ([2002:a05:6a02:8b4a:20b0:cc7:d53a:a251])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:5808:b0:3a7:9e3d:b3
 with SMTP id 98e67ed59e1d1-3b5e06c5e5bmr10667791a91.66.1796681721825; Mon, 07
 Dec 2026 14:15:21 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:15 -0800
In-Reply-To: <OS3PR01MB1025133EF63D307090C7718DEE7422@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <OS3PR01MB1025133EF63D307090C7718DEE7422@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668115919.58218.3052239224936472323.b4-ty@b4>
Subject: Re: [PATCH v2 0/3] KVM: x86: Don't lose ExtINT latched while LVT0 is masked
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Matthew Leach <matthew.leach@collabora.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel@collabora.com
Content-Type: text/plain; charset="utf-8"

On Thu, 26 Nov 2026 13:48:12 +0000, Jiaming Fan wrote:
> The in-kernel PIC kicks a vCPU only on a rising edge of its output, so
> an interrupt that arrives while LVT0 is masked is never injected when the
> guest later unmasks LVT0 (patch 1) or hardware-disables the APIC (patch
> 2), as neither path requests KVM_REQ_EVENT.  Linux guests booted with
> "noapic" hang this way in calibrate_delay_converge().  Patch 3 adds a
> selftest for both paths.
> 
> [...]

Applied to kvm-x86 misc, thanks!

[1/3] KVM: x86: Reevaluate pending interrupts when unmasking an LVT entry
      https://github.com/kvm-x86/linux/commit/8266db5706cd
[2/3] KVM: x86: Reevaluate pending interrupts when hardware-disabling the local APIC
      https://github.com/kvm-x86/linux/commit/617d10fc6914
[3/3] KVM: selftests: Add a test for ExtINT latched while LVT0 is masked
      https://github.com/kvm-x86/linux/commit/ab056c74c9e7

--
https://github.com/kvm-x86/linux/tree/next
