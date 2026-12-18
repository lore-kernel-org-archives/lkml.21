Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552046;
	b=n3LPT/PSnVFmlBzaaouk4QWUNN+y+qa01xvcydcul9boW99sMLYuAqWNGMBwZ13t3aVY
	 LQZ5sfZHt9AsNyTp7xZFoHBDROvFGjAuqmlK5r6VWBnRbbGn96REaWGg+2mcOKP20ZVFx
	 LD0xUHt9B34cMbRH+E6OJRGbL+hZg/AqTOXbxLwO+i5ZWykrYwEMes28uMY1en2TQUMdo
	 Uu/A7FS2LnSs8t0UDZPZB9T0nxlpMBaonDwvH+fVtxG49YkEbaRt2yWIkRcXr4cRoieRd
	 SebSQOsIUlqdzZdX4lBwEdexuLaiElG1tB0lAsKvmEFl1Kf7TBQ/aNsD1FiP7aK0Jvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
	b=jMtV+2WumYJgyAr8EJ+COtqbXq6wuFOdccBhWvCCrjpu177Tbo1RmRr+81Eu18F8l7XZ
	 TS0MTfUZffgHef4tWDmnaKKWBSV9eoM7FTusNFs4VBH2UWlRfRCecmvwJI22Pxub0FtTP
	 HZEfXGwYm40MO49YjX47uUfbBtBm0vIk46DDRXGGr02pgyCYWqp5G0Lf06QW1WkO9KSV+
	 Cs2YOmKqt551RKtwC1DbL651ldRW4VYpaSwwLQQQgo1dcjTPvg2PG6roZ5nYBXwj8NnkQ
	 KPTeml1dsC3CHUznRvHlq1ASgdr3nKrlmzibx3kZXIcMfFX/KpJXQo1WKKbppGJsRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwgktOVJ;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE328606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE328606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yabinc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WwgktOVJ
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so1592143eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797552045; x=1798156845; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
        b=WwgktOVJaaS+UmB3wrcBNyI8sScwbhsz+FTXgpNrDTjNcliP8UppGgcL6F6a1xNwxz
         xW/k/QAjLYG3jHiXmWhZC22zqd/hotfcaImSsvEMzkSsPF3NX+841xSzahbBSs6ZSTSH
         aRCf2tB/I3IvSMFRALIgvQIi/Mm4Jqo+K50uUJ6UHzmAs8a4UqiQiYF05kecpOSko1Pd
         ipDNovwxIv4Q7ZAf/k2kMqlHH/YLvX43aNVvKIotw78SjBJ1SVmiCHluxb4tWMm5REkX
         iMr36yvB9Hcv5b3XDd1WSurWXH8Gyyc3apHCr1W0HhnpogcW15pRN/w6qWB601GDSmwA
         9okw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552045; x=1798156845;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9XcAvueAfnf5IeS1GufGaILnQhs+8gRfrSQB4jDbk0=;
        b=D04MxCIX0+9NfTw3++H6GPzaO+x+zs5afMU1WJ6+Suo5QTzegx11KWCsNCTVpDjSPr
         85F/5oTpRlwyM0Vsr5MgU33nCtjmGpDWWj3wvVTbTLuyAJNsoUX1muX8a11GnmZmimkV
         WTqNr4URp3U1cuy96Ye5tERZMCAnlsFzTk84kJyiZZ1s8ad4LlhlvNurQpmGs27laWYq
         yDSDdAic2aGa9A+IokORB16lVJkFjqtbX3UYzDJtJ0uR4YIEALNeW5q1w53z0RiJ2hJJ
         2yLCi/sK4OjhqLG6lvNxlmIKD4PTCDy95PGH1WHuRp8stCpyXKs4FO4ajuhknyVcODTq
         mpnQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ3L+4GcrviQn/xIFkalHi/k5v42jTPb6SsrEe260VNofGAvtfXbnLXKNyVSsciYugMpiZclk8jKz/+gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/T6rlajcn9eydLh9c2ja0LYKzRJoEO+vQkK27KHhGSliY23Aa
	001LVnrRR4+9giOTMEir+B/LAeucYK6Md3rmdmFSJoVn1a3Ugczhv6Pp76ycYObovWJcanbaU/N
	uBK5H
X-Received: from dycnh9.prod.google.com ([2002:a05:7300:ce89:b0:387:484b:dc7d])
 (user=yabinc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72d0:b0:369:d8e1:7bb6
 with SMTP id 5a478bee46e88-38a84dd0d7amr306990eec.25.1797552044440; Thu, 17
 Dec 2026 16:00:44 -0800 (PST)
Date: Fri, 18 Dec 2026 00:00:43 +0000
In-Reply-To: <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201230228.579036-1-yabinc@google.com> <CAF1bQ=S6BH9ZaK+v22Hw-Kq553PrCt8QTqS3X9mbty8TFcmn=g@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218000043.313529-1-yabinc@google.com>
Subject: Re: [PATCH] kbuild: modinst: Strip .llvm_bb_addr_map on INSTALL_MOD_STRIP=1
From: Yabin Cui <yabinc@google.com>
To: Rong Xu <xur@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, Han Shen <shenhan@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 03:08:14PM -0800, Rong Xu wrote:
> On Tue, Dec 1, 2026 at 3:02 PM Yabin Cui <yabinc@google.com> wrote:
> >
> > The patch, documentation updates, changelog, and build/strip
> > verification were prepared with assistance from Gemini based on the
> > problem description and proposed fix.
>
> Do we need an Assisted-by: tag? per
> Documentation/process/coding-assistants.rst.

Thanks for the review!

Commit 1e035297ffda ("docs: remove Assisted-by references") removed the
Assisted-by: section from Documentation/process/coding-assistants.rst
and dropped its handling from checkpatch (leaving prose disclosure per
Documentation/process/generated-content.rst). As a result,
scripts/checkpatch.pl --strict now flags "Assisted-by: Gemini" as:

  WARNING: Non-standard signature: Assisted-by:
  ERROR: Unrecognized email address: 'Gemini'

So I used the prose disclosure in the changelog instead to keep
checkpatch clean.

> > Fixes: d5dc95836147 ("kbuild: Add Propeller configuration for kernel build")
>
> Do we need this? This is a size optimization rather a bug fix.

As Nick noted, keeping Fixes: helps stable backport automation pick this
up for older LTS kernels (such as 6.18).

Thanks,
Yabin
