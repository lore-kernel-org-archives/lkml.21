Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576051;
	b=WphWAGULx1poydO7YDAFEziexDPybu6Ju55Y1l20ayRjecRDw72qGsBlK8jgF9P2EWPW
	 2PWejR3GvfoslZUc97YzTO2pQcnPT/4X/AYSRd7HqeR92S079advNQ4loGfKeXwLVzixI
	 gMK/5AmLaXrbYPjRGSU/6RrlgIM+tTFcdUSNmUUR2/Kxpo4AuzOc/3W3wxYVggG1z9NmB
	 +7DKbx+ahQlyX21kRXSwpBTP+AWvW1gqHk/AzW/SGkX1nzvHKPrJzuBE15IjBmmrtpYdu
	 YnFThbFcrwy8zDyPDDAtujK16AZkUqxGxHQPVT9X2fCV4/7S+os3qRmTfmqoG/cz3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
	b=huR3uhvg+IFgcoYDJeRBwQrFXR3LMoJRK/8nkHsi6NMW6ixiYHBvulLNRc3kn2+YJ3JA
	 /v73FEAHSMVnF9XDSHF7vjbRUqUnKQWkfxYGAcEGrSwCUa22/7YH7HYaiiZz1ShtqvwIp
	 XxBENsaYyhQzjaKnXCoFKk7mhSHkAhhNg0b1ZRuJV2RiNoIyJ3Dwsu8WLtT8WYCQ4qLPI
	 3GpKBN7uSPxUBjXRMW6phgjyHyqrwhjy+sChA3ZEnyl/9jykKhacfTAEnBd4YthIHAD9P
	 CYx09BRvFEVrUMlMXTT3o4xadopU2XlBNiX0iTzr+oZul1dIwuwWbDr/ynONwks/m5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNMj6p6V;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125CF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNMj6p6V
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86448194350so963678a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576050; x=1798180850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
        b=TNMj6p6VsJe88YMIRzJHgQL3CP5ZWMim/56V1LqMNv01xNx1DDST/UBBPw1Aeume2J
         OSDsKO1EkWSHLkvIDokbuO6SEivwFxZFKorlOV3tKu6ncyNZYy2E1ZLK4Ng2ebp0eIU9
         tsRZ1h7+XLbC3WFVXRg1nRGLXAIplWrGi2oQ9Q/XbkN7hXLM+ydcnlVRoZn40Gtz5qoU
         dXrA91q3ONE0pfIku0y6u3sZwUalskK6fbeY4zEQCGBWPf4WgSgKohDOAdQwCMS/0SOP
         E3SLs4DjAkhs3lfiJd0sG2fCAX/9Qpvq6BdnP/YiEQRHIO9dyeb8IeLCu9glCGzYg+1n
         xJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576050; x=1798180850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
        b=cHMFH5tUqdFU7E7HfXfdi5fIye8HcXCaE2I8UFKxvClpbEHCjrZ+t6wuKFCkmbVSDS
         N9IK1FQzFq3SKLdzHiBr9yWVaO+cIpNUy4SRo5kw/Uta/ElhEOE+8GfnLRVQ1ZZSEg51
         dskQcR861prm6yUgI/w1GzTfnClPz+IrQ40ulqKVOs36VZWvH40WhlogeT3hXTRaUKhJ
         js8c9h7xf9FHV7wq0+V4AnoRu1fLsrQeJaDpsDymgkcWqR8HcK6tkdYlwkWEH6Y+7vfC
         m0yhxCenHYOj0zGw0XIYI2oNxPMEHRZCR9zJYA9pjm3pHSK+RL4bM5lEr9BRqzoTIe2B
         Cfbw==
X-Forwarded-Encrypted: i=1; AL+hErEcx0RwpRaS1GYHOQkPQW2DRZyvtPib40XIOu01LKtr3M2tPvkX8J4SoZ2O39m6Rc5GiRHofEQ430p5reA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0WOmRaSffqL6phkB4LLeifTtGCGYVkrrk80z2tpMmLpW63fA/
	trb6Ls7pfaC2nwZl6UzDU1rRGOtmH685ujA46e+5/6Hgt872nXHWdbY6
X-Gm-Gg: AZFdTZfi2YrKKyueeCZiGc1cm/dYXMRsxGMm5XfC3oKAzW9aFfJnknEGf+aQ+nz6jgN
	Pf2aIaKbsWiW7YyLP6ZRHeqYx4QOEaVKi5p5XFNb36KaJw49IMvhoahUIWc3XQvcO+DjGM+VrmL
	mHKiHHz+FMWPL4h+08iv8VRIqgxopyOO2hoces5qUMTr9Fs0K9MJHpYxsXx7BLyoTuOQNMP1F4M
	uIkyTmpKE5it0L0KuDV//x5en4jrzPzcsPMiX8cLlx+d/vmLkj+VaRgij19wQvYAlYigSsS3dW5
	AfQGWIpCHlzY4jdY9jfhnQJ5LbbDjWgEwy/Myop/dxIPiXiW1DTiVgZbo6FmfH0vzvHyU1JHwBd
	LFYbbwNVaSvjl+/hvcLyuyGOKpotKfVNYxAaCPF4/jcGxy5bbDymFEYJ8xQBcGfOdvOpyIY3T/5
	3+QlyOkDK9eygdeuzMGtIhP3Eyv97oLzTsh/+jc30BH8AZuyjrS0g7O+bHfBkJBuYVKVlbxXMkt
	kQhtxniyxjAFulXvA8TIfcBSlV3CsFRjjeQP++/nzAfKl6b5kti6UNEZlS4IMmus4FGB9zJIK7/
	NvKjuuqbAZLeSeSW+yMzAvZE3sq8SI6692eHd3AN8pcJ0j+UJ0ckGT5p00VMecJ9qKX2NzVIIwU
	0neLQ+G0pFATBUaWdVAIA+rXVqN14
X-Received: by 2002:a05:6830:2641:b0:862:8364:7962 with SMTP id 46e09a7af769-866304c123cmr3505815a34.23.1797576049893;
        Thu, 17 Dec 2026 22:40:49 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8? ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614673bsm10821745a34.6.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:40:48 -0800 (PST)
Message-ID: <00e941be-1610-4357-92e9-4f481da0f603@gmail.com>
Date: Thu, 17 Dec 2026 23:40:46 -0700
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
Subject: Re: [PATCH v4 0/2] drm/vkms: give every composer user its own switch
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Oarora,

On Thu, Nov 19, 2026 at 03:49:06PM +0100, Oarora Etimis wrote:
 > The composer has one switch, shared by the CRC reader and the writeback
 > jobs, so either of them turns it off for the other.

Thanks for pointing me to this series. It also fixes the bug I reported
in the other thread: kms_writeback@writeback-check-output timing out
when writeback-fb-id ran before it in the same IGT process. There, the
previous job's deferred cleanup turns the composer off while the next
job is pending; with a count per job, that can't happen anymore.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without the series:

                                          stock      with v4
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v4 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v4 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the series no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Aditya's patch for the same TODO item, with the
same results:
https://lore.kernel.org/dri-devel/20261129210542.53757-1-tipreaditya@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
