Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250792;
	b=qHIXNRf9auWyjHMlBxJMWlBVyLmhnRfUTMXRqCLxcTjqhzXVHF6ZHtdvJBTmE2u8nZrb
	 sRgaC3gl246ibGjAVl8/GNEDoTgil+HNWfgC3zbD//vj/9UU8UC6UdK5Ix7bG8dMtgqtj
	 2eLJXnWYUkq+dSAqeMjk20OIviVHr+UDhxuX0ayacAxz7n2Ewq3nWzDJDpaKCvDRJfMjj
	 JI8PuD4k/5Vj9RyDQubC85nAa7LdM+o9sitvkPqnOZaaF/8pADDGCFOuYuegvlWqPvzwW
	 KRBOrmN1QvkEN7yjLRCvEDERq38PewGB3nQ4Alup6ir8si0OLgyZrICqZ9wQQRrcsCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
	b=kVwkQkQpR3DZKxFtPtUL0nhy0BAmDXFT7UDRa78JXvi58ADA+ucTyPhMTFqBq2s2ZWRO
	 K0HEcDcouTSupxI1h/FlOmzolbi2qWKlB0j5ll2Fb750mRJUA0F86x+NR4wIe1u1tCEnX
	 RLEQRqDRB/tmKtEZwQQAFD8Z+8K7OVhxJsARgJaXpusx1QtSvYqEBWF1/MeOAKvNQC3Cy
	 wcL5aN0bncgYbXLKTBOWCOGnyrnsOLaqj9vWjgO6wY5HfW4FVDx6cdbN5QHoY0TVMEBTM
	 5fe5Bxpov+fqXaIZEWPyqdlaRsqDas2o4wHPrEO54nAhbDofJv76YIeG82G0uUAt0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvWOxpSU;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5433606A334
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5433606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvWOxpSU
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-843b6f8e2c7so12526054a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250790; x=1796855590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
        b=gvWOxpSUkCe+07h2h+fiT+puZ6Vmqxywg5ASVau/J+D3xRQkP3fdVBiPotfe6z+1nG
         hdqO1YPNy9FFBUkATmlJ+bWozVTwSVqv8znZRg0Dpn3O/kgdYsI5TKtJyDxw3VWCGRfp
         9/8ZaAAkwnAqWT7ZWYt9tg6DZzfsi9sVgYuR5el/70pVBaf+tfGxmREWljvZehnasXiP
         pPMInWBpmioIx0BRQbgGr/xFUNPYUeszXu6jVrNr9m/0GVSPn+/Sr5QNNWT5p9NYEs8k
         R75vE+WXvzqV3U8NzxW7J22FBosPNyoZI6VQy5RFn/ojW2bSfdJlaRaHVRiGm24yZ1to
         9kHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250790; x=1796855590;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
        b=RTUhfh/2ssur9qUUtmIH9YPEQ0gcUHbxxZLzrFFZhsIbbO5Ne9WwrqOszfgjBuF0OE
         o0qgYG+HkJhm/aua82IxBskylUG2ac0Dv50qzvDq8wI2VrvBvC2kfWZWcjbpC0EEJXeG
         KS/OAIMeMh3PhzxwNG+BF5VHIDZSUac6IEOGpBFt7ltTMSNhHrbMPeqHwuf4UaUrES0B
         ZySd5jWPoBHBCchfoTZOnMTuJeLxBu5Uenj3SwOkxfnn/yeemQkUczKEUkgsLIsbtBKX
         18+esK31lihBjRBovUGsmFEuq+5k+aE6Ap5MCaxbF63RZPabJyXckLKs/45bx9fPq2Oq
         NO1Q==
X-Forwarded-Encrypted: i=1; AL+hErFaz94hweJDuHmtkd4pj7tgJu3fX98JdZY3XsYXkScCQXnMAeHlMTXBlTGM1cFl9tm7InALPlPYm7vursA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rl3BuoYuUu6Cxr/mHyIMytWSLfPEwwNsebCRUajFsWhDnAuKg
	qBnxSQHURyNJiMOsPHC8rFbwvD25ivmWgELxgdPeae502dElfmFGE2U7
X-Gm-Gg: AZFdTZfBakG2pWuK5KlWLT5UC5frxxzg/FoXGGkALA0LXMq4i6TUyz0+PKDA07TPPjx
	+dgZvrTZSekpTnu1SIWB7GUZ5UC9ubRGa/mVUr08wdiK0dAItEhZDYD8RqOax5io1SGfvqmn80F
	wRGXs64XHMxQ7Ci3klNKSsfTHsH3eOPXLGItAxjgXns+l0kvAvZhvlvjg/M7RbdSFWsQDsL0T8F
	6zP/TUzSQoAYe6Z5oQt52FM0SsVKXgXI6VVKpGRD66oFGLwoGfssXsKIGh1mxrnL33VBDOmwXva
	vuNVr+p/GCfhGeDw0woXG87z2aLNlGtfC3trU7Ye3pS1NoEo0Nrh66ZS5I5vR/w3lgVkMzQIYOw
	2Zjbv7ecPtKs9TOhENYW/Ns3L8lYaeltZ2CfcgYcYdztwCXbOqNYCsBp8InIpH6AZ3DLpLUQ+Zv
	80bYR//VXKnzBF1XHEt7HabRjPOfJXs4L/Tjb/YK0n49E2RhU4uAwHNiFcrnbS8thZQTw5UDxkh
	zejmYICtYsOEojVJopVQ4a4Yo2bkPZFy12XYV1qvhtij2tAezPpBFOTbzmHrDRYMAE5Edz14J+P
	9vBtc1ifj+PZuNA0SPhQGvboLNiQUj25FxSNHRIhUu6z
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id 46e09a7af769-863159e0b2emr41586268a34.17.1796250790667;
        Wed, 02 Dec 2026 14:33:10 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm14643585a34.1.2026.12.02.14.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:33:10 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
X-Google-Original-From: Zijie Zhao <zijie4@illinois.edu>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>,
	Xiubo Li <xiubli@redhat.com>,
	Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	nbd@other.debian.org,
	linux-kernel@vger.kernel.org,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>
Subject: Re: [PATCH] nbd: use sysfs_emit() in backend_show()
Date: Wed,  2 Dec 2026 16:33:05 -0600
Message-ID: <20261202223308.1473681-1-zijie4@illinois.edu>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201-kbug-l951-v1-1-71c8ab366542@gmail.com>
References: <20261201-kbug-l951-v1-1-71c8ab366542@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

From: Zijie Zhao <zzjas98@gmail.com>=0D

Please drop this patch. Anh Nguyen Hoang sent the same change a minute=0D
earlier:=0D
=0D
https://lore.kernel.org/all/20261201-kbug-l951-v1-1-dd4985088130@gmail.com/=
=0D
=0D
We work together and both picked up this bug by mistake. The two diffs=0D
are identical, and Anh's posting also includes a KASAN test, so please=0D
take that one instead. Sorry for the noise.=0D
=0D
Zijie=0D
