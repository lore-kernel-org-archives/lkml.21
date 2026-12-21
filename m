Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822183;
	b=d5QpNkQkd9E/BHM66M647xyBMwQ6LVV7cNb89upGDENvyfSV4zukdNHHIQx1ulkxQ0CH
	 mZz3ROpfxDf7UrYUB1iD4FQv9sb67/LjJNc69tw7pbyyK7ymiliZPia4IV4np+/0DWXnU
	 bV3uONuYeScqY9BerUkRW1igvEh3enKr1r8RMbbz/wvdYSlF9bxNnVGFJya61AxwjTcbT
	 QqXFRBnGWI/MuuzqeITKF+fIcRUtGp5tOkwPSlbj40Qu+25HHFPu6HoY4DcbYN5W1Fte+
	 Q0Xfte6lZ8p9bhqD6Gy1mRoI/m8Kf0ZofP5l2nrCOqPpWDk/H0pTuBMuk1N8dygDNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
	b=D463dONXDK26ALLTwFNKEjVi7LltYVHrJvmtoapqcN6bDmMoOpGQsJ2zEgBKd6E3bxlo
	 ayz5aB7T4AGa6jUg1vzTtQgKjSCCw+Y9go6aKKETsgNNMvkFkHDI1ZmohlygOS0GSUjVL
	 ILiEIpqBLSYlSeu8bSrJJ5FbPEZvO+tnqYm6tBrTAKZPcVol7/4DTQGHVnsIGcRfr/sU7
	 9VAx+/J0oYke7sWyYCeMKjs/fBvLkKEe7QaZqekD/6kt1QHn0L8Oxk/1DJy7VdLM7cuQQ
	 ZJS85z8Vm89u7qf91YvcEPDhJdRlfxla4e8FGaBHKKOsboAZ3BeZ6ucEWPRWt1HJ/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhrmtJM;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD993606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD993606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBhrmtJM
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-513bdb69fa2so739333fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822182; x=1798426982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
        b=lBhrmtJMi/kDk5OJzU0PjSmfDyn5gOdQ7ZxKCXEvkB79X2OJ4lGXZnfC+2YEniT0jb
         25oWQ8dptiisIY1NrMfNrw5jw1XyH9HvyLuv5ofz/pveTQV2R/4XHlctbwOa0BeJe3DP
         nEeOvubS6Vq9YulzdB/diIsH6Blv6UpdV+QDW6kFCdRakvjJNTmi8si5e2zwUtUa0hBB
         o54L8z2rodd2dNuWdWnwAtvYszvDRDM6mUMfb7NaMkckOgo0X591BX8uSL1EVy4fpkdm
         SFrsaov3ZGNADOMBDVwqItnPSKCMLjxv/4uPfKc9ncIMqIVhsoO3OIUSxF3zJyh4pJIM
         pzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822182; x=1798426982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzSZoriwd06xJfplNZ7VOToAW8aAmfRyzILQoXFIToo=;
        b=DwB9VX2TfjHBMEkwEp7t32q+YvcPMVXw1wW8DGnCDidCLFGLu7j0S1M57O+IaI3OI+
         TVloAI/jx+G1/4o6VcHn0+fV+Y70MNs9H68kYwEyzgj5mtXcX6usC8tnZIbLzSb8DSXs
         gipDfJL4w9vNkOBeH9zgNz3zuX0J7mQrTJF3Pip+QMvDe/B04XfCted//7bpvDe7fvsy
         qVdHRwRiS6pBFwryC1DVqkN+lx6bDu02TLJP/wqwydg+1MfPupPOmoYM2HfHWCoaNDQw
         J1OhX8orws0vOjbjwAii4GMFvvg74xf4oa+l0fI8zRybxs5jI66JN205wUh1RIWTul4s
         tC2w==
X-Forwarded-Encrypted: i=1; AL+hErHL3Awvh3TR+x7Pt2sOaAQlxbBxmNqBqRa0gDtoIQy8XyPpnLfiVEXpa9UAXajNW16XDchrmA62Od3aUwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHojXyYUfbYIKOWLrL/rB2qfbbaYHEPu79uHn9kS/aXNZg1fpay
	Ac1vgGE1aBntIul01t+OXHV0TkPPD3AmHAgFulhInOBZt/WwPO30gcS6
X-Gm-Gg: AZFdTZfFjTbNsQnoTMKfF6ZQ66OlY4dZ7/9z+F+3c8HzZqa7YaUjpB5lbzGFS0tcDNR
	1a5HLXePxw+hjoDwzf95kmNvok18HmIbW9WXlunl7hJvdrpacBRZpNYIEnOlX5ZnKGBzPmhf4q9
	kksxGPs3yOxDlzFD/fbl0aSnQzBr4OyDhMQ4Y+CC1owQomjTwy4YEJ/BST7KYoania23QYiU8/V
	x354KGggsrHydZ3Q9gbiYSjhP4IkzaMi24+pD+uSA/ESe5JGEpznbC5vdEW4fziJS7oh5xzo+yJ
	mqPhHBFvD4//8YR2A46PaA3eRUIP/R4G2UKEOK1yNpEAkJv9kzHeWxTUKYSO9qIKRgs7qsrs5hX
	d2IdpbAtori4J1+y4Q8Tfa92AcSymqnGCNU2lTrDLg4hEPauIBUnt+JivnU/Lc/5mt/gIvGqgTy
	zX3y7IjIattezeyZLuk0skbK1o64yIWmHPByFZu2i8yvDQuBR1t1sOjApVburdqNg3j6H/QhpAn
	+RRtTEjFYo4nYnbGe8BIY1b7cebpEUMI1GGEF5aMEZDNfseCXveJrkqPdTqrDPlAbCn8Ta1v5Ho
	QMq19wGTsVA/ZGUBWHZc4iVbh+F/teTY/ezuf0KkVFKoaoAFxE970YaswVxh/pMTGtYG
X-Received: by 2002:a05:6870:e92:b0:517:96ef:94bb with SMTP id 586e51a60fabf-51796ef98d1mr530548fac.44.1797822181515;
        Sun, 20 Dec 2026 19:03:01 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm6195652fac.3.2026.12.20.19.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:02:59 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Sun, 20 Dec 2026 21:02:48 -0600
Message-ID: <20261221030248.45154-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <aybHcOFFcah1jaot@khmer.arcnet>
References: <aybHcOFFcah1jaot@khmer.arcnet>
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

Hi Christian,

Thanks for testing.

Since the restore runs on every runtime resume, it sounds like the EVO4
crosspoints can hit this race in normal use even if the device keeps
its state across suspend.

I agree that fixing resume locking should make the ordering patch
unnecessary.

On the status-interrupt race: I believe the proposal to call set_bit()
before get_cur() exposes an unpopulated cache entry to
snd_audient_resume() even without the ordering patch, and clearing the
bit on failure comes too late. Until we serialize resume against get
and put, we need to distinguish a transfer in progress from a valid
cache entry. Once the resume-locking RFC lands, we can revert the
ordering patch and apply the interrupt fix on top.

I think I still prefer the ordering patch over safe-value defaults.
Resume only restores cached controls: on both devices, the mixer
crosspoints start uncached. (The iD14 write-only controls and FU 12
already have probe defaults, and FU 12 holds Main at 0 dB.)
Initializing the crosspoints to mute (-128 dB) still leaves a race
where a first read during runtime resume can mute a live crosspoint.
The ordering patch prevents resume from sending the initial zero and
closes that window. A concurrent put can still lose its new value on
the device and in the cache until the resume-locking RFC lands.

How about keeping the ordering fix as a separate patch 23 in v6? That
lets one revert remove it once the resume-locking RFC lands. Or would
you still rather initialize the crosspoints to safe defaults instead?

Also, I will update the v6 cover letter's Tests section with the EVO4
results you mentioned.

Thanks,
Will
