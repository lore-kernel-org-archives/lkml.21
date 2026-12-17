Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508240;
	b=gn2NXUSrWb2ChwrVuHogK2VG4GvoXpNRzXJlY3mhGG2v+ueqiXureW8FgCc3cR07Y39M
	 SU5Ws8UAelmfchLa8LAN3HXT28DA3/6AIJh58Xdv/HGJkG27l2QbkW1eo06se7fLyqq08
	 VXsR7btlprK6ZlS7VFqtQsG20jPisLeNFl8oAYgrzUbocTny6WURMpQM8m2A8FbEkFRo4
	 BJ9Q1HP6cYN39VMytWe44Ai3c2Mu2K74Xv/ny/Bmfiz5wp89/3ACvvRyJp+Qx5PPiy9Dn
	 mETkipHqGR1+iKWlymFHm2PAjN0soRcog6JOtZvFFu5eXobaSceX7cwIh1c0vbYVO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508240;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=RnVOV6A9rcNz0G4ulwSMDbauH5LbWyYbF5p8PJq7Pes=;
	b=eUJC+rnthl3Mjirlm4VwmP6U4Wv5yFSeQST7dbUrecfdPM+7HeQda/IFecsbQD/FpefA
	 6OuJFp/UDlCIKwBpSDTFAK+PXIfZV7OLMWWFDB2Or+aIuQ8xgWfY4J6IvcYd5cCgKxnxP
	 4fpd18itI+V/6yGD/zANtjG+muI/x6ggn0F1lzu9OfQ/fac7W0cuLEzJ6FUAFSE7CIbWX
	 gisIGKP+M0zz+ME81X9LA6rOT9bMyc49c8ANbajm4eIlH7OKCp/Y0AXPhM7+WgAMaQdeA
	 EbHaA8g4errlSEbnQW1f43zW2J3ojBUHIbobUfc5KqwoS3xR8k7xBq27SgCEFEH+ceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=US3G8lK3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1425606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1425606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=US3G8lK3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 663A91A1AE0;
	Thu, 17 Dec 2026 11:50:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3B138604ED;
	Thu, 17 Dec 2026 11:50:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 951DD103C128E;
	Thu, 17 Dec 2026 12:50:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797508233; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RnVOV6A9rcNz0G4ulwSMDbauH5LbWyYbF5p8PJq7Pes=;
	b=US3G8lK3gD2jjIqm0qemuhGuZZiOKaGd7G9o9cllV16BihMqYnn8ODcBNcj7arEfcgHD0i
	0XYV5+u/JV19FM4sFB3sXBx2nuxFexKRjfmL9Y1w+4ExD6HZEcD5mnSQ9eWeHH2yrUs+cn
	9R03gmhZi0IO1ShwF6/vFEaVMgkGg68zK46FK4VP0fPljXBB0S88KtejvEv0RqQ1V42RWS
	t0ljIgzp3keDBt2HaylwEoVB2M2pwnMx0/dB1+13+tjREIsSytisLeefzy5EzXKWv4wIJj
	R1aqC3UKgn4pFNonAOwKck6WMWPd8UJX9OUe5B8Xbvh69HETfgtuLJ/HB5p+WQ==
Date: Thu, 17 Dec 2026 12:50:28 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>, Liam
 Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v1 1/4] ASoC: simple-amplifier: Extract reusable gain
 range helpers
Message-ID: <20261217125028.29644f07@bootlin.com>
In-Reply-To: <faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
References: <cover.1797436020.git.chleroy@kernel.org>
	<faaff9c45a0df6bb5c900b25ddc6f9d8824477f5.1797436020.git.chleroy@kernel.org>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Christophe,

On Wed, 16 Dec 2026 17:06:07 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> The gain range handling in simple-amplifier can also be used by
> audio-iio-aux.
> 
> Move the gain range structures, property parsing, control value
> mapping and TLV allocation into gain-ranges.h. Use snd_soc_gain_
> prefixes and rename gpio_val to io_val to make them independent
> of the underlying I/O interface.
> 
> Keep GPIO handling in simple-amplifier and preserve its existing
> behaviour and allocation lifetimes.
> 
> Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> ---
>  MAINTAINERS                         |   1 +
>  sound/soc/codecs/gain-ranges.h      | 226 ++++++++++++++++++++++++++
>  sound/soc/codecs/simple-amplifier.c | 243 +---------------------------
>  3 files changed, 235 insertions(+), 235 deletions(-)
>  create mode 100644 sound/soc/codecs/gain-ranges.h
> 

IHMO, having all functions inline in gain-ranges.h is not a good solution.

Why not create a gain-ranges.c and only have the API in gain-ranges.h.

Even more, gain-ranges.c should become soc-gain-ranges.c and move to the
sound/soc/ directory.

This gain-ranges.c should then have its own Kconfig entry and dependencies
should be expressed in Kconfig related to simple-amplifier.

Later, audio-iio-aux will use also this API and express the dependency in
its Kconfig entry.

Best regards,
Hervé
