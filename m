Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798757534;
	b=WKno0rBKHNscrhpnpqjXkOKtTxe1SOpyfR4MKkKAKgkST8+54GPwgJSDfgJoCyhVooDp
	 OC6V6aNTYi4VsQkO8pHhJTXPx4GwHXwlDu9aE2hw5k6pzgyL3/kpRTvvDwf1DAU58w+oT
	 f+By3Zv7jFDheSXk1XyLTFpLCJqbhbiESRFuNfoD0/T/5vdc1roQd/8VIA6CR4zIk8dSI
	 n/JV/7ev6Cyf0chJ463bReG/X8L6XoD5SFBTMIgwjR7/KbYmGxo1oiXP4oU2w+hofiUCr
	 IHqwMAwOu2IRwfXpt5cp4stEzBiUvagmXU6zTs8FfVPtr1C6X7TG3HOgA6VfrU0+VhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
	b=5S9K1EhaZrMJKQd5dFGxEjgGpjGUS8jNkS1KgHqCjJKafBuOJS1U/7cLfEoNLFnBEZ3U
	 U7dA9iGGULjTmhzCnrqy1nWkGzuEYNfLLkP4pJ5Mxqsjh4CWWvtALPAkPGaHzJGRN7T8x
	 UPXWjWfPx4cj2yjr6Y/wDc9umYcRtzkqpeCIWnIDZ63nci/CZmNVcr3bIh0p5tO9MioM8
	 mwaICQEprdcsAj0YVv3uibexknQ8nwH4oLgeQBwmZ/fKMf4P5iqXX9cHlA+Od2SlVyQ5x
	 AtRFIHxJlbgISdcd7avY+xwUaBCroiIE/I4LuokwknG4tH5tJNHiI0syWCs95iUDegw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS4+mVjr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA71606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS4+mVjr
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-930c0f9c1b1so1130651485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:52:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798757533; cv=none;
        d=google.com; s=arc-20260327;
        b=E+lVye7KcBIdamSTpo169nGpQhSe808Vr6Zgl2ZW4RnYdaYFBOIAGlAYaOYm7hLdet
         FfyjkL47FFJRWQMz8C8t8n+jpApPdT50TEH3rdMi7s5BBKdg4XAIYoG3MF2jEYLMbB5S
         MyazTbf+hY7WQ9I+U1MQbLCvyqlLi/sM1mHEw/oDbF1Ag+NApcnFjrXHf3bOfVTvo/wF
         jfOQftkRuRLJTtDTwsI42RzC9A6RncgAhejhLbNKYTsMZt53rJO1/rf70n4Lojmio6LF
         aMwlJZ0V3jrD+VOs0VdpdfcuRZD7b1NaVdeOw84KMFTcDrOiYlMGxbyUb+c3LGTfYvIQ
         9xNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
        fh=b/QDNCxJ9WSx2Hm1ojwrmif2A5yJ3RZeRdfu4syiKtM=;
        b=K7aqsbCzMCyBIz495O4rrvrLG7f//TLsNB3idXo1rApXgfm6uRYSk54X8H3zYI+h4t
         EqdJaoj3J3PLTRxlFaW6oQiVoWr59pDGudpP7qDDN/3SlCt9bzsx434EjGJ/TRmM6LmC
         QGk9H6VQ2khgX/nvp9RmLZhVhh5pZT9zCw0YVinZmpmW+DZeWtwcO+wa5GtvIzkpmVTG
         PxdEMmvXH8pVRGDyeANmx+Ls2GFokzDmClt7nAh/utkG8ghYWUhmfio2Wu6hdzUTGH44
         4rERGz5sLxOCICg2C2gfBDKGtp6aeHkf2jOSyqT7IbOc9Vu1rxQMFhyG16nh0Uyq4SD0
         /7PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798757533; x=1799362333; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
        b=JS4+mVjrVr4xzamQjBXaEDfji3xUqhtGjtwUJcFE5KG0XwH8j6tKTZdzcdJY/uOUXR
         7XTBmuHOt/0pAM3j4t2TD673b4gXg7vwfUmuCB/pb1YDJxPdSh+UK1Qr3ddmPCJ0MSGu
         ySZgeWxohMcNoGp6df29xZy6brDoUWRbvTddDi4n8ZysTlsY+hY5Lt1iMaVhUoi5TK4o
         NEtxnarreBTekKG5dUfkVoMRN6GyzkNAmZOzNgElRUQJdqBHi99Ip/VTup+iKs5BSkFI
         +aVVLmUD0pmOo0LPqfUtR3vc5WHFO2GLyidEPad/q7fM+tPAZHEJ/F/1qTERTGzpytDu
         xyyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757533; x=1799362333;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5GzEohh14M9+rVk9nfbayeHolH6aiciCeWpka49i1g4=;
        b=Q0I+R47lpbNsswv77nxS4q8sCLjHDsdJd6Rm/hJ1EJVmfvrMOkfHpRlsJeq1EZzvQ3
         RuGuoFbdBMQqk1y6lVZsUNcPU0AKenPcAk+4RyFZ5Oho/iP9Q7Z7RLdhSa5bRm6lPHew
         G91lGyd4rOlOvRKw4wbYUd3aDwKZW0TCAbS5giCY1WkLMQtCYvyiTruvAZVBuTdlzGOZ
         7U2+THYaJco1rY/duXq2tgxMcmQR8gHTI8q9xh5TBMI5doDMTZy6YY9zvFcsmwiKx1M6
         QCzTRR3zYPpaee5rJqFRt2MQJ1TuDlpyeb2jswmZCTzvKN68gQNy6e+RXaPKuW/R0Ai6
         glig==
X-Forwarded-Encrypted: i=1; AL+hErFXwJJKAqOtOzp3Dha8rmG/+hELow7Vxs3WPULL92utE8HZKeMzz6P35DaWIcXavFICknrTztsailF2Zrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmTuT5cwzEhTSspi6kLfAS46HueAG1zjYim6D64pYAuBp5ZI6e
	B5C4f/j/23NibWXYL0MyBUB1F8PTD5IJXEAjWeADe8+TlmNwH/S1UPsHAAqm7/hfG/3Wf7SVI/Q
	cekZOg7RisZlwZsZ6M1mqjRrP7xh7xz4=
X-Gm-Gg: AZFdTZc/4Np9uXfbxBjkpFNBl+a2cUJyr/QvqLws0MDWLvZBGJ8FvMV8UDw8ETPHiEG
	ql4l6WURLtfscjgI3DDNDbrG0FkWZTd070npKbXOIUd4kdzfTEtN4vOjpjxtJbvEejMMuTna6/+
	qoBJ9wIpYGaHLDTeAeMffF5MPY16lf36s0DHuPQfIftWdTtNH0lQpJEfATlFRpDTdEpQSuRx1hy
	xW/qu9v8G0lUUzMKD9ZEk3SWnA2i/qU8/zTw2PzS7ROhxwZNpgqKbdwOuExcO3ruL4ZLmrxyEOX
	QDOA8atpT9ltdrLA9ANAMRKwGRFkWYQ9xJXgBnCXKaeJoqX3Na0b0W2u0LOGQzOPjYsLqYEw3ra
	rOcY50/PPc0pce1js1e5iNgg9kSuoz9yq04ICDvq9UJCyaXyP772X+iAOQQa/3JGtk5d2vfIkZb
	sau8ceile+YaXZPqu8kUCW4LelUXV5CJBxNlzJ+bJjRkk=
X-Received: by 2002:a05:620a:2892:b0:96f:60c1:b10f with SMTP id
 af79cd13be357-96f60c1b22emr331112885a.83.1798757533147; Thu, 31 Dec 2026
 14:52:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 1 Jan 2027 08:51:59 +1000
X-Gm-Features: Aa3M54oylYZo8Ck1RyiBPsqLHF3vhDq5Vr1v96Nx4GQ9U4yq9wrszW6gu2wHVp8
Message-ID: <CAPM=9tw16ka9eCQxqXx7_8ZFZJudd3DcBV18WHi=U91c6ka_Wg@mail.gmail.com>
Subject: [git pull] drm fixes for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

These are fixes from the -fixes timeline, a couple of core fixes and a
couple of driver ones.

Thanks,
Dave.

drm-fixes-2027-01-01-1:
drm fixes for 7.5-rc1

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

amdxdna:
- Fix several use-after-free problems

vkms:
- Do not lock up with multi-CRTC commits
The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2027-01-01-1

for you to fetch changes up to 37f23d0c103e4c7baf8f1667e5e66150bbad4e5f:

  Merge tag 'drm-misc-fixes-2026-12-23' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes
(2027-01-01 08:47:27 +1000)

----------------------------------------------------------------
drm fixes for 7.5-rc1

core:
- sched: Preserve entity->rq when no schedulers are ready
- vblank: Fix vblank count jumps

amdxdna:
- Fix several use-after-free problems

vkms:
- Do not lock up with multi-CRTC commits

----------------------------------------------------------------
Dave Airlie (1):
      Merge tag 'drm-misc-fixes-2026-12-23' of
https://gitlab.freedesktop.org/drm/misc/kernel into drm-fixes

Kory Maincent (1):
      drm: of: Fix drm_of_get_data_lanes_count_remote() return value
documentation

Li Sheng (1):
      drm/sched: Preserve entity->rq when no schedulers are ready

Oarora Etimis (1):
      drm/vkms: fix CPU lockup when a commit spans two CRTCs

Quinn Valencia Cecil (1):
      drm/vblank: Fix vblank count jumps from early restore timestamps

Ziyue Luo (2):
      accel/amdxdna: Fix hwctx use-after-free in amdxdna_cmd_submit()
      accel/amdxdna: Fix GEM lookup use-after-free in aie2_config_cu()

 drivers/accel/amdxdna/aie2_ctx.c         | 42 +++++++++++++++++++++++++++-----
 drivers/accel/amdxdna/aie2_message.c     | 34 ++++----------------------
 drivers/accel/amdxdna/amdxdna_ctx.c      |  3 ++-
 drivers/accel/amdxdna/amdxdna_ctx.h      | 12 ++++++++-
 drivers/gpu/drm/drm_of.c                 |  4 +--
 drivers/gpu/drm/drm_vblank.c             | 21 +++++++++++++---
 drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c         | 18 +++-----------
 8 files changed, 85 insertions(+), 63 deletions(-)
