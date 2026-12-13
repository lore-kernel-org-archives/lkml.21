Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198017;
	b=wjVKhWXrCKnGf55Nyy9wo0MUdPWTcibGEP0FjZtUHPvMuEwCWvpOh1M+MacayT+A4sX5
	 J2z9iBWpx8aYZwAh+/YOEbFl5bCs/707DJGroMYvBWJLGkyKFwCv/jBjUHxwfzUio1VeL
	 zdS+e+2vUHINKw7pIQJa81iEMp6UYAziw3BSf/USVVJ2hZg8lBpXc8zhSmE7K6G++nT/f
	 /C0b5tQA1VRUOHla+fXGMr7e3q7G1inRmYo7klicsZCHV52M6+i0FwlwA4bhqDgNy/lZh
	 zdF9HTuVEoZys2yWmX6Z5Z8ELBs7KWdWZcVpopqDWFKgkkhTC90ebOTLkPxCrvO8YjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=;
	b=i62EExr9OrZhy408VGosibWcWHd+NccBK+wUIjLCd2LSLUnIdD5hZU6omcHm/ggHoSfZ
	 rj06BNrXUUbN5TuJrYCzSAhT/BkQbc+I+tCF0/Za9gHtakTJjV5Ps+n3aS2PAut0HZsJS
	 4xpYJSzFHlUEmlVsVR3FUqiPAKhzyYXdLQhByvYdQTGBFssSSfyS8N1eWtLtRVQ1zDcFk
	 gs/1xF4B0/5OBkMidepHEkVnZmnrO2u+pA8rdb7uZWAnzo+EA75vvovvTRDTU1gDE++J2
	 NMwAlFSlBHVqTk+Wi/d30ckbhjKoaJ+byI8FhOMI8f0ScVKzpM6VbQ8KpAMdxwV3uPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMXFbLdi;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB2B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMXFbLdi
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8f071259fso140632a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198016; x=1797802816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=;
        b=uMXFbLdiCBulqW7HZC60y5nAWjJp8X1kTzWU9D+f2AXylwqlQ8oQHoPvD/VpjXxQyd
         E+9sgtM+Tb0UY2MtPNflie2KbYv9uoOj0GijBq8yVPcLcCH1F8bqp30Tjq3MNCOliGAI
         ZmKsKY7IpAjfPsrYsi7rXllVTzE7EC1k2APODVcTm47eAgGUpDFB+CyqDu2DBcoRfDn2
         rcvkWybf73rqpDjSj39+NHERwh7cAswGJeatHbuEdFDOt0vcsRlhGWualZtnjVgluqCf
         UgafRcQK8JWLHt9RqxmQcfNLyRk+yUtIxqfETux0UAaVLHL9KKCQVCeKRo/ARtGR/FKy
         KfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198016; x=1797802816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zk3E10SjTi+irYEn0D166o0TObWrqVRwU1s2EH3cQRo=;
        b=x6/u601XB2Mykj6mL5QTV7dEDhMb0Frnt4Da5X0rJrDXHDCtuDXla1gHw7ifhreRfT
         jQJ64XQasqLmhU4EEe057Mb8H0thhozPt70gwimYjP2akXtrHu4VHorQ+OxqVpnJESOQ
         eiVMlrRpEep0nt5HGlRyW6KV686oVDn6prZBiG4x+mvL4QwAuRUFpXMb/tu8ObbHCHDb
         s+axSQgDaRtF+HqX32VqafSb+CeanKRDDqhThlY8s4R7OLPDQQT901SFRDlT/GjgkY2I
         QYrPn1md33L6f7fkyhRoZM/7GyMtt5zrGG7lttQA8YCVkj+esPqdXty7Lfjz+6ULfpfu
         3WEw==
X-Forwarded-Encrypted: i=1; AL+hErHTAmg1f7XS83+J4LCMUHmXs52x/clozoMOgCz9p8dOf+ODqK0um1Tlpo8XKJV+kfs3bqFflBEW+8pOYig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu17MoUN8Qzp8ydZkskiSDovixZZz0Ha0idVWkVhP8lwBonE+n
	RY5GgVNGlvNoCtB0g0Ks7uZj4Dr0n0QAgTQFk9cXgjW1+Y3kC6AgfaMK
X-Gm-Gg: AZFdTZd76+4L6W6YEOCmMwjR/BaYUJDdxol4UrGcghpXWOOO4uSepTu+QbGNmZnsHPq
	ojt1YKcD/DjRRcX7piYDZhty23eicJ+y5iZMRQJQSeRanFp7h2F4qvDtW7GKrIcHVcsQtn5eQ0M
	hUX7o+SbgRs65vYoYrHXGlbOzy6d3FHn2vhJjCwVqg/7wsURa1tcUQ9bQw7+vL7WdNhCJOY8V9W
	S5Eo+yLBqsvFkcpYYIShpq1TaUaoHQAxoCWgYe7LGhtcW4ZHmwhe3oPDT4qwUMx928M8UXCADaf
	UoEqxlyM6glCGs0EMyiYmnSUHRar4YOG/pAFXe/+f50T1FjpiS53ZapvKymm4mDKduRRMXjfTHT
	TfgtOzKUdgIhQyNFVtlWnfsgwr2rue3+Q/cn66O6ttMSYVcLaWgHpy5QTI6O06kdAINTTS7G2zN
	7R3jSOV6oc0Yn8tvr9yb0yYdPwFqbbYzkFSSZ3pwKf/GYG58YQmNIHPgVAo/mT1eSENqGQoT5bw
	mW6Ee1yvYwlhUm56dwf8CPuLhkALThZUvnjP3Mrj0MBq2s4hcSoo1LRsqtZNnzUrC7P4aPNSEPy
	OQjTZO0ekFNAXV80dH62HaJcKQuXmiz57MpeueADcA1OlAT5ODengt9bYVCBSelYPZIWaysi583
	gbTtkpHgVEVdNKQY=
X-Received: by 2002:a17:90b:2d83:b0:3b4:e3e:642 with SMTP id 98e67ed59e1d1-3b8c8b2595amr10584044a91.0.1797198016583;
        Sun, 13 Dec 2026 13:40:16 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm7573859a91.2.2026.12.13.13.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:16 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
Date: Mon, 14 Dec 2026 05:40:01 +0800
Message-ID: <20261213214001.50801-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
References: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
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

On Sun, Dec 13, 2026 at 04:42:57PM +0000, John Garry wrote:
> Sure, but I think that in this case the user now knows this restriction
> and so can manually check for other controllers.

Fair enough. Once the message shows up, the user knows what to look
for, and nvme id-ctrl on each controller tells the rest.

> Please note that you are not supposed to be telling a story in the
> commit message.

Understood, sorry about that. The v2 commit message only says what is
wrong and how it is fixed, and the test notes are below the --- line.

> It is convenient, but using one of these bits for just remembering that
> a message has been printed seems a bit overkill. I'd just use a new bool
> and use cmpxchg

Agreed, a flag bit is too much for this. v2 adds a bool to struct
nvme_ctrl and sets it with cmpxchg(), so each controller still prints
the message only once.

v2: https://lore.kernel.org/r/20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com

Thanks for the review,
Chung-Wei
