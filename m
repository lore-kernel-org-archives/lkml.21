Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161839;
	b=VS05N/BLaw/HB5f6UX5QJ6qx+PRDwKWtbc1BJ3mP0bM0xvIL8oof8xDDn4BcpyWQJfaG
	 KHuznULKJ3cIvvr+73bsF7rY6ctt+6xZMDspraqI+eZmu6GggDB+aLTvsATwy79CIjX0J
	 RhIRMCD311CYPJio08SskgVWO3luiKI1aiY2mpebM9r/PVis+cS8i4zTBY81AaBMUgn9x
	 TeP0d7R0vjgsniQMY6Fc7y4z9mxfE/qgtLg64RfvZ+de5NIiB+fsba1xgdqJMk+oz3NiN
	 bHormz/mJuYjXZnoEHE2meSiNKbGWkXRBVWtlaCgh406ATVFXsq6WsJEkIHCM3qGBEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
	b=2wZwlGojhV/P4HNRdOVPu92AXwk+isn69gBHvBPCwpwUz3Qb9ekuEMK82tUrdJ5ZAxL+
	 lC3eRAWhc5O7unEQbiANe08fnKuPfyOfZh4YqyEFwE5kxzOnzOIEj8Ete/77a0Oc6f8K2
	 1IKscse1/r90Tmt/M+5N8JKX9nGhfHi/up39NjXP0bWNifVyo00alN7EG9lR+2eAvdiLP
	 SLij6JW+s89jGnrB0vQQOVJ5vY+DqYQGd0wrEm0XDhV5PM+xI2Yx6F9+gaCwVULLiuRqz
	 FzxWgBNRV53PYHs4ojjljp5QFddRkkWTpTezKsr+b6gEGFKAtGXdiKJ0jrPb/ol2V1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B14606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1719214f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161837; x=1797766637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=Htxcbtmo1FKJXVFEvA/RUyjffSV0WSCAaBdRlTlh2cux8E50bAhK9KDwKCQBhaTotq
         0Hxha51l0JueVemFNVPeYYsD7w+Sb3AUt/Q6n7s83+AUVuV44SriSR4zaiamy90JzUDT
         O5Z2cOqvQNpF4cmL+8h7i3B9AFTAxtlXOw0TKmqdQFglxUzGvi1VXwJyIPv6cX2c3u7T
         EztvSYbj/Vjk2xC1bhdE8J6lEwMztdaZJ2RWT9QWpknotjF1Ap5yCDIMX01ukTKva/o7
         oSIjA+8oQdgMTBLCkskjWt7YRkNIbc1B5t6clpc4ojcm1rQfNlWKYssKJSdOUN4S8IFI
         Uuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161837; x=1797766637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=1/VGi9fcQ2acg1rQDe8ClZUegE/GRCNQvUZ56Fny1rwAt9iivc69oYU0zp0+SnPGdP
         em2PviAF8IYKqEKZ4XEWh8QmkO1X8ATVYf1MfrvCYdo/tJwYSF33+zYBJ6bDlVZBZvg4
         Xde0E7CV1GKB+LzQBSdlr2BqpLd7a3BjRW3WDsZMHujvpDD2QADsnMaUQJ5/ochEVJmS
         R6nvfJzAJwtufoDwXTiZsBqL8neqh6QQ9KIFwYNc5D+HdADb/y0MBmwukMG5f+qAUKUI
         XYoQ7AjrsTYcc/g2cx5jzGYDAT/PQZXyox7FUi3rngM/dbM3SQOpmQokltcVpmbOpUIw
         AG6A==
X-Forwarded-Encrypted: i=1; AL+hErHjUVfxN6v+M9K1kmkOLhGvNr0ZLzubp2wIJA0zCLmmudvg2td4e0rg+S9PJwFb3S4evCVXkXzDYrbuUuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQJitoJ/vn0Qp5iTxR/LpTFLy0PXMSV1xGiTUZnWrn2H7rJQ7m
	ZsBYVpIAb40ULvTOXk1nt8fVjuolPiIVkn9T9nIK3oHY1n1CMOdv3+kavg6hI9M9
X-Gm-Gg: AZFdTZfFlbS2kxrX68tkkRMCehoPpu74rxgXi8KY6KLLOkpwVWflYpP6IG6El4g9Iyy
	yj6DD1L6EauP4vRcQvL9m9YY3ILghSjMRQVf6RitZP4PuxQTD4aUjnudyEynAwfTU92eVCyAQ78
	DiCCFap1mP1amcrmAioWePoIiXHvXkm8Psyd8o38nfZDm0d3xBPf+ThVs/JHerxn6StZdPkyYOK
	oPHaigLOQlIWGZALlDuRxE5PWhzT6L4wCPIZ1DcHpepz7xR50DXJiT27VWxGe6rB3e9/Y91+7mV
	K+wph0Qpa6VqWZgAhcgAfALTFmxuyZoq4W8Vo8NVabH8gGghHrOFP9VJxtXuCK8f6M4jSh3HBxb
	4eFxNjFKcUqhOX09OZbRkewt0AE+od8qwljcL9EQIx6vdIvsUq4iRVYrrrBb9evcSqTj014/NA8
	dZjjtI2J1mpX9tPslTwxJFBphufT7cd2bMe68ub2uWfj2ajz4rpt9nPklmaobvFWleY5e8qYaEh
	IHP4PS0u/xIwR2MLyJYXv6eDDI9u2+jSaQA8tUPY9N/rLWdheQFNNzKuGxeWzNuqxayBv/odSxj
	rx8h2VqOrlDYlQycgk4uYuYpTYtntI7bTrtDHTN3F/oj+sQ0Z2qvPsAW7bi7y/499g==
X-Received: by 2002:a5d:5886:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e55710067amr5303313f8f.6.1797161837422;
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm3590809f8f.54.2026.12.13.03.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Date: Sun, 13 Dec 2026 11:37:16 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261213113716.51f50737@pumpkin>
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 11:30:51 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> +				netdev_tx_completed_queue_batched(peer_txq,
> +								  1, 1);

With the current rules there is no need for that line break.

David
