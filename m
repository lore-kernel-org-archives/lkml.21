Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403754;
	b=nH06/gs/waD59ppGhK6T0szSE6DFny//4sANfcOPGouDMlPSKpqLx/tJGB1eOve8yyIy
	 kp/ETXA5J1wd3tbzJ0F47nGFRC+RGV49R6XE6TC7CuqY5M4dkToP4wt8Iqh7o56sVsMGj
	 AkJaC3V8qKNJhcNC+85+Gf5uprPxz6ImrsV8OMo47ztLCspsBUKdnOayCe5XwbonIaBNc
	 pn5tqQHl5IbsHCRoEVcRmx0I/z8WQHCdUatU815fXpr/OGe03ka6rT36fmhkdVn9kYIOy
	 +0Y2C2DMgxQ+20w847AryCSu22/oiKoQoVAK9sWS9PXjKaLC3rq6fuDmxaBAYR1/LvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403754;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Iq4rIprSbAEeT6sEhJ3RrWSFglMyO/OcBdK9NouG43Y=;
	b=4awJPFCfKBXi/njd2uS4Pq8M+guKqbZNKa5HOJEoIaNqjNb0dVX1JqicYeHl/JVIyGgc
	 rC1Uuowm2ib55SqVwnVv2zL4g9Ty5ZF9yHWxg2uNwt+kxKHtYzvHezUw3Df+SpIX5Ya+v
	 uo2XNTEBuhYQLxKW8WU1O/HQDtH+tt7LNQShX+l08YcKB4DqCc46Z2BA+BR9wsUYbPpq4
	 IzLtpgbQr60FPpAjXvyW0C1i66l3oFOgcjbhrjdiVo0O5UhPSj0myZKCkcNdIljJYS62L
	 umQYU/DH6CQzDxqpxoFLOasyr730DKYl6LHfiX/aiumONZmeJK2204v5yYtRcNSn4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No5GgKg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC3F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No5GgKg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1530B1F00ACE
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403754;
	bh=Iq4rIprSbAEeT6sEhJ3RrWSFglMyO/OcBdK9NouG43Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=No5GgKg4DkWtC7m3gsfpZlizpnpHvuartkwoBA/zlWqLrFeO1pREG/BK/klhddgkA
	 wTHTdAxIy4j3WdmnVaG+BoFSxXDUL3CZK/60hOVeZcGlzkc006HjLw70xIC6tT3ViL
	 6VUw9yy3H2e/i5D8HqP1AoawkMmPo1qTzGnmK3hmh5ccFGkfFCCZNHjLBiOUc1KICZ
	 LZo9l4+ugyRg/GjwsxLzCAgZYRcBHDtRgLaNxqldDdWGA5uA5p5QTLOeXnlQwX8GEE
	 GUWIrxA7vbK3wRhhpdCJ8ELiXlHrmMBANMElfb6Vln1yy3HgokxCp/UK0oStR9aSf1
	 S/yNPpp6HnyOQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so210476166b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:02:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHS/NUGPx1sLwcRMCZxvinBsMTIFog4GCuIFkkNs73Yy/IDIPCT9F4uPQkTNW2WOYclLOwDAQ1di0QQQO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z813leauzw/bL+OTcFOhD/y43ds3dALQDBjl1wrj58Q/Bh0iAcH
	Rq+Fs0GFGvexxNLbGiurvvV9+MAJyHGsL4ujZKerWXpLWV6vmaOa3XkXA1vBmOKrbAsgdTtc45w
	RZ7r8LzwjfVnzlMF3EmWoXXQDcU/TGzU=
X-Received: by 2002:a17:907:2d8e:b0:c2e:2944:d6cb with SMTP id
 a640c23a62f3a-c52621dbe02mr184118166b.13.1796403753012; Fri, 04 Dec 2026
 09:02:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261012233638.2546339-1-yosry@kernel.org> <20261012233638.2546339-27-yosry@kernel.org>
 <CALMp9eS8KDozNGT9J_uN69W32QEvTbg2JrtRqN0ESi00b_uq=A@mail.gmail.com>
 <atqRyeqSXViiNIk6@google.com> <CAO9r8zMqiW=3t7zRo_WAhKJfpYsDwuG3e=nK14GXhrq+foYnOw@mail.gmail.com>
 <at-O8-tzgezj2du-@google.com> <CAO9r8zO8ViSqCBer4rV5qBQGcDKA_60Aj_KEVQx2obd9zU7-Hg@mail.gmail.com>
 <auDkX94UTjrLNmqp@google.com> <au0R41xbEJ_9W_9z@google.com>
In-Reply-To: <au0R41xbEJ_9W_9z@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 4 Dec 2026 09:02:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNnx_gHeJGALJqxcGqArTz0_nzmMRGjdJaF27CbKUOApQ@mail.gmail.com>
X-Gm-Features: Aa3M54rGKjbgQCmSuR8DPFR_B5Eze-nJMqAWLriHe4DaUK8gyNcW9JgVAjcUdlw
Message-ID: <CAO9r8zNnx_gHeJGALJqxcGqArTz0_nzmMRGjdJaF27CbKUOApQ@mail.gmail.com>
Subject: Re: [PATCH v3 26/27] KVM: nSVM: Use different ASIDs for L1 and L2
To: Sean Christopherson <seanjc@google.com>
Cc: Jim Mattson <jmattson@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Early warning, so that you don't post a new version of the series and then have
> to respin again.  I'm planning on posting a fix that plumbs an @l1_pv_flush flag
> around instead of deferring the fix.  I realized that KVM synchronizes *all* MMUs
> for the !tdp_enabled case, which means that all flushing immediately is overall
> less risky than deferring the flush (and obviously I was looking for any excuse
> to not re-introduce deferred actions).
>
> I peeked at the rest of this series, and AFAICT it won't throw too big of a wrench
> in things.

I was going through the series preparing to send a new version when I
came across this, AFAICT this wasn't posted. Do you want me to wait
for it before I respin?
