Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166227;
	b=s8oqd/PeJUnhZ9bYK5OhllK8R096x/SMP2fNlL9XGFwimrSoVKYdER2mN2fD7UlRx3Mi
	 yRb77tb5+RSW65bsV2cRTwMiJHWCxrMAq++YrAb38kDzuvtJA+L612d3c8kF14aVXlNdg
	 ACfACxq3XCV7YFlxlZl+c6C7sKra5XR/VqTOfnK0QY5zzWP9jOY2UtCyarxCSYAEK1i61
	 YlQDA63icmXUArBJHcrZo2JCrXC01ElKR/I3zr8lFDbqq9nWmvGL5LUHOqJegNNY5/qP4
	 C638qVAXJ33FVmigEFgv5X8+5d8eSyj6cTubxgXU/aORibHYbi3wbDaFoYcjc1O3c3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
	b=kspZsbKulzoxCzEkY6bmVKLVAnYU50Tnqw78U1s64NTQTy8euMFaHwaVMH+z0JWcrX+r
	 VaIMAexL0HZ3HQw63GFtEbIDACUPLYXhoTj06din8ssi1UaMWwodcFBPlCjBjuJM3obcb
	 FW7ZM074Fy5Q6f7L1Q/tIokDg0UCL/Z8ea+CzypNT8bEXeyK0J7ZivJzhb29Q97GPKDhI
	 EI+HS/gQxNrHjtksdwbOgxeUIoidtwPZmFzZ03NJe3lkSSOfvgYTumCv9+f7VCjGaihsz
	 2h2hU6Al7Y0IiohDjCxEPADB3cPPEehjj+10u6RzZ0SyqspuFCkHdwCJ5zD0wQZzYWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51191606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51191606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rRaYlQ6L
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso2673444eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797166225; x=1797771025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=rRaYlQ6Lsg/UUyJKuaznvJYPorCJ24h0wkPKfei6L3vE6nN6ff+SA3vhb4doDkahAr
         sDjj3+GXfoP8t2A5pZAnsMRxrMfCs5ICkBm0z6n+4ikWAG8+hsEbFBqVf+ZqLWP0fYbM
         t8COSWHtiRYxvgmvZuHugxs+ErugFMKYdl7ZB8S8JNYEY0o45n0tL7ZY8w3i/EvaKAQz
         uBxxkH29TEWMtBjmMuHybtsd3xnwrTCdd2qQiNupt+ZTViDx9vY/jkMZnZEzSBLqWIB6
         yiUG5dRfVnVeHnd7YHTHVJlMX2mOlYRNoXCiT9Fr4PaQwrTnEThhtVW6YrPFSGz1B/Al
         CJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166225; x=1797771025;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAD/7gSoh4H0vOLzYvpGw8hrvuZQk57dgaPNmwu/xqA=;
        b=gZ/XpuqXSM70MPzZX7E6fhd3nq4VrtF0cwXiwdOOWhzFoQu25E07pzWULH+YqZGngG
         ZDUDUELqpjsBCoI9myoB3O4LAIQJT4tcAlmbXJL26AW9h0h6qlZaGdw6EC71AcCSNrO2
         rt0uhWZpumpVuL9nDdRhcU8UJTVE4cBTdqSmPXjVrePmTH2QFJMBoIXaIIYsTOx8jW8E
         9F21x48+CVxJRPjSG2MfcZaBd5CVYHZ34AUnXJV560AReeYOKOYUKQtU6gXOxYjeRnMU
         66r0mfCy2oUtt1uPu0yhWl5l7W+bGra49S7qfY4tmwla5fiDuYDHsaLRivvXeZ6/jxAo
         mQOQ==
X-Forwarded-Encrypted: i=1; AL+hErFdcAkcNjj6RECdPwndFuEn9xlxEvgyKCze/n+7lMuIlr/rQvfwcvzW4aZOeoEXLDvNvBWtlO126rN76AY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcXhZPG4EcJ+R4VXgOYC1pR1CBbr0HqDpK3AB9m5HMdAkjLs3x
	IoapIbbeTIb13VTgQ2stzWfSKjYmjgPm8P4cHzheCmSWxrWrmuWtXVqhJPGQrboUPYQ=
X-Gm-Gg: AZFdTZd5FSsQmE3RMw5yiZhh+hHC0lYvjG1/vINWIPR/zsKJyA45MqH6q4kvFq/1sM7
	bXF0VmlWxR4kmE5TeW5OfOf8mq3mNIiXpkrz2AKd9s9ZEIsm3/shXBZlca3glVSanPjsW6f+ZUH
	IaF4EsQxSIdLLhsPXV8ap4sxPoYk1/lOGHAnQXmtbP9sPcDOhMns+2EnlvL8FkWIbpYmcwWYiET
	fCNtEuTJo0/O2zpewULiG2aADz0Yf7E2tZd/uD+VLLpT+PqqD382yum6ZjK7k31JRibSmySKgWz
	lB5QZNagc9dwtLz0ALiho905h4fE9dR4wXcSLbXzFgAZJISLx5e3bP77M5Utw8FUk/NlWs7cYUz
	3JzhwmcnGkBQLeYnPh5pKgJEATmYxJYkobebh2koIutXoS5BX4FNyNRYwCm3iH25W53GJOuakkB
	yuGDzADQUAPYImHt/BYWGN8M8V8yvnuOZo5yMJu9u+VGGxUDstOGITIloKqLz9TNoxBiJAP6EjG
	X75TmAb01aG3dYXfMQ/mZ9HIHGb0IiL4sQ5CeCL2kYRfq3sCWGo3qQtJCo+FZnzWYbKoWNEN127
	XRF6kXCZvnP81atEtywXjpgfU21ChXYfi5X5FU1HHsne945ApaQqVqOdhIQ/YcXNRSUcyECiHPb
	f8/ex1RCWrTtl+j/IlqaoEKChf/3UsDMj9bhQY01FFAkHCqUr
X-Received: by 2002:a05:7300:b507:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389f4c7d6f2mr5899575eec.11.1797166224902;
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm19708155eec.3.2026.12.13.04.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:50:24 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Jingyi Sun <1045704958@qq.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
References: <tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com>
Subject: Re: [PATCH] io_uring: avoid 32-bit overflow of min_wait_usec in
 io_get_ext_arg()
Message-Id: <179716622377.225594.17008682763273897189.b4-ty@b4>
Date: Sun, 13 Dec 2026 05:50:23 -0700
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


On Sun, 13 Dec 2026 12:08:14 +0800, Jingyi Sun wrote:
> In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
> space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
> 32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
> 32-bit arithmetic before widening to ktime_t (s64).
> 
> For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
> wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
> ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
> and causes io_uring_enter() to return -ETIME after ~1 ms instead of
> waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).
> 
> [...]

Applied, thanks!

[1/1] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
      commit: 6b1e08b9a4be08fcdf014844193469a12eabbac9

Best regards,
-- 
Jens Axboe



