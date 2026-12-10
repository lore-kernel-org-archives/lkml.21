Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796866870;
	b=CFKDfyF5t1y1SJQjEMjZC4FImrKu3r+l2nRN6pcYdsWtZ7DZZ+gB1D0YJO9JUNizYd3g
	 gY9M/eILKg3D6wn+uOLZXrX1ooH4X/Cvax756YZ/exWctBMC/b058eCZAx1kxRvVQsT+7
	 WhPUiHewZxYVgj4EvhbX67kARpFp6L7Z6Vd3WymDpNsx7pRhldxYGAIOyaKU3iAMthYPj
	 rS/2+J7UglJMKIbHRgIdl+N7QTuyrtyfl6QhNBlaVk6tAXsmQ6Y2yb8i4iM/7TZq8VvXh
	 K9j9Ds+fQx/bbTSta4PBSXlVrYHUzE2vqH3bw/oEBrZQ0zIfjNCtP89nNH7M8HamNzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
	b=1I7u1Sa6iB+RkdWH5wg70eXi/xu7efNh0DDmcmBY43lZX1TLDGE/OEySZvIKcxCTBQts
	 P3/34gQKLNLtsYdkYf56k55OFd6JdYmXWJ+I5ANSGR0Kd8J6lCK0EeoPoNXlqcoawhElR
	 Atoki5s+/NLsIALqt4loBXoFJ6LSjoe2S5uy5J/ncPnXrGy68vVcPxjiudA8cCAfn8Q8D
	 tQyTEDTcBvTuaJ1cx4HQhM4+rNFZCZUOxU80udSE74gqQ7VVENUqq5/sReAWqW8HJq7hK
	 aQC99mVLUnJquDvPr+LA7SfcLJgYmovgn3ewa+QKQqT7KSq6gLUgQaCWCNTjiPlwMdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F038606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F038606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=AgmD428t
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0918f9e6cso7284965ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:41:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796866870; cv=none;
        d=google.com; s=arc-20260327;
        b=KVXwJlMbvKdQmt6uruSVK787iXHCeM//xRtfU0Z1SqjsbqGQiTgY09zT7RxZ6RU+Z2
         cfguSfqFS7C3eBtcBvqyf2GF2DboG83xXYFz8jYnmnQEvgfHebtR+xAOro6TBDnHhnMb
         N/EqvnILsYK2jweFtAg27AI88dBYpZW1llkAjyfnDMonpQZucll1dA1yafakRUOU3547
         q4uicXha2K0Eclu2QlxRs6CmW43ifMoqdXjZ8JbO/xUk9mryCT3ET/CxsZufJq4QkSn3
         /0h1zHXQGH0kFZQWVCxnXi9ZkYqSsZsRSD0GWHy2ujdITT/qcP72f71aTpupKnbD+RIc
         vgug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        fh=z1KqQDtWPcnZBknA+2aG94RrMkYRo2taX5TQKLdxCWk=;
        b=a2VPfNN77VhnwQcKrghTNv2Lsm4SrV5dj937wCJEa0J1LO9R6Kf0gAGIE0O2cDU4/f
         e6lRFZhE/jWy98t/SIVCy0slI1LsRoO8B/Yzjkc2yxvMoC37HzXgXFQ3xAqmZMqmEGrg
         zppgiv+2KfQf9ZnCCpkn31xIvTdaz73Mig+Ee9rz9Af+cjM0ViVBe1EmAsbufePU7ZX3
         5BvNJqS4M9q22zzldnyYACezUh+I1ZLF2PAfiAGSHXUzrjGYtyMvX8dopF2mFJepC9MF
         Qt18oXzEV5aLH2Bnn7S94NFNV0BemlIA6zOuUWS/+qorQIqTBcXJXuAofhrd2AXRxeTF
         WZvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796866870; x=1797471670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=AgmD428t67MaYKcwIhQxyuODsixal2YWmc9BLeK+c2uONjz+7mgj+zZy344pByC++U
         lV9nFl7M2yob34nAg6lJtXg+PhY/1b5W8OSrHEMdxfClqUw5GUTPoLIjWa9tbjJQP5Yn
         CF9xznGCY+QknUWDqrVPxZ0CcSPD1Vy2llQoh3+TixPooUFobpwpughxEL2mYgnTRk3N
         OVbaVr2WKM7t50EQQC5vPcwvr6fRfvSC8OLU48Jdw2EBjgyOBjjzfutokLnt7lPmHO4P
         cs4UdAtT7S4wfqifhFrCl+be3I7/2BYRZ83Z7oAw/+j1RifBeMuc0Ojt4iBYR23HCQaV
         /39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866870; x=1797471670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zC4EqbzJfJsEm2kj3CEigbT+GVD/bxnwGdB5aevKRpc=;
        b=yMeJIOd4qd51WHi3swun/kjEh30Xm1goKR4fOVPMkAU70gHuKHk/TcQPNZ9TEHRgoW
         EVkrl8f/vSU8TxDUNhTaWwM3i9XkIHixl06jVLJCHOVAB7/u39zzlT/NVWT0xlo6ZWp/
         cp2dhtwnsPCJTwJcFP+vIqEddNe07W1+ex72V0wgbh6GbKpMAYDxg8S9KwKh10Ettaqf
         b/zkvyEyzcPSEviVTEB9pkdi7m80/pJGgreEAj6byC9RBwihcktqPfDUsmhycICqvYE5
         4fAStlnZzSweL4/pLOBBcIR+JUsFknX/jbyJy3g/5e9js92+3QdexYjGkdMicMUN9ozc
         A4dA==
X-Forwarded-Encrypted: i=1; AL+hErE9hPEMGfqG4Bjrd+UCL1++s0OiAXPyOo2rO3+P2Ti6AZf/crnAxRA6s2gzeBdLHHi2Na2nF3/33o2URl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5JAITmzl1gRjtpNsFE+5B0BuI1TvbF3Bk6/ExZ8bo9YU6QTEB
	dHo6dwPHCS6SXMIjSsZ2dJ0VE5yQShscP87+iwkI08gc5cIu8b3sPvnzwNQ0Qfb9UF6UW5eKeec
	dNH5sWG6v4ribWOFTbTMzUN+JkdU0pzTFz6+BPUvH0r9Il6pGlN0mpA==
X-Gm-Gg: AZFdTZcEuacxX61rJXQ94cxRGvDryjuBgRG5ARLj8yHnXbob9mttTRiyChnb+4PYFVY
	PYljqUBuihkGnfKa9wRpGNXh50d0bA5lmgeUqFXkKcdZXFqgQX9fHJaaDVrMtBsLZveHvSg6tqu
	szUP+dkw/0m5w1Z9D5ipNiAo4haeC8ggfoSG9SG0Pbb7356lTlj31bEYdsyAi4tHPKeQSe0UPdH
	5kFZHwEswqaGhTwBAuoq5DFi7ZUk6sUiImn70KjIKkXc3dZG4jheKBbce/h56YjYq0nhkCCExvt
	uEtV87xu8cNrFTNTH2vpRAkfsUUjfL74M3E5o3+jIhya+Z9BDLqbKu9NiaufAjC+rjkGIqOuh+H
	i0qVtAG3np91AqVx1xGtBZMXG8T0kUD+W7NbcUSPJZDi3LNbxceg+hglLk6wLofyfab6Z
X-Received: by 2002:a17:902:ea08:b0:2e9:95c0:7c50 with SMTP id
 d9443c01a7336-2f42c57f21dmr41485535ad.71.1796866869748; Wed, 09 Dec 2026
 17:41:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com>
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
 <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com> <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
In-Reply-To: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:40:57 -0500
X-Gm-Features: Aa3M54ruwVKaLg-pKBApHvOHOvaKPrRiecsCtTmLwFtp772i1K5bQKFH_84RsZQ
Message-ID: <CAHC9VhRXAF_1c708tPOs0VjvT+Mji=mP4xPa8yg18aGSaAucyg@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFPM Paul Moore <paul@paul-moore.com> wr=
ote:
> On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.o=
rg> wrote:
> > > I guess it's up to you Micah.  If you want an excuse to get current o=
n
> > > merging patches and sending pull requests to Linus this would be a
> > > good one.  However, I also understand that it can be a non-trivial
> > > amount of work for one patch (which is why I made the offer).
> > >
> > > Let me know what you would like to do; both options are fine with me.
> > > If you need some help on the administrative side, e.g. sending stuff
> > > to Linus, let me know and I'll do my best to help you out.  If you
> > > would prefer me to include this in the LSM tree, please reply with an
> > > ACK tag so I can include that in the merge.
> >
> > Thank you! Yes, let's include it through the LSM tree this time and if =
people
> > continue to poke around the SafeSetID code base and send patches I'll
> > resurrect my GitHub SafeSetID repo and start handling the pull requests=
 myself.
> >
> > Acked-by: Micah Morton <mortonm@chromium.org>
>
> Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
> can I also add your ACK to that patch?

I'm going to go ahead and merge patch 1/2 (the fix) into
lsm/stable-7.4 now, we can sort out patch 2/2 (the tests) later when
Micah has had a chance to look at that.

--=20
paul-moore.com
