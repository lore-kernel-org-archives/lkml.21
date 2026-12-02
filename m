Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243826;
	b=zUe/vSB0POeFu6+zGH4iDXZj9R1+7QO9u1DOLOK+LXhhBahpEdDG7zmCNJZOohj2yZFl
	 Mrn/GSivz0lJryQ/Ncsbkg2JfudGDIGz/SvTOqc0koArr6L7vms12olWSYCj9C5jsycDw
	 ixqGj5PdjWM2vzxj0znM6Jwa9JKH7lsYKvMSHI92GPzqEo5HLEwZOuJ/hfLKPfgL04N9R
	 iz5z5nvLVza65m12ippvIVuU1NpgIt8m8NPXmjxChIv8PfbFOevxh9gSql1kFMiUDq0Mz
	 WvlybuBe4Y6yCwn1Oly+QJ+4LXwR4FOPh1+SSM9+OHGqqYoxz2qG0Tmwzyk13GqQ0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
	b=O8Ds+BNtBImjBt8t7rQ2EBh85bqyvgb7JWupwyBzsC+jQfGXQ8DbujLf+j8+mNhKky+B
	 TFKcb3stlimeILFxUp7ZluxMd1EcN/v2u5tZN4Hor6ceiqqS/xNjhliF/VKXSrQ97ciF2
	 dfuO4bGw8dfuG6/i56gf+7v/096jlVfTh7h0R2M1cX71sFf4h+qiHM87emoKeoMKxIkdO
	 1lfFmkjwbmaUwIMupORvCQp+AABbbU40COx2AkfxL9zzNi38uJCm77h2AKW/YcbONjGKW
	 BORWusjGiAlY/LwI/rN+mavQX+gcLhQlp41JRAiUyKU2meUC2Va8FjHf6fhIleFIDRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/2X+AHe";
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93866606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93866606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/2X+AHe
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f13so10459924eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243825; x=1796848625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=g/2X+AHeE19utqwZKhTGUUQumDZkekk8Hp6jiB+0knhCbk9Ph8l3Ugen8nThQd79xI
         D+hfoOZyMTAneHp11XxavtdJkLl8chpe+xYEQxEUZVGI0qqYm1md6gisbBxNmSGYBsnS
         l2nzaZq6BwoA3xQCnIjBNIVBESvSTBrM6XjitGBzmAZlbHEx7jJL1/yRiskAcMfyJegI
         fyUP9ZGUhwKM+bBvSg85vRABZn9d7ONpzLFaUe6DfK3kSJc2gijRGiO6t/w3UzWSLKta
         rzj7sWPC3HAzXV0V3vVlp2PpTzt+sJMBaVkB5AmJpTkq+D/AReZ2+MZgNYDMhw+cTAFm
         xzpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243825; x=1796848625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=ODEtJi+SQ1t1/iDZrkdkKPONFiktfZJWNbj0UejvYQeSx5ftW3X4T9QmL0rEBLT4/z
         o8xb4rSeQQ/+uk9c2cSJZxb/+SXUP3DQDYTDjRFWKD3f2CBn3TM1DXbh7S4IYBFsDNhN
         R14slMzqJ7UEsHsuyt63+jev2Yz/6vB3Rm6VwFCDbz83EXqiLJK3kMYiP987Vtr/4qE5
         G4ODXLUyLAn7fXbs0bx2huAx0jmr+o+VPNumAj3dbXxmlh9gOjeo5YzugV7NGEoO+fTs
         efmGg0ioDWOGWp8vXagywdIkHGB6vCn/rNI0k7H664a7xpeYYAvtoFozf0EUQeqbrBQa
         A+8Q==
X-Forwarded-Encrypted: i=1; AL+hErHo7Kp1iCQCHUoF+xwvdwp4K8M2oSXNwFl/AgpEm4ReoOVAJo9gqpDyw2jSTcR29sDwa37BOWk5MKmG9c0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rF0auSEQa+Cmizi3LGOINqQPPSoclGF2tmRJcbVSKnUf2Go1u
	Zh9sLx2IVsLO4d1935DSZRODkUYVuyg0PbT4hVOAOBsQ/fYW1lwcCenf
X-Gm-Gg: AZFdTZffkoep/tfOgTtabx4ucrFHefVtjRmsp58VpuBORYCUCfgihwDq6VcNS8RkC1t
	eJXDBPlnuUcFoFEcb+nlD9na3UBUL/e3HofKHgpXJy/HbrFNZWyVvkbldKbHEuZwfR+/FWRudWV
	a18WN+vLuafdUj7hLyPg+qJc5KpJFICmXJ048kamMc2uhUoeWLVmsIpgKYg9uwhY9ouwwUB3cOv
	LLbZeNZ8A9k7qmD1hiN8VZactMfoqFAr6dIzouTO6aOZHB7YCPAnIhLtXFb4ELVbpbEpruJtlg7
	GZYrIioyAj1DICYvPi9rQ7n+IBsr4cYqLcot1+8lz6DmpG8sMZ2FBgkUn0wXRzQVHbpAz9U+7Hl
	0Ky4ho5QxDafCIW1IK9Oj34cesv4DdPmZmCHoOWGrKoeBsNVQHLxsmwgLD5yrnRdi+FH6iTiJLW
	N9UdeIzkDyqov3ZxHbO7wi/GobokSd6qwbm5DGJ73gf10Hx/iJaXqaICRQX/6nxHzQIuixHzSVX
	M0e0lj8h0/Se00IcUNzMwUEMDab8o3IbGbrRjNTY0V1BZ8tdFOnLfHhmuahfVNxwJ3i6c7jgdE5
	XlTkUna3Y+beS8NQITHUq9U=
X-Received: by 2002:a05:6820:1507:b0:71b:c1a8:d01a with SMTP id 006d021491bc7-71bc1a92909mr10174433eaf.31.1796243825564;
        Wed, 02 Dec 2026 12:37:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380bdff9sm29752516eaf.11.2026.12.02.12.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:37:04 -0800 (PST)
From: Vlad Poenaru <vlad.wing@gmail.com>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	osandov@osandov.com,
	josef@toxicpanda.com,
	fdmanana@suse.com,
	boris@bur.io,
	wqu@suse.com,
	quwenruo.btrfs@gmx.com,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree block allocation
Date: Wed,  2 Dec 2026 12:36:56 -0800
Message-ID: <20261202203656.3429321-1-vlad.wing@gmail.com>
In-Reply-To: <20261118170332.992625-1-vlad.wing@gmail.com>
References: <20261118170332.992625-1-vlad.wing@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
Is anything else needed before it can go in?

Thanks,
Vlad
