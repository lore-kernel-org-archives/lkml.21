Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006084;
	b=OKCOyrka27CqFSSQPEVFIAOyZ4/ZLVWHqEtWMKV0P9zXDhdB4uLowu3qc37mYqMJ3aNO
	 Li9/xrvOhWJTktfZ6IUDvUqOHiJ42Rq87b7qK41tn9nAWN4GV8eUQ1bNCpsRle5shXa0i
	 QXk7sYR/XL0DktyrWdnw3T/Bg35V7+0F5+zKelI5VN9RJUoHdo0TRwxLkRzf+JgoQVVcr
	 Jgwvv0XqGXbUrbwJBP0/fylVfJNi7WO3/hOrePybXVlciPdnjzqGcJAphfG7LY8e09Msv
	 z6GKAsPFZj37fHRilqUtQH/BdQ3/yQrudXXXzLSrhwe5YrPXOz4g/D+cl2qMRcNePpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
	b=ICqFYSj8jpLGdtIuNVaeELGFa/AU2QmVBxg1lkONEfyyOiJM7ukdMRm+LNx+ekNv3gVT
	 BI8jTvNDdTbuukXFf241gF4f3OnpkWk3B2pYvocOlQapX7mMK6cYMArFnHKkWk77z1GWp
	 dJ8PLbpj0qmYTr//CpWfVK6z4m6pRsLHTz1WIlEa15JFXIwDa3pAD8WwokRGdVYOCk+Nk
	 u2m/Z4DzYmsUrcCIsWbEt1m0XEwbb334P2akdPxoWiowGd5Q4Orms1vbgc7kNMVdXYXXB
	 59PP2uMhfTBw8uChbCipHHPU+fW/Y9CuJKzgUdYKcWnhb1wKaAmN3zwZ/iSqrdlByvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0403606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0403606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so711157b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006083; x=1797610883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=i66dpwTl6ClEfd1IiY6bYgNDp45T4Ud85jBx0Qe8551YRXyegb0KVyM2h3xm2DfIja
         A7RhmY/ZyDa3qWeUnNiMmrR5ynFhJYMamVcsr76Sho3QMwlaI1OF8DxPwFkakFoJViSJ
         G352a55rIK3RP/jNNikhTOg4rs7KhQO21X4nclML/cTazSH829PLowOoypwHjN7FoeJq
         18te2TDKDq3v++hG85WS10OvFaDuZjxdQjVjAvb4SgAV2C/gXkVJcVkH+l3Vn63IiYKE
         fWH78q0ebnbQ2LFVT1V4WR/aQgx7oiIRVz/lUTI0FzFIUU1vjgod+LJnwToxNiT322Ov
         2hEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006083; x=1797610883;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=Exf7WLIEStorR2TwFiaAW1KtNOAqM3Q2r7USQJrKNpVS8pUoxc/a6a//uikkoNU+l/
         KJNcMOirv2tvaYNe3PmAiElS8tBLklEXCiUWwBvRBdlkiH3J+ylc8/80/aIYNx6cO0Im
         8Rz9vEFx2dTuWiRCpdKLZTmSLrs1GKKpFEzERix9MY936cH50nlH4pxVXbAjBcrb9tD4
         E6zBvq8ETSK8cYyICAVN1+FN8Zw0CHPVmTMsrmItTyXo1e1yarN+eknCskuocIl+cBcx
         /ge1EkKx0sQDZWdgfwQBiHsbpzp+Ki5pIQLmB8h+QRYEyh+kVmDBzhGu5EaE6JH1txMp
         RVrw==
X-Forwarded-Encrypted: i=1; AL+hErFCviErCuUpUElQvBs8yWfHkpOECw7xsXkU3HwfpOhPiLhqgAYjSYciXQbque7ADPrG3UhfkRrGWVQs1S8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1lXv9mU0zUVFYhdIG71P19VvNS+QW1q7hI4k1KTea6FCe17lt
	K8ECqriB3Uk+vUVnaeGGUwvfuZ2fPdy50Q+HHiJT/ACTwcgF3X66yDKwApmp1LRu9iA=
X-Gm-Gg: AZFdTZceMxxUJVmbG1viz9f+vO3crdXkd2o+MFC+1mv+6FNMJEkH6QKAXldzPKaneSQ
	TblItMuqtHRO5oJjQ1pCUQgFzz4XblS+prmuHmi3CefLvre6t+RUGPDCCybIhPyuDs4EXpb3KNn
	A4RsjWi62KrFhFcNcQPUdIEauhoR2bcSqVGJl9Z5Wt/TinZpCShrPleiJgq6/dst8Wx0cuctPhN
	lsnr9dJqfhKuHKa3a7Ng24wPYmHIRLr0HG5enzPsDpHaIfBkTyMFnSOi9gKGXxkec/ejH4QRz/P
	AN0F5HfhvX/tbOtZuoMEbpYUcVfuUZJwQJ+HLq4oipg0TvXC9MMV+B6KQrxuhtuMnGLzpdmsrCf
	+RgaXk50/nWKI7gisQyyCviMfycENPW70hxSJT43EbolYNFfQrvmI+FaCORAVi8ji/ppRP1nGRH
	7SwK76Etx+Nkezeo7oxPrI0QesJBWWwSKNWsSw1yzo2MlgGiKR3dJo89bqkjkrxp42+5Bsz6W2s
	Csfv4AN0o5MRcty4yGPktc7N9zSP3Pbcpl4jguqz1z7rqWCpC3F/t4MDL9EUpScWBUqXeHdsiEE
	3cuKS2DwXNH+qMzzFGflq4Ltu+PJe4448n9UFWxiTAa9LSamq1QLnyp3Z006K9xLfcWCdqY4fru
	pxDRLeZJ60sqznXxYyfnJ/CtbyqJhTQi0cIarHVt9C8Pr7qe6
X-Received: by 2002:a17:90b:3c41:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ba82bfc0mr2251787a91.64.1797006082957;
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1861791a12.13.2026.12.11.08.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>
Cc: Tejun Heo <tj@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, nbd@other.debian.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
References: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
Subject: Re: [PATCH] MAINTAINERS: update my email address
Message-Id: <179700608205.170956.13909186299204747323.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:21:22 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 11:19:33 -0500, Josef Bacik wrote:
> I use josef@bacik.io for upstream work now.  Change the entries for NBD and
> the block I/O controller, and map my old addresses to it.

Applied, thanks!

[1/1] MAINTAINERS: update my email address
      commit: 945b30814fc95f5c30ab4d3527dc9892f7392f5d

Best regards,
-- 
Jens Axboe



