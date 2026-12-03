Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278739;
	b=NLz1+9fprIrRMl35uiVowX9FEEx59sp2plJZyamJcwwkdB8UUwCWAp/nfGyiMBIjhVwF
	 +CYpg59WowNAF/4mzAyKhYhbtA5aK2TCLUb1UfdUAbbwVnd9jvQ7F4S3bWM1Jbmlq7+NZ
	 ax0slj6kiEg5Bbg6SReW1m/PSPzeVQXeH5F69lawsEiIyRk88QCwLOq4pUVpT1gvKoEjP
	 zoJrS6T1v9Y9neujoFp9u6GwsQaQnCEGyBHH3k0j4hvd+iSFrfGbReej69CVLQ1plsb5g
	 5U6alEUKGzY4aUs8woDMr6LXFZzfDK7Aa9IMr4Umd56MnmrHHi/cwKcAJ+lcWhVNERQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
	b=v9hNLjechvs/wQij94/d4ab3OauXO4N5xPt2XsVTXU6bwyuvERSfIHvzP/GN6CeJfXj4
	 pVigSo8el0KaJMfpgnGVy4PC7+KkvrU4ZXD+6giGwwjrO8+wANwoRqGB3G5CAK0vdTT4p
	 L42bth8okbBSe3oTRSnG6Hvv0GKjdGDV0C6LjJjcWJ6K0ReTpiXHZVhdppkHyA71uVLp8
	 AEjby1sXJNWZmdMJXwwcI7g8IUx/x1MWTebnSH9FubqYsw+F6fnp81zSAKU0Xv6lj/mJG
	 8pNuLwW8Oka/9YQAyID5V7I9qQ4O9sQURYirhyAa9N/c0VSSsMO1BEcIVhGIOF8h/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALxuw8Qx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BDD606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BDD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALxuw8Qx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2116340f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796278737; x=1796883537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
        b=ALxuw8Qxvbqrf0SRL87evYsYzQ5mMqmUvHzohzvIFuPRwOeNB7i9NIXAoD2SCdCp7M
         n6RyYvUwUIQzIJCI+NNOmyUTIdvxfXUDbJCw82wenzO0NWaUfP/jl9K2J0aoAifZ7cO1
         WrzP0IEFXZt96IRYG2TQlTxszRkn6nEHuPINsXIx31PHoglIGztd4IXKN+knrpAEi76g
         AUvdZ5AaB+Ey8TzdzHXwKEtEK++WlFIHJS7AIe+cnjjKIHVmGEFc67DnVU0DjqRXsmlI
         3bBchl14vPfXfP4Ls/8Et970d9CXmBmdLeoZGRvAWeM4QYSDE8OxLaeH7qo24WdaM7IS
         stYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278737; x=1796883537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
        b=buv0EZiedWD15HWB3P77jAq1PMVw+64vBEIYTaMuZowUR5WSY2tjMdgtXV3wH6nRjG
         Q9jW5a5NxMMBNkAUTEol6bJ+9nq3B/rFb694qFRSLq6nAcaLtJOJpJuYmbTG5AZm9gqb
         k3UvxNPlHZewvJDdxgzxZnwXEOKm0iFdBCemJidjPrWn4I7/TFU2IVeuf+eZDOzF14IV
         hikCub92OqZHG4E64HXbLEBmF8GwXaW0Zdb/utC6Fr0OvuTISkHUNQnUTvDuPajJMz3T
         KN4r4F14/rBDRehxPauh27/9hR5AfFW9e1SnkNqiLP0/SW8iLXgKIckZ+PXD2lExgEhw
         oNMQ==
X-Forwarded-Encrypted: i=1; AL+hErHty0S6PF74wsDteIdvCZYYJhkww/NKtqlggQGhXsHJfn9KS/xcewhrZixBKFBNZX/k66xEqksV924QTyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z96L1snyr4G7X6sHveyVPdNwfbnAZcSyZIojc9s8Jcj28kkz0Ph
	REMHxvKn7SRffq4+LrB9S8hGXjpB3XE/RN7HWh5Vb8WHNZIf908ZxwGiV+TOsOyqGJA=
X-Gm-Gg: AZFdTZce+cxgBx/DV2j4G4K0NAaheFqQAG6DZkEc5pbQ6sSykC2xSHWa44CuqVU5H8+
	cYYVtbv2VPYAESHFG/fxH28D/9ptSMed+SsXa2u66GsTjTvMtpwOfcje1daBAUJpFRdvPX1yNyJ
	fUgDoZp8/AxNDMyklVX7gqAkVxFUI6D8FdnSWC7++YP3pSUk64kT8K54wAAGHd1qgZkd3tDKLkZ
	Y3KJSfaDK4j8U4YDBFwoGMRVmlNxKbKCCIXi7W9JmagNBbqItLzxeMy8eqF+p9CDuprRV2LLiPD
	5+A9bjlNpy5SuJFzVvHHUy7Rx9yhXL9+tMNsSwqEpDsQV7A3n6IW+RAu3n9ejVMuTCfQYyhctqC
	ZaRLunlqWtcIlbsr1bevyoP136TOdDSK9Z4W/EaFNDHpGAa5ehJf6WMkcGKkQtEsiZcBxzgGWwm
	X1Roume3l6Ke9RhwuhD7U4tzVssvp9PReiZURmBwEjST5wbThavDB5HFWb53Oq7OBAp0W8/pHS4
	bXEgIxMV37rlktpdehgeAYd+gpvmCv/jubjcNISd84wFMoo0fnQouhbeKPSglvqj3sYFXG/kwAY
	VLRWoqmMs4edxpEor8t2Xkub/puxJHzmaO2gCOE=
X-Received: by 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr97465997f8f.46.1796278737375;
        Wed, 02 Dec 2026 22:18:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm77777609f8f.26.2026.12.02.22.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:18:56 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:53 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>,
	Eric Biggers <ebiggers@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Message-ID: <axEJzXaPNmEYtgSG@stanley.mountain>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>

On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> 
> > Pereq is doing formal verification work.  These are some bugs we found.
> > 
> > * Dereferencing an error pointer on the error path
> > * Not implementing the RFC correctly
> > * Allowing garbage bytes after a signature
> > 
> > Fixing the last two bugs is just about correctness and they don't
> > actually affect real life.
> > 
> >  lib/digsig.c | 11 +++++++++++
> 
> Thanks.
> 
> hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c 
> Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> LIBRARY CODE status: Supported
> hp2:/usr/src/mm> 
> 
> Someone please change this!!

Someone needs to summon Greg.  Say his name three times.  :P

Realistically, it's probably going to fall to Mimi or maybe we could put
it under crypto?

regards,
dan carpenter

> 
> Also, Dmitry wrote this in 2011 and may no longer be @intel.com.  Let's
> add his gmail.com identity.
