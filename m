Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219053;
	b=XhnIjQsqQQDhDVk/aF5WfRy828sPz3fg28OzbT+JsKeyb7I+m58UKpcZ41FhyitWTpD9
	 qjmJ1pxkXp5wLrUvVwj4OULoDQvE7xoAw1LSHWHKZG+H7vPL9E1+oedHeWlJsOCdtCjus
	 7TZXdtA/CSu2OHMHHnWERMv9mofqFaS2CATZe+xXgHpSrlD7T3a/q/PSu8IGkUIKR1gq1
	 AanGtkShL802ddhxV4rYVkcxHiWntuzRbH6OyeMDF+tCXDAMHXU14+9oCQQX3mUFy3F+2
	 w6LFl9S1a1jPj5L5p5kFDRgaU2JQJJfRF53XlNR8h/SPBhDcnxAWn8dLEamZsgzlXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
	b=PeKxGeJhNGDvHkseYhTZpUcncqmO7q5k1LXOaBHtVIAKukeOeEUdKBlpJVBX+cPHhAf/
	 6SYgmdlVWfxscH5HnvUEdxQ2NW6T0MZ1l92m5nPzdJswsV4iPrkaggjJm2Ptzf5ccOdVY
	 Ncb+ep/fNjO9KWt/JLsvaKSM5VWk/TCFye+xpXWXA812AEFChLjrpe4+koxtooyoEXycr
	 e6248tzPSlJtq9p5SxlEET2sXZKB0m5P7CSJ0BSOk/w5n7IscXSa11w3nSQiYmSCKsg4B
	 JvpltEao8Hjszm7A+lYOs2sEvX63pyf37zglXqGthSiOCwmJioT5q2YoZ6XZ/sSHtZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6B2606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6B2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9gB+spg
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so6799810eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219052; x=1797823852; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=d9gB+spgGty6JeaOk+WjljbvAyylaWcKCkBhoC4hUofTFm2ZVhLwzwQkSVTPcG9OxW
         K70fQQja8upvrix4qvyO/2q6lUK6eBsIXU+8oE/lmsCZBDGCfXdQEYSyQO+LNBch/O5M
         1XdkKh7JS9nKInmwbaBDlulM+ZTLLAEgRstUt6D7CbYSCEjrQpJHTbPcI9mtqZhS62fL
         3Uc1Bb3KVF9Z3et3PR47GtN0e0FNk+NmEjohHyXhPcaA2a1ihO0y9qyYQAh5VdhrQNDi
         eQMK+Ov+afvcFYWK2asNZLcCj12hT0235mSzzxV0Maw2/pRkmWjiI84m4y7dq5UN8nde
         2rfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219052; x=1797823852;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/RWYoRKKKUAbSoIMVIysxVJFoG6OMH6gbqNU9bMDfzw=;
        b=NceU85d6qTuq4sHak3CmHuN8mSgRxueZrrSB2D02S3uSSEyYW/uR1HPqH2tawCdi30
         LYiqVrImKZ8d7vYDrGh9eSJlUQ5L889AuTvl/xMnYt1lP3XN5pIBC1VzclqiZ04cmlKx
         dpxROdA7adgEBS8z8Ok50Rbhw6j6Je0XoqX4Re3j+LpSdlZsQgvyL+EcbYSCjpjXp/fO
         vYpTpc2QbSSAnvCgQhmWQ5slHIrYNLKKKGPiDV8rwPL8OJhXtHMPTz82gqdBm4zhZvKx
         ywmWCs/2bDBifkRXtmrRCiMYsZCBg+Ci74dMCNM7gMY0H9t6Bzc/crcn1a87NewbACnG
         u3iw==
X-Forwarded-Encrypted: i=1; AL+hErG0h7rDsWkV3mraD1/U2a1KQ6dWH9OESZuEZVAFeyF7ihfKMO3bTcqt0MeqjXUM8v4poSAd+5vDWRgJ6KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGiNFuYISUSiz7uyAZDMVlVeES9EUvEeFaDF1qXGNZRqxICX5c
	CzepW+VmyjktZUFgKl8VSRpSbL5WI4paM0dJtgLmmYJeIgwzHkBKhCPE
X-Gm-Gg: AZFdTZe6MCaWC8Uw6DxZ865spHqJ0vNTeCXvnu5+lBQl1Wj6rPZp1CFDHTcI+Y8d7Ij
	8Re6Q33hWp1Yuye+6WzLvqI2MGfXllBZGdXLDWvfBoYhPzFqqMyKEWTQ25Us3PsDiGJMps3mgaX
	AWhsUSb3E3+b6U8GubX+EDJpRSnKxncpJ+sJD8+8KoOcs3aYRH8NmF6l5OKg69B8agSOWu3YN0W
	VX+PrUMQd2FojrzMjQTogcl1aiBtjpX/ZFoD+Yj50jddzeH4bEQR7GO67vxCPeXjVJX7EeByl7h
	5twWWp2dfYHwTpPh0I9fRu6wpPMCrkCoRjYq6cWE9Ow/k4Lf7PjIgmLFeI7sBfRgwD4vMjkLmcx
	xRHoyqpGMBk2enBSjjnvgGizqn9mHPe8eTukciJw+Pl41Y86ozNfidQE7Oezu8PnPgOqHYzzE/J
	gx72ZYuuuW4I9aOm8Fnd9HTID965MMbCbEtzDfFGXDdHVsPkxY3ANAVY1gah5zkdj3dO6RuRGWS
	hC77C/R6BstqOIg+CuXZF5oQXw0U0mqEOM81XQS7h/a8JuWM6KTQR6TCftsYKb26jxRsJbjBNem
	rSRAa4X91PgXTZ9BLwaVNwctPpLqhoZNxL9ZlxpP0Wqn+VP9VlxYqv/+9Ib90QCyE9ua
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr6992745eec.0.1797219052189;
        Sun, 13 Dec 2026 19:30:52 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm24535467eec.0.2026.12.13.19.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:51 -0800 (PST)
Date: Sun, 13 Dec 2026 19:30:50 -0800
Message-ID: <369d682f9cbadb0fce61958073eccd75@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Henri Ommer <henri@ommer.net>
Cc: job@noorman.info,
	Frank.Li@nxp.com,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] dt-bindings: touchscreen: trivial-touch: Add hx83102d
In-Reply-To: <20261201195456.12571-4-henri@ommer.net>
References: <20261201195456.12571-1-henri@ommer.net> <20261201195456.12571-4-henri@ommer.net>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Dec 01, 2026 at 08:54:56PM +0100, Henri Ommer wrote:
> Adds the Himax hx83102d touchscreen chip compatible string.
> The hx83102d is mostly software-compatible with the hx83112b.
>
> Signed-off-by: Henri Ommer <henri@ommer.net>

When sending v4, please put the dt-bindings patch first in the series
and CC the DT maintainers and devicetree@vger.kernel.org (using
scripts/get_maintainer.pl) so we can get a DT ack on it.

> ---
>  .../devicetree/bindings/input/touchscreen/trivial-touch.yaml  | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> index 6316a8d32f39..d0ee79ba096d 100644
> --- a/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> +++ b/Documentation/devicetree/bindings/input/touchscreen/trivial-touch.yaml
> @@ -16,9 +16,9 @@ properties:
>        - azoteq,iqs550
>        - azoteq,iqs572
>        - azoteq,iqs525
> -      # Himax hx83100a touchscreen controller
> +      # The Himax hx83100a, hx83102d and hx83112b touchscreen controllers
>        - himax,hx83100a
> -      # Himax hx83112b touchscreen controller
> +      - himax,hx83102d
>        - himax,hx83112b
>        # Hynitron cstxxx series touchscreen controller
>        - hynitron,cst340

Please leave the existing comments alone and just add the entry for
hx83102d to avoid unnecessary conflicts with other pending Himax
patches.

Thanks.

-- 
Dmitry
