Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659357;
	b=CTX5WcdGP/UO7RKA5LRC2THMGqfFO5ngLFienzlzNqh+vZT8fyI9APfkepUEUK2tjx+6
	 5y8a24kWUj9bAAI8D5o1DMOundi5ryadNfyEwNmPR31cX7Rk3UjqWtP9zNBpjZmRTFNQU
	 mQn4Yj7MfMRUBucac0Z7U9huEhSpfpj1fsULnBlSoYkE/GMQQRvYaLtjzFYcTEQP7ULFN
	 GtoU5dtWe8AATF8HG1HSBlvJGNgk6cM9LRuikB9O4QR0rUcE9qBLQ7+zu1FL91qVHk+qG
	 AntSZ/s8KLhsjp13+wmz/G4bN3U97HQANBhseYvPxtylaANjSlOqs/Y/8A8+IJDWKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
	b=CWzUmidypf8tWHGHOEFs8g6gVXBcwbdCImTVz9ljxrriuaXcM+BjdcndFCC3zufnWE8s
	 xjHvpJCnOXVGn1fh5pi2w8/7dRDLGdnTtE3wM/BucHxyiMzEhNe3H+Sw19pXcF8z9++RB
	 gNRfzaQOm3JZ/mpyJQgwNtaNteWmxFXGLd5REYdQanqtYQeWs+dTUDO0jDdVURUpZ+p5t
	 0bdUsFphNvhD0Vq1sIevhB+H/eIOpju+c25Qp5b3NSp+QWDInHMkp2YnTRfE7l+vbX36R
	 j8YabU5DplwJPaQLZWBCRWE6Rk2DaDD8LdVVrxmw1V4AWNnfi2Pp25nZIUPioQNRW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0462606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0462606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=e7qZjTi+
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so583677e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659355; x=1797264155; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=e7qZjTi+2Iuigu53mLPXiQoHoU27/5LqwsPLE1iQNGHIJ8SgrMFsY3KW7LI2Gyp3ee
         CcVt+7vMTYJCrQ1RKkAVIBxMcZwVLRk3FV67W76leCKMlGLHYKUi4sviC4Zs5LXhsH4M
         HsFn1JY7PWuixDxdO8vFbTTyCODiklwbVanouaVYTQ/Sh4PYuNoc4NGCsrWWQHFWbTkp
         JEqPFCZQmlBG9xDK6RnURChRZnIsPuOmMlStk/WoiOTu0rPi6RyQ+tqaAi4ZMO1owv5m
         x8btoDgSV1OGHs7Dr6I9+RYnW0X0Tg+ANhHL59e74fcOnRI5m8XYjTQTiXseuNRUb2iQ
         LWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659355; x=1797264155;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izkUWBla/OrLEjCHHasuhjtEt5siQtUNmagsiliWyDg=;
        b=JO1vnORlP3NXKEodIfVF10/Q5l6O34rPb+BAXBJw4SBM7GKyjWyrSv0ARzu4XcLZLY
         dCMTUuU9WE4TODtWtuKeyqPj48lfKEfRDoY1BWnNPy3Au2mZTstHA6yRBsCPOQ8pnnMW
         8VX5uoglhNdw6jCnDNXWIwQrIrR/wbELuwDPEOYPzndbC8ZyQKVr2Warv4nt8XjKzWt1
         l4CC0TeoAgkcnIYyzcL6Xd0DjF5zymT0rvn/DaECdX0IP7u67q8Gt7rim2jHoS415bkp
         SIdM3jlp4LWxK6zX1a+zXOM9jOGIkfGMunWOTJA9TrETHeWWhw/yuwPCzfxTss9kKgy7
         9EEQ==
X-Forwarded-Encrypted: i=1; AL+hErGO5DyrfIW75QUBbfbSy1H8NefYRzDr3QyQi8u5fWSU9OSdeJZXWMoSSiU7fnbdVOm8EAWijFabiGucgSo=@vger.kernel.org
X-Gm-Message-State: AB4q+uESArzyWLBsPpCSU4SQD/+CxpWB5ELrfedvHeX4S8f2oyhbeAUf
	pb5tO1fp/PMd/XywnahSGJVfMVtvw6+evAUxBiRbF6BLvYoKWh5DGXm29CdJcLGpCZ0=
X-Gm-Gg: AZFdTZeFdj0Lvfdx0TxAeK4n0+UujXHBMvhODJ0hM4N/KJLeHV4/XLiXm1f/TmJfgVG
	HvyqyYhB57dK5T6+OIQ501bINU+m1b0NhC9IOGxJDrmqqt0frK4x5vubE+fYsQ2doyvGCFqE06O
	6q4hJy7CNXL1H547sAhV6XogK2MgLq63AAtuMtyUzLCTf4ZhikQrX6Jnr44V9uVukfY9ZNttyRQ
	jujUxSgyFPTiuJMsCqszY2WNaGAkBAOENe6OOoiFDVvx3U33L4dNXICStGmRwsli+ODTIPVJBUQ
	kXrvwXPBHV+AjszhDYFg8j4PwBltzaJjyMzJvALA4xxpJrepyAY6Ls/ZhTCkfkd4ho9InFNp2jL
	hTWNM8+PClVw3bKXBmJuPYlUHkI2XCRt097GjjgU5E0cdjPNRBc2xAzB88XApPUEvNvRnoEpLRy
	IUU83E1Mdfn6Mq10jl4zTFYlbem3F313JKyu6/kRa27joseRTN+U1EUaxcZ4/9LdG52sjIzNJNo
	bbpiPh34x8vKRPgpSEvoPAGkcDt4oarRrbO7b0STuIWp9mkcEN7vTu5opK90TR8aiUgImzK41yc
	AF1kw6PXLUnATROhWTIu1P6qwaBIWdem6FbE
X-Received: by 2002:a05:6512:308e:b0:5c3:a100:52f7 with SMTP id 2adb3069b0e04-5c3a100538bmr730786e87.48.1796659354908;
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm1757398e87.77.2026.12.07.08.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:02:34 -0800 (PST)
Date: Mon, 7 Dec 2026 17:02:30 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axbYYhbOjmKKK_Ey@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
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
In-Reply-To: <axXPfQwlEwKsXy0-@kernel.org>

Sun, Dec 06, 2026 at 10:11:25PM +0100, jarkko@kernel.org wrote:
>On Fri, Nov 13, 2026 at 05:08:29PM +0100, Jiri Pirko wrote:
>> From: Jiri Pirko <jiri@nvidia.com>

[..]

>- event-log: firmware TCG2 log (base spec should use a generic TCG2
>  name rather than 'ccel').

I renamed "ccel" format to "tcg-event-log"

[..]

