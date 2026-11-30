Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796078401;
	b=rO8irORbUsQ058klQO/zGWzm6vzeKougMJmnUZy0+geNs3VzAPBToNVfop8i8oA3Ao6l
	 B07LuOIi0BefluIfYeHNn9SpKk+BldpdQ7OtHi+6XoDcPLvcSWl8r94AgVE+cD9m4GYvG
	 zDG96X3EurvEwgihzrbqbSkPEQGxoAiaMSQe6eVXaYZuaiKYtvjfHpLMdQazuWDacUfjz
	 idmc2G2cZI6MOhgbdqrsqjeRVzh+DEoOvlYZqPe3mEEwuFqjM2L13Yb4gjuCCI2WHULLj
	 RPEbR606FAKAkQtZlKdmKjfH+OE8IuW9FqwtC2pyrEmJtBGZdsNPvIdReIb8vpskIQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
	b=0MIIyFlIxdkBOM/w2krKX9Mtmo8ckL7UjMUPkYAVa//uS2eKu+HlNew9o3bHUapptEd3
	 NGQ2eXgVZF9/OFmhoEL3+Zlxh/fOlFwbfq7w54AEdlJuQGDESnQCIq+UFLOid1DZmeQfL
	 efnrKnSE+zhhE0VqJcNb6XLuPH27ug5xm55pdKTlnmMStifhLh6UFikvh3Lz3i/LtWBTR
	 eqZZ3eGT5D7KnO/carZ5y1cFsdziprEVSRycNLT3W71RDpsVLR4/QSh+mO/KIXgDCoNfe
	 n7QAVvyqjZhTVqnopEB9wEjRyZv1sxir6NCKPhFrtudljQbGB/3/eCEjSgrhBwGhF/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA36606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA36606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CJXMC3Sk
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cddc250d815so4211225a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796078400; cv=none;
        d=google.com; s=arc-20260327;
        b=gD/J3+BmALou8FzXkR6lkofZt+V5M4l9LntO4r7WECUfVgrJ8h3YHA6Ij///0Wjm9k
         y5nesV7atwigaQcqZlv/NaYK1yKb2eTPMohRzNmTbqjRKtOlIVQ4S81Q4h9StpXXnE/6
         4eD1ygEY+8KcWfpY6dk9OCMlG4FlQwMQobuUQGx1TiUyuKMELIwtLnFWVlBTjlEXgNL6
         Gv0WuYffF3iaX2jsx1I3+cGsJPRo/NeEOoYRqeyy3HjCbRLO3uLHUp2LNmTo5vSTFaY3
         eWw9hxb3hTua9wqjdFea204IjaE9k1qZz7mej4Ep+opiGnX6xG0NgrNslpGnVj6uu4sD
         ZUEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        fh=jt8hXldNC1tuHirZBlpisNkotKrvn4oo5Pi7uLP7LAA=;
        b=fBrOG+nAQE72aarkYS1iVWclF68/UKqqj+UKOy5Vgf1gSyJHQ3o11QN+GVdpBK8PGX
         jW7gttSKXYiUwjXL5nPNgsGgEAJLtnD3iOiuGKsngvzf/EETzDWBI9/fcjdHQ1gA+VDK
         0Xe92M95Oiz/C3+6noUK8XZ8mrsu+XnJUOr1DZgmv5RBE+gstgibIUcf3msWkJMijB43
         t1x77V1fbExfCZCN5eB/W3xmVoo9G5FzJD6i8x5SRsqMrB5PbcANe96loJukLEqY/yNQ
         Z/CmKcyGrjJUA/8UBpjIrxQ7dITHc0b0TL0RJjfqvHv98R0FVN8XrlSyXUSgw2yPGf5d
         Ug8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796078400; x=1796683200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=CJXMC3Sk4UgUg36YrwXFhDH0ys4MlqRz0omYWAiyYEwS3iITzSdX4ZsMOzSwlw2uej
         UIIVeOnSFmAsXQBAOhTxpWPl6S0Ta+7GZezp0lHBhYdJzenplPA61KWinI59hVcK6Udc
         UsqQ4m+5K+5JiMHE7ZxKYWJOVkI/hwThxNiIpSqmKh+sH8wUB+rWwAqP2bZOeU3DAnaX
         wgQAVQlYvpuDBL5BxcJ/31ZihuFocJrK5WvDRKGlIH1xUbtjsCa5H9dFDodR1N8kbC0c
         Blpbk7BlLPw2jT80XDcOhfvJzKiIdewHHlaKESRPRMC0eUmdmF1uDFdIWRF9j8eyfc8h
         FlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078400; x=1796683200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8DzWqYg7JDOBh3wV5mtE7tOZSPd1KGNJHJpgjyHjb4=;
        b=q4L+X6WTFHe8HT3krXbhuljubmPqGMnubWhs2+DhdizdQ3z3HtuhmmjOI+4yqIzGji
         uva4789fEpivjjdGxBZM5rLJzpd0xJeDn05Xbd1dlIDr98USHjzs1Ka9MxZ+3UiM9FIk
         oJyO49ygvNCPiQ+5AhjTJxWkE/AsxvQc1CQvgiNDmRZJ/+RCPCGUbGWDv3IQn4jSEaU4
         EN0B2TqbC/agJ76/v+8RxCPNCrLHH67sFuzuxXLpfFoJPidEtmkH1QSP2MD2fsMSCaWM
         CN1oDeQIfG5QP+2fbiAAQmWgVs3XtLGJHLW1Suwj3Gba74TV8LLVyUptaYsaX/5fYU1R
         BADQ==
X-Forwarded-Encrypted: i=1; AL+hErEz4+HWBLXbL606csC21NIF0mgBSPOjmlTzAZ/QLXdC8c1Q9qh7KHNANw2gEMpmK3aUMkrGgkC/Vwizy6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dN7FvLhi6eQiLS0ZXKnSg9fOuXUmu6P8oxjGQUh9sNppru1UL
	xVzw4gBUQv4raharm4OM4YRbp82zMJr+PuAu/dGw6TkPEnVD0DtoZw3z+cD/ZxNQiBX1Fic+E44
	4IKeN8BfR5WP6drf9ruIrdlzn2RCigwpLAna05sehDIrvyamYCNF++Q==
X-Gm-Gg: AZFdTZeSc3fz0SpDSpz11MAUPWPwXpdHevthCDmlQpQCS0PRpZ/rD0ew2JMCKU9tTgE
	etjG9aEbhuqkenSJUiNt54wnxXnLmL00pyQbI8p45jOhWrwxOl8RIYXzCYGZO+f8Ww8Gomrx9rs
	tLuJvde2ww1Mwho96rSZmgWHfY32ZAIYUmUUAf1VHc6LZqzU0e84THnMntNPacDfTxH/GnClmWd
	PBhBMY0cQMBizBIX+AVGFKzdGVpIDTeS45GEYijHA3TjuEiejp3HgHc9l4YwSO9S0Jm5DC9Uz93
	RnW89xs7yFup3jDCxOy9kBDr8x9QQMOj/uJ6kkzocNT7jF4Zz+EMOctX3BpUwac7IKy2BadclxL
	QdSwT007rULS6wL0ZI3IXjnYc+FJcPyXQ4uhw0LNVjPOmGbIUOzG6NucE7zIdU+V8xR/C
X-Received: by 2002:a17:90b:3d92:b0:3b0:91ce:672e with SMTP id
 98e67ed59e1d1-3b41c8dc8a3mr31744288a91.17.1796078400438; Mon, 30 Nov 2026
 14:40:00 -0800 (PST)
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
 <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com> <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
In-Reply-To: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 30 Nov 2026 17:39:49 -0500
X-Gm-Features: Aa3M54qtfjKnCTUeMRCWDw1_BvJoH7S9UuWxAlJ14an4zksQC_1w4n0F7YmRENY
Message-ID: <CAHC9VhScpZ-Jg=ifwJmy3rz_Q+_3fQa2+K63ZkzxxyBrcRCm3Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Micah Morton <mortonm@chromium.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:40=E2=80=AFPM Micah Morton <mortonm@chromium.org=
> wrote:
> > I guess it's up to you Micah.  If you want an excuse to get current on
> > merging patches and sending pull requests to Linus this would be a
> > good one.  However, I also understand that it can be a non-trivial
> > amount of work for one patch (which is why I made the offer).
> >
> > Let me know what you would like to do; both options are fine with me.
> > If you need some help on the administrative side, e.g. sending stuff
> > to Linus, let me know and I'll do my best to help you out.  If you
> > would prefer me to include this in the LSM tree, please reply with an
> > ACK tag so I can include that in the merge.
>
> Thank you! Yes, let's include it through the LSM tree this time and if pe=
ople
> continue to poke around the SafeSetID code base and send patches I'll
> resurrect my GitHub SafeSetID repo and start handling the pull requests m=
yself.
>
> Acked-by: Micah Morton <mortonm@chromium.org>

Sounds good.  Are you also okay with the selftest (patch 2/2)?  If so,
can I also add your ACK to that patch?

--=20
paul-moore.com
