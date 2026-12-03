Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277522;
	b=xGzzZEQZyEXRoliAYlUlxFvycVYgzN+PKasCjHI+y6AH+7E7O8WB7LbKxRXSOqKkQK56
	 kPKzi5uMMzoDpT7yBuPGZMfJiiz3YGXEwo1Lz9iD3HzEFAEF3Y40Tbyt5TZhNrG2qJXKx
	 X4ZuaQrWS9emAvKWMd152hV8Tnd7XtK81a7rf2F3S8+ikYPHEeuA7kOzVFkxns3alNkN/
	 cJnTU+WTlgI1PrvptJq0218XxNWK51efi3HXBS6Rtfw8rtYKdu5PIJkffr2qip3S8h7bF
	 uZKtMKGhA1ybRJqKCDo4NgeIt+AHNGcOM1+9nNgoCN/YauxpLvx0CKPC4Mn/xLLnFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
	b=HkWbENm0ZXGE6N/+/mOEB1lB8LEnxKA5PyQ66KjNYr33QUQ1c/gWDajcoD7KqvTLlylP
	 GbrRttuKt8h1bfP010ihmXwq1X4cnESmTR2ICAGqMOQCIO36GnKUV7IPLZ+7cItMMTZI9
	 P4J83aI3eMTODECIeJxtsu1kIFvisbI/Nlv0xA93jYh4dOUSxY3cnA5pYQKpTXNjZVjWO
	 WCycsviBY8hJOeEcb4SNZX/qhMkf1Vgzpq+lwYU5dtgYAxgone3Tg/0HhGmAXobYL68I0
	 kkVAY49Glom3AsbNa9iV9J2jcJw/HsIMvwy69aKXJmCNAUr2Uqlv41BG+P5ehrDP6tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQGR0CWF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D666606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D666606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQGR0CWF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so12841328f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277520; x=1796882320; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=wQGR0CWFLoGx2Eh9civWqKAGakyssQu5IU9wHAq4aHx8anOVVg9eyQ4w1iYuXOrdDo
         agdnUokn0rrPZ3a6lM5aFpHmaLKuIw+fV1WQAh/CUo0rygq6OzDCbnMZzoAgcCVN1Sad
         S1SExBr/GfoIq/X/V4Hb49Fg8fAZzYY1jvLEIhcSkQH103mQNhM0k06WHAuk1UuuM742
         XMAjiC88uK9fLq2qBciTXXFS32oeFVy5KhLCogP8CvGVAqcI2pz5khL+Lo4G7rL5/Gvt
         NUnM5S89y1VJet6V4pQHIeggFvojaQI/BCOPRlFMNktugyzJkSxpaLuFCmkm/4yAKnpv
         tA9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277520; x=1796882320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=j8d0drhY5VQEsJyXXbnnAzMJQUOGofTRMyuXmOcvlRaW1DTdM7+g9ZJjYl890L/8JU
         I/OARDuwSZF1ZWAQ3Su42NEyBHPN5TTcngr5+lmCWbmhr2/lWsb/6hkmW0CfkDMLLoAD
         RmMBPAJufl/9owGLGC9SNNYnWzdGTZNcne2vFjRVkD/6kpmItdrWElXAxcJEPApnrdwx
         vOgVxzZxNKSfy6KTP2P+/nDBjlOKXg4D5QztuG2GuNWru8+aV6OGWYlpqqhYpK5F6hvY
         pogLlyCXsN9gyrg3N6Ll+V1IiQaaf4Nk+2oxpLZQDsbQ77tMFggMM6a9WffM/cWWLY63
         TTlw==
X-Forwarded-Encrypted: i=1; AL+hErHVtpKFhFNPph7pxpCaWNSVCIMAEm4NwzSpFVP0JLqifB8q6G3+FVyTLwUPU2l/px5iO6pgBJs2qWzYDd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vemttBEr1Ot0BBsNZJFp24OyKOzrWgJZ/mojyYB5uBmF9aJln
	0Gapzj3YmIFgogb/rBIYouyS+GYtSKFI0WK2cLPzsmXMrRpXPIh9tK3VupUn9P4qiTUJIrfF
X-Gm-Gg: AZFdTZduqqp7/V0aBdcOeeN4X2Uaj2yv/mk6me/t0UvmL6o78x25q2yvSBl9sbX3BR9
	TjituXL4SKot9WMBEIt5jqYLR5snSfDp2gerYgaMPWA3m8P/Yjl3ZUZVFkog0ujS/5y1Rh/APix
	Xn7kGZGCmEBXCUXRpryM8oFZGvO3QFT9UvBTT7T7VSPl/GU8CDaap91cUgMFtvD9u3PVa4yMoia
	Td0beQN4v88c0zSUTO5lZtSLBmRaXV/z5Gr+MPgF7QYvvaPoQ9SDJSUyEFDT4StCeWTjrhiyXop
	K8a16idm0DF+Rn01Wz/sIpM84JeNy/0pxhj/nKdag23OZ9WtplqLaoJVR0ThUzCM3xj3xJoNJZ5
	ATCNJ6dyP83sTS79sLxhOwV0OkZqS/cJCHz5oR6qH4lmL24xihP+je5O8keiEKrag0JvFf91gY5
	ZwwGSTt3E7er8j3XHKkCKnWt5YWL4NoFMMIKKZ+ggtTNTalax5ZQHyDbd29U7GHzkBe43M5tX2s
	ZWOX6aulRcq3Qgw6WbjKK/oN/BCXoXyZQzrbipZfy4D8Pav0FYKns+rIaI5DsIa9MegabdrN7FU
	++8t82aBTqyrnT9s5/OOEiy6wnb/bWSXWaMYROvtBTTV3fBTD1KWwmR39hynd/KmHQg0yJq43/+
	Ex1iOTfC2JVK5XubJxA6AMSml+YiQM17pbP7FXQiQamZkq+1RGmqjfxhpt5DA6jIHtJMXuJ4Ywo
	ShPu/UBT1Jg2k=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr991255855e9.6.1796277519845;
        Wed, 02 Dec 2026 21:58:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm93908661f8f.14.2026.12.02.21.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:58:38 -0800 (PST)
Date: Thu, 3 Dec 2026 08:58:34 +0300
From: Dan Carpenter <error27@gmail.com>
To: Liam Georgiou <epikman20@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Message-ID: <axEFCv7zDCBF4csG@stanley.mountain>
References: <20261202220848.76736-1-epikman20@gmail.com>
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
In-Reply-To: <20261202220848.76736-1-epikman20@gmail.com>

On Wed, Dec 02, 2026 at 05:08:48PM -0500, Liam Georgiou wrote:
> Removed IDs:
> 
>   V4L2_CID_ENABLE_VFPP
>   V4L2_CID_ATOMISP_CONTINUOUS_MODE
>   V4L2_CID_START_ZSL_CAPTURE
>   V4L2_CID_EXPOSURE_ZONE_NUM
>   V4L2_CID_ATOMISP_SELECT_ISP_VERSION
> 
> This works towards the "Remove/disable custom v412-ctrls" TODO Items
> "
> * Remove/disable custom v4l2-ctrls
> "
> 
> Nothing was using the IDs so I removed them.
> So they are currently missing
> if it is perferred I can come back and re-add
> them and just comment them out.

This kind of meta commentary should normaly go below the --- cut off
line so it's not included in the permanent git log.  However, no
would ever want you to comment them out.

> 
> Signed-off-by: Liam Georgiou <epikman20@gmail.com>
> 
> Date:      Wed Dec 2 16:47:12 2026 -0500

Why is this here?

> ---
  ^^^
This is the cut off line, I was talking about.

Wait for 24 hours before resending any patch.
https://staticthinking.wordpress.com/2022/07/27/how-to-send-a-v2-patch/

regards,
dan carpenter

