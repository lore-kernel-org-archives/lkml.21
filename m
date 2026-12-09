Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858027;
	b=Jg/Q7DlTXpU+4ybTKXaIHxYiZk2G5b1ckS8c9RvHqXhO5jAdvfONfmKWadJmX3IEBYKY
	 hG0nhusgF9B9rD66OszfcVeVKt5gka96b5GFF97+y4qEqdm29/5Vqv1HiS1KyxGxHR/Xi
	 uiDrdkWuJgbIAlWiEggYuqhJQZ+B+naAmc7AKbUspl+J013mPdYARyZFYz+wfe++L33Tg
	 bTMTbFMBqKs7rQLt0ooZVY8g+XEudIdH2fB9AptjccMIGHrKfEYecJKYKxdjQKszosuWV
	 /ydbbY1Qb5CljHcpa3nvR8z7QBFE0b3tGUpFC60Sp5xxlkGDpgNcqhAvtzzADCI7/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
	b=lRZZryYfaVUd4ls7DKzRiNLvZQuxOk5xyHuI8sTAOivuppndbiEYHjoA9kLMNB30OS0b
	 UwuOqRGzTtWx+BJDl3bOaD/4wtYSJwiMZyvv2LDur002+9ryKhiW62R92UcnmEQOqgkOu
	 Bv6wvhyLtGmDdRiFPFT5v3qF90tkxMY2Sx2w1IutqUTCqgq5XVuiYYAZA1HMgiaCuAalR
	 XrSNP5O07V1wB+rmRm3MmxQtQOysJjHoWdGsW2uH/HDJRCDEqrkv0nYIr1bBNm4BO++Vg
	 WyOglgvoYhTcDYe+cI9Z8fnLQc+B29toZJgNlVrOVlQHoPSWBF83q38hGLWvTzpmMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ftuIhG4F;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D66B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D66B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ftuIhG4F
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921de759a01so29251436d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796858025; x=1797462825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
        b=ftuIhG4FFlO/0RhohX7HnP8fOC+qbXXNijZiHYNpYdGiu17Y4AOCzzVbiz6VpW3Swz
         XdqUMqMPWcjbYUui9AopifKFduNgXXTuWhES3XiU5EJoIlwQyfyu+DUgz1U1uywdja6S
         jIpinW0tH2esoFGA/z6vyFfEJPnG56foYf9Ueu0PCGSyzJZxAuEtlgwH5wH7eKiD0tDP
         ZltoYgXfwj04Z5odBklApimVp2nmej1PnaXU8pI6lHBgg86rT6a+BZ4xgnnkAGQqR5k/
         gAca7qE9R2bu30D/Xpxd9mDjve7bsYUGT5K8c2T8MD6G4BbWmyAm0dJCPAFgWLJYiLJv
         VLgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858025; x=1797462825;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9/ESefXaf4SAI8IKml4CBS07uIhcGRB6qgpz1xlxEM=;
        b=QI3+7LSJbNBwoFQTvIYn20QztKgwtOD3tBjb+aJXinTsrbYm74fgr0rynx2ubtdX8R
         da70D+v+BdB5Mem2r/j41QYgm9wGTmGHYZUc/F5w1pqP+aCOd71KLAZXNk5s7+IncMrZ
         SoLODAqhTKLHIoBzX1/MQzcUoYyqtrKoX5kVBFbqRkOGZ+94/b7zgoTkinCxKfxdKnNg
         Fbvt7Z4QBiOvO7y2OCcj0u3DvhzOfeVpk/Rhny33AE6stfxl5kVoN6vKJEAcEnup59KS
         vs0t52fa1BSP5jwqObRyhjqU36OgaBmr2oRJRfL/FCOrFyTAW0uOYPVcukml+80nVXGL
         bEiA==
X-Forwarded-Encrypted: i=1; AL+hErHYohOq+8p5bWrn+LU9PruYEWheb0j63kQGSLZZvfsrh+xZc9qNqlcKng+9ePojMnqPjnllF/3t0hvOPW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ6PXPWsKXNEat53PzrtFYMThZWEfxL/+94k/chgxZeDd03DAR
	n2fbyMRLhadEgpTO9xovjUgjb/alvB3bkEUtNFq8ecyTZJtuaBxHQker7nk9Zs1DoSd8A4tSXDG
	MdqE1wFoUvg==
X-Received: from qvqb4.prod.google.com ([2002:a0c:fb44:0:b0:921:d66a:57a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2625:b0:920:ee20:af2f
 with SMTP id 6a1803df08f44-923c361b590mr70190576d6.6.1796858024739; Wed, 09
 Dec 2026 15:13:44 -0800 (PST)
Date: Wed, 09 Dec 2026 18:13:44 -0500
In-Reply-To: <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202211046.3007751-1-poros@redhat.com> <20261209101832.1108578-1-poros@redhat.com>
 <808db408-42a5-4f95-ba9d-7e58ebf570b8@intel.com>
Message-ID: <willemb.7a267629888f@google.com>
Subject: Re: [PATCH net v2 0/2] ice: DPLL init fixes for E810 timing boards
From: Willem de Bruijn <willemb@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Petr Oros <poros@redhat.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>, 
	Alexander Nowlin <alexander.nowlin@intel.com>, intel-wired-lan@lists.osuosl.org, 
	linux-kernel@vger.kernel.org, Ivan Vecera <ivecera@redhat.com>
Content-Type: text/plain; charset="utf-8"

Tony Nguyen wrote:
> 
> 
> On 12/9/2026 2:18 AM, Petr Oros wrote:
> > Hi Przemek, Tony,
> > 
> > this series is marked Awaiting Upstream in the netdev patchwork and so
> > is v7 of "ice: fix DFLT Rx rule handling for promisc and switchdev"
> > [1], so neither is in the netdev queue any more.
> > 
> > Arkadiusz reviewed v1 of this one and Alexander tested it on
> > intel-wired-lan, and v2 only extends a kernel-doc comment. Ivan
> > reviewed all four patches of [1].
> > 
> > Could one of you ack them so they can go to net directly? If you are

Why do these patches target net rather than the usual Intel process
through Tony's tree?

> > fine with a series, please add a "pw-bot: under-review" line to the
> > ack in its thread, I cannot move the series back myself.
> 
> Series LGTM. Not sure that I can change it but I'll give it a shot.
> 
> Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
> 
> Thanks,
> Tony
> 
> pw-bot: under-review
