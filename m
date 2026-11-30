Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062149;
	b=GW9ehfxawThmLg1gPvTL/HKRPnCLEB2hQofISNSyjEWgpCC44i97ezJ/UM5cqka2dCGY
	 xDvcR1cVIw0jF1gNf1ZYuJwRY3/FNQxp+G4lZ7lYNUgcb3PZ5Fry9RgJyAIH7kxlxsU6A
	 binVFo4kvRMdPDFClNrNeExLuEP1iXDJfB+AiabMtMHFs4SrPjPLx7wc4J5DCRT3+z58M
	 YepgkQokgYqp8dsKtec8+vO5jPaY++clLTHLyDF2zjMfT6JbUhlbc9c4NUcyeL1UEU+dT
	 U4ZKYK/KK9dB2FWIgmJ+9Q877GTc+8ScaO8stsMzli/ivfN75dAFbRofqTIGCrWAi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
	b=pq8uu+MkTl3NOhNQwqZ8Ae3OuLfnkut7zJXnyAkHac48t/CiZBnxI0dQU4KLYe+f4vVZ
	 hb38eb3MOApKjzNsa7Rp93BGQ16dcC9gBjBWyz9j5EIuUVfMCvDjCN10agJXhfM1gVKOa
	 ctfWy7VQ1cdNmWeHL/o9ojZ3cD22jWKxhwJobbuHWw7Ht/HvG26HB2tOZTIozMhzP8XSo
	 6M2onRV1TOpH+E5thcL4R/s3CDKEdT+OXCJCjLd14pUZJsKmrTco2Aw8dTn+FZ9TkyKpx
	 5hSLib0FOz1TBuYIpqm5lQsS/1V5NLbMY80cHinYMdG9w0ey8rDaTDuizCVwtSpIR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNLbQNOH;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89B5606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89B5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNLbQNOH
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-499f20c7054so5651069fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062148; x=1796666948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
        b=dNLbQNOHiy40QNeHlp/joMU0ZARID5m9w3BhBi9ZRNbdCdnZrlxYfcuNBGH8RzsPsl
         OANnd9U7puyk/k5vCesqPzioH6kQ7Semuk8D/L+HVnkVPBlMNesHTB6zPKQHIageu6qG
         9C5DpQmLStGkOWrFLhg11EbaC1hqAz/pBCkBTddudCmLUywOiMNOP17e5pUwXCSikcrc
         8LLM7wyAx5dubbSA+dy7i39XweNx81yyCCfFFB4sGxtruebCtSzmwKFvivH7IeJMinOK
         3BE21QapCMtsXT4AP1BEN6FY9vYdc6DLOrZIt8VPi8ZnW7Q3tTnV30yiVFL9F6X5ABjR
         bfzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062148; x=1796666948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbsKOpaRnTWCu7wKhhyxQKDsf/76iuDr9xPZtJy+xPI=;
        b=BhkSvVhTo9fAmTZHD3pEByI9CUiVhZX/gtzUzL91JW7Yn5kR780C3aDwCQZyE+skEF
         u0kzOhv0UWUA4H072NhwVB7Mm3EmbfeaUlr+JAmEes2l7aDLTqQSvpIBAzIT9aYfzLbG
         Kd3Y0EySBBwzAOiaE9nfnLQbSqQioXoozrPzsk8gXQiFBa6DppwjmfQj9EH7nD1d3lIt
         9MEvgDJLRrQPqMMHOWXsUwk/93bVcM06hzCTzGMt+uArm5D2PZQqHUebGwVx/jtobzW+
         +dZsCc8z2MxSI6e5fwtbpcsmeXmr7S5rUMDk4z0C6+vpDDq/ugnDYUh+xN6Q4vrG//Zp
         OmfA==
X-Forwarded-Encrypted: i=1; AL+hErFeZ1hypGuvMVDvoI2bC5QxUjcgukpQ+vXG2egPwAyCszwADX22BzfDW+oOBorLON14sOFbcgHN0uqP3Fk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9Zmj0UbrVUVkAQ34wmR817CZ3ozPRaWzaOXo//HcwhNtcs2uV
	pn3erO2zgSvVoNeYqCPg/OLV5FnzBl4H9PQFYdZm81WHKXQSYNe43g8QaqjfAGN3
X-Gm-Gg: AZFdTZdUeM8kqK/pXj2zDnr+b8bpqvjCsjY3/2CBjxWEdWNS5LAJMcm1VE64LFnBW2P
	vBGc59Bz7qdffuHaw81SBngrQ83foKaAUWgHA0+bIO7u54ljH3JI3+apWmcxEUYkEMt/HfR3IMK
	fFm2iqtbA9SC5s76QuwsXEZYKnPaAg6icWKluT3snm99YGjH5J1HpnOv2xiLTHnkNMEggUYhKnt
	TRtq4UxjKg8XG2oEJ0hwybi4j2GgKo+7mOXof1Wmo5vS2nVaHRl+XGjLG7aVDNQBku9zTaaWCM4
	k0l5pHbd50KG/i0HFfSczVPL/FVRwQXccJJOPbawH7ah7tPwoAytCogURvLVsJqB36H7eqAGsNg
	STxEiYftQNGhM3bxaLtp0aXd8JuoZYQjMuGaiXz35jHkDclhvHGq1hYxnJsHUFk5ifuaxKd3x2H
	1HCmPDfrZ6V+VHPeCQG8h2IJKGjAOWGz7W19LdEjjlo5gCAfWQ+1D5MCH1NGw6Cw0rRG70GN9pd
	/JmgZZ3upvSGaU6NXD6KRxbq9M/+A3pIqu7oDmYstnQi6eC+jxibJKpiCutZi3JXYaw8SAzQ6Ok
	wdXiSJf2o1qBl2Y3lknHx5LdDUpAamU=
X-Received: by 2002:a05:6871:cc:b0:47b:7862:c1c6 with SMTP id 586e51a60fabf-4bc80ec76a6mr30345472fac.23.1796062147584;
        Mon, 30 Nov 2026 10:09:07 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdbb4fsm27841569fac.5.2026.11.30.10.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:09:07 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Christian Ruppert <arc@gmx.li>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: Re: [PATCH v2 00/21] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Mon, 30 Nov 2026 12:08:28 -0600
Message-ID: <20261130180828.2995520-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

sashiko-bot flagged three things in patches 2, 4 and 20. I'd like to
fold these changes into a v3. Any concerns, or would you rather handle
them another way?

1. Patch 20 ("Unify snd_audient_*_set/get functions for different
   types"): in snd_ctl_audient_set(), the switch that converts the
   control value has no default, so val can reach
   snd_audient_raw_set_one() unset. All current control types are
   covered, so this path is unreachable. With gcc 15, W=2 warns
   (-Wmaybe-uninitialized). I'd add

	default:
		return -EINVAL;

   and say so in the existing [will: ...] line. Patch 21 then adds its
   FU 12 case above the default.

2. Patch 2 ("Fix endianness of boolean inversion"): the commit message
   names snd_ctl_evo_boolean_get(), but the change is in
   snd_ctl_evo_boolean_set(). I'd correct the name.

3. Patches 2 and 4: add

	Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

   That commit is in mainline since v7.4-rc1, so I'd add the tags.
   OK with you?

Takashi: patches 1, 2 and 4 fix Christian's mixer_evo driver, which
is in mainline since v7.4-rc1. Would you prefer to take those
separately for 7.4? If so, I'll base v3 on them and keep patch 3 in
the series. I plan to send v3 in a few days, with these changes and
any other review comments.

Thanks,
Will
