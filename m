Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414590;
	b=I9ME+LqwRRztyYaqcPy9JuC/0XiT2s0yjWrx4cbSejj0lG4Iluf64oI5lgS17vxPlZ8v
	 Ov6HK2WuSXCP9LWnNztiTVfjlg+GtJ8g4CfnXoI1Pr2O3iA7ICLeNCszvHk5c8Y3CBy6L
	 GDgz+NfNy55QXemMJ4uHzKIW7vnMMlWnwuXBcpIqiTLUcRoPU6LocsHOWbUkNSw9uLXqR
	 ptGbCFHIi2QW0VhpmC52xXAsDKB/q/9AHGxsECYyZkNH1eUX2Ei9qAewub/ubqQODk4Y0
	 boYE1SBZXAB+HHgo50Kb3ZjzBTCwa8GcIswLjUDxRPj25+CbcA+EVmJM4rQ+4YfcZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
	b=OTtnZGqK4IvjgpmFHr5lqJ6Wru/EB1ILINKI+X1mo0CJp+VzLOc6LwoxCKa+WnxLjnPq
	 dfK5M/J4n188iALC8D3GGzjsydwiqHFlO3gbJ93iU8ifU5pT0e1j8jzp5B4SyxGYQAwO3
	 hZjxDRCQ6UqUVmDGXBk/t+qmIpJpNM7WB95/t35hMHf6hZ3VPYCG99/sT0I/DADK+7SeK
	 aoiIwS3aG68Ht4tuerSaMPZAzmGrK4GpVSrLdtfqlU8+VN+/MQRWCcBMG7KFTzgAnQ6hc
	 QFONwZ8RFtDGIt9uk19TqZ/o8/BPMTkJrQzekjgMH0lNmMhoYZPKprGJK72ZslLaiZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=IVtqq080;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FAC606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=IVtqq080
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1697092f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796414589; x=1797019389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=IVtqq080bwuy7v5w9z4sIanL1WHln42LniaN3K/xATmatqbN67m5foUdxexL/eEXLW
         S9kgDcKHE3csmRRoFbdoNRHo70R0WwqjcyJmjQXIofUODzzCRl5I33G3uPhEnpGYxbz7
         AyXB/KNnIu1zKKC+0nnPQBGl9NSuDy3CWZBaYnRosz2RQBHdGGUo27s4sJY27hOeZvKz
         e/WfCQHuXMKKpTpVIm8PXimVg8jvih9KdJSCCjCaLZiR2aLMhcKHInT70mzkdmGPrFrC
         zTdGyQ2nUI7CmaDwzudTU0LBlGJ8XT+ndknJaCc/MgZqFEtq8htCVTPiN3sad7RlyVd3
         fu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414589; x=1797019389;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=qeg+DTDifVQJK1UR7adbl/mfN8ZJJgqajUMoh7pRjjzF9x9ybB3ryaBi36S20ApYu7
         UMLB4LZyy2MLc+XDXsN7lMIzCUzIdRP/QdoKnVTB96cLMVnxjzzJmzVeYTUV79H5LrKx
         RQ24uYAMxJKL69I4oUDo1W/fF905DmIM7TeG0z2CpQELQ8JXiaXgyHIzfTVCqIWD4hXV
         pK+yNwdLD/a3BJ8VVFzQAsJdD57L8jmlmjhV8JdhroUu2tSQbGLodULWH6n529L9+5W9
         2i7631y6GfBR/behQTrC3Rkf5Wn42fAKhPcC/GdmLHjEJCimbaRaF/POUoucPqxif/fW
         qfKw==
X-Forwarded-Encrypted: i=1; AL+hErEyVNiFfA4wjrWF6YWNt7XbhNwi4/tbq3yGqwUNZhUmMDrDCJQ4UTdojyHcdfbbHxtrMJ1g/Z9e8THbXcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZGRNCzQiLai9v2RyqWGPE1hw28mn1TpM4DwcH2BrJYrPRMF+p
	3gmUHaNAnaBSNsa8ECTdC4CNkxRU4eMY3NH/bu9luT8xQIOV3uw3CsM=
X-Gm-Gg: AZFdTZeDiQm1rMzp8UDzAwrCneLmrD94C5r4v51VG/eMz0LpCUIG0TVK/zofADOmYwF
	z1mQsI/B9067EsAhv9zW2E7HvcLwE2/kpS3kpkAwrDhlr/vH4sASKIelf97RS4r+lXkMdJMHKX6
	w11L45Mg7ppeFT0ByOqDdIAYLDHc3f5PuiYBwJmFExL8lSJIlWC5/S+8davv9PZtKddURz+0fAm
	R8mjegW2zgatWzfY2e7s7TN39g47hQQVdSznKh6MzVvtXTnmFlmTUOop9zMa4xL9JpJhGzwlHRO
	MSsX3h6t4PS4rEERsJwZE1EnwaWSQnJAzbSaPN2J8LTWd4KvrudqXqs64SIEP3KQvPHlsEmy9HH
	QMiHOhHERZOQbOwXHjfCwSSruxXZRW+3YrD7k7KMjwq2MMvwOss4KDgLh2BqxL6J23nnL2mfBMk
	kp1eHalFFkQAGSSxPFsR9I3egVYq4/HFJ5gv8ISEq088+fwfbciP49RSX/9guqvGDkVsdXudcEz
	d8TmTQT8jK2kxJLmxbwNwnG5EOY5sWNb+1gRJdnntUokxiXAe8KYl7EvTI7+3ZtEF/phI6QNjtF
	nuR2aT8uS5sl9LlK9NgODj5PV1SWctf/n9EVlX0tWrsUD9haLQbc48r+q067nQAxyHhoOYcLGTN
	bG+4=
X-Received: by 2002:a5d:5946:0:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4d1e8dbd243mr4988666f8f.7.1796414588736;
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm6911762f8f.19.2026.12.04.12.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Message-ID: <cf4b651d-0885-46a5-99ee-c20e0b4fadda@googlemail.com>
Date: Fri, 4 Dec 2026 21:03:07 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:57 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
