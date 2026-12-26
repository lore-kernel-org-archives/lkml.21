Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265511;
	b=WKPm2NMcb0PHyD0G3CN1rbfPaKS6ahNoMkQL2QRiCrrDRzEqNtddO0f/ohHvWR0xpbkw
	 rM0CUc+f0nAkWVDN7OgDyVAdtUu3QMnGvf8lalVqg0LkFpfw3LGcVJsnfdmsgW6wYoEHz
	 Dw03en+Px/RwOG5fscTeskdfpZJ/DfcmbQ5pRJj/1ioVCljXHMFEe25c8by34YgZ8/Nm/
	 1cw6gmUsRUp+VaMVFuxupkXvY4m2JbKARDgtWf6fVZO4sso8kxQslk6htVLxMocqaQLJw
	 MGEomY+l/1uDdJYkE0npDHMAhvO4KNLs2FohzDA9dCyU2wr3GwrCQsHTWaQF3dbb1qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
	b=MFkZU4gGTDkrAMzlmf0SP9+sgU3oCWaA5NnefDlynjqKFyFj6bLjVHsjQOxqNhs2pcca
	 bPFiKp1jLeltaBP1+OTQQI+vWu9xpbnvhybl7eedkEeKg0sQqUJqpZX67Fk+ECG1kIn3N
	 a4G2pUEuoZKtO5MMLeHK6iROwMI3wRA78++oWBJA+w8TAhZwZvcdLE1s60/qzR1HgEUtg
	 2ORPUaIdBMqiAUVnvNd7nV1MGPOitzje0TamMIew8SwvvtsQEnlbQrV6LtdkZ4KZ4aMgr
	 zykvKs/bpuIWCLTiukWu7nts38QKSwKXt5Zfj7VOs4eKJh7PxbJpVrP0Qq6DWn3bb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve4MHg6V;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D89606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 06:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ve4MHg6V
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso2290068eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265510; x=1798870310; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
        b=ve4MHg6V3xMoDTj45NSwG/FJPmnqIQ5XYB7laQ1o/fvNS7bJIPsc02GrgRmuE7VaIC
         CyuuMxXnUkTzy4J1G4Cw5HgUKLpljpBfW7EKd1ZLHUpo/woxAo6soWS323LkwLfMxf8+
         ihiAuURHkhdyQtJ9a1r48W+xyVdlxL4/jIo2waIJgb/QeZFoKQeqsJ7/lLp4QSmw1d5z
         qkmQ9uCXAE8VpmHDTBf1PBdekhJUFjy/gU9k3YlKPD/ZyB8OCY2sStJ2cVAl+94/qecs
         yAxWTP1Tcq/AezskZDSZ0qy0Dw1nIRiEDbnfD8ZcIbe1yCMlEDwJXLxFhVw/hcb52SS+
         Un1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265510; x=1798870310;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uFXziVMOLe5lFJFnEzy5qAJ52nRyokd+05VeeTg4ORU=;
        b=Dc04mE2Fy+wXT/nRD66uPyGCyhdEmJtmV9Di7q+JzOFIbHVkVjpgnYMqHYk0U7Vgzs
         S8toT8cM9i1X6yVbJXEHqqYF5aoaXaht4gp6uH1jvJzDP+5cVr8wOuAuXu1M4jFVSyMu
         OHaCgpbKG9sLZ690cixTTDlAKillXIvuLprHGIBuxKWgYeT4uRLy0cef7Z+h39WIReN1
         hP00/CfpzYsfo4SyENPC0f8ItVSpJYcmYPrPsr+9UVeI9Uyh10D2fyED+1pxdyRLhRVI
         CeATlwtk3l8PrqyfMzImHs9CwFJbC40OA7z1Uqc47KfpFGwcAgUtV0aQ3VdRjdSc4J4f
         nYVw==
X-Forwarded-Encrypted: i=1; AL+hErE+Vyhvj4IXZ+XDOc4GpAbK/64jeOFnS2eqWPwUXcrrbh+LGm0pMepmj7xiKMJ5PRIhyCaIB0oRQNpRGvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7byd976mQkm6WTnpLKNwdIg/wvHFqbnc5C1sSNu9ui+armUhu
	fpx/yqlgq2b+njMVQwdVXf8o1y4xKPsqsapqM6/Oo7qzmmH/8gV3YkKQ
X-Gm-Gg: AZFdTZcL0W+0hIRF+4LksenIZEiZ9W7MF8tdoq+RN4PwjD28Zdesc8jIO+m69P1l2aA
	szTdEQz4Wu4Yqc6piVt0k5qfXuLLrMraxOfiH3ysQAo5a5ejDY84lCgAt+u4gF5/QgokmNaw3/3
	nYr1+w6Xl/5VOf3LAa0e+c0MXTZzx3BzbAwmFzRCltPpbPH2yBOLC8YIFapUGPH+cx6MsjuHkOu
	+7MiCULUNoZ3gcaENj65ok0BOU3ZNxLSrBQ0DzLZ3pY2xCt94L2Wsmh25gEfQonY+XjiMd4aRAw
	Jcx6JWYN68p5Yh3dvc6mr5fCkOCeOpKait4uvdSLj8LeHSBs97rsrRTGjfOXOMQ0wqTo5OTtLpa
	S6Yl7m2+kdjN5le7Xh/AKeul9C5shgyqYqrHXDzzKuIWogkvnIv+/PCLk2B/7M33orSsQssxop0
	cl5M8/P5s3HZdci3gCs0hGGvKmhYbl2p0cK7ydN28BRp0u49uWgFTpIZkWa94WSgJwOigcI7tFf
	KJPKseIFed7tCeWsl42PAeVyBKjsVNuwVa/9/j0yBOv4XjC6m7CW/Atw5AF8Sehx/9CUdD9EZpS
	YWFj6GqZp6U+oWzpOq7vchRfqpcvh8HoV1wW8LcTVcd6pRwEUHh2cKkaXIWxINz6wvKXrTaM97R
	Sv/tYlQEgifNb4g==
X-Received: by 2002:a05:701a:cc9b:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1c9b28bb907mr12746691c88.1.1798265509608;
        Fri, 25 Dec 2026 22:11:49 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm73445639c88.11.2026.12.25.22.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:11:48 -0800 (PST)
Date: Fri, 25 Dec 2026 22:11:48 -0800
Message-ID: <0efe21d5e34a67d5d5d04c51f83050d3@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: linusw@kernel.org,
	clamor95@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: isa1200 - accept a missing "pwms" property
In-Reply-To: <20261225173501.3334027-1-luciano@lucianonery.dev>
References: <20261225173501.3334027-1-luciano@lucianonery.dev>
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

Hi Luciano,

On Fri, Dec 25, 2026 at 05:35:01PM +0000, Luciano Nery wrote:
> The binding allows a device that has a clock and "imagis,period-ns"
> instead of a PWM, and ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts describe the chip that way. The driver
> handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
> "no PWM", but on a device tree node without "pwms" the PWM core returns
> -ENOENT, so probe fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on.
>
> Treat -ENOENT as "no PWM" as well.
...
>     The Sashiko bot suggested to look up the PWM only when there is no
>     clock, because a clock board still logs "can't parse "pwms" property"
>     from the PWM core. I kept the reviewed version, and can send that as a
>     follow-up if you want it.

Let's go with Sashiko's suggestion directly in v3 instead of a
follow-up. The binding and isa1200_start() already treat clock and PWM
modes as mutually exclusive, so calling devm_pwm_get() only when
!isa->clk avoids the spurious pr_err() from of_pwm_get() on clock-only
boards and stops masking real PWM lookup errors.

Something like:

	if (!isa->clk) {
		isa->pwm = devm_pwm_get(dev, NULL);
		if (IS_ERR(isa->pwm))
			return dev_err_probe(dev, PTR_ERR(isa->pwm),
					     "failed to get PWM\n");
	}

And then the "!isa->clk && !isa->pwm" check can be dropped as well.

Thanks.

-- 
Dmitry
