Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898688;
	b=Pv7P3hsYSfhemPMgbIwFRkCf0yqH3tuFzaRnFHHGPEJSYue6pGBmB4iCVN5/kQ5X6aPA
	 u573CBKi4Lu2c41ZIK2OdT0cpl0qLInSZna+N2iZKFbhKjKs9nCN5R0E35BACpAB2Utvl
	 zuJFXXl+3vygCiQars+uQutBMBxafmvcAh/rFAbTpgz1qKIxMQvYY7p9qiE3i0HnIp7KP
	 FjYoa4Qu+0Zv/mzfwogUrSizI7d4izT3UCKykp4wTGH9i9KkCdGkOxxEgq9hpbK3juRUr
	 FGo29boX+PHybQcBYwqFR9SI11EWJzxEQ3F2yBAizVcCtdogjjdf0fgi66rAQvFvUmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
	b=fRiHwOMRtKMm9l18CvJU4vIMn9hH3LKm3XioZz2n0QW9c7FSe51urERA0LqsH8R5GNH3
	 Gp9bUWT6FMhxDM8YP7Yz17PCRnhfRAh0OhQm193qAzdUL5HD0KZGwF20kbgb4STK3reu6
	 W0GRTERzXnJ/5hvmxbh1ZmIYNqM4t07sipmbbuZDnRlZODt7siYA6qaiKq+fQsHDqlraf
	 tc8BRJdALl0zQGK86CPIV1piwbfLZwYcwKL+rX3a/Gt/Xtudmkhy3jbjkxtVzh4Z0FX3H
	 6k/P9JjD+RtpaeRtnN4Vf9zGO9gU8Omj8ZhIwmkVKvErZ03lFB0j2wh8efvbHRIZDYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlsQ5g1;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C43606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C43606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIlsQ5g1
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1095383f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898686; x=1797503486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
        b=rIlsQ5g1t9b6szXYF3Be4FdJWl58gXj3WNI2SDXAEkZWOBP1X/2gtC7MGK6M8HoW2G
         sF6i5yjifGGVUfZu7KHT/GuCHcjnQrYvIyWc2NT24ve0wqJth9CHcCxuFFaiPAOWzgl/
         QDCsD1XWCRjWq2GInwS6HIcD40fOSBCP/tEUpdMptJ+ZRCnN0XaeDT6mvT8Vzv3OmNbq
         HAqN59ot1zn+YWWEDLDzr1a5NKusc5SOz1bAjHdxGb9vi3N/hoUa5KJ76mQc5HIEMRLq
         8kQm5HXzI3xW7b2I3Cgul9ypJEdkZCDovGDQE2xXo9BQNcslRY95W5CHYSlkhNFZtRKu
         QeyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898686; x=1797503486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oF5fPyP907yYOR3mSbLI8fs240bF05ypIkDnZnVwbnw=;
        b=uNhFqAYBf1vXYuJRX3X8DX/EVt9/D+0vDx8cGOgIr5HFNwdnse4cPeeSApQr4kFThJ
         nPnArUcpqehvDqMeiCXmlCH0qDLtve3t4WdDM60lB1aImqfZFZZt7jcb8jBgg/uL7L2u
         vcI9WHq0zSJCsYJ1EO3oPR+PTzRkDmgsJgy584DxDO5TaqRrRg3Itfc/zZvAsnA6NKiF
         YnkgFXi2hO0KbT5py14ct3u5fjggdIfDPXvTiECl3qVRUIIUrmLhmZ22BTAe0M+mFvqF
         G8ikSoe4QQNSo82ZRarqGBaskerAYWBBmlH/9RuX94chAceyqN/OEk4L4wBZfd1dZTsW
         i/nw==
X-Gm-Message-State: AB4q+uEU2SKdafzQFKKRUyMeYN0mIBWjJwr4PnWK4uEuUYddAs8VCDwr
	SKbNUdXBLB+5n+u4fhgdSfzp4z0mPg3n2o9E7bTrEz1LaxyXg35+/dHZMkFD6re4
X-Gm-Gg: AZFdTZfNibEREifxcNZ0FN78QJ/E8Ju9qAFwnxzSj0bGN3w34t5CBnE9chGlQpCoNDd
	hhLKTNdFLwam7geJ+SLeohmc/B5c2bqUjDDRf61kXTalEcS76YIWJiwkjUMaT9H4b0yx4rT0Zyq
	reXmUde5iB1KiqEG5zehra7BI8rCpcdxH8f+fyujT1oWHqjkPlXt8ARaM15CoEwdNrTghLfGLRk
	dYhzPWOOjfRcqbuR+CGV4iZZs1l/WyLbbI+h6/zjeqWa2AoFMCTYnrbydQhH9hjdWUnOvH21XjP
	OsyvvG3svluKOM/25ehFOhwhvZ7MVfSC0cFjGFyd/qIBKqf3lvjaJAZ7Tu6atSHMeve6jhAoDe/
	LKfA9zdJEpmutg8zhpNbmc+FDJCF929btFF4Dv/60ET2TbsmZ+6S44z8CDu2B/kQoekjsLCJMTp
	yGqKKjGBOebfZF4LsFvT5iv/GnecyvSjLdGmeaxdZOlWPPkOSr6R32aq2K3mMeYJzO2AywOGVkE
	XFzcX+T7n/aX0NX6iBpIIHn0CbX/YrOh486a7WQ/Uvyf0Pbtf++gjwh78SsLLwhY0ztMbjOUm4f
	7HyRiJLFxaoFKZtnooRLcoY1MPbh8fgrgKwZwuzpjjlv3jh7OwsDD6BxrdEQKUYcLaORXEUWNDx
	4kuXTUPLpMjVYwXfMJsDCXC2EWYmtTwgsjoeBrnh9Nb1JZE45zdbEyVwYHgJRQ7jcVMnencQApo
	vLm3uWvUnexgtiv1HlX/dRGbPF4YWwDvfwb1Q7xg==
X-Received: by 2002:a05:6000:460b:b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4e04b4a36a7mr9124210f8f.16.1796898685867;
        Thu, 10 Dec 2026 02:31:25 -0800 (PST)
Received: from Ziliani-arch.liftingitalia.local (mail.liftingitalia.com. [151.10.27.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028a4800csm13392401f8f.31.2026.12.10.02.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:25 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/4] media: i2c: ov5693: Write format and crop changes to a powered sensor
Date: Thu, 10 Dec 2026 11:31:24 +0100
Message-ID: <20261210103124.807450-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <add89721-bbbb-4967-9bf9-4e8e999bfaeb@oss.qualcomm.com>
References: <add89721-bbbb-4967-9bf9-4e8e999bfaeb@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Hans,

On Mon, 7 Dec 2026 at 20:47, Hans de Goede wrote:
> Instead IMHO the following should be done to make this driver
> match what other drivers do:
>
> 1. Remove ov5693_sensor_init() from ov5693_sensor_resume()
>
> 2. Instead copy the contents of ov5693_sensor_init()
>    into ov5693_s_stream() into the if (enable) {} branch
>    inside the mutex_lock(&ov5693->lock); block
>    (above the __v4l2_ctrl_handler_setup() call).
[...]
> 3. ov5693_sensor_init() can now be fully dropped

Agreed, that is simpler and leaves no window where the registers can go
stale. I'll do it that way in v4: ov5693_sensor_resume() only powers the
sensor up, and s_stream(1) does the software reset and writes the global
registers and the mode under the lock, before __v4l2_ctrl_handler_setup().
ov5693_sensor_init() and the extra ov5693_enable_streaming(false) go
away, and so do the streaming flag and the -EBUSY checks of this version.

The s_ctrl path already skips the register writes unless the sensor is
in use, and the control handler setup at stream start writes all the
controls again after the reset, so nothing set while the sensor is
powered but idle is lost.

Regards,
Marco
