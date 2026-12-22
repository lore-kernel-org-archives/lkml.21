Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926093;
	b=0omZ/6uIkKImcQyWBR+aUjfhajXQC5W1cSiPBT2J6kAPH2eTzD2ILXV7oN+x+CvXZBVV
	 uR4qAiL4GtoqmQvAWjFIo1JcvOzHLWVKaPIdfjqu6UEquLrHE4wSdDwKTsosls6OVPiz3
	 jZrDMGnHrqXG4yyK9lFjXF+lNeyLf79RtoWJrf/bJslHfkNnlCCSjU3iga6xE+UesIyY9
	 PjGqRd/+QN4UNGez+tKsVCYjdXFkhf6T6vyY0hGubVYfobyeaV5FZTBQLx8yZShAcwQQW
	 VkVZcugV0aex3k9CQevwsIioYr8ONY6hhRd8klcSdzVNkXZE5yAivcZYW0aHPS18FJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pe2jDn/KqnC0MOlP+zVbcXaCQ71BjevmdgOH3HcezzY=;
	b=Q7CUJeIS/1/0YjKhoGmG+galJ3XrEr3NUYIPUXk9i+PWHJtA2QtqxZT9IotccQeS5AmA
	 DwFhcyi/zA54p+3VoXXN+uuOl0g5b7MVEvqvkbTCshYo8MlnSRvLi7/bFD7h/8xQNRQDG
	 cI53f/9qDJn/dPqXE2k4dD1Frp/bZXnhWJonLJHCsb/wVZtLFooKjvdXOkA1zKBV7UtVZ
	 jaTSwjdKsIgOZCytON0rBi90RP/47oB6sIFAzdLIdamsYJU+KLn1tykCe6pwmd/D94SlE
	 UOi6GOn6kkIz8qUwkddpHrNd9UF2uy5VKHAT3fStGBTtL1lGODXyBs5t3HAI5WunQxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtUvV1QX;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705C7606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705C7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtUvV1QX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso222629f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797926092; x=1798530892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pe2jDn/KqnC0MOlP+zVbcXaCQ71BjevmdgOH3HcezzY=;
        b=VtUvV1QXrpt5V/CYwMAvlfD1BvIAOqrczDzDk5ZTUR/yhJUhCxYQSUOSzJ4zGkeS25
         V9nrJrc4vTaJNdhjQD779VtKdLTYAPEYPTUd6J5i0W2X2SHZKJvxhSn1Hvvk4i41um+/
         u3Div+at+wtKRIV3bPZTgf2HYPt7jVC+5BIsD2XNX4HLgaYJK4hnkn1ME5bMAhLgAq/7
         flPAoeL2+BtryqfclXGENaD6qanaFwemjwskEN0vXMf+PkkZaTXi0z4eBi1+Ug/FzzmV
         c+oWYsHOWuoSEjXP8crX3BwTi2VJQyQt09MSmaYIn7kWb6pQ6oPJCMJEJbQBPXxs7cbG
         aP+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797926092; x=1798530892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pe2jDn/KqnC0MOlP+zVbcXaCQ71BjevmdgOH3HcezzY=;
        b=jc+vGClzbPpiRXqPKEmzfRnCG0yLSWk9CB6BE6QK886V+bonmGCfj9+Nn93gochtqD
         Ue9xYF9KFZgvWwml/BrIc4kjLDGFjAl0q6wrgeVZOdfQ2gJUrxiCfKInxOULnwlHejCX
         EMLL2bkEfO0U2VNFsSJCDEeYwb22Fa7ulLq+nvTpuUiS9VWvJofc33GfFn+BLplNzs0m
         GYR8yahkkGW0JFN+ZUXbcv4nCdurO2mwRW7Hj9nkGselG3oiTC3tqTgjpo2GRSGIF7Z4
         ZYDSepF39UiR6PvgvPIeYZxywfKFAU0xpAb4VTMiLJeIm9poxNJj7kb5xLxPXnrlSsDA
         MlEw==
X-Forwarded-Encrypted: i=1; AL+hErExyEpogDGKUTf6Ws5QvIfXJrslpbsR/+teqk6ym89CTUtHHlFNbl+dhv3LeSW8uIcYf0JAmJuie9+6suY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjJkpjc2nOf33GpEWJZPcME4uNAg/0i3OP5JTeWjfOEgKhJy53
	dArFpsoGumjSfc/wsdTt1s00/tedLIsKpMms/wwI/d7brYKaD6vE6fxd
X-Gm-Gg: AZFdTZcZkoOG7YM3MpU69BHSyoPIUvd4OOpRzxpzfbTqHf7WBXNpRtCsLVJUXfZVDkf
	aT3JeebpxkF76B5fo3qxzs0l5pfKKdfR1rwk1rzOl7QhaCIduCFFn2/95ZfyJjdvmt+2nLYXXJi
	TRm/NBiESe7/PZIpa5rURG6lIcwNXufo8GUjj5PztywLy9oYYt5ve8J+eGw8GAl4e3qAUVfNQd5
	a8vJkOgfjcLIPmQwk0YIgcs9blWMI23RF+i6bpxwoqkaRVa1gE7h8x/cV7gxWuyGL0YqfbKMJQm
	RvK/+xlf6ram5Uoron3mXCZZo1MatmiLcFS4+tQAsDrQi8bW1AtWaSduwHRRpGj1Wz9Em1TpanW
	lSfJ5MHoBINiJmgb6zhGvUyBwyjcdOdESgooS6QW4ZxvvoPUMXfjli7dX2Ga8A8o9YfSF91UPSH
	NW8vJHnFucHXOINbxhPGTCt7X5zw56zZFl8anm91zym8+zucyOmgoStgXDn+zSbBbYR09NxRax3
	/V8oPZlulUIpc4IZOokuDwrptm43D666J0LQBT6VUWcGXelelSV4XmecFeDW8GOkpIFU/mqIaIX
	dUdyDjjIBxRlcZViWS7DoXaIo9+k0c20MZebO45x5QpQnGJwc+5dSdBSYRuEtXh8JbbTW7aGmuu
	ydizs
X-Received: by 2002:a05:6000:4519:20b0:4ef:f2c6:e426 with SMTP id ffacd0b85a97d-4f00dbf955amr1234287f8f.50.1797926090844;
        Mon, 21 Dec 2026 23:54:50 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa57fd65sm3273131f8f.45.2026.12.21.23.54.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 23:54:50 -0800 (PST)
Message-ID: <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
Date: Tue, 22 Dec 2026 08:54:44 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] drm/vkms: Add KUnit tests for packed RGB format
 conversions
To: ssaha2000@gmail.com, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
Content-Language: en-US
From: Oarora Etimis <oaroraetimis@gmail.com>
In-Reply-To: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sidharth,

On 12/21/26 10:53 PM, Sidharth Saha via B4 Relay wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> Each test is table-driven, with expected values computed by hand. All
> cases pass on drm-misc-next, and the vkms KUnit suite builds and passes
> after each patch.
> 
> An AI assistant (Claude Code) helped prepare v2: rebasing, resolving
> the resulting conflicts, checking the Sashiko findings and drafting
> this cover letter.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
> ---
> Changes in v2:
> - Rebase onto drm-misc-next now that Matheus's series is merged, and
>   drop the dependency on it.
> - Fix the Signed-off-by address, which was a GitHub noreply address.
> - Patch 1: keep the {} terminator in vkms_format_test_cases[], so
>   patches 1-4 no longer read past the end of the array (Sashiko).
> - Patch 3: drop the duplicate argb_u16_to_RGB565() and
>   argb_u16_to_BGR565() prototypes in vkms_formats.h (Sashiko).
> - Link to v1: https://patch.msgid.link/20261116-rgb565-test-v1-0-27f49c1aa694@gmail.com
> 
> ---
> Sidharth Saha (5):
>       drm/vkms: Add KUnit test for RGB565 writeback conversion
>       drm/vkms: Add KUnit test for BGR565 writeback conversion
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversion
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 writeback conversion
>       drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversion
> 
>  drivers/gpu/drm/vkms/tests/vkms_format_test.c | 202 ++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++-
>  drivers/gpu/drm/vkms/vkms_formats.h           |   8 +
>  3 files changed, 226 insertions(+), 8 deletions(-)
> ---
> base-commit: 1223ebe9604b2eca5d8f56c15a239b03ae332a83
> change-id: 20261116-rgb565-test-3d8f9c3c9b3e
> 
> Best regards,
> --  
> Sidharth Saha <ssaha2000@gmail.com>

A lot of the test code for color formats is highly reusable. If every
format gets its own separate test function, vkms will pile up like a
mountain pretty fast.

The real point is the shape: when several formats differ only by which
converter they call, the test function doesn't need to be copied per
format. This series is a good example — 8 near-identical test functions
on top of 4 case tables, where the RGB/BGR pairs already share their
tables and only the functions are duplicated.

Put the converter pointer in the parameter row and the format name in
the case description (like "RGB565/red-only"), and one test function per
signature covers the whole family: u8 read, __le16 read, and write
(expected bytes and width in the row). A new format then costs one table
row instead of another function — that's the reusable shape worth keeping.

Just a little tip for you: if one line of code does the job, don't spend
two sentences on it. AI can get the feature working, but figuring out
what's actually unnecessary to keep the code clean is on you. And vkms
probably has plenty of similar spots — feel free to tidy those up too if
you're interested.

Thanks,
Oarora


