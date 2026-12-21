Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860581;
	b=zXgcLxw5Qhr4JOS8+U03Rypg+7BLZ4OK2r4qGkRswgcUkvtgTQLK/Ovpx/VtXkxOMQ4w
	 BT6XOfE7Lra2TFVE7ZhcoGU8HvTyeS3ZGGgdDX2lW7z+JM2BZGzqlVSZw+IgWVwRZIy8j
	 qvZ9DsMWlofouFqdPZe7o6Sv4rff4UYxOJOU9b4Mkz8ngrfPYEje2cV1AcPgMliPnAY/K
	 +J3YKfT1MvD925NMkKG+YxuED0Q+U3gnWVgTScKBARLdbJoX/2tYkJls+z7o0eT0Kxg4n
	 fLeoP+7lHGd+DLjuDJkInckVJ1Oxz8UpvF0d7VxhC5WrB+TYFIspRPgeacH4gGxi2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=drSenmehJwJv4n6qj8RrMQNV0LqnwAdR0t/SnyFEk0A=;
	b=ptXPZV03tj9yxYiV0gP5OrE/AwyoVdphICxaauWo3rlizmVpeW+1bVgU02cHeCYefgms
	 lCVK31JCR1+qxbDznjBZ26uDzChCvYELT7QuJi9ZFEfKkxMpHXT62pwWTDQRdLC5zXr8j
	 gUINKeaT7I56KltBbXdBZVGgBPx6UsDAsOxdKkfgiMYo+aEmsLA4GdzDuEd8PUxtTcxeY
	 cQYCMC2GB7xa66dPm2wA/vDx8fsBi8RjTEKmcmvn7DhREDlFx1EDARVcPoUTSnYvAEjr/
	 kabraagaWvekyz0O71zKCcW9N4t/oV5dwDZkUnOc+PXbZz9vwATdGd+bnPs5VJGzE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvNlgUaH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F8F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvNlgUaH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so37037645e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860579; x=1798465379; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drSenmehJwJv4n6qj8RrMQNV0LqnwAdR0t/SnyFEk0A=;
        b=dvNlgUaHrp1/igBoAlLkJYVbKkKmeJZGC414h3UWm4vqUmO35byKFfiv0vy69bZOsM
         d3xQm75xWfEs1kszlzifx1C0Iqd2MkDwTgAtpWqcjb9IMte99RRzLFTniJihWXRM4HLK
         W6GhcY4AmOFlz5CbcUe2JcQG+XKKJF3EFIcWZEa3u5EutraMZUgU2P6AA6UOSSpwvdOe
         o+2GH/DYENeBB7TCJ0VF8ugDA30R02WCfLJQYXYFfuWmLLj/otWoCxuP/zZJMuCAOnYX
         eHCYqwbzbSJ1W8r7e7FTd0U9e+5EBwbBYOMr3yke9We9rTbfiadZmsWXbhauvTXCf19F
         pasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860579; x=1798465379;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drSenmehJwJv4n6qj8RrMQNV0LqnwAdR0t/SnyFEk0A=;
        b=c/4t+jEZKiklbKcjb2SWxJj3v99ABhb3u2LQaoERBBLlSaf3fe5YWe8WQeFbl9viSL
         /jcrBRg5p9AffnRo3w+QyiqpRAIX0KDsJAn8YXXrhMHd0dGfAtZ1q+NWiAc4/08+OyKD
         txp4SznOX/K879FVwLQl0XJj5TWVxGsgZiWtPrFltChO9QHbRVIg27utZkmBoCyshwO5
         CLruU5HxconVeCMA80Yz1q+DCbXKFan6bt6zisnKM+HlBhNpMNxRCuIQmVlKJxpI3QKv
         uYNijvuuaqQjl5lSgHWUm9CG0mgPaUOQK5aluTVZTPm6imp9lfRgu3j5ooHlI6DOiV59
         wP+w==
X-Forwarded-Encrypted: i=1; AL+hErEhBjtUXZoZ9YYv/cFHl8Ewbsc2TSrbHhNrXmxYuOldbx6QGvHLb80YR1nk9jIxtgdkJqm3/b0P5Cmd6tY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgWqiLkMkext+9uRb9wh0KvxUh7oWd6qUD8hcY+AdSoG+8UdHn
	Pm8VHyUHWawOvGZOJYepgdlYeg1qZtkjwSeDDsk3Wz5ZxQZJCxp5Ju+M
X-Gm-Gg: AZFdTZdzvLGud1bg/vqwI1rOe6ofX1FL9L8waaKBWOqX4f3qpQ/3IrogeE7ZXvAo3PH
	Pgj1nLtWfZowjsetdruE/Onxu2ED5nQ45PLuidClqzErDgpwTI3klZekV5OoJQ14gigW+GRIS2q
	RkQdR1WyTVkwj0p3R3lioYiTZsRa4KoM1kvZ3PHXsj5Ma397EgXXSY6mnCcl+uz0EbvpslItX66
	D4extC28EdRBcI27zxTN+WEwJ4dFn/H+ND3XjSy1LEk4TBxrTde7QABSbkvuZVnWuXkkM7RLhas
	0hhbLy9k9SwirTdC4XIUR9udAxzzoM8fzE2U593IM5IivSsvkJ/lC8ZLJ2zhajiMJFR/Y2rB67w
	pJvKNyAPvTWwtIAu/A+rR4jkpwiLwkvHkvs9tulRfrmJM9x+75jv0BkFFhEF71iLWHN6isg2nHI
	4Vk1nkhsdJM9dvYRWr27m8nV6SkgCSTm122IEakSfp4PgTgoeTT8a+DqJcBdfPbg7qiGMBX8hQm
	IHTl1jGxcwJcBBDEDGarOVrfjUYtIYbi1KrG6F3li2gKieFkVwy/5LA5sPbQ1AfXE10WXgqK/LK
	sJW/4M8XJJfxhQPI/RdL+80oG8Qev1eNciDMVCmZJkEslyegFWlO8Zhk
X-Received: by 2002:a05:600c:4e54:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bdb254090cmr112716855e9.11.1797860579054;
        Mon, 21 Dec 2026 05:42:59 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm127182325e9.5.2026.12.21.05.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:42:58 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Daniel Stone <daniel@fooishbar.org>, Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
References: <20261114-bridge-order-v1-1-4f11d1c21937@gmail.com>
Subject: Re: [PATCH] drm/tests: bridge: check the bridge chain callback
 order
Message-Id: <179786057396.268285.2045764516054850469.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:42:53 +0100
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


On Sat, 14 Nov 2026 20:32:02 +0100, Oarora Etimis wrote:
> drm_atomic_bridge_chain_pre_enable() and
> drm_atomic_bridge_chain_post_disable() document the order in which a
> chain's bridges get their callback called, but nothing tests it. That
> order has been wrong before: commit e18aeeda0b69 had to fix both
> directions at once.
> 
> Add a KUnit test for the example those comments give, and for the chain
> where no bridge sets @pre_enable_prev_first.
> 
> [...]

Applied, thanks!

[1/1] drm/tests: bridge: check the bridge chain callback order
      commit: fb802d5af1fb5f5776e99c23520e195d6e49d212

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

