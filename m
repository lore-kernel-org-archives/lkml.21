Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651933;
	b=Us2BFVYbVAvdeTBi0jajnRdAQdhVBZlyT+a4PE2q8BpiyRyknIhE1QyNnuz2pGvJJBk+
	 MFAvnGr8dfynyTU3U1FBiKlVirriieIHcmJStbkfOYJEoFgg/4+RCW55iKzVGJNKXCs3E
	 ZOFNvqlNpkPCfa8qD2pEknpYjvIBX33S6XLyORjj/sF778DWZI3/QxzkBPnejMkZ1SNBi
	 BjaPYPt4WGgqDrt0yWqfN6EZ1oTo+mByzryT8Yfkk7qXToNaB4Of5L0sHP2XwMylOT/+f
	 SCDswUeEcSAIJnGaYr0nVqCk7AxyYLejhiwpwfG007JSP3B2nGV/SwF0M7rtUMrr6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651933;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ICAI66dddjWIivBPxjUZijtF53PM/9RxAWIn2zfhnlk=;
	b=Pc21qptK5ZhDht6g9X6I4FupG2x1A8DR2giCv2x+xKUhLrqxMGr/U6Qxaaag1Z3XZia9
	 MCdPT67mGsaTdPeXFOh78QXkFSxhBlX9rDwv3wmjDSAcgvGuazhR/szkdgvfanXw6BOw9
	 pD+OWFB1iGvVtjJnJwMePzXOh637saqB2HjDz32hfmzgyaeKPjkY1kT5lzi9j1VOSSIEu
	 3XbtI2T6h/l8EqJjkf6OuSBNdQhb3B3k7sl+Ei0oY6q/PxGTTz9wpcQ8z3L6vlBtFFNv8
	 aKWUVY5IAdi8wVGEKmYCLqCCmkkl2p8OyNSqwK7jg3pMbHJG4rpPWshMb35d8afvC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=RHNUNbss;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA220606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA220606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=RHNUNbss
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xaZEr-0005Cv-RA; Mon, 07 Dec 2026 08:58:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=ICAI66dddjWIivBPxjUZijtF53PM/9RxAWIn2zfhnlk=; b=RHNUNbssGamxC/qSeqj1
	sfOTeKi6aycEPTHqWzHTAbtt5IPD77b98pOYKXt5ODyyejfkzltI/RsZOtSBXr47GP4XGz9JoEgBH
	2EHyEkQ5znNA+8umvpJZ1kEUP1s0dPe/R4RZc0xQoiHHMegDajCvDmxTGmMeDPHXkrqkrwOABbHQE
	5Gxr9DdVYKIidw3hnht+K6WplAaBICLjyraPY/X1NzJBeIqF4e6Ht7gd0tRmqLshtQBAccDjc5AYb
	8uBW/OsRrm/G0TDSqRcYo4TFGCMmDDAAOuojHB0UxhfvS00zd/VnClvJZdTxu4VJOncx0EFw/JBBV
	HI/d+7gfX1peDQ==;
From: Anush V <j@gnu.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,
  dri-devel@lists.freedesktop.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
Date: Mon, 07 Dec 2026 19:28:11 +0530
Message-ID: <87tskpnqfg.fsf@gnu.org>
References: <87y0a1vbsx.fsf@gnu.org>
	<39dd7f51-4d9d-4c94-a4f7-65705840272c@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Thomas,

> From: Thomas Zimmermann <tzimmermann@suse.de>
> Date: Mon,  7 Dec 2026 11:01:36 +0100
>
> That wall of test is terrible to read and I've fallen asleep half-way
> though. Please cut this down to the important parts.

Sorry about that. i=E2=80=99ll make sure v5 has a short description in each
patch, and short notes.

> It sounds like there are two cases handled here: DRM interacting with
> fbdev (via lastclose and hotplug), and fbcon interacting with fbdev (via
> pan). That could be 2 or 3 patches, each explaining its own case.

I'll make it two: restores, at lastclose and hotplug, and pans. Having
hotplug restore unforced, rather than through drm_fb_helper_set_par(),
goes with the restores, as it only matters once they keep blanked
outputs off.

> If I understand this correctly, the fix here is to maintain some state
> behind the back of fbcon until it unblanks by itself. Right?

Right. The helper remembers the last requested DPMS mode, from fbcon
or an FBIOBLANK. Restores and pans then keep the outputs in that mode,
rather than turning them on without fbcon knowing.

An unblank sets the mode back to on, and so does a forced restore.

Anush
