Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060408;
	b=wMbZYem91zG8XepKNJnw3Kt02WVzQgFFeA+ktENRyfGnrtxGQ3UZjPlbS3n6xMAlbfGQ
	 N8U/Oqgh0ddGlGVtm8kKr36/lcpLry3ZM5z8ddiuvE5Kb6hDKoWq2ZE8lBNWtGKS4GcZe
	 1UpU7IFsDdANNULrX9MBflK5DM5SHfVczbN2VFCOUWMXjPCO6T/XVZvx+k4gNkKPt7ILz
	 JbnCV/CXbniusnj4GfkdjNfW5BAmi4KAJoJz4aAcRVQXn4sCuvIndJUVN8t54Ef9v1pM1
	 xCWsEeTUNoVMScO20r+DYikV2DhnfheXxPS0kAKHqjuuKJJHjDlYc7Al7MB/D36+7XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
	b=htQdiQOSV9IIl5hnzZGnkwptm6H4q6z14Zrf9sj/2nTqejfgSTQxI90ehCMjstpHvupD
	 MmJ5G++5Ig426tAh6accRXwzN02lTfBIG59gOWW0akRmKRVV4N2haRESd5I7MFYUEuMTj
	 xIDdPbifQcW1hxDqOZ8khIxhbUB4x39RUWxwFOD9E5uBnk9HU6243LAKt8aax589DebPF
	 a8mupH5rPlkcC0MczELqlG9L1MaWUBANKn5aFHz/2HENhf/RGr0K7UZIbMC/Zae27ohah
	 SJcrKeTZVIc1b+cRoIIYUZpVZ6VajoOtmrJI6CZ2jxI8G4fSqgxoN3OHFSZbYF5F4Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M+em7rFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B2F606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=M+em7rFG
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so4006792137.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060407; cv=none;
        d=google.com; s=arc-20260327;
        b=nLtHYU0wgFx/Ri4fXdNfC2gBOjDpa3JXJC01xY8fxxZWYoxmrDT8Eoa1uKoT3HyG/h
         A057irqQ2mh+wU8h7HW28QxHg1drru4h8+3X0QGjq3AoQzsIV7rFPQe77mYmBwimpRXC
         HkHpcXrSFn0Tr4bzPYG4jgS8OjZUfH1SClbximHBLt5deldJXZxZTstWaT+t+/DhZBKA
         mY6KxvlLRvxcJd7scCoScYBqRj3wixznt3DyTBem5++HD7uVluTWigQTcZNriFuZ+8lG
         U8fI78R6hqfSa6/kBxemHZ8yZtfqRJ8Z06xOJB2COfGxgxgXNs3N30LjNf8LyskbGK/F
         KbcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        fh=Lljo2OHJAdGZuFZOlQXXVIENqwi/C8apo3xyGClLeZo=;
        b=Dlr/HAjlP4YwkF0Or905hyAqVAFt2TMi0mEuQzp5v3IKC1YCI7n/TJnFHnhSpLkogV
         sNdgf3yo1nhkwFx4J5+Vp+2DBUdMVFwYT9DUymjYH/Um1ONxujNWzKMrIdMPDY+PW8LJ
         NUdrxSiPa6sfzGEtqbd+FJtqM/6AhcjLSuVRTk2fv+7Qf5Dkjzlsbiw/nqBDWcOlLl7X
         l70vmZvqZlvu/XQPLlmL3t5g76cGYTSfrjpvBUc6Z22ckLFPBZiqKlvkSySiAHvssp7v
         AWie4L/vBC2ZxKi064+d5xDj56SoEBErxg6ByLureuDtwMCv/0VR4XXXX4UcT+8CWxDl
         t2Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796060407; x=1796665207; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=M+em7rFGRTKhPONY/fahD2RvDHBoqkO3BFCE7xjMHYZJRmckDsfCvNfof7EsnkE3Ph
         1s1YWJoLU1tNnBgtDiZJTFfuZbVoVA8ZHTxsAhXNCVrhr5nHmZahQmq56Zqh7G3vc0gB
         Q3mllZecwzDPkCTFk6oxk1CdwgBbyDX2TKZlQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060407; x=1796665207;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=V794TKue8LayvXMDhSJ7KIvr0gE6kEBmnRYD7ixd6RRHR3SF5nX5FbHohdXuPa+0jZ
         N6wR2eHfgJ2s3lVozpNbBccYW1uDpDPEhGkRjP+HCK9O6zim6HXTRTHjUF/GYFOtGvGh
         pppAxDvEbCTknSbLTWuzB+Dp2Lpi/MF4EPNMuE/dg2wM7nF7SsN9KYdZIKou8dxuNUAf
         EgAGMK9ZxpITe9pRdxcHiZB3kGN6lffDx5j1F+vgT1Xtat4m93SL2acDKEVw9zkQPa30
         UMYduN9FnFEolxh/0+LoiD4D0rSiI5ee0slYkwujg0PF2e3U4pBtfLe/9wDF/t8bJCLu
         yn4g==
X-Forwarded-Encrypted: i=1; AL+hErHrpKnLuBbl0KZKZoHkvK4EUl+tquCqtb3W2zQD/6eiAlme+//zn5s3CQH8xF8mFWVUWEznVi5yaNYeFG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n/q1BneALmSl19g7gQ+a4W8ja+6fXnnfit7u9FgiE5rOaK+Dp
	njJi5UF2R78NqnteHVjoX8NPT0GN6ILYWbpM9SJZ/MYDC+sXicWTPg/5fFV/h/gVQ2b2WcddaqW
	IOhEou8S4Po193/gbYfm8nZDbpul7/Een47QO4Kq8
X-Gm-Gg: AZFdTZfqoYH/+NjSLy31ea1dKYbdNOMEzZgLuT8F1Ka70nvvKd08dY7dgtGaox6KMqn
	XwY5tMPrOW3bihl9QLLLxmSJMd/z2J3EkGyJNhsd0ydOYJ56nAdGudToL7NG7nfWueu/oB+CHpW
	aUG1puR/vG/f2AUfV2J3tYOnIpNm7VYkk/Xk5Xsp0/WdqPGQWsuIevDlJ+3Usx3fjkU7Hvyn+mJ
	jO+K0XOskwt7W72TdZ4R9AwcqjXQ9AWrtxVB7nfaEIyOyC+CSOdd0Rus4KyaD5WfrPTtqwCPu/q
	yA8zOWtGsbOtdVF2nNYzeKpP3J06RHVoIRA/D347m0uVmbXjReEt16tudAoxpRCZRFwCA7m5xgv
	GJEh0bGH+CEkvarSX9y8atA6GHLbgoijdGVqB8B8nkowXuOL7OGP5wIyiU9HAxqL3eoFwqkdo/M
	GMQIboV6SkCYaYWlQ=
X-Received: by 2002:a05:6102:3314:b0:7cf:61e7:e789 with SMTP id
 ada2fe7eead31-7d7395e3237mr19492765137.24.1796060406529; Mon, 30 Nov 2026
 09:40:06 -0800 (PST)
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
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com> <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
In-Reply-To: <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
From: Micah Morton <mortonm@chromium.org>
Date: Mon, 30 Nov 2026 09:39:54 -0800
X-Gm-Features: Aa3M54pUd_lcmrJsx9b0eNXQA1RJ1dPWTsTqrj-1_--vUmlydv9wxgM9s3ZN1qI
Message-ID: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"

> I guess it's up to you Micah.  If you want an excuse to get current on
> merging patches and sending pull requests to Linus this would be a
> good one.  However, I also understand that it can be a non-trivial
> amount of work for one patch (which is why I made the offer).
>
> Let me know what you would like to do; both options are fine with me.
> If you need some help on the administrative side, e.g. sending stuff
> to Linus, let me know and I'll do my best to help you out.  If you
> would prefer me to include this in the LSM tree, please reply with an
> ACK tag so I can include that in the merge.

Thank you! Yes, let's include it through the LSM tree this time and if people
continue to poke around the SafeSetID code base and send patches I'll
resurrect my GitHub SafeSetID repo and start handling the pull requests myself.

Acked-by: Micah Morton <mortonm@chromium.org>

>
> Thanks!
>
> --
> paul-moore.com
