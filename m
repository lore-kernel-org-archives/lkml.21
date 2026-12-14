Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272268;
	b=fLFIon9HOvuzcy0GuWLvuw9DvBMBdE7TaZOwEmMVny3eW/pleYqUJPIASXALofar0KK4
	 myvD3iI+IHXL6t5gPPqybaEqtt+8vIa0BadKRk4S054L5FoflhYiWLrW9F8L1DrX0/0Vu
	 azKyX35b4SqxzRXc9hemeHrB2RjWo6ct7lUxwb39waH2UMVAo3AtdBF2VRs1hJnXCzpMj
	 Z/Oh4Dy3AnPflNyuNErzK0DDnS+zZJPZRqMzwRL4mkzEJ2YqDb7PGO8yUuvx8NlUpBA0S
	 2v+osE40CZfoqqgSsm74tDLkL6YmrW65siCQ42jmF7AlHgiGNkUfrEo8Vm8eElQ+SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
	b=cIn/3qf8qUacT6mDd4cEtpGRAWizS649g8cRrLFcNBed8tRd5F6721rclYprhbw6fzWW
	 +vNZoPHYqw7aHfRZuWfjkkTrbfKNf+Tvs9T26+uuxTsPdmpC+A7zKTI299PJZbfAPcUjX
	 tYmTJfWkKNt5NQNDFTECQBz+AEgswR1H7qw0aNXB65fSQqIvMlVvuHPGzi4PxBWYFKRGl
	 IQ+4RiGL0gC9yDOqYkFqB6B40vgrPRoWNNtN/D820IV3Ub8H+fTWTPqVP/Aa4yTMSxCNN
	 NT71UP5uKmL8OAC4/7XOI8yG4eCz25De69NZKql6bdtm36HbzkYpUpwHXzPaKNkK6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AeGQQLXt;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F91606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F91606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AeGQQLXt
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so2005914f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272266; x=1797877066; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
        b=AeGQQLXtp8BCTxDhCFMnoN32qyNAtfZhzawVgOldg9UX84TsptjTh7j9xIK6D7PhkL
         MswcbigQ8ZEGFyNtzrfCB+SoSMBbhzVzBvmHR9rIm0C8e3R41wJ47yIvSAq90EXGs0O/
         jSMl46h9bhT3MzOmiEGc2OSUDVV7gPBKhLK/lmwRqKPT3IwQqY3GciS+D7/imvqygjNG
         0Y9ryQ1LqH9mmzvv3wRkCIdVE0KrlDcm8gznQr/mJIq6bkSQhKC0xrMMs0kB6TGFU/sO
         0G3O+giQD11Cu5FKFJz82UjJ2B3985M5D3ME6akebKf6fJeHRZPqMBKXl6jyUFT2DwzU
         OlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272266; x=1797877066;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiEHJ+ODr1KObD70CpTDGtH9YXUGMSFdKjQcitstTwc=;
        b=cUOuT29tmgHXnfU8HhpE14kEIK0MbRiumyw14Wn09WyG9lHe8Mf4lsAv7wZYC1zAKw
         zH/r4ONuntS3Sg8Zn2f6s+Bp7UspPBgmSgKusendpwRWq7ye+yZ5NrTPH2A7+sGce0IY
         AoBKNFinIjsh292wOgT1VlK1Y6oiAu7pFtuE/WsEsxERcK+Oki5gVhkIGT2GnYkIaneA
         I1jw/d3dwRKNQvoW0+dOtJP0Lv0FcAi+VtNBdPLk5JMiruB6rFvQzC2qIgZPhDJk3DUg
         zM4O9iee4mAXiCiy1GEKSZ2+Q6AjTlFU/HgwDuBBfyzt+eCt4JAHLz1hDVSm9AJya/7z
         /0TQ==
X-Forwarded-Encrypted: i=1; AL+hErEBp4WhT2Rbu6IpQAKVT36xyGIZmcIRrUDYhZ3zaWfQsExgors7LV7d/ghBhkszESkKWRKwWtunxIeskCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDIwQqAm6HrPmzVWFH+vCIxDBumEbQxtHKUfcEK2xPjwe+zn9u
	+WUBMCvzarEe4TBGb4cpWFSs4cAo1vQkuIHjkTn6DGXFnLGWFs875BG9duHKfOY4WpzwrB2+3p2
	B8teZ7Z7puoT3kg7CuQ==
X-Received: from wrjd4.prod.google.com ([2002:adf:e2c4:0:b0:48f:c51a:3a5f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4285:b0:488:7496:15b5 with SMTP id ffacd0b85a97d-4e4e837ecc8mr11878910f8f.47.1797272265590;
 Mon, 14 Dec 2026 10:17:45 -0800 (PST)
Date: Mon, 14 Dec 2026 18:17:44 +0000
In-Reply-To: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210-b4-mark_failed-v3-0-a5dbafa06de5@collabora.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181744.1219519-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
From: Alice Ryhl <aliceryhl@google.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sunke@kylinos.cn, Daniel Almeida <daniel.almeida@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Alvin Sun <alvin.sun@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 13:40:33 -0700, Deborah Brouwer wrote:
> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.
>
> [1] [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
> https://lore.kernel.org/rust-for-linux/20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev/
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Applied to drm-rust-next. Thanks!

Alice
