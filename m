Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045155;
	b=lk76Vd7h2Jo87CPdxgQD++t9IA6KVVDeTf6JqTcaIs+xBQvLyIuKGSNoblmkT+J13kRQ
	 9TolqyMOALvE4dUlPNusFYneSO1F55ClNs5HrOt2J2Ad8cJtZzTJ2f/ge4rQwokb8vYVh
	 UKrX2ucWVZ23O1OIAaxsDGV8jwFneGiY2t7y2uiMq4VkhBQTHidaeZ/Yczm3Gmf96HEb2
	 o2pAd/22bdinLpbdMDALeNfyuvARm2dNBa1KYZEsYYFxdAtVlJ8q8KBZz4++sd/AlqE1c
	 MLgr5Jnc44pFpyGiFEL3mLwoY7YoF52+6WrEFABWHem7Vdc+yp/FA4XVz3qfSrsNdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
	b=JFqJJKTtVFXXxMLCKYxXwvsynRk2dE1cYzRQ8+a5IpEO3LXYs2Iy/J/7W0XTgkbeoOOO
	 83vFMEgnx74m/sVvp3B+3Fu4okaA/Sfg/8wZn5eL949uAdVETGDuaU7aAj0Od//9mvVvp
	 tWUP74B3GVhE9UX4AesiqduaTyKkvfsQIJ1HF5P06oWXmBJ67PCsTe6h4mbYOUFRjaavI
	 b0ixqcTz84wyPsyKPo95HkKF8hhbkeEFlYBQ63aL9O6MWK7lYeyDWpvj//dJxC7q08XsA
	 d0N6BZIkpeLMFF2cr/xG1l7v0zRgtqoTX4AlecJtHk5nmEKEJenhLOTTr8ff41RzC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B4ZMconc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aFkuQrF7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE4606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B4ZMconc;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aFkuQrF7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796045154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
	b=B4ZMconc17PtOYydet0/s4VpD8S+tLM9kLxB7xJ8eMDB/9QjxacMbn1SP9kwsn6x/w21vX
	3f1sZtZf62HwPjQ+TATWMqmBTPgUW8Tw1YGg+1rob/sJBZ695UE0Andi0TxNVgh0vUUSJK
	DgAs+ZOrn1oUG7nqfb7fVv/Ke8IovlU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-175-9NWm080zMrW0d22870dYUw-1; Mon, 30 Nov 2026 13:25:51 +0000
X-MC-Unique: 9NWm080zMrW0d22870dYUw-1
X-Mimecast-MFC-AGG-ID: 9NWm080zMrW0d22870dYUw_1796045150
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so6209726f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796045150; x=1796649950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
        b=aFkuQrF7YvnzRQSwOlw9Yi5EkR4IomWg4m2oSvRFZigLNurWrbtPo0vG9iZystrI6/
         av1i+4PNHQES5eecvgdlLCu8wiCGRULLSskyaQMA4ZoJsYSQYhDRhUkEpt5o8qnIh2+y
         ujnl35daEfcFleZahVgI7lhAvjhK/2YmAgFSj+b9R4kzb5ZXTMq6BS24qwc4tsUIR3//
         m2OJyvnZQ09R8mG0q+GDjGZZMBuSMa1Q3A+p8+Wgl5ppmMNljsm+HBu8Rc69qcTs/8IK
         YCuXPDptCTuxsx22+UPL/ABW1rOzPKlTPEHHMzFVgwH+umnDMT1ddgUQXc7k5sEz3lUT
         UnhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045150; x=1796649950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pxBu8mantwYmerFO3QKkqqsHyAGFvbjpJVFwwydRdsg=;
        b=CAyAqfo1q6OAqiDeYouPZaD9NFYjxTtc5WDQsdmF/2oTW2suYHwxIkgDCfENWssFra
         /am2Z0+tmUQlJFvr3SDIGSNX98Ig4ANg34798msZ+VP4L+i4MRLo7GNjDqRtrChhpYkn
         86RKvpgQ9wjyoQ9EXtQICkCmRA9hH9jj3yJIC3Q62vX4hJg5jzNOSFfuKVQFJSD+AP6S
         dQAlB6YTQQmRexWCwPBAXF+a9jgva/YdtXI+D6iVuD73avUrtSxrLN33YmPgGM5TEfri
         5RE1rSIVK2s5ODP/xIq23z/SybfhpmRqm6oANezf8RL8OPObTyUS/6eR67XlXkaHx0Ik
         JGkw==
X-Forwarded-Encrypted: i=1; AL+hErEjPcvSRku2LtcAKlYt32rBTml7sF3Aa2uJKUnkh+IXzreop0g4mksHFcLQCx31yeIFPGuuz7V1j4b/uDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nw1c8jNS530EHBlNRG1C/ksRDVXHY5PXUPzs9o6iBo/JTI5vU
	6lvJYUOOc7jf68n+GGDkq7Nmi/eA+5BGSkglqOWbVPehKuMBJ8gnUGLZlPUpYn8jJbN84eIG8wF
	Uu1IXfAFBV4bKvduj+liW1C4g8GqWyodhcK/JvmKmOt95ii3fHtJtYOywr7Ue/G5yLg==
X-Gm-Gg: AZFdTZf7mJ86e/TeLLitMG5qSbuHKJHePLstC3d189fyqsZ4HG3GdoUYJCyTifZ1HS3
	84optIiB6ltdhy9WIrx1L2sSmY2CQa9N7n7kbn+/b6jhd3HKAIT5uegL+OOQ/UKJDIh7qOsQqet
	bhU7A9W0Bm+03Oumrc5JQpspDKXZiJgecNa3Yp0Q5JyYbdECWTw4LACgBrR6eDLJXKNz9M78p8V
	Ta3fRtl81cL8YDeSguwLvtjegM+cP95e1M8erM57obzRYPXCD1cB612Wmt7otMVVa2A44m1grSu
	NCPswQ/kgSnGXaInpe+/X6+IhFHyLRxeoKej9aAvZKtmXOQrwQRx7fdOhxc9ZfI4DHq9XOS8qNY
	wl5PJEg1E1eRAAgY2KQ2FAwRBv/iB/bjZgsUnPmEIW4DCfFBjOpnwPKa86zSxlXOM7RPrY19v4w
	xoWRVe93qKbiE9EHO9ZpyK
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr654159775e9.27.1796045150245;
        Mon, 30 Nov 2026 05:25:50 -0800 (PST)
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr654159215e9.27.1796045149780;
        Mon, 30 Nov 2026 05:25:49 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9? ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm65197185f8f.2.2026.11.30.05.25.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:25:49 -0800 (PST)
Message-ID: <30d29eb2-310c-42e8-a3aa-302b878b093f@redhat.com>
Date: Mon, 30 Nov 2026 14:25:47 +0100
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
Subject: Re: [PATCH] drm/log: Add an automatic integer scaling
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261124224408.728354-1-jfalempe@redhat.com>
 <0b2ba699-e686-46cf-a392-220946452963@suse.de>
Content-Language: en-US, fr
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <0b2ba699-e686-46cf-a392-220946452963@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/26/26 10:56, Thomas Zimmermann wrote:
> 
> 
> Am 24.11.26 um 23:42 schrieb Jocelyn Falempe:
>> On HiDPI screen, the default font might be too small, so if no
>> scaling is specified, try to upscale reasonably.
>> The auto scaling is computed for each display.
>>
>> Signed-off-by: Jocelyn Falempe <jfalempe@redhat.com>
> 
> Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
> 
> I think this change could be merged, but please see my thoughts on 
> picking the optimal sizes.

Thanks, I think that's close to what is implemented (scaling is the same 
for x and y).
I just pushed it to drm-misc-next. I fixed a checkpatch warning, that 
scale is static and doesn't need to be explicitly set to 0.

Best regards,

-- 

Jocelyn

> 
> 
>> ---
>>   drivers/gpu/drm/clients/drm_log.c | 36 ++++++++++++++++++++-----------
>>   1 file changed, 24 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/clients/drm_log.c b/drivers/gpu/drm/ 
>> clients/drm_log.c
>> index 4654091fe11a..7a0db2690b55 100644
>> --- a/drivers/gpu/drm/clients/drm_log.c
>> +++ b/drivers/gpu/drm/clients/drm_log.c
>> @@ -25,9 +25,9 @@ MODULE_AUTHOR("Jocelyn Falempe");
>>   MODULE_DESCRIPTION("DRM boot logger");
>>   MODULE_LICENSE("GPL");
>> -static unsigned int scale = 1;
>> +static unsigned int scale = 0;
>>   module_param(scale, uint, 0444);
>> -MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default 
>> is 1");
>> +MODULE_PARM_DESC(scale, "Integer scaling factor for drm_log, default 
>> is 0 (auto)");
>>   /**
>>    * DOC: overview
>> @@ -42,6 +42,7 @@ struct drm_log_scanout {
>>       const struct font_desc *font;
>>       u32 rows;
>>       u32 columns;
>> +    u32 scale;
>>       u32 scaled_font_h;
>>       u32 scaled_font_w;
>>       u32 line;
>> @@ -72,17 +73,17 @@ static struct drm_log *console_to_drm_log(struct 
>> console *con)
>>   static void drm_log_blit(struct iosys_map *dst, unsigned int dst_pitch,
>>                const u8 *src, unsigned int src_pitch,
>> -             u32 height, u32 width, u32 px_width, u32 color)
>> +             u32 height, u32 width, u32 blit_scale, u32 px_width, u32 
>> color)
>>   {
>>       switch (px_width) {
>>       case 2:
>> -        drm_draw_blit16(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit16(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       case 3:
>> -        drm_draw_blit24(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit24(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       case 4:
>> -        drm_draw_blit32(dst, dst_pitch, src, src_pitch, height, 
>> width, scale, color);
>> +        drm_draw_blit32(dst, dst_pitch, src, src_pitch, height, 
>> width, blit_scale, color);
>>           break;
>>       default:
>>           WARN_ONCE(1, "Can't blit with pixel width %d\n", px_width);
>> @@ -122,7 +123,7 @@ static void drm_log_draw_line(struct 
>> drm_log_scanout *scanout, const char *s,
>>           if (src)
>>               drm_log_blit(&map, fb->pitches[0], src, font_pitch,
>>                        scanout->scaled_font_h, scanout->scaled_font_w,
>> -                     px_width, color);
>> +                     scanout->scale, px_width, color);
>>           iosys_map_incr(&map, scanout->scaled_font_w * px_width);
>>       }
>> @@ -206,6 +207,15 @@ static u32 drm_log_find_usable_format(struct 
>> drm_plane *plane)
>>       return DRM_FORMAT_INVALID;
>>   }
>> +/* Find the biggest integer scaling to get about 120x50 chars on the 
>> screen */
>> +static int auto_scale(unsigned int cols, unsigned int rows)
>> +{
>> +    unsigned int scale_w = DIV_ROUND_CLOSEST(cols, 120);
>> +    unsigned int scale_h = DIV_ROUND_CLOSEST(rows, 50);
>> +
>> +    return max(min(scale_w, scale_h), 1);
>> +}
>> +
>>   static int drm_log_setup_modeset(struct drm_client_dev *client,
>>                    struct drm_mode_set *mode_set,
>>                    struct drm_log_scanout *scanout)
>> @@ -230,8 +240,13 @@ static int drm_log_setup_modeset(struct 
>> drm_client_dev *client,
>>           return -ENOMEM;
>>       }
>>       mode_set->fb = scanout->buffer->fb;
>> -    scanout->scaled_font_h = scanout->font->height * scale;
>> -    scanout->scaled_font_w = scanout->font->width * scale;
>> +    if (scale)
>> +        scanout->scale = scale;
>> +    else
>> +        scanout->scale = auto_scale(width / scanout->font->width,
>> +                                height / scanout->font->height);
>> +    scanout->scaled_font_h = scanout->font->height * scanout->scale;
>> +    scanout->scaled_font_w = scanout->font->width * scanout->scale;
>>       scanout->rows = height / scanout->scaled_font_h;
>>       scanout->columns = width / scanout->scaled_font_w;
>>       if (!scanout->rows || !scanout->columns) {
>> @@ -444,9 +459,6 @@ void drm_log_register(struct drm_device *dev)
>>   {
>>       struct drm_log *new;
>> -    if (!scale)
>> -        scale = 1;
>> -
>>       new = kzalloc_obj(*new);
>>       if (!new)
>>           goto err_warn;
>>
>> base-commit: bcf5c42d6ed136cc407cea896f131d6893c830af
> 

