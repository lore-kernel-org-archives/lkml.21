Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603667;
	b=Fe3A2rZE1k+5xf29Qeit4azc/G6cMiRbRXsIb4H+X3/Jof8kpnEfPZzVFyhWG1TQUIsd
	 pQqRfodPNvn6VkC/e5i8o/RtDIuKS2WzKEkfVCr2Gbiil2ZLmQpXiqPZp04aM3wKpk1tu
	 ZKgRV4iTh0PjIw42XrMQuNSfbE3GU2lBiJNqe4C82FTR1HPlYqNwi0z2E6AXt6EvUB6cz
	 nMHzPFjAtvyTq9LVyQE0ow6e90RUSNM9vNwqXvfm7FjP4gKCmYZ1w0nA/O3KtefV50oUa
	 H0dwY+btYvhaO0KTYJCM1J+Vn5h/fGDOYzd2vC9T41XnWleqiIhVUBR+tEW/G5rVzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
	b=Fi7ykBLWMlxpWJ1ysPuGMEXdHKlvaQ2cr6tJwY71+nFbkuPyaqBSyPknYKYUFxcPybhS
	 9lSPXZqlinGnpV4wT+XxuzyqKUn7GIWHFWjA18PPncpdbEQMPTgl5o6UGtlinQ6KyWGEj
	 lsyNjpqxztLO5zXgSOSnhsoVKiveNyy/VF3tUheA8ZMpzTGiQpl17+D66YF+7fFKharnn
	 D0Fq7qfE4JL5mTsS/MXzixnsucpMVCdx47BrMwtdvR/BDJEafsgXJMiJYkCF4rbzM3u80
	 DcF0NnzDHDtBSPqdX5+b1uHmarcV80vkyyWxaeY4I5lpT9awie5tT/11GIC7E+oUXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGaezspL;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69913606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69913606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gGaezspL
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-847e2926d94so5397485a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796603666; x=1797208466; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
        b=gGaezspLSd7tYFiKUPnVO5iXTa+/hI61ZMxRGawM6oPtHAN0Wn0HXgw+G4e8wJdfnd
         UgVeQ0X7G3Ysk3expQhD7cKAMWgTdHKYV6zkI3T34NlGDKfgW6IQ4qhBXxVctOJDIZGJ
         EAcg/xdp9ZsrxvQVjdm7fSwcUt1sbKNS+CqjdeuKkr882m7AlteU0q1mldAS/ZHg7XyP
         RuPngGpXjo9anKqC2wqtvfZ3Vr6+zVzz4ocZPMPw0sjgOT35xzyWLBwTO9XmU1eIeXwJ
         dDBq+P7zFA8A5/eUJ4Ti8AISX0Q8y6FQmwuUNz1Zg7963P8pt2WCt3NOibcrSQSkXGqb
         mVgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603666; x=1797208466;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTVSWLBzoTBAm24+cA6/GdFL474cmIj/th3tznjzGu0=;
        b=P2ldIbSqp5jDmUO/0+pmUAWP3xMx7GoR1eryPtRlIcuuPt2qXE+IG9bcPn/lz3UE/C
         zFGOYhK8hRCjXNYY1AU46QozJRDJXu5xYHFyniSpLUyN/EWHH8ivH5tQ2gPqedgyzrG7
         WQPnANbk7UZwgaHL4if5oEOrIstXQT0yPddKosuJkZ7iJwtxHZ9ew4EcxjZcunbfSwe0
         7UjsM8loxOQS2HWA/Fi1MMRny9RbXu7Fg59UlMlT05Dq4hPiIai0HSFfL3vHyoRGbM1z
         Gz7HC1w36UJ8yrSc+oObBZEi87WYFDTtMVGIj/fcQSI0Ba7mEIcfT6tUjLlOs8iEhigH
         0aaA==
X-Forwarded-Encrypted: i=1; AL+hErFYCeNEY+cDp/AnB3EPg63SwgA741jrIrQdsJ/Y8ccdXvDRSLhRKoNivrFqTZ1ATbdwkCc7hPusQbJPOj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb5UgH+h7XuxDToV4Mf16hI1Hk4fn6pBNX2rW7/B/yGNlxncYy
	mNNpSMmy1ot3yi/UFZhcZMCN13hntG/8bssc8sHuU32Xx76pPX+cBTQ6OahRyNi97j9VLZyv1Hi
	wFQPFRS7s3A==
X-Received: from oatm22-n2.prod.google.com ([2002:a05:687c:4496:20b0:49e:13a7:3e26])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:5d03:b0:4ae:20:440a
 with SMTP id 586e51a60fabf-4e3d67ff2camr7330961fac.26.1796603666207; Sun, 06
 Dec 2026 16:34:26 -0800 (PST)
Date: Sun,  6 Dec 2026 16:34:24 -0800
In-Reply-To: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172221.3910807-1-irogers@google.com> <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207003424.551225-1-irogers@google.com>
Subject: Re: [PATCH] power: supply: ab8500_fg: Put kobject and wait for
 release on sysfs exit
From: Ian Rogers <irogers@google.com>
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

Thanks for the review! Please hold off on applying this -- Danilo and
Greg asked that the kobj_type::release follow-ups wait until v7.5-rc1
to avoid conflicts with driver-core-next, and Greg also raised concerns
about using wait_for_completion() for kobject teardown without testing
on hardware [1]. I'm withdrawing this for now and will revisit a cleaner
approach after v7.5-rc1.

[1] https://lore.kernel.org/r/2026120729-grooving-gesture-e2b1@gregkh

Thanks,
Ian
