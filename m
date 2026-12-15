Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376596;
	b=U498Qpehz/QM9XzfYUIcRq54hEbptqqA9oVD/uLqXcbNnMQ7iXsRxkwICuHBZZcdHi4v
	 bV6yxcqNLqkWSVrPuOoy4myWL4nDa9ilNP7CbwITWpDn8M1KIPZ13C3W/KKiu+zoGAoyy
	 M2cJUtb2p8GYx4Uq745ggg9534T4A5A7valUBpEYr6piZx/YK5b7y/BEvQZyH06xL7Crs
	 xtNBXkU1oN22woJFQmwfw0hLRFYJmiglSvq5CLis1Bcky62KBEZgkLNqUFYzFXy4GYEsb
	 jsYRCTd6ABKhQ3uxfeIj0dUD4HgX2YkJEhgpU57SmherD7QnmeOIa1DTox7Uef65SQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
	b=wjopr0SgyFLCfXYhhLYDPdHAAeV3hx7h2UMAtWgBdWp50qvU2l+jJrb5m72cqLuXg9jE
	 6SPxwz/nKSmwGR0TyfPd1XlNc1BVkJVlQ7DCuZ52IXzLO0lLZyHWUrrYEXB0o2WBiiOVq
	 B3Fq0swwlWLzota/V9ibYN78FOJf81a8mLt2DDq3biasynIJxIn0nUovtgkRXfL2ZO+x4
	 9Rlw1kmBK5lzO+5bWLg7Do0stDTMVXcSbpE1sYQGOctCrCDeAo+1A3WJ9lkWfaltKUsKq
	 pZwwSGG/aKCPwcV89cecQSPWIy5c4bX6HpYRbuv1wdMYg7363TlV5QtAJy+YlrJShfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jNdhxVlj;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545CD606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545CD606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jNdhxVlj
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1191033a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376596; x=1797981396; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=jNdhxVljP4+Y3wjzKkYdzZB5C4LshzOEoSo/EK2IXw7+z1RPcsPpD1mMGBuNmOcjxJ
         JbsmX7iekTdPP6lCYyd7wE0r7FvX9TLClN8NW8o885pwN+QrVsPupUg9Lzk3KiRHADmy
         HpK956iMqtDDhRwm8Ub3c/RWJJlEALezR97bf1qnzcVcqPwUz+Vz/s6Ik4KCUCIxGONv
         Mh3hsPIbVuorWSotWFlMvYNxOqMEKqYy+tmn+7VOoErRQhoG5GafIm5a2Xod1owwzDlM
         9L07wXwNonKqeRdz3lL59X6YlH5HE136GryS3NB0/7JZCdAjEZEPj6CFeUqvXX7KGIhY
         zQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376596; x=1797981396;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=allT+cXub1u/cs4GkIfzQgRLRnEIgZOMIgSHEVosm7c=;
        b=EPkT0k415LodoMRXdLv+CumcjfNrcZ7FV3d9r7Xf695ps/TS6ndqEc+a5BOgfLn6mb
         oUYapu4gxSwDc02ZXMnPu71t1ypLNSVfZxtipvA6ZFg5BEQkwBXqq4x7ZDfNvDF9Aqip
         Urd1Jr2cASqstul+ntZ74y3uL2jK1N550HaF5xneC5m7Lnj+GgNXnI3e7VfPnQyya2Ni
         uiJmKU+0ucn2ZEPPm0OQK4zMSxPVPuHeJbDRLmZo9iUp7WHmD3g/AbbNb6CCySdbjMRH
         jpEFIYvUu43/Hglk4S5tnxy3viBw/j0ompQPzTjHKBpcsOnBYe38Rxvbq7PdUBGwexnQ
         fwWA==
X-Forwarded-Encrypted: i=1; AL+hErGKpPLpsrgfesYiGQXgehPzOifrszimn8KsNC0s4hq5BiA8CYtLpuk2Xj6PjvtzvIQSG67lBLU2RT+KuKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHamG6qSBHHCeRMJqe3fqdSssFhxP5FwUAAEGAKYor2dTzVmXoh
	Z1ECKvC42x8GG0LOutH9noOPtSfzyi8fzuKcIzsJ+ywGLpe74OuV1tC20p+E5DNqxhIcY9FA0w3
	9/rOdf05dyuCHwurWNymLqL4jiZC5/WaCkg==
X-Received: from pjbcx12.prod.google.com ([2002:a17:90a:fd8c:b0:3b3:f7b5:a10a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:390e:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b94603617emr773152a91.46.1797376595624;
 Tue, 15 Dec 2026 15:16:35 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:33 +0000
In-Reply-To: <20261215215406.985352-12-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com> <20261215215406.985352-12-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231633.143333-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 11/20] PCI/AER: Save AER state in the saved config store
From: Priyank Rathod <rathodpriyank@google.com>
To: David Matlack <dmatlack@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	linux-pci@vger.kernel.org, liveupdate@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi David,

I looked through this along with patches 5 and 18 -- the saved register
set and OOM / truncated-cfg_size no-op behavior match the existing
save/restore path cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
